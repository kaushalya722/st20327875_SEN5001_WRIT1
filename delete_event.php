<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: Content-Type");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Content-Type: application/json");

require "../db.php"; 

if ($conn->connect_error) {
    echo json_encode(["success"=>false,"message"=>"DB Connection Failed"]);
    exit;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    echo json_encode(["success"=>false,"message"=>"Invalid request method"]);
    exit;
}


$data = json_decode(file_get_contents("php://input"), true);
$eventId = intval($data['id'] ?? 0);

if ($eventId <= 0) {
    echo json_encode(["success"=>false,"message"=>"Invalid event ID"]);
    exit;
}


$stmt = $conn->prepare("DELETE FROM events WHERE id = ?");
$stmt->bind_param("i", $eventId);

if ($stmt->execute()) {
    if ($stmt->affected_rows > 0) {
        echo json_encode(["success"=>true,"message"=>"Event deleted successfully"]);
    } else {
        echo json_encode(["success"=>false,"message"=>"Event not found"]);
    }
} else {
    echo json_encode(["success"=>false,"message"=>"Failed to delete event"]);
}

$stmt->close();
$conn->close();
?>
