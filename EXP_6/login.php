<?php
// Database connection
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "lab6";

$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Check if the form is submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $username = $_POST['username'];
    $password = $_POST['password'];

    // Retrieve user data from database
    $sql = "SELECT * FROM users WHERE username='$username'";
    $result = $conn->query($sql);

    if ($result->num_rows > 0) {

        $row = $result->fetch_assoc();

        if (password_verify($password, $row['password'])) {

            echo "Welcome, " . $username . "!";

            // Redirect to home page
            header("Location: home.html");
            exit();

        } else {
            echo "Invalid login details.";
        }

    } else {
        echo "Invalid login details.";
    }
}

$conn->close();
?>
