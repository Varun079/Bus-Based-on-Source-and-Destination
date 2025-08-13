# 🚌 Bus Scheduling System

This project sets up a simple relational database to manage bus schedules and identify buses that offer round-trip services between two locations.

## 📦 Tables

### 1. `buses`
Stores basic information about each bus.

| Column   | Type         | Description           |
|----------|--------------|-----------------------|
| `bus_no` | `INT`        | Unique bus number (Primary Key) |
| `bus_name` | `VARCHAR(50)` | Name of the bus |

### 2. `schedule`
Stores route information for each bus.

| Column        | Type         | Description                     |
|---------------|--------------|---------------------------------|
| `schedule_id` | `INT`        | Unique schedule ID (Primary Key) |
| `bus_no`      | `INT`        | Foreign key referencing `buses(bus_no)` |
| `source`      | `VARCHAR(50)`| Starting location of the route |
| `destination` | `VARCHAR(50)`| Ending location of the route   |

## 🧪 Sample Data

### Buses

```sql
INSERT INTO buses (bus_no, bus_name) VALUES
(101, 'City Express'),
(102, 'Metro Rider'),
(103, 'Highway Star');
```

### Schedules

```sql
INSERT INTO schedule (schedule_id, bus_no, source, destination) VALUES
(1, 101, 'A', 'B'),
(2, 101, 'B', 'A'),  -- Round trip for bus 101
(3, 102, 'C', 'D'),
(4, 103, 'E', 'F'),
(5, 103, 'F', 'E');  -- Round trip for bus 103
```

## 🔍 Queries

### ✅ Query 1: Using `INNER JOIN`

Find buses that have round-trip routes (i.e., a route from A to B and another from B to A):

```sql
SELECT DISTINCT s1.bus_no, b.bus_name
FROM schedule s1
INNER JOIN schedule s2 ON s1.source = s2.destination AND s1.destination = s2.source
INNER JOIN buses b ON s1.bus_no = b.bus_no
ORDER BY s1.bus_no;
```

### ✅ Query 2: Using `WHERE` clause joins

Same result using implicit joins:

```sql
SELECT DISTINCT s1.bus_no, b.bus_name
FROM schedule s1, schedule s2, buses b
WHERE s1.source = s2.destination
  AND s1.destination = s2.source
  AND s1.bus_no = b.bus_no
ORDER BY s1.bus_no;
```

## ✅ Output

Both queries will return buses that have round-trip schedules:

| bus_no | bus_name      |
|--------|---------------|
| 101    | City Express  |
| 103    | Highway Star  |

## 📘 Notes

- The `DISTINCT` keyword ensures each bus appears only once in the result.
- Round-trip detection is based on matching `source` and `destination` pairs in reverse.

---

