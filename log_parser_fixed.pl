#!/usr/bin/perl
use strict;
use warnings;

# 生成随机文件名的函数
sub generate_random_filename {
    my $length = 10;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 检查命令行参数
if (@ARGV < 1) {
    print "Usage: $0 <log file path> [output file path]\n";
    print "If no output file path is specified, a randomly named .pl file will be generated\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1];

# 如果未指定输出文件，生成随机命名的文件
if (!$output_file) {
    $output_file = generate_random_filename();
    print "Generated random filename: $output_file\n";
}

# 检查日志文件是否存在
if (!-e $log_file) {
    print "Error: Log file '$log_file' does not exist\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";

# 统计错误次数
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    
    # 检查错误、警告和关键错误
    if ($line =~ /(?i)(ERROR|error|Error)/) {
        $error_count++;
        push @error_lines, $line;
    }
    
    if ($line =~ /(?i)(WARNING|warning|Warning|WARN)/) {
        $warning_count++;
    }
    
    if ($line =~ /(?i)(CRITICAL|critical|Critical|FATAL|fatal)/) {
        $critical_count++;
    }
}

close($fh);

# 输出统计结果到控制台
print "Log file: $log_file\n";
print "Total errors: $error_count\n";
print "Total warnings: $warning_count\n";
print "Total critical errors: $critical_count\n";

# 创建输出脚本
open(my $out_fh, '>', $output_file) or die "Cannot create output file '$output_file': $!";

# 写入Perl脚本内容
print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# Log parsing results\n";
print $out_fh "my \$log_file = '$log_file';\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \$warning_count = $warning_count;\n";
print $out_fh "my \$critical_count = $critical_count;\n\n";

print $out_fh "# Error line contents\n";
print $out_fh "my \@error_lines = (\n";
foreach my $error_line (@error_lines) {
    # 转义特殊字符
    $error_line =~ s/\\/\\\\/g;
    $error_line =~ s/"/\\"/g;
    print $out_fh "    \"$error_line\",\n";
}
print $out_fh ");\n\n";

print $out_fh "# Print statistics\n";
print $out_fh "print \"Log file: \$log_file\\n\";\n";
print $out_fh "print \"Total errors: \$error_count\\n\";\n";
print $out_fh "print \"Total warnings: \$warning_count\\n\";\n";
print $out_fh "print \"Total critical errors: \$critical_count\\n\";\n";
print $out_fh "print \"Number of error lines: \" . scalar(\@error_lines) . \"\\n\";\n\n";

print $out_fh "# Add more processing logic here if needed\n";

close($out_fh);

print "Results saved to: $output_file\n";
print "Script generation completed!\n";