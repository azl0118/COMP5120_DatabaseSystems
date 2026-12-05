<?php
// database connection settings
$host = "sysmysql#.######.edu";
$username = "abc1234";
$password = "012345679ABC";
$database = "abc1234db";
$port = 0000;

// connect to the database
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

$conn = new mysqli(
    $host,
    $username,
    $password,
    $database,
    $port
);

// set character encoding
$conn->set_charset("utf8mb4");
?>