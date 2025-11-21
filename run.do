vlib work
vlog -f src_files.list +cover -covercells +define+SIM
vsim -voptargs=+acc work.top -cover -classdebug -uvmcontrol=all
run 0
do wave.do
coverage save top.ucdb -onexit
run -all
coverage exclude -src SPI_slave.sv -line 38 -code s
coverage exclude -src RAM.v -line 30 -code s
coverage exclude -src RAM.v -line 30 -code b
coverage exclude -src SPI_slave.sv -line 37 -code b
coverage exclude -src SPI_slave.sv -line 80 -code b -item 2
#quit -sim
#vcover report top.ucdb -details -annotate -all -output coverage_rpt.txt