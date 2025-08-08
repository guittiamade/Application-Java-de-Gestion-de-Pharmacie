/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package common;

import dao.PharmacieUtils;
import java.io.File;
import javax.swing.JOptionPane;
import javax.swing.*;
import java.io.*;

/**
 *
 * @author Guitti Amadé
 */
public class OpenPdf {

    public static void openById(String id) {
        try {
            String filePath = InventoryUtils.billPath + id + ".pdf";
            File pdfFile = new File(filePath);

            System.out.println("Chemin du fichier : " + filePath); // Ligne de débogage

            if (pdfFile.exists()) {
                Process process = Runtime
                        .getRuntime()
                        .exec("rundll32 url.dll,FileProtocolHandler " + filePath);
                System.out.println("Fichier ouvert avec succès."); // Ligne de débogage
            } else {
                JOptionPane.showMessageDialog(null, "Fichier n'existe pas");
                System.out.println("Fichier n'existe pas."); // Ligne de débogage
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void main(String[] args) {
        openById("id"); // Remplacez "test" par l'ID du fichier PDF que vous voulez ouvrir
    }
}

class InventoryUtils {
    public static String billPath = "F:\\";
}
