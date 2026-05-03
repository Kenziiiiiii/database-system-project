<?php
session_start();
require 'db_connect.php'; 

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: signup.html');
    exit;
}

$name  = trim($_POST['name'] ?? '');
$email = trim($_POST['email'] ?? '');
$password = trim($_POST['password'] ?? '');
$phone = trim($_POST['phone'] ?? '');

if ($name === '' || $email === '' || $password === '' || $phone === '') {
    die("All fields are required.");
}

if (strlen($password) < 8) {
    die("Password must be at least 8 characters.");
}

$stmt = $mysqli->prepare("SELECT Customer_id FROM customer WHERE Email = ?");
if (!$stmt) {
    die("Prepare failed: " . $mysqli->error);
}
$stmt->bind_param('s', $email);
$stmt->execute();
$stmt->store_result();
if ($stmt->num_rows > 0) {
    $stmt->close();
    die("Email already registered.");
}
$stmt->close();

$hashedPassword = password_hash($password, PASSWORD_DEFAULT);

$ins = $mysqli->prepare("INSERT INTO customer (Customer_name, Email, CuPassword, Phone) VALUES (?, ?, ?, ?)");
if (!$ins) {
    die("Prepare failed: " . $mysqli->error);
}
$ins->bind_param('ssss', $name, $email, $hashedPassword, $phone);

if ($ins->execute()) {
    $_SESSION['customer_id'] = $ins->insert_id;
    $_SESSION['customer_name'] = $name;
    $ins->close();
    header('Location: home.php');
    exit;
} else {
    $err = $ins->error;
    $ins->close();
    die("Signup failed: " . $err);
}
?>



