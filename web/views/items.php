<?php
include('../config/db.php');
$sql = "SELECT i.item_id, i.name, i.item_type, s.slot_name AS slot_type, i.req_level
        FROM item i
        JOIN slottype s ON i.slot_type_id = s.slot_type_id";
$result = $conn->query($sql);
?>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>Items</title>
  <link rel="stylesheet" href="../style.css">
</head>
<body>
  <header>
    <h1>Items</h1>
    <p>อุปกรณ์และของใช้ในเกม</p>
  </header>

  <nav>
    <a href="../index.php">Home</a>
    <a href="players.php">Players</a>
    <a href="characters.php">Characters</a>
    <a href="skills.php">Skills</a>
    <a href="guilds.php">Guilds</a>
  </nav>

  <div class="container">
    <h2>รายการไอเท็ม</h2>
    <table>
      <tr>
        <th>ID</th>
        <th>ชื่อไอเท็ม</th>
        <th>ประเภท</th>
        <th>ช่องสวมใส่</th>
        <th>เลเวลที่ต้องการ</th>
      </tr>
      <?php while($row = $result->fetch_assoc()) { ?>
      <tr>
        <td><?= $row['item_id'] ?></td>
        <td><?= htmlspecialchars($row['name']) ?></td>
        <td><?= htmlspecialchars($row['item_type']) ?></td>
        <td><?= htmlspecialchars($row['slot_type']) ?></td>
        <td><?= $row['req_level'] ?></td>
      </tr>
      <?php } ?>
    </table>
  </div>

  <footer>© 2025 ODIN Database</footer>
</body>
</html>
