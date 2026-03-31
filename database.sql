CREATE DATABASE IF NOT EXISTS hotel_db;
USE hotel_db;

CREATE TABLE IF NOT EXISTS bookings (
	id INT AUTO_INCREMENT PRIMARY KEY,
	guest_name VARCHAR(255),
	room_no VARCHAR(50),
	check_in VARCHAR(100)
);

DELETE FROM bookings;

INSERT INTO bookings (id, guest_name, room_no, check_in)
VALUES
	(1, 'Hamid Saleem', '101', '2026-03-31'),
	(2, 'Babar', '102', '2026-04-01'),
	(3, 'Sabeel', '103', '2026-04-02');
