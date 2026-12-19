#!/usr/bin/perl
# PreToolUse hook (Bash): asks the user before a command that takes their
# screen, opens or quits their apps, or touches their Keychain. The decision is
# "ask", not "deny": the user sees the command with the reason and says yes or
# no, in auto mode too.
#
# Asks for:
#   osascript that types, clicks, or activates or quits an app
#   screencapture
#   killall and pkill aimed at an app
#   security subcommands that read or change Keychain items
#   open -a / -b, and open of a .app
# Passes: open -a "Google Chrome" <page>, open <url or file>, code, kill <pid>,
# killall and pkill of things that aren't apps (a dev server, say), security
# find-identity and find-certificate (they list certificates, never secrets),
# and anything the parser can't follow.
#
# Reads the PreToolUse hook JSON on stdin. Tests: ../tests/test-hooks.sh
use strict;
use warnings;
use FindBin;
use lib $FindBin::Bin;
use ShellCommands;

my ($cmd, $cwd) = ShellCommands::hook_input(qr/\b(?:osascript|screencapture|killall|pkill|security|open)\b/) or exit 0;

my %CHECK = (
    osascript     => \&check_osascript,
    screencapture => sub { 'takes a picture of your screen (`screencapture`)' },
    killall       => \&check_kill,
    pkill         => \&check_kill,
    security      => \&check_security,
    open          => \&check_open,
);

my $reason;
ShellCommands::walk($cmd, $cwd, sub {
    my ($w, $ctx) = @_;
    return if $reason;
    (my $name = $w->[0]{t}) =~ s{.*/}{}s;
    my $check = $CHECK{$name} or return;
    $reason = $check->($name, $ctx, @$w[1 .. $#$w]);
});

ShellCommands::decide('ask', "This command $reason. Allow it?") if $reason;
exit 0;

sub check_osascript {
    my ($name, $ctx, @a) = @_;
    my ($script, $inline, $file) = ('', 0);
    while (@a) {
        my $t = shift(@a)->{t};
        if ($t eq '-e') { $script .= shift(@a)->{t} . "\n" if @a; $inline = 1 }
        elsif ($t =~ /^-[ls]$/) { shift @a }
        elsif ($t =~ /^-./) { }
        else { $file = $t; last }
    }
    if (!$inline) {
        if (defined $file && $file ne '-') {
            $file = "$ctx->{cwd}/$file" if $file !~ m{^/} && defined $ctx->{cwd};
            if (-f $file && open my $f, '<', $file) { local $/; $script = <$f> }
        }
        else { $script = $ctx->{stdin} }
    }
    return 'types or clicks on your screen (`osascript`)'
        if $script =~ /\b(?:keystroke|key\s+(?:code|down|up)|keyCode|click|AXPress)\b|\bperform\s+action\b/i;
    return 'quits an app (`osascript`)' if $script =~ /\bquit\b/i;
    return 'brings an app to the front (`osascript`)'
        if $script =~ /\bactivate\b|\bset\s+(?:the\s+)?frontmost\b.*\bto\s+true\b|\bfrontmost\s*=\s*true\b/i;
    return;
}

sub check_kill {
    my ($name, $ctx, @a) = @_;
    my @targets;
    while (@a) {
        my $t = shift(@a)->{t};
        return if $t =~ /^-(?:0|s|l)$/ && $name eq 'killall' || $t eq '-0';    # lists or tests, kills nothing
        if ($t =~ /^-(?:signal|c|u|t|d|z|[FGPUgt])$/) {
            my $v = shift @a;
            push @targets, $v->{t} if $v && $name eq 'killall' && $t eq '-c';
        }
        elsif ($t !~ /^-./) { push @targets, $t }
    }
    for (@targets) { return "quits an app (`$name $_`)" if is_app($_) }
    return;
}

# An app: a path into a .app, a name that starts with a capital, or the name
# of an installed app in any case. Dev servers and tools are lower case.
sub is_app {
    my ($target) = @_;
    return 1 if $target =~ m{\.app\b|/MacOS/};
    return 0 if $target =~ /^\$/;    # only known when it runs
    (my $plain = $target) =~ s/[\^\$\\\[\](){}|*+?]//g;
    (my $first = (split ' ', $plain)[0] // '') =~ s{.*/}{};
    return 1 if $first =~ /^[A-Z]/;
    return 0 if $first eq '';
    for my $dir ('/Applications', '/System/Applications', '/System/Library/CoreServices', "$ENV{HOME}/Applications") {
        opendir my $d, $dir or next;
        for (readdir $d) { return 1 if /^(.*)\.app$/ && (lc $1 eq lc $plain || lc $1 eq lc $first) }
    }
    return 0;
}

sub check_security {
    my ($name, $ctx, @a) = @_;
    while (@a && $a[0]{t} =~ /^-/) {
        my $o = shift(@a)->{t};
        return 'opens your Keychain (`security -i`)' if $o =~ /^-[a-z]*i/;
        shift @a if $o eq '-p';
    }
    return if !@a;
    my $sub = $a[0]{t};
    return "reads or changes your Keychain (`security $sub`)" if $sub =~ /^(?:
          find-(?:generic-password|internet-password|key)
        | add-(?:generic-password|internet-password|certificates|trusted-cert)
        | delete-(?:generic-password|internet-password|certificate|identity|keychain)
        | set-(?:generic-password|internet-password|key)-partition-list
        | set-(?:keychain-(?:password|settings)|identity-preference)
        | remove-trusted-cert | create-keypair | create-keychain | dump-keychain
        | lock-keychain | unlock-keychain | export | import )$/x;
    return;
}

sub check_open {
    my ($name, $ctx, @a) = @_;
    my ($app, @what, $args);
    while (@a) {
        my $t = shift(@a)->{t};
        if ($t eq '--args') { $args = 1; last }
        if ($t =~ /^-[a-zA-Z]*([ab])$/) { $app = shift(@a)->{t} if @a }
        elsif ($t =~ /^-[a-zA-Z]*[sio]$/ || $t =~ /^--(?:stdin|stdout|stderr|env|arch)$/) { shift @a }
        elsif ($t !~ /^-./) { push @what, $t }
    }
    if (defined $app) {
        return if $app =~ m{^(?:.*/)?Google Chrome(?:\.app/?)?$|^com\.google\.chrome$}i && (@what || $args);
        return "opens an app on your screen (`open -a $app`)";
    }
    for (@what) { return "opens an app on your screen (`open $_`)" if m{\.app/?$} }
    return;
}
