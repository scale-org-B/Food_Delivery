<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.sql.*, com.tap.util.DBConnection" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>System Diagnostic</title>
            <style>
                body {
                    font-family: monospace;
                    padding: 20px;
                    background: #333;
                    color: #fff;
                }

                .status {
                    padding: 10px;
                    border-radius: 5px;
                    margin: 10px 0;
                }

                .success {
                    background: #27ae60;
                }

                .fail {
                    background: #c0392b;
                }
            </style>
        </head>

        <body>
            <h1>System Diagnostic Test</h1>

            <div class="status success">
                [OK] Server is running and serving JSP files.
            </div>

            <% try { Class.forName("com.mysql.cj.jdbc.Driver"); Connection
                con=DriverManager.getConnection("jdbc:mysql://localhost:3306/food_del", "root" , "root" ); if(con
                !=null) { %>
                <div class="status success">
                    [OK] Database Connection Successful!
                </div>
                <% con.close(); } } catch(Exception e) { %>
                    <div class="status fail">
                        [FAIL] Database Connection Failed: <%= e.getMessage() %><br>
                            Cause: <%= e.getCause() %>
                    </div>
                    <p>Ensure MySQL is running and database 'food_del' exists.</p>
                    <% } %>

                        <h3>Next Steps</h3>
                        <a href="home.jsp" style="color: yellow;">Try going to Home Page</a>
        </body>

        </html>