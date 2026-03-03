<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: Content-Type");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
header("Content-Type: application/json");
$conn = new mysqli("localhost","root","","event_app_db");

if ($conn->connect_error) {
    die("Connection failed");
}

$event_id = $_POST['event_id'];
$name = $_POST['name'];
$email = $_POST['email'];

$sql = "INSERT INTO event_registrations (event_id, name, email)
        VALUES ('$event_id', '$name', '$email')";

if ($conn->query($sql)) {
    echo json_encode(["status" => "success"]);
} else {
    echo json_encode(["error" => $conn->error]);
}
?>