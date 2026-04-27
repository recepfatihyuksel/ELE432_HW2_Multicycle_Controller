transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -sv -work work +incdir+C:/FPGA_Works/Homework\ 2 {C:/FPGA_Works/Homework 2/controller.sv}
vlog -sv -work work +incdir+C:/FPGA_Works/Homework\ 2 {C:/FPGA_Works/Homework 2/maindec.sv}
vlog -sv -work work +incdir+C:/FPGA_Works/Homework\ 2 {C:/FPGA_Works/Homework 2/aludec.sv}
vlog -sv -work work +incdir+C:/FPGA_Works/Homework\ 2 {C:/FPGA_Works/Homework 2/instrdec.sv}

vlog -sv -work work +incdir+C:/FPGA_Works/Homework\ 2 {C:/FPGA_Works/Homework 2/controller_testbench.sv}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cyclonev_ver -L cyclonev_hssi_ver -L cyclonev_pcie_hip_ver -L rtl_work -L work -voptargs="+acc"  controller_testbench

add wave *
view structure
view signals
run -all
