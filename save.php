<?php
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
$db = new mysqli("localhost", "lab", "lab123", "lab_db");
$roll = (int)$_POST['roll_no'];
$name = $_POST['name']; $email = $_POST['email']; $course = $_POST['course'];
$s1 = (int)$_POST['subject1']; $s2 = (int)$_POST['subject2']; $s3 = (int)$_POST['subject3'];

// Result calculation
$total = $s1 + $s2 + $s3;
$percentage = round($total / 3, 2);
$result = ($s1 >= 35 && $s2 >= 35 && $s3 >= 35) ? "Pass" : "Fail";

$st = $db->prepare("INSERT INTO student_master VALUES (?,?,?,?)");
$st->bind_param("isss", $roll, $name, $email, $course);
$st->execute();

$st = $db->prepare("INSERT INTO student_marks (roll_no,subject1,subject2,subject3,total,percentage,result) VALUES (?,?,?,?,?,?,?)");
$st->bind_param("iiiiids", $roll, $s1, $s2, $s3, $total, $percentage, $result);
$st->execute();
?>
<!DOCTYPE html><html><body style="font-family:Arial;padding:20px">
<h3>Saved!</h3>
<p><?= htmlspecialchars($name) ?>: Total <?= $total ?>, <?= $percentage ?>%, <b><?= $result ?></b></p>
<a href="student_form.html">Add another</a> | <a href="display.php">View all</a>
</body></html>
