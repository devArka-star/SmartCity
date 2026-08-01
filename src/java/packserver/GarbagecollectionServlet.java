/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package packserver;


import java.io.IOException;
import java.io.PrintWriter;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import oracle.jdbc.OracleConnection;
import oracle.jdbc.OraclePreparedStatement;

/**
 *
 * @author hp
 */
public class GarbagecollectionServlet extends HttpServlet {
String  gname,gcon,gcom,gwaste,gquant,gadd;
    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet GarbagecollectionServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            
             gname = request.getParameter("uname");
             gcon = request.getParameter("ucontact");
             gcom = request.getParameter("ucommunity");
             gwaste= request.getParameter("uwastetype");
             gquant= request.getParameter("uquantity");
             gadd= request.getParameter("uaddress");
            
            // STEP 1: DECLARING ORACLE OBJECTS
            OracleConnection oconn;
            OraclePreparedStatement ops;
             try {
                 
                
                // STEP 2: REGISTERING THE ORACLE DRIVER WITH THIS SERVLEt
                DriverManager.registerDriver(new oracle.jdbc.OracleDriver());
                // STEP 3: INSTANTIATING THE ORACLE CONNECTION OBJECT
                oconn = (OracleConnection) DriverManager.getConnection
             ("jdbc:oracle:thin:@localhost:1521:orcl","PARTHA","ARKA");
                
                   
             // STEP 4: INSTANTIATING THE ORACLE PREPARED STATEMENT OBJECT
                ops = (OraclePreparedStatement) 
                        oconn.prepareCall
               ("INSERT INTO GARBAGECOLLECTION(UNAME,UCONTACT,UCOMMUNITY,UWASTETYPE,UGQUANTITY,UADDRESS) values(?,?,?,?,?,?)");
                
                //STEP 6: FILLING UP THE BLANK QUERY PARAMETERS (?)
                
                ops.setString(1, gname);
                ops.setString(2, gcon);
                ops.setString(3, gcom);
                ops.setString(4, gwaste);
                ops.setString(5,gquant);
                ops.setString(6,gadd);
                

             // STEP 7: EXECUTING THE QUERY
                int x = ops.executeUpdate();
                
                if(x > 0)
                {
                    response.sendRedirect("http://localhost:8080/WebApplicationMinor/pages/gpopup.html");
                }
                else
                {
                     response.sendRedirect("http://localhost:8080/WebApplicationMinor/pages/gpopup.html");
                }
                
                //STEP 8: CLOSING THE ORACLE OBJECTS
                ops.close();
                oconn.close();
            
            out.println("</body>");
            out.println("</html>");
            } catch (SQLException ex) {
                Logger.getLogger(GarbagecollectionServlet.class.getName()).log(Level.SEVERE, null, ex);
            }

           
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
