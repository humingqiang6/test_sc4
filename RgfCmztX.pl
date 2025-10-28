#!/usr/bin/perl
use strict;
use warnings;

# Generated script containing error statistics from log file: /workspace/sample.log
my $log_file = '/workspace/sample.log';
my $total_errors = 5;
my @error_messages = (
    "2023-10-01 10:05:22 ERROR Database connection failed",
    "2023-10-01 10:06:30 WARNING Low disk space",
    "2023-10-01 10:08:12 ERROR Failed to process request",
    "2023-10-01 10:10:30 CRITICAL Server memory exhausted",
    "2023-10-01 10:11:22 ERROR Connection timeout",
);

# Print the statistics
print "Log file: $log_file\n";
print "Total errors found: $total_errors\n";
print "\nError messages:\n";
foreach my $msg (@error_messages) {
    print "  $msg\n";
}
