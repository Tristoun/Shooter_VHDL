transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {/home/tristan/Documents/ECE/VHDL/Lab/Compteur/top.vhd}

vcom -93 -work work {/home/tristan/Documents/ECE/VHDL/Lab/Compteur/testBench.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L fiftyfivenm -L rtl_work -L work -voptargs="+acc"  testBench

add wave *
view structure
view signals
run -all
