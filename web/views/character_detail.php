<?php
include('../config/db.php');

if (!isset($_GET['id'])) {
  die("ไม่พบข้อมูลตัวละครที่เลือก");
}

$char_id = intval($_GET['id']);

// ดึงข้อมูลตัวละคร
$sql = "SELECT c.char_id, c.name, c.level, c.exp, 
               p.username AS player_name, 
               cl.class_name
        FROM characters c
        JOIN player p ON c.player_id = p.player_id
        JOIN class cl ON c.class_id = cl.class_id
        WHERE c.char_id = $char_id";
$char = $conn->query($sql)->fetch_assoc();

// ดึงอุปกรณ์
$sql_items = "SELECT st.slot_name, i.name AS item_name, i.item_type, i.req_level
              FROM characterequip ce
              JOIN item i ON ce.item_id = i.item_id
              JOIN slottype st ON ce.slot_type_id = st.slot_type_id
              WHERE ce.char_id = $char_id";
$items = $conn->query($sql_items);
?>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>Character Detail</title>
  <link rel="stylesheet" href="../style.css">
</head>
<body>
  <header>
    <h1><?= htmlspecialchars($char['name']) ?></h1>
    <p>รายละเอียดตัวละคร</p>
  </header>

  <nav>
    <a href="../index.php">Home</a>
    <a href="characters.php">Characters</a>
    <a href="players.php">Players</a>
    <a href="items.php">Items</a>
    <a href="skills.php">Skills</a>
  </nav>

  <div class="container">
    <h2>ข้อมูลตัวละคร</h2>
    <table>
      <tr><th>ชื่อ</th><td><?= htmlspecialchars($char['name']) ?></td></tr>
      <tr><th>ผู้เล่น</th><td><?= htmlspecialchars($char['player_name']) ?></td></tr>
      <tr><th>คลาส</th><td><?= htmlspecialchars($char['class_name']) ?></td></tr>
      <tr><th>เลเวล</th><td><?= $char['level'] ?></td></tr>
      <tr><th>ค่าประสบการณ์ (EXP)</th><td><?= $char['exp'] ?></td></tr>
    </table>

    <h2 style="margin-top:40px;">อุปกรณ์ที่สวมใส่</h2>
    <table>
      <tr>
        <th>ช่องสวมใส่</th>
        <th>ชื่อไอเท็ม</th>
        <th>ประเภท</th>
        <th>เลเวลที่ต้องการ</th>
      </tr>
      <?php while($row = $items->fetch_assoc()) { ?>
      <tr>
        <td><?= htmlspecialchars($row['slot_name']) ?></td>
        <td><?= htmlspecialchars($row['item_name']) ?></td>
        <td><?= htmlspecialchars($row['item_type']) ?></td>
        <td><?= $row['req_level'] ?></td>
      </tr>
      <?php } ?>
    </table>

    <a href="characters.php" class="btn">← กลับหน้ารายชื่อตัวละคร</a>
  </div>

  <footer>© 2025 ODIN Database</footer>
</body>
</html>
