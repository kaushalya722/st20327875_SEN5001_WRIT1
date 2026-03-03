<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: Content-Type");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
header("Content-Type: application/json");
$conn = new mysqli("localhost","root","","event_app_db");

$data = json_decode(file_get_contents("php://input"), true);

$event_id = $_POST['event_id'];
$username = $_POST['username'];
$comment  = $_POST['comment'];

$sql = "INSERT INTO event_feedback (event_id,username, comment)
        VALUES ('$event_id','$username', '$comment')";

if ($conn->query($sql)) {
    echo json_encode(["status" => "success"]);
} else {
    echo json_encode(["error" => $conn->error]);
}
?>