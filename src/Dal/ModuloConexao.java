/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Dal;

import java.sql.Connection;
import java.sql.DriverManager;


public class ModuloConexao {
    
     public static Connection conector () {
        
        java.sql.Connection conexao = null;    
        
        String driver = "com.mysql.jdbc.Driver";
        
       String url = "jdbc:mysql://localhost:3306/infox?useSSL=false&allowPublicKeyRetrieval=true";
       String user = "root";
       String password = "";
       
       try{
      conexao = DriverManager.getConnection (url, user, password);
      System.out.println("conexão realizada com sucesso");
      
      return  conexao;
      
    } catch (Exception e) {
    
    System.out.println(e);
           System.out.println("Erro de conexão");
           return null;
            } 
        }//conector
     
     public static void main(String[] args) {
        conector();
    }
    
}
