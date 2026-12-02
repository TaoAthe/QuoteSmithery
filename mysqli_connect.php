<?php // Script 13.1 - mysqli_connect.php
/* This script connects to the database
and establishes the character set for communications. */

$settings = array(
	'MYSQL_HOST' => getenv('MYSQL_HOST'),
	'MYSQL_USER' => getenv('MYSQL_USER'),
	'MYSQL_PASSWORD' => getenv('MYSQL_PASSWORD'),
	'MYSQL_DATABASE' => getenv('MYSQL_DATABASE')
);

$missingSettings = array();
foreach ($settings as $name => $value) {
	if ($value === false || $value === '') {
		$missingSettings[] = $name;
	}
}

if ($missingSettings) {
	throw new RuntimeException('Missing required database settings: ' . implode(', ', $missingSettings));
}

$dbc = mysqli_connect(
	$settings['MYSQL_HOST'],
	$settings['MYSQL_USER'],
	$settings['MYSQL_PASSWORD'],
	$settings['MYSQL_DATABASE']
);

//Set the character set:
mysqli_set_charset($dbc, 'utf8mb4');