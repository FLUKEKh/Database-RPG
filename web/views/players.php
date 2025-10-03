<?php
include('../config/db.php');
$sql = "SELECT player_id, username, email FROM player";
$result = $conn->query($sql);
?>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>Players</title>
  <link rel="stylesheet" href="../style.css">
</head>
<body>
  <header>
    <h1>Players</h1>
    <p>ข้อมูลผู้เล่นทั้งหมดในระบบ</p>
  </header>

  <nav>
    <a href="../index.php">Home</a>
    <a href="characters.php">Characters</a>
    <a href="items.php">Items</a>
    <a href="skills.php">Skills</a>
    <a href="guilds.php">Guilds</a>
  </nav>

  <div class="container">
    <h2>รายชื่อผู้เล่น</h2>
    <table>
      <tr>
        <th>ID</th>
        <th>Username</th>
        <th>Email</th>
      </tr>
      <?php while($row = $result->fetch_assoc()) { ?>
      <tr>
        <td><?= $row['player_id'] ?></td>
        <td><?= htmlspecialchars($row['username']) ?></td>
        <td><?= htmlspecialchars($row['email']) ?></td>
      </tr>
      <?php } ?>
    </table>
  </div>

  <footer>© 2025 ODIN Database</footer>
</body>
</html>
