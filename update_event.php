<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: Content-Type");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
header("Content-Type: application/json");

require "../db.php";

$data = json_decode(file_get_contents("php://input"), true);

$id = $data['id'];
$title = $data['title'];
$description = $data['description'];
$date = $data['event_date'];
$location = $data['location'];
$time = $data['time'];
$price = $data['price'];
$image = $data['image_url'];

$sql = "UPDATE events SET 
        title='$title',
        description='$description',
        event_date='$date',
        location='$location',
        time='$time',
        price='$price',
        image_url='$image'
        WHERE id=$id";

if (mysqli_query($conn, $sql)) {
    echo json_encode(["success" => true]);
} else {
    echo json_encode(["success" => false]);
}
?>