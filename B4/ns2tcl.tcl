set ns [new Simulator]

set tr [open ess.tr w]
$ns trace-all $tr

$ns use-newtrace

$ns node-config -addressType hierarchical

AddrParams set domain_num_ 3
AddrParams set cluster_num_ {1 1 1}
AddrParams set nodes_num_ {1 2 2}

set topo [new Topography]
$topo load_flatgrid 500 500

create-god 4

set router [$ns node 0.0.0]

$ns node-config -adhocRouting DSDV -llType LL \
    -macType Mac/802_11 -ifqType Queue/DropTail/PriQueue \
    -ifqLen 50 -antType Antenna/OmniAntenna \
    -propType Propagation/TwoRayGround \
    -phyType Phy/WirelessPhy -topoInstance $topo \
    -agentTrace ON -routerTrace ON -macTrace OFF \
    -movementTrace OFF -wiredRouting ON \
    -channel [new Channel/WirelessChannel]

set ap0 [$ns node 1.0.0]

$ns node-config -channel [new Channel/WirelessChannel]

set ap1 [$ns node 2.0.0]

$ns duplex-link $router $ap0 5Mb 2ms DropTail
$ns duplex-link $router $ap1 5Mb 2ms DropTail

$ns node-config -wiredRouting OFF \
    -channel [$ap0 set channel_(0)]

set m0 [$ns node 1.0.1]

$ns node-config -channel [$ap1 set channel_(0)]

set m1 [$ns node 2.0.1]

$m0 base-station [AddrParams addr2id [$ap0 node-addr]]
$m1 base-station [AddrParams addr2id [$ap1 node-addr]]

foreach {node x} [list $ap0 50 $m0 60 $ap1 350 $m1 360] {
    $node set X_ $x
    $node set Y_ 50
    $node set Z_ 0
    $node random-motion 0
}

set u [new Agent/UDP]
set z [new Agent/Null]

$ns attach-agent $m0 $u
$ns attach-agent $m1 $z

$ns connect $u $z

set c [new Application/Traffic/CBR]

$c set packetSize_ 512
$c set interval_ 0.1

$c attach-agent $u

$ns at 5.0 "$c start"
$ns at 15.0 "$c stop"

$ns at 16.0 "$ns flush-trace; close $tr; exit 0"

$ns run
