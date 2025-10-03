<?php
include('../config/db.php');
$sql = "SELECT c.char_id, p.username, cl.class_name, c.name, c.level, c.exp
        FROM characters c
        JOIN player p ON c.player_id = p.player_id
        JOIN class cl ON c.class_id = cl.class_id";
$result = $conn->query($sql);
?>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>Characters</title>
  <link rel="stylesheet" href="../style.css">
</head>
<body>
  <header>
    <h1>Characters</h1>
    <p>ข้อมูลตัวละครทั้งหมด</p>
  </header>

  <nav>
    <a href="../index.php">Home</a>
    <a href="players.php">Players</a>
    <a href="items.php">Items</a>
    <a href="skills.php">Skills</a>
    <a href="guilds.php">Guilds</a>
  </nav>

  <div class="container">
    <h2>ตัวละครทั้งหมด</h2>
    <table>
      <tr>
        <th>ID</th>
        <th>Player</th>
        <th>Class</th>
        <th>Name</th>
        <th>Level</th>
        <th>EXP</th>
      </tr>
      <?php while($row = $result->fetch_assoc()) { ?>
      <tr>
        <td><?= $row['char_id'] ?></td>
        <td><?= htmlspecialchars($row['username']) ?></td>
        <td><?= htmlspecialchars($row['class_name']) ?></td>
        <td>
  <a href="character_detail.php?id=<?= $row['char_id'] ?>" 
     style="color:#e2c675; text-decoration:none; font-weight:600;">
     <?= htmlspecialchars($row['name']) ?>
  </a>
</td>

        <td><?= $row['level'] ?></td>
        <td><?= $row['exp'] ?></td>
      </tr>
      <?php } ?>
    </table>
  </div>

  <footer>© 2025 ODIN Database</footer>
</body>
</html>
