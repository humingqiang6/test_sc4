#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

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
    print "用法: $0 <日志文件路径> [输出文件路径]\n";
    print "如果未指定输出文件路径，则生成随机命名的.pl文件\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1];

# 如果未指定输出文件，生成随机命名的文件
if (!$output_file) {
    $output_file = generate_random_filename();
    print "生成随机文件名: $output_file\n";
}

# 检查日志文件是否存在
if (!-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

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
print "日志文件: $log_file\n";
print "错误总数: $error_count\n";
print "警告总数: $warning_count\n";
print "关键错误总数: $critical_count\n";

# 创建输出脚本
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

# 写入Perl脚本内容
print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# 日志解析结果\n";
print $out_fh "my \$log_file = '$log_file';\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \$warning_count = $warning_count;\n";
print $out_fh "my \$critical_count = $critical_count;\n\n";

print $out_fh "# 错误行内容\n";
print $out_fh "my \@error_lines = (\n";
foreach my $error_line (@error_lines) {
    # 转义特殊字符
    $error_line =~ s/\\/\\\\/g;
    $error_line =~ s/"/\\"/g;
    print $out_fh "    \"$error_line\",\n";
}
print $out_fh ");\n\n";

print $out_fh "# 打印统计结果\n";
print $out_fh "print \"日志文件: \$log_file\\n\";\n";
print $out_fh "print \"错误总数: \$error_count\\n\";\n";
print $out_fh "print \"警告总数: \$warning_count\\n\";\n";
print $out_fh "print \"关键错误总数: \$critical_count\\n\";\n";
print $out_fh "print \"包含错误的行数: \" . scalar(@error_lines) . \"\\n\";\n\n";

print $out_fh "# 如果需要，可以在这里添加更多处理逻辑\n";

close($out_fh);

print "结果已保存到: $output_file\n";
print "脚本生成完成！\n";