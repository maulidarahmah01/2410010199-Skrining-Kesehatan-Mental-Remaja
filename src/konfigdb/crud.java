/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package konfigdb;

/*import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Driver;
import java.sql.Statement;
import java.sql.SQLException;
import java.sql.PreparedStatement;
import java.sql.ResultSet; */
import java.sql.*;
import javax.swing.JOptionPane;

/**
 *
 * @author User
 */
public class crud {

    public Connection koneksiDB;
    private String username="root";
    private String password="";
    private String jdbcurl="jdbc:mysql://localhost:3306/2410010199_skrining_kesehatan_mental_remaja";
    public String varnama,varabnormal,varnormal,varperobatan=null;
    public boolean cekgroup=false;
    public crud(){
        try {
            Driver mysqlDriver= new com.mysql.jdbc.Driver();
            DriverManager.deregisterDriver(mysqlDriver);
            this.koneksiDB= DriverManager.getConnection(jdbcurl,username,password);
            System.out.print("database terkoneksi");
        } catch (Exception e) {
            System.err.print(e.getMessage());
        }
    }

    public void simpanGroup(String kode, String nama,
            int abnormal, int normal, int perobatan){

        try {
            String sqlSimpan="insert into group_soal (id_group, nama_group, s_abnormal, s_normal, s_perobatan)"
                    + "value (?, ?, ?, ?, ?)";
            String sqlcari="select*from group_soal where id_group=?";
            PreparedStatement cari=koneksiDB.prepareStatement(sqlcari);
            cari.setString(1, kode);
            ResultSet data=cari.executeQuery();
            if (data.next()){
                JOptionPane.showMessageDialog(null, "duplikat id group");
                this.cekgroup=true;
                this.varnama=data.getString("nama_group");
                this.varabnormal=data.getString("s_abnormal");
                this.varnormal=data.getString("s_normal");
                this.varperobatan=data.getString("s_perobatan");
            }else
            {
                PreparedStatement ps=koneksiDB.prepareStatement(sqlSimpan);
                ps.setString(1, kode);
                ps.setString(2, nama);
                ps.setInt(3, abnormal);
                ps.setInt(4, normal);
                ps.setInt(5, perobatan);
                ps.executeUpdate();
                JOptionPane.showMessageDialog(null, "data berhasil disimpan");
            }

        } catch (Exception e) {
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
    }

    public void hapusGroup(String kode){
        try {
            String sqlHapus="delete from group_soal where id_group=?";
            PreparedStatement ps=koneksiDB.prepareStatement(sqlHapus);
            ps.setString(1, kode);
            ps.executeUpdate();
            JOptionPane.showMessageDialog(null, "data berhasil di hapus");
        } catch (Exception e) {
            // PERBAIKAN: pesan galat ditampilkan (mis. group masih dipakai bank_soal)
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
    }

    public void ubahGroup(String kode, String nama,
            int abnormal, int normal, int perobatan){

        try {
            String sqlUbah="update group_soal set nama_group=?, s_abnormal=?, s_normal=?, s_perobatan=? where id_group=?";

                PreparedStatement ps=koneksiDB.prepareStatement(sqlUbah);
                // PERBAIKAN: parameter 1 sebelumnya diisi kode, seharusnya nama
                ps.setString(1, nama);
                ps.setInt(2, abnormal);
                ps.setInt(3, normal);
                ps.setInt(4, perobatan);
                ps.setString(5, kode);
                ps.executeUpdate();
                JOptionPane.showMessageDialog(null, "data berhasil disimpan");


        } catch (Exception e) {
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
    }
}
