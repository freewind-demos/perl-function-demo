#!/usr/bin/perl
# Perl 函数定义演示

use strict;
use warnings;

# 简单函数
sub greet {
    my ($name) = @_;
    return "Hello, $name!";
}

print greet("Perl"), "\n";

# 多参数函数
sub add {
    my ($a, $b) = @_;
    return $a + $b;
}

print "5 + 3 = ", add(5, 3), "\n";

# 可变参数
sub sum {
    my @numbers = @_;
    my $total = 0;
    $total += $_ for @numbers;
    return $total;
}

print "Sum: ", sum(1, 2, 3, 4, 5), "\n";

# 默认参数
sub greet_default {
    my ($name, $greeting) = @_;
    $greeting //= "Hello";
    return "$greeting, $name!";
}

print greet_default("World"), "\n";
print greet_default("Perl", "Welcome"), "\n";

# 引用传递
sub double {
    my ($num) = @_;
    return $num * 2;
}

my $value = 10;
my $result = double($value);
print "Original: $value, Doubled: $result\n";

# 列表返回
sub min_max {
    my @nums = @_;
    my ($min, $max) = (sort { $a <=> $b } @nums)[0, -1];
    return ($min, $max);
}

my ($min, $max) = min_max(5, 2, 8, 1, 9);
print "Min: $min, Max: $max\n";

# 匿名函数
my $triple = sub {
    my ($n) = @_;
    return $n * 3;
};

print "Triple of 7: ", $triple->(7), "\n";

# 闭包
sub counter {
    my $count = 0;
    return sub {
        $count++;
        return $count;
    };
}

my $c1 = counter();
my $c2 = counter();
print "c1: ", $c1->(), "\n";  # 1
print "c1: ", $c1->(), "\n";  # 2
print "c2: ", $c2->(), "\n";  # 1
