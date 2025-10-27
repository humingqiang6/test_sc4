<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, and saves data
 */

// Generate a random filename for the output file
$random_filename = 'form_data_' . uniqid() . '.txt';
$output_file = __DIR__ . '/' . $random_filename;

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Initialize an array to store form data
    $form_data = array();
    
    // Process each field in the form
    foreach ($_POST as $key => $value) {
        // Sanitize input data
        $clean_key = filter_var($key, FILTER_SANITIZE_STRING);
        $clean_value = filter_var($value, FILTER_SANITIZE_STRING);
        
        // Add to form data array
        $form_data[$clean_key] = $clean_value;
    }
    
    // Convert form data to string for saving
    $data_to_save = "Form Submission Data:\n";
    $data_to_save .= "Submitted at: " . date('Y-m-d H:i:s') . "\n";
    $data_to_save .= "------------------------\n";
    
    foreach ($form_data as $field => $value) {
        $data_to_save .= "$field: $value\n";
    }
    
    $data_to_save .= "\n";
    
    // Save the form data to the randomly named file
    if (file_put_contents($output_file, $data_to_save, FILE_APPEND | LOCK_EX)) {
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Data saved to file: <strong>$random_filename</strong></p>";
        echo "<p>File contents:</p><pre>$data_to_save</pre>";
    } else {
        echo "<h2>Error saving form data!</h2>";
        echo "<p>Could not write to file: $random_filename</p>";
    }
} else {
    // Display a sample form for testing
    echo '<h2>Sample Form for Testing</h2>';
    echo '<form method="post" action="">';
    echo '<label for="name">Name:</label><br>';
    echo '<input type="text" id="name" name="name" required><br><br>';
    
    echo '<label for="email">Email:</label><br>';
    echo '<input type="email" id="email" name="email" required><br><br>';
    
    echo '<label for="message">Message:</label><br>';
    echo '<textarea id="message" name="message" rows="4" cols="50"></textarea><br><br>';
    
    echo '<input type="submit" value="Submit Form">';
    echo '</form>';
}
?>