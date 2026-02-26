<%@ page import="java.sql.*" %>
<%@ page import="javax.sql.*" %>
<%@ page import="javax.naming.*" %>
<%@ page import="java.io.*" %>

<%
    // Retrieve form data
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String email = request.getParameter("email");

    // Establish database connection
    try {
        Context ctx = new InitialContext();
        DataSource ds = (DataSource) ctx.lookup("java:comp/env/jdbc/ajax"); // Change 'your_database' to your datasource name
        Connection conn = ds.getConnection();

        // Prepare SQL statement
        PreparedStatement ps = conn.prepareStatement(
            "INSERT INTO users (username, password, email) VALUES (?, ?, ?)"
        );

        ps.setString(1, username);
        ps.setString(2, password);
        ps.setString(3, email);

        // Execute SQL statement
        int rowsAffected = ps.executeUpdate();

        if (rowsAffected > 0) {
            out.println("Registration successful. <a href='login.jsp'>Login</a>");
        } else {
            out.println("Registration failed. Please try again.");
        }

        // Close connections
        ps.close();
        conn.close();

    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
