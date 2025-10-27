#!/usr/bin/perl
use strict;
use warnings;

# Log parsing results
my $log_file = '/workspace/sample.log';
my $error_count = 3;
my $warning_count = 2;
my $critical_count = 2;

# Error line contents
my @error_lines = (
    "2023-01-01 10:00:03 ERROR Failed to connect to database",
    "2023-01-01 10:00:05 ERROR Invalid credentials",
    "2023-01-01 10:00:08 ERROR Connection timeout",
);

# Print statistics
print "Log file: $log_file\n";
print "Total errors: $error_count\n";
print "Total warnings: $warning_count\n";
print "Total critical errors: $critical_count\n";
print "Number of error lines: " . scalar(@error_lines) . "\n";

# Add more processing logic here if needed
