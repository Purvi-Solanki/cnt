<?php
// Database credentials

header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

$servername = "localhost";
$username = "root";
$password = "localhost@247"; // replace with your restored root password
$dbname = "student_db";

// Create connection
$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Check if POST request
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $name = $_POST['name'];
    $rollno = $_POST['rollno'];
    $prn = $_POST['prn'];
    $daa = $_POST['daa'];
    $cnt = $_POST['cnt'];
    $cc = $_POST['cc'];
    $ann = $_POST['ann'];

    $sql = "INSERT INTO students (name, rollno, prn, daa, cnt, cc, ann) 
            VALUES ('$name', '$rollno', '$prn', '$daa', '$cnt', '$cc', '$ann')";

    if ($conn->query($sql) === TRUE) {
        echo "✅ New record inserted successfully";
    } else {
        echo "❌ Error: " . $sql . "<br>" . $conn->error;
    }
}

$conn->close();
?>
