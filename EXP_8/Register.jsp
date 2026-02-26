<!DOCTYPE html>
<html>
<head>
    <title>Registration Page</title>
</head>

<body>
    <h2>Registration</h2>

    <form action="registerProcess.jsp" method="post">
        Username:
        <input type="text" name="username" required>
        <br>

        Password:
        <input type="password" name="password" required>
        <br>

        Email:
        <input type="email" name="email" required>
        <br>

        <input type="submit" value="Register">
    </form>
</body>
</html>
