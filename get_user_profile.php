<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: Content-Type");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
header("Content-Type: application/json");
function authenticate($token) {
  try {
    $payload = JWT::decode($token, $secretKey, ['HS256']);
    return $payload->user_id;
  } catch (Exception $e) {
    http_response_code(401);
    echo json_encode(["status" => "error", "message" => "Unauthorized"]);
    exit;
  }
}


$userId = authenticate(getBearerToken());
if ($userId != $_POST["id"]) {
  http_response_code(403);
  echo json_encode(["status" => "error", "message" => "Forbidden"]);
  exit;
}
?>