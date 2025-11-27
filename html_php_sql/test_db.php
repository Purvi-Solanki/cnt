<?php
$servername = "localhost";
$username = "root";    // default MySQL username
$password = "";        // put your MySQL password here if you set one
$dbname = "student_db";

// Try connecting
$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("❌ Connection failed: " . $conn->connect_error);
} else {
    echo "✅ Connected successfully to database: " . $dbname;
}

$conn->close();
?>
