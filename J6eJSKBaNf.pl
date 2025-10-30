#!/usr/bin/perl
use strict;
use warnings;

# Check if filename is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

# Open and read the file
open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";

my %word_count;

while (my $line = <$fh>) {
    chomp $line;
    # Convert to lowercase and split into words (removing punctuation)
    $line = lc($line);
    my @words = $line =~ /\b\w+\b/g;
    
    foreach my $word (@words) {
        $word_count{$word}++;
    }
}

close($fh);

# Print word frequencies in descending order
print "Word frequencies in '$filename':\n";
print "-----------------------------\n";

# Sort by frequency (descending) and then alphabetically for ties
foreach my $word (sort { $word_count{$b} <=> $word_count{$a} || $a cmp $b } keys %word_count) {
    print "$word: $word_count{$word}\n";
}