transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {/home/muhammad-ahmad/TrafficLightController_FPGA/src/sevenSeg.vhd}
vcom -93 -work work {/home/muhammad-ahmad/TrafficLightController_FPGA/src/SRAM.vhd}
vcom -93 -work work {/home/muhammad-ahmad/TrafficLightController_FPGA/src/TrafficController.vhd}
vcom -93 -work work {/home/muhammad-ahmad/TrafficLightController_FPGA/src/myTrafficCompo.vhd}
vcom -93 -work work {/home/muhammad-ahmad/TrafficLightController_FPGA/src/top_level.vhd}

