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
import java.util.Properties;
import java.util.Random;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import oracle.jdbc.OracleConnection;
import oracle.jdbc.OraclePreparedStatement;
import oracle.jdbc.OracleResultSet;


/*
 *
 * @author hp
 */
public class LoginServlet extends HttpServlet {
    OracleConnection oconn;
        OraclePreparedStatement ost;
        OracleResultSet ors = null;
    String vemail,vpass,utype;
    String pp,pid;

    /*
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
            out.println("<title>Servlet LoginServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            
             
             vemail = request.getParameter("email");
             vpass= request.getParameter("password");
              utype= request.getParameter("usertype");  
                
                // STEP 2: REGISTERING THE ORACLE DRIVER WITH THIS SERVLEt
                DriverManager.registerDriver(new oracle.jdbc.OracleDriver());
                // STEP 3: INSTANTIATING THE ORACLE CONNECTION OBJECT
                oconn = (OracleConnection) DriverManager.getConnection
             ("jdbc:oracle:thin:@localhost:1521:orcl","PARTHA","ARKA");
                
                   
             // STEP 4: INSTANTIATING THE ORACLE PREPARED STATEMENT OBJECT
                ost = (OraclePreparedStatement) 
                        oconn.prepareCall
               ("SELECT * FROM SIGNUP where UEMAIL=? and UPASS=? and USERTYPE=?");
                
                 //STEP 6: FILLING UP THE BLANK QUERY PARAMETERS (?)
                
                
                ost.setString(1, vemail);
                ost.setString(2, vpass);
                ost.setString(3, utype);
                
                ors = (OracleResultSet) ost.executeQuery();
                 if(ors.next())
                 {    
                     HttpSession ses=request.getSession(true);
                     ses.setAttribute("vpass", vpass);
                     
                     ses.setAttribute("utype", utype);
                     pid= ors.getString(9);
                     ses.setAttribute("pid", pid);
                     
                     String n;
                     n= ors.getString(2);
                     ses.setAttribute("n", n);
                      
                    pp= ors.getString(7);
                    ses.setAttribute("pp", pp);
                    
                    if (utype.equals("admin")) {response.sendRedirect("http://localhost:8080/WebApplicationMinor/Dynamic/admin.jsp"); // Redirect admin to admin page
                } else {
                      response.sendRedirect("http://localhost:8080/WebApplicationMinor/Dynamic/welcome.jsp");// Redirect user to user page
                }
                   
                 }
                 else{
                   response.sendRedirect("http://localhost:8080/WebApplicationMinor/Dynamic/error.jsp");  
                 }
                 
                
               
            ost.close();
            oconn.close();
            out.println("</body>");
            out.println("</html>");
            } catch (SQLException ex) {
                Logger.getLogger(LoginServlet.class.getName()).log(Level.SEVERE, null, ex);
            }
            
            
        }
    

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /*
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

    /*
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