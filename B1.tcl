set ns [new Simulator]

set tr [open out.tr w]
$ns trace-all $tr

proc finish {} {
    global ns tr
    $ns flush-trace
    close $tr
    exit 0
}

set n0 [$ns node]
set n1 [$ns node]
set n2 [$ns node]

$ns duplex-link $n0 $n1 2Mb 10ms DropTail
$ns duplex-link $n1 $n2 0.5Mb 10ms DropTail

$ns queue-limit $n1 $n2 5

set u [new Agent/UDP]
set sink [new Agent/Null]

$ns attach-agent $n0 $u
$ns attach-agent $n2 $sink

$ns connect $u $sink

set c [new Application/Traffic/CBR]

$c set packetSize_ 1000
$c set interval_ 0.002
$c attach-agent $u

$ns at 0.1 "$c start"
$ns at 4.0 "$c stop"
$ns at 5.0 "finish"

$ns run
