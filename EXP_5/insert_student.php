<?php
if ($_SERVER["REQUEST_METHOD"] == "POST") {
$name = $_POST['name'];
$email = $_POST['email'];
$user_password = $_POST['password'];
$phone = $_POST['phone'];
$gender = $_POST['gender'];
$language = $_POST['language'];
$student_id = $_POST['student_id'];
$about = $_POST['about'];
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "assignment";
$conn = new mysqli($servername, $username, $password, $dbname);
if ($conn->connect_error) {
die("Connection failed: " . $conn->connect_error);
}
$sql = "INSERT INTO hostel_users (name, email, user_password, phone,
gender, language, student_id, about) VALUES ('$name', '$email',
'$user_password', '$phone', '$gender', '$language', '$student_id', '$about')";
if ($conn->query($sql) === TRUE) {
echo "Registered Successfully";
} else {
echo "Error: " . $sql . "<br>" . $conn->error;
}
$conn->close();
}
?>