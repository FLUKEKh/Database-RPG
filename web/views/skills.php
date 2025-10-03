<?php
include('../config/db.php');
$sql = "SELECT s.skill_id, cl.class_name, s.skill_name, s.req_level, s.power
        FROM skill s
        JOIN class cl ON s.class_id = cl.class_id";
$result = $conn->query($sql);
?>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>Skills</title>
  <link rel="stylesheet" href="../style.css">
</head>
<body>
  <header>
    <h1>Skills</h1>
    <p>ข้อมูลสกิลของแต่ละคลาส</p>
  </header>

  <nav>
    <a href="../index.php">Home</a>
    <a href="players.php">Players</a>
    <a href="characters.php">Characters</a>
    <a href="items.php">Items</a>
    <a href="guilds.php">Guilds</a>
  </nav>

  <div class="container">
    <h2>รายการสกิล</h2>
    <table>
      <tr>
        <th>ID</th>
        <th>Class</th>
        <th>Skill Name</th>
        <th>Required Level</th>
        <th>Power</th>
      </tr>
      <?php while($row = $result->fetch_assoc()) { ?>
      <tr>
        <td><?= $row['skill_id'] ?></td>
        <td><?= htmlspecialchars($row['class_name']) ?></td>
        <td><?= htmlspecialchars($row['skill_name']) ?></td>
        <td><?= $row['req_level'] ?></td>
        <td><?= $row['power'] ?></td>
      </tr>
      <?php } ?>
    </table>
  </div>

  <footer>© 2025 ODIN Database</footer>
</body>
</html>
