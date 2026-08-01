<%@page import="java.sql.ResultSetMetaData"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="oracle.jdbc.OracleResultSetMetaData"%>
<%@page import="oracle.jdbc.OracleResultSet"%>
<%@page import="oracle.jdbc.OraclePreparedStatement"%>
<%@page import="oracle.jdbc.OracleConnection"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Displaying a table</title>
        <!--STEP 2: ADDING A INTERNAL STYLE FOR TABLE-->
         <%!
          String n,p;
          
      %>
      <%  
            HttpSession ses = request.getSession(false);
            
                
            try
{
            if(ses!=null) 
            {
            
              String v=ses.getAttribute("vpass").toString();
               n=ses.getAttribute("n").toString();
                
               p=ses.getAttribute("pp").toString();   
                
            }
}
catch(Exception ex)
{
    %>
           <script>
                    alert("Session was not created!!!");
                    alert("Redirecting for logging==>>");
                    location.href="http://localhost:8080/WebApplicationMinor/Dynamic/login.jsp";
                </script>
               <%  
}
    %>
         <style>
               
body {
    font-family: Arial, sans-serif;
    background-color: #000; center / cover no-repeat;
    text-align: center;
    
  }
  .title h2 {
    font-size: 40px;
    color: #2d322d;
    margin-top: 80px;
    -webkit-text-stroke: 1px #eae8ee;

  }
  
  .table-container {
    width: 80%;
    margin: 0 auto;
    background-color: transparent;
    padding: 20px;
    border-radius: 20px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.2);
    margin-top: 120px;

  }
  
  
  table {
    width: 100%;
    border-collapse: collapse;
    color: #fff;
    
  }
  
  th {
    border: 1px solid #2d322d;
    padding: 10px;
    text-align: left;
  }
  td {
    border: 1px solid #189426;
    padding: 10px;
    text-align: left;

  }
  
  

  th {
    background-color: #313830;
  }
  
  
  a {
    text-decoration: none;
    color: #f5f7f9;
    align-items: center;
    justify-content: center;
    margin-right: 10px;
  }
  h1{
      color: #fff;
      font-size: 40px;
    
    margin-top: 80px;
    -webkit-text-stroke: 1px #eae8ee;
  }
  p{
      color: #fff;
  }
       </style>
            
               
    </head>
    <body>
        <h1>Registered User Details</h1>
        <div class="table-container">
            <a href="../Pages/Admin.html"><button style="text-decoration: none;margin-left:90%;margin-bottom: 10px;color:red;border:none;background-color:rgb(222, 214, 214)"><i class="bi bi-x"></i></button></a>
            <%
                // Database connection details
                String url = "jdbc:oracle:thin:@localhost:1521:orcl";
                String username = "PARTHA";
                String password = "ARKA";
                Connection conn = null;
                PreparedStatement pstmt = null;
                ResultSet rs = null;
                ResultSetMetaData rsmd = null;
                int counter;

                try {
                    // Registering driver and establishing connection
                    DriverManager.registerDriver(new oracle.jdbc.OracleDriver());
                    conn = DriverManager.getConnection(url, username, password);

                    // Handling delete action
                    String UPHONE = request.getParameter("uphone");
                    if (UPHONE!= null) {
                        String deleteSQL = "DELETE FROM SIGNUP WHERE UPHONE = ?";
                        pstmt = conn.prepareStatement(deleteSQL);
                        pstmt.setString(1, UPHONE);
                        pstmt.executeUpdate();
                        out.println("<script>alert('Record with phone number " + UPHONE + " deleted successfully!');</script>");
                    }

                    // Fetching all records
                    String fetchSQL = "SELECT * FROM SIGNUP";
                    pstmt = conn.prepareStatement(fetchSQL);
                    rs = pstmt.executeQuery();
                    rsmd = rs.getMetaData();
            %>
            <table>
                <thead>
                    <tr>
                        <%
                            for (counter = 1; counter <= rsmd.getColumnCount(); counter++) {
                        %>
                        <th><%= rsmd.getColumnName(counter) %></th>
                        <%
                            }
                        %>
                        <th>Action</th>
                        <th>Action</th>
                        
                    </tr>
                </thead>
                <tbody>
                    <%
                        while (rs.next()) {
                    %>
                    <tr>
                        <%
                            for (counter = 1; counter <= rsmd.getColumnCount(); counter++) {
                        %>
                        <td><%= rs.getString(counter) %></td>
                        <%
                            }
                        %>
                        <td>
                            <form method="post" style="display:inline;">
                                <input type="hidden" name="uphone" value="<%= rs.getString("UPHONE") %>">
                                <button type="submit">Update</button>
                            </form>
                        </td>
                        <td>
                             
                            <!-- Delete Button -->
                            <form method="post" style="display:inline;">
                                <input type="hidden" name="uphone" value="<%= rs.getString("UPHONE") %>">
                                <button type="submit">Delete</button>
                            </form>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
                <tfoot>
                    <tr>
                        <td colspan="<%= rsmd.getColumnCount() + 1 %>">&copy; smart city &reg;</td>
                    </tr>
                </tfoot>
            </table>
            <%
                } catch (Exception e) {
                    out.println("<p>Error: " + e.getMessage() + "</p>");
                } finally {
                    if (rs != null) rs.close();
                    if (pstmt != null) pstmt.close();
                    if (conn != null) conn.close();
                }
            %>
        </div>
        <footer>
            <p>Copyright ©2025; Designed by Arkadip</p>
        </footer>
    </body>
</html>