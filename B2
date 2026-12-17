set ns [new Simulator]

set tr [open out.tr w]
$ns trace-all $tr

proc finish {} {
    global ns tr
    $ns flush-trace
    close $tr
    exit 0
}

for {set i 0} {$i<6} {incr i} {
    set n($i) [$ns node]
}

for {set i 0} {$i<5} {incr i} {
    set j [expr {$i+1}]
    $ns duplex-link $n($i) $n($j) 1Mb 10ms DropTail
}

$ns queue-limit $n(2) $n(3) 3

Agent/Ping instproc recv {from rtt} {
    puts "Reply from $from RTT $rtt ms"
}

set p [new Agent/Ping]
set r [new Agent/Ping]

$ns attach-agent $n(0) $p
$ns attach-agent $n(5) $r

$ns connect $p $r

set u [new Agent/UDP]
set z [new Agent/Null]

$ns attach-agent $n(0) $u
$ns attach-agent $n(5) $z

$ns connect $u $z

set c [new Application/Traffic/CBR]

$c set packetSize_ 1000
$c set interval_ 0.002
$c attach-agent $u

$ns at 0.1 "$p send"
$ns at 0.5 "$c start"

for {set t 1} {$t<4} {incr t} {
    $ns at $t "$p send"
}

$ns at 4.0 "$c stop"
$ns at 4.5 "$p send"
$ns at 6.0 "finish"

$ns run
