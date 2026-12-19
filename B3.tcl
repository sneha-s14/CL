set ns [new Simulator]

set tr [open lan.tr w]
$ns trace-all $tr

set w [open cwnd.dat w]

set nodes {}
set n 4

for {set i 0} {$i<$n} {incr i} {
    set a($i) [$ns node]
    lappend nodes $a($i)
}

$ns make-lan $nodes 1Mb 10ms LL Queue/DropTail Mac/802_3

for {set i 0} {$i<2} {incr i} {
    set j [expr {$i+2}]

    set tcp($i) [new Agent/TCP]
    set sink($i) [new Agent/TCPSink]

    $ns attach-agent $a($i) $tcp($i)
    $ns attach-agent $a($j) $sink($i)

    $ns connect $tcp($i) $sink($i)

    set ftp($i) [new Application/FTP]
    $ftp($i) attach-agent $tcp($i)

    $ns at 0.2 "$ftp($i) start"
    $ns at 4.5 "$ftp($i) stop"
}

proc sample {} {
    global ns tcp w

    puts $w "[$ns now] [$tcp(0) set cwnd_] [$tcp(1) set cwnd_]"

    $ns at [expr {[$ns now]+0.1}] "sample"
}

proc finish {} {
    global ns tr w

    $ns flush-trace
    close $tr
    close $w
    exit 0
}

$ns at 0.1 "sample"
$ns at 5.0 "finish"

$ns run
