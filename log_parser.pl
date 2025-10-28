#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Check if log file is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <log_file>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Cannot open '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

# Process each line in the log file
while (my $line = <$fh>) {
    chomp $line;
    # Look for common error patterns (case insensitive)
    if ($line =~ /error|exception|critical|fatal|warning/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# Generate a random filename for the output
my $output_file = generate_random_filename();

# Create the output script that contains the error statistics
open(my $out_fh, '>', $output_file) or die "Cannot create '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# Generated script containing error statistics from log file: $log_file\n";
print $out_fh "my \$log_file = '$log_file';\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "my \@error_messages = (\n";

foreach my $error_line (@error_lines) {
    # Escape special characters for Perl string
    $error_line =~ s/\\/\\\\/g;
    $error_line =~ s/"/\\"/g;
    print $out_fh "    \"$error_line\",\n";
}

print $out_fh ");\n\n";
print $out_fh "# Print the statistics\n";
print $out_fh "print \"Log file: \$log_file\\n\";\n";
print $out_fh "print \"Total errors found: \$total_errors\\n\";\n";
print $out_fh "print \"\\nError messages:\\n\";\n";
print $out_fh "foreach my \$msg (\@error_messages) {\n";
print $out_fh "    print \"  \$msg\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "Log parsing completed.\n";
print "Found $error_count errors in '$log_file'.\n";
print "Results saved to '$output_file'.\n";
print "The generated script can be run with: perl $output_file\n";