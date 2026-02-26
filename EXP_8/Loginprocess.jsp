<%@ page import="java.sql.*" %>
<%@ page import="javax.sql.*" %>
<%@ page import="javax.naming.*" %>
<%@ page import="java.io.*" %>

<%
    // Retrieve form data
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    // Establish database connection
    try {
        Context ctx = new InitialContext();
        DataSource ds = (DataSource) ctx.lookup("java:comp/env/jdbc/your_database"); // Change 'your_database' to your datasource name
        Connection conn = ds.getConnection();

        // Prepare SQL statement
        PreparedStatement ps = conn.prepareStatement(
            "SELECT * FROM users WHERE username=? AND password=?"
        );

        ps.setString(1, username);
        ps.setString(2, password);

        // Execute SQL statement
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            // Valid login, redirect to welcome page
            response.sendRedirect("welcome.jsp");
        } else {
            // Invalid login, show error message
            out.println("Invalid username or password. <a href='login.jsp'>Try again</a>");
        }

        // Close connections
        rs.close();
        ps.close();
        conn.close();

    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
