CREATE TABLE buses (
    bus_no INT PRIMARY KEY,
    bus_name VARCHAR(50)
);

CREATE TABLE schedule (
    schedule_id INT PRIMARY KEY,
    bus_no INT,
    source VARCHAR(50),
    destination VARCHAR(50),
    FOREIGN KEY (bus_no) REFERENCES buses(bus_no)
);

INSERT INTO buses (bus_no, bus_name) VALUES
(101, 'City Express'),
(102, 'Metro Rider'),
(103, 'Highway Star');

INSERT INTO schedule (schedule_id, bus_no, source, destination) VALUES
(1, 101, 'A', 'B'),
(2, 101, 'B', 'A'),  -- Round trip for bus 101
(3, 102, 'C', 'D'),
(4, 103, 'E', 'F'),
(5, 103, 'F', 'E');  -- Round trip for bus 103

SELECT DISTINCT s1.bus_no, b.bus_name
FROM schedule s1
INNER JOIN schedule s2 ON s1.source = s2.destination AND s1.destination = s2.source
INNER JOIN buses b ON s1.bus_no = b.bus_no
ORDER BY s1.bus_no;

SELECT DISTINCT s1.bus_no, b.bus_name
FROM schedule s1, schedule s2, buses b
WHERE s1.source = s2.destination
  AND s1.destination = s2.source
  AND s1.bus_no = b.bus_no
ORDER BY s1.bus_no;
