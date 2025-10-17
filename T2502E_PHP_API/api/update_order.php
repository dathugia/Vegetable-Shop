<?php
$order_id = $_GET["order_id"];
//COR headers
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: *");
header("Access-Control-Allow-Headers: *");

require_once("./../db/connect.php");

$order_id = $_GET["order_id"];
$sql = "update orders set status = 1 where id = '$order_id'";
query($sql);

$data = [
    "status" => true,
    "message" => "Success"

];

echo json_encode($data);