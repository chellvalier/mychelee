package com.freshfold;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.util.HashMap;
import java.util.Map;

import javax.swing.JOptionPane;

import net.sf.jasperreports.engine.JasperCompileManager;
import net.sf.jasperreports.engine.JasperFillManager;
import net.sf.jasperreports.engine.JasperPrint;
import net.sf.jasperreports.engine.JasperReport;
import net.sf.jasperreports.view.JasperViewer;

public class StrukPembayaran {

    private static final String URL =
            "jdbc:mysql://localhost:3306/laundritify";

    private static final String USER = "root";
    private static final String PASSWORD = "";

    public static void tampilkanStruk(String kodeTransaksi) {

        try (
            Connection connection = DriverManager.getConnection(
                    URL, USER, PASSWORD
            );

            InputStream reportStream =
                    StrukPembayaran.class.getResourceAsStream(
                            "/reports/StrukPembayaran.jrxml"
                    )
        ) {

            if (reportStream == null) {
                throw new Exception(
                        "File StrukPembayaran.jrxml tidak ditemukan!"
                );
            }

            JasperReport jasperReport =
                    JasperCompileManager.compileReport(reportStream);

            Map<String, Object> parameters = new HashMap<>();

            parameters.put("kodeTransaksi", kodeTransaksi);

            JasperPrint jasperPrint =
                    JasperFillManager.fillReport(
                            jasperReport,
                            parameters,
                            connection
                    );

            JasperViewer viewer =
                    new JasperViewer(jasperPrint, false);

            viewer.setTitle("Struk Pembayaran - Laundritify");
            viewer.setVisible(true);

        } catch (Exception e) {

            JOptionPane.showMessageDialog(
                    null,
                    "Gagal menampilkan struk pembayaran!\n"
                            + e.getMessage(),
                    "Kesalahan Struk",
                    JOptionPane.ERROR_MESSAGE
            );

            e.printStackTrace();
        }
    }
}