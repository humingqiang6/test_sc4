#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Sample text to count words from
my $text = "Perl is a powerful scripting language. Perl is widely used for text processing and system administration. Many developers love Perl for its flexibility and expressiveness.";

# Create a hash to store word counts
my %word_count;

# Split the text into words and count them
foreach my $word (split /\s+/, $text) {
    # Remove punctuation and convert to lowercase for consistent counting
    $word =~ s/[^\w]//g;
    $word = lc($word);
    
    # Skip empty strings
    next if $word eq '';
    
    # Increment the count for this word
    $word_count{$word}++;
}

# Create a temporary file with a random name
my ($fh, $filename) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);

# Write the word counts to the file
print $fh "Word Count Results:\n";
print $fh "==================\n";
foreach my $word (sort keys %word_count) {
    print $fh "$word: $word_count{$word}\n";
}

# Close the file handle
close $fh;

print "Word counts saved to: $filename\n";