<?php
include('../config/db.php');
$sql = "SELECT g.guild_id, g.guild_name, p.username AS leader
        FROM guild g
        JOIN player p ON g.leader_id = p.player_id";
$result = $conn->query($sql);
?>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>Guilds</title>
  <link rel="stylesheet" href="../style.css">
</head>
<body>
  <header>
    <h1>Guilds</h1>
    <p>ข้อมูลกิลด์และหัวหน้ากิลด์</p>
  </header>

  <nav>
    <a href="../index.php">Home</a>
    <a href="players.php">Players</a>
    <a href="characters.php">Characters</a>
    <a href="items.php">Items</a>
    <a href="skills.php">Skills</a>
  </nav>

  <div class="container">
    <h2>รายชื่อกิลด์</h2>
    <table>
      <tr>
        <th>ID</th>
        <th>ชื่อกิลด์</th>
        <th>หัวหน้ากิลด์</th>
      </tr>
      <?php while($row = $result->fetch_assoc()) { ?>
      <tr>
        <td><?= $row['guild_id'] ?></td>
        <td><?= htmlspecialchars($row['guild_name']) ?></td>
        <td><?= htmlspecialchars($row['leader']) ?></td>
      </tr>
      <?php } ?>
    </table>
  </div>

  <footer>© 2025 ODIN Database</footer>
</body>
</html>
