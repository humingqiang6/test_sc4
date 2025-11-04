#!/usr/bin/perl
use strict;
use warnings;

# Function to find email addresses using regex
sub find_emails {
    my $text = shift;
    my @emails;
    
    # Regular expression to match email addresses
    my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b/;
    
    # Find all email addresses in the text
    while ($text =~ /$email_regex/g) {
        push @emails, $&;
    }
    
    return @emails;
}

# Example usage
my $sample_text = "Contact us at info@example.com or support@company.org. You can also reach john.doe@university.edu for more information.";

my @found_emails = find_emails($sample_text);

print "Found emails:\n";
foreach my $email (@found_emails) {
    print "$email\n";
}

# If you want to read from a file instead, uncomment the following lines:
# open my $fh, '<', 'input.txt' or die "Cannot open input.txt: $!";
# my $content = do { local $/; <$fh> };
# close $fh;
# 
# my @emails = find_emails($content);
# print "Emails found in file:\n";
# print join("\n", @emails), "\n";