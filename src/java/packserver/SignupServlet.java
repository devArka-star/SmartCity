/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package packserver;


import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import oracle.jdbc.OracleConnection;
import oracle.jdbc.OraclePreparedStatement;

/**
 *
 * @author hp
 */
@MultipartConfig()
public class SignupServlet extends HttpServlet {
    String  vNAME,vGEN, vemail, vphone, vpass,vcpass,utype;
   Part fvimage;
    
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
            out.println("<title>Servlet SignupServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            
             
            vphone = request.getParameter("uphone");
            vNAME = request.getParameter("uname");
            vemail = request.getParameter("uemail");
            vGEN = request.getParameter("ugender");
            vpass= request.getParameter("upass");
            vcpass=request.getParameter("cupass");
            fvimage = request.getPart("uprofile");
            String imagevideo=fvimage.getSubmittedFileName();
            utype= request.getParameter("usertype");
            
            String vimagePath="C:/Users/hp/Documents/NetBeansProjects/WebApplicationMinor/web/profilePic/"+imagevideo;
            
            try{
           FileOutputStream fos = new FileOutputStream(vimagePath);
          
                InputStream is=fvimage.getInputStream();
               
                byte[] data=new byte[is.available()];
               
                is.read(data);
               
                fos.write(data);
               
            
          }
          catch(Exception e){
              e.printStackTrace();
          }
             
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
               ("INSERT INTO SIGNUP(UPHONE,UNAME,UEMAIL,UPASS,CUPASS,UGEN,UPROFILE,USERTYPE,PID) values(?,?,?,?,?,?,?,?,employee_id_seq.NEXTVAL)");
                
                //STEP 6: FILLING UP THE BLANK QUERY PARAMETERS (?)
                
                
                ops.setString(1, vphone);
                ops.setString(2, vNAME);
                ops.setString(3, vemail);
                ops.setString(4, vpass);
                ops.setString(5, vcpass );
                ops.setString(6, vGEN);
                 ops.setString(7,imagevideo );
                 ops.setString(8, utype );
                 
                 
                
                // STEP 7: EXECUTING THE QUERY
                int x = ops.executeUpdate();
                
                if(x > 0)
                {
                    response.sendRedirect("http://localhost:8080/WebApplicationMinor/Dynamic/signupresponse.jsp");
                }
                else
                {
                    response.sendRedirect("http://localhost:8080/WebApplicationMinor/pages/Signuperror.html");
                }
                
                //STEP 8: CLOSING THE ORACLE OBJECTS
                ops.close();
                oconn.close();
            
            out.println("</body>");
            out.println("</html>");
            } catch (SQLException ex) {
                Logger.getLogger(SignupServlet.class.getName()).log(Level.SEVERE, null, ex);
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