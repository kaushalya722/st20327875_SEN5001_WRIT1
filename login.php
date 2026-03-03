<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: Content-Type");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
header("Content-Type: application/json");
$conn = new mysqli("localhost","root","","event_app_db");
if ($conn->connect_error) {
    die(json_encode([
        "status" => "error",
        "message"=> "Database connection failed: " . $conn->connect_error
    ]));
}


$input = json_decode(file_get_contents('php://input'), true);
$email = trim($input['email'] ?? '');
$password = trim($input['password'] ?? '');


if (empty($email) || empty($password)) {
    echo json_encode([
        "status" => "error",
        "message"=> "Email and password are required"
    ]);
    exit;
}


$stmt = $conn->prepare("SELECT id, name, email, role, password FROM users WHERE email=?");
$stmt->bind_param("s", $email);
$stmt->execute();
$result = $stmt->get_result();

if ($row = $result->fetch_assoc()) {
    if ($password === $row['password']) {
        unset($row['password']); 
        echo json_encode([
            "status" => "success",
            "user"   => $row
        ]);
    } else {
        echo json_encode([
            "status" => "error",
            "message"=> "Invalid login"
        ]);
    }
} else {
    echo json_encode([
        "status" => "error",
        "message"=> "Invalid login"
    ]);
}


$stmt->close();
$conn->close();
?>