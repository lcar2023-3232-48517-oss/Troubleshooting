if (isset($_GET['id'])) {
    $id = $_GET['id']; 
    // Fetch student by $id
    echo "Student ID: " . htmlspecialchars($id);
} else {
    echo "No student ID provided in URL.";
}
