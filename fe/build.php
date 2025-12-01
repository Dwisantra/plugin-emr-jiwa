<?php
include("../../../sencha_cmd_path.php");
set_time_limit(300);
$output = array();
$return_val="";
$isWindows = substr(PHP_OS, 0, 3) === "WIN" ? true : false;
$type = isset($_GET["type"]) ? $_GET["type"] : (isset($argc) ? $argv[1] : "");
$sencha = isset($argc) ? "sencha" : SENCHA_CMD_APPS;
$crln = isset($argc) ? "\r\n" : "<br>";
if($isWindows) exec('start /B /WAIT '.$sencha.' package build '.$type, $output, $return_val);
else exec('sudo '.$sencha.' package build '.$type.' 2>&1', $output, $return_val);
//else exec('bash '.SENCHA_CMD_APPS.' package build 2>&1', $output, $return_val);
foreach($output as $row) {
    echo $row.$crln;
}
?>