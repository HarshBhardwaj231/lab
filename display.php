<?php
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
$db = new mysqli("localhost", "lab", "lab123", "lab_db");
?>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>Students</title>
<style>
body{font-family:Arial;padding:20px}
table{border-collapse:collapse;margin-bottom:30px}
th,td{border:1px solid #444;padding:8px 12px}
th{background:#eee}
</style></head><body>
<h2>Student Master Details</h2>
<table><tr><th>Roll No</th><th>Name</th><th>Email</th><th>Course</th></tr>
<?php foreach ($db->query("SELECT * FROM student_master ORDER BY roll_no") as $r): ?>
<tr><td><?= $r['roll_no'] ?></td><td><?= htmlspecialchars($r['name']) ?></td>
<td><?= htmlspecialchars($r['email']) ?></td><td><?= htmlspecialchars($r['course']) ?></td></tr>
<?php endforeach; ?>
</table>
<h2>Academic Details</h2>
<table><tr><th>Roll No</th><th>Sub 1</th><th>Sub 2</th><th>Sub 3</th><th>Total</th><th>%</th><th>Result</th></tr>
<?php foreach ($db->query("SELECT * FROM student_marks ORDER BY roll_no") as $r): ?>
<tr><td><?= $r['roll_no'] ?></td><td><?= $r['subject1'] ?></td><td><?= $r['subject2'] ?></td>
<td><?= $r['subject3'] ?></td><td><?= $r['total'] ?></td><td><?= $r['percentage'] ?></td><td><?= $r['result'] ?></td></tr>
<?php endforeach; ?>
</table>
<a href="student_form.html">Add student</a>
</body></html>
