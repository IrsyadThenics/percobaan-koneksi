<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *"); // Penting agar Flutter Web bisa akses

$host = "localhost";
$user = "root";
$pass = "";
$db   = "db_percobaan_flutter";

$conn = new mysqli($host, $user, $pass, $db);

if ($conn->connect_error) {
    die(json_encode(["error" => "Koneksi Gagal"]));
}

$query = "SELECT id, nama, password FROM crud";
$result = $conn->query($query);

$data = [];
while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

// Mengirimkan data dalam format JSON
echo json_encode($data);

$conn->close();
?>