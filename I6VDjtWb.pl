#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/error.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if the log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open the log file for reading
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

my $error_count = 0;
my $warning_count = 0;
my $info_count = 0;
my @error_lines = ();

# Process each line in the log file
while (my $line = <$fh>) {
    chomp $line;
    
    # Count different types of log entries
    if ($line =~ /error|ERROR|Error/i) {
        $error_count++;
        push @error_lines, $line;
    } elsif ($line =~ /warning|WARNING|Warning/i) {
        $warning_count++;
    } elsif ($line =~ /info|INFO|Info/i) {
        $info_count++;
    }
}

close($fh);

# Print the results
print "Log file: $log_file\n";
print "Total Errors: $error_count\n";
print "Total Warnings: $warning_count\n";
print "Total Info entries: $info_count\n";
print "\nFirst 10 error lines:\n";
my $display_count = @error_lines > 10 ? 10 : @error_lines;
for my $i (0..$display_count-1) {
    print "  $error_lines[$i]\n";
}

# Generate a random filename for the output script
my $random_filename = generate_random_filename();
print "\nSaving this script to random filename: $random_filename\n";

# Read the current script content
open(my $current_fh, '<', __FILE__) or die "Could not read current script: $!";
my @script_lines = <$current_fh>;
close($current_fh);

# Write the script to the random filename
open(my $output_fh, '>', $random_filename) or die "Could not create file '$random_filename': $!";
print $output_fh @script_lines;
close($output_fh);

print "Script saved successfully as $random_filename\n";