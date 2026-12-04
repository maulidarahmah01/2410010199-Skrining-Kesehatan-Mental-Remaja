/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Main.java to edit this template
 */
package praktekpbo2;
    import frame.frameutama;
    import konfigdb.crud;
/**
 *
 * @author User
 */
public class Praktekpbo2 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        // PERBAIKAN: menjalankan frame utama (baris uji simpanDVD dengan data contoh dihapus
        // agar data sampah tidak masuk ke database setiap kali aplikasi dijalankan)
        new frameutama().setVisible(true);
    }
    
}