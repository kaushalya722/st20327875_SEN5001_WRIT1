<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: Content-Type");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
header("Content-Type: application/json");
$conn = new mysqli("localhost","root","","event_app_db");

$result = $conn->query("
  SELECT er.id, er.name, er.email, e.title 
  FROM event_registrations er
  JOIN events e ON er.event_id = e.id
  ORDER BY er.id DESC
");

$data = [];

while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

echo json_encode($data);
?>