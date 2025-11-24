-- Copyright (C) 2025  Altera Corporation. All rights reserved.
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, the Altera Quartus Prime License Agreement,
-- the Altera IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Altera and sold by Altera or its authorized distributors.  Please
-- refer to the Altera Software License Subscription Agreements 
-- on the Quartus Prime software download page.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 24.1std.0 Build 1077 03/04/2025 SC Lite Edition"

-- DATE "11/24/2025 01:24:13"

-- 
-- Device: Altera 10M50DAF484C7G Package FBGA484
-- 

-- 
-- This VHDL file should be used for Questa Intel FPGA (VHDL) only
-- 

LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	hard_block IS
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic
	);
END hard_block;

-- Design Ports Information
-- ~ALTERA_TMS~	=>  Location: PIN_H2,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TCK~	=>  Location: PIN_G2,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TDI~	=>  Location: PIN_L4,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TDO~	=>  Location: PIN_M5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_CONFIG_SEL~	=>  Location: PIN_H10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_nCONFIG~	=>  Location: PIN_H9,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_nSTATUS~	=>  Location: PIN_G9,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_CONF_DONE~	=>  Location: PIN_F8,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default


ARCHITECTURE structure OF hard_block IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL \~ALTERA_TMS~~padout\ : std_logic;
SIGNAL \~ALTERA_TCK~~padout\ : std_logic;
SIGNAL \~ALTERA_TDI~~padout\ : std_logic;
SIGNAL \~ALTERA_CONFIG_SEL~~padout\ : std_logic;
SIGNAL \~ALTERA_nCONFIG~~padout\ : std_logic;
SIGNAL \~ALTERA_nSTATUS~~padout\ : std_logic;
SIGNAL \~ALTERA_CONF_DONE~~padout\ : std_logic;
SIGNAL \~ALTERA_TMS~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_TCK~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_TDI~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_CONFIG_SEL~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_nCONFIG~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_nSTATUS~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_CONF_DONE~~ibuf_o\ : std_logic;

BEGIN

ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
END structure;


LIBRARY ALTERA;
LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	top IS
    PORT (
	reset : IN std_logic;
	clk50 : IN std_logic;
	hsync : OUT std_logic;
	vsync : OUT std_logic;
	red : OUT std_logic_vector(3 DOWNTO 0);
	green : OUT std_logic_vector(3 DOWNTO 0);
	blue : OUT std_logic_vector(3 DOWNTO 0);
	SPI_DI : IN std_logic;
	SPI_DO : OUT std_logic;
	SPI_CS : OUT std_logic;
	SPI_CK : OUT std_logic;
	swiX : IN std_logic;
	swiY : IN std_logic;
	swiZ : IN std_logic;
	hex0top : OUT std_logic_vector(7 DOWNTO 0);
	hex1top : OUT std_logic_vector(7 DOWNTO 0);
	hex2top : OUT std_logic_vector(7 DOWNTO 0);
	hex3top : OUT std_logic_vector(7 DOWNTO 0);
	hex4top : OUT std_logic_vector(7 DOWNTO 0);
	hex5top : OUT std_logic_vector(7 DOWNTO 0);
	shoot : IN std_logic
	);
END top;

-- Design Ports Information
-- hsync	=>  Location: PIN_N3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vsync	=>  Location: PIN_N1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- red[0]	=>  Location: PIN_AA1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- red[1]	=>  Location: PIN_V1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- red[2]	=>  Location: PIN_Y2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- red[3]	=>  Location: PIN_Y1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- green[0]	=>  Location: PIN_W1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- green[1]	=>  Location: PIN_T2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- green[2]	=>  Location: PIN_R2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- green[3]	=>  Location: PIN_R1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- blue[0]	=>  Location: PIN_P1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- blue[1]	=>  Location: PIN_T1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- blue[2]	=>  Location: PIN_P4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- blue[3]	=>  Location: PIN_N2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SPI_DO	=>  Location: PIN_V11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SPI_CS	=>  Location: PIN_AB16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SPI_CK	=>  Location: PIN_AB15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- swiX	=>  Location: PIN_C11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- swiY	=>  Location: PIN_D12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- swiZ	=>  Location: PIN_C12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex0top[0]	=>  Location: PIN_C14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex0top[1]	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex0top[2]	=>  Location: PIN_C15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex0top[3]	=>  Location: PIN_C16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex0top[4]	=>  Location: PIN_E16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex0top[5]	=>  Location: PIN_D17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex0top[6]	=>  Location: PIN_C17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex0top[7]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex1top[0]	=>  Location: PIN_C18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex1top[1]	=>  Location: PIN_D18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex1top[2]	=>  Location: PIN_E18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex1top[3]	=>  Location: PIN_B16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex1top[4]	=>  Location: PIN_A17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex1top[5]	=>  Location: PIN_A18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex1top[6]	=>  Location: PIN_B17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex1top[7]	=>  Location: PIN_A16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex2top[0]	=>  Location: PIN_B20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex2top[1]	=>  Location: PIN_A20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex2top[2]	=>  Location: PIN_B19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex2top[3]	=>  Location: PIN_A21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex2top[4]	=>  Location: PIN_B21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex2top[5]	=>  Location: PIN_C22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex2top[6]	=>  Location: PIN_B22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex2top[7]	=>  Location: PIN_A19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex3top[0]	=>  Location: PIN_F21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex3top[1]	=>  Location: PIN_E22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex3top[2]	=>  Location: PIN_E21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex3top[3]	=>  Location: PIN_C19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex3top[4]	=>  Location: PIN_C20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex3top[5]	=>  Location: PIN_D19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex3top[6]	=>  Location: PIN_E17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex3top[7]	=>  Location: PIN_D22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex4top[0]	=>  Location: PIN_F18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex4top[1]	=>  Location: PIN_E20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex4top[2]	=>  Location: PIN_E19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex4top[3]	=>  Location: PIN_J18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex4top[4]	=>  Location: PIN_H19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex4top[5]	=>  Location: PIN_F19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex4top[6]	=>  Location: PIN_F20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex4top[7]	=>  Location: PIN_F17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex5top[0]	=>  Location: PIN_J20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex5top[1]	=>  Location: PIN_K20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex5top[2]	=>  Location: PIN_L18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex5top[3]	=>  Location: PIN_N18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex5top[4]	=>  Location: PIN_M20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex5top[5]	=>  Location: PIN_N19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex5top[6]	=>  Location: PIN_N20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex5top[7]	=>  Location: PIN_L19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- shoot	=>  Location: PIN_A7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk50	=>  Location: PIN_P11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_C10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SPI_DI	=>  Location: PIN_V12,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF top IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_reset : std_logic;
SIGNAL ww_clk50 : std_logic;
SIGNAL ww_hsync : std_logic;
SIGNAL ww_vsync : std_logic;
SIGNAL ww_red : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_green : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_blue : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_SPI_DI : std_logic;
SIGNAL ww_SPI_DO : std_logic;
SIGNAL ww_SPI_CS : std_logic;
SIGNAL ww_SPI_CK : std_logic;
SIGNAL ww_swiX : std_logic;
SIGNAL ww_swiY : std_logic;
SIGNAL ww_swiZ : std_logic;
SIGNAL ww_hex0top : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_hex1top : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_hex2top : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_hex3top : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_hex4top : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_hex5top : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_shoot : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC1~_CHSEL_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_ADC2~_CHSEL_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \UUT_accel|Selector8~0clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \UUT_accel|Selector6~0clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \UUT_accel|Selector12~0clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \iCtlVga|ckdiv2~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \UUT_accel|Selector14~0clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \clk50~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \swiX~input_o\ : std_logic;
SIGNAL \swiY~input_o\ : std_logic;
SIGNAL \swiZ~input_o\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \~QUARTUS_CREATED_UNVM~~busy\ : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC1~~eoc\ : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC2~~eoc\ : std_logic;
SIGNAL \hsync~output_o\ : std_logic;
SIGNAL \vsync~output_o\ : std_logic;
SIGNAL \red[0]~output_o\ : std_logic;
SIGNAL \red[1]~output_o\ : std_logic;
SIGNAL \red[2]~output_o\ : std_logic;
SIGNAL \red[3]~output_o\ : std_logic;
SIGNAL \green[0]~output_o\ : std_logic;
SIGNAL \green[1]~output_o\ : std_logic;
SIGNAL \green[2]~output_o\ : std_logic;
SIGNAL \green[3]~output_o\ : std_logic;
SIGNAL \blue[0]~output_o\ : std_logic;
SIGNAL \blue[1]~output_o\ : std_logic;
SIGNAL \blue[2]~output_o\ : std_logic;
SIGNAL \blue[3]~output_o\ : std_logic;
SIGNAL \SPI_DO~output_o\ : std_logic;
SIGNAL \SPI_CS~output_o\ : std_logic;
SIGNAL \SPI_CK~output_o\ : std_logic;
SIGNAL \hex0top[0]~output_o\ : std_logic;
SIGNAL \hex0top[1]~output_o\ : std_logic;
SIGNAL \hex0top[2]~output_o\ : std_logic;
SIGNAL \hex0top[3]~output_o\ : std_logic;
SIGNAL \hex0top[4]~output_o\ : std_logic;
SIGNAL \hex0top[5]~output_o\ : std_logic;
SIGNAL \hex0top[6]~output_o\ : std_logic;
SIGNAL \hex0top[7]~output_o\ : std_logic;
SIGNAL \hex1top[0]~output_o\ : std_logic;
SIGNAL \hex1top[1]~output_o\ : std_logic;
SIGNAL \hex1top[2]~output_o\ : std_logic;
SIGNAL \hex1top[3]~output_o\ : std_logic;
SIGNAL \hex1top[4]~output_o\ : std_logic;
SIGNAL \hex1top[5]~output_o\ : std_logic;
SIGNAL \hex1top[6]~output_o\ : std_logic;
SIGNAL \hex1top[7]~output_o\ : std_logic;
SIGNAL \hex2top[0]~output_o\ : std_logic;
SIGNAL \hex2top[1]~output_o\ : std_logic;
SIGNAL \hex2top[2]~output_o\ : std_logic;
SIGNAL \hex2top[3]~output_o\ : std_logic;
SIGNAL \hex2top[4]~output_o\ : std_logic;
SIGNAL \hex2top[5]~output_o\ : std_logic;
SIGNAL \hex2top[6]~output_o\ : std_logic;
SIGNAL \hex2top[7]~output_o\ : std_logic;
SIGNAL \hex3top[0]~output_o\ : std_logic;
SIGNAL \hex3top[1]~output_o\ : std_logic;
SIGNAL \hex3top[2]~output_o\ : std_logic;
SIGNAL \hex3top[3]~output_o\ : std_logic;
SIGNAL \hex3top[4]~output_o\ : std_logic;
SIGNAL \hex3top[5]~output_o\ : std_logic;
SIGNAL \hex3top[6]~output_o\ : std_logic;
SIGNAL \hex3top[7]~output_o\ : std_logic;
SIGNAL \hex4top[0]~output_o\ : std_logic;
SIGNAL \hex4top[1]~output_o\ : std_logic;
SIGNAL \hex4top[2]~output_o\ : std_logic;
SIGNAL \hex4top[3]~output_o\ : std_logic;
SIGNAL \hex4top[4]~output_o\ : std_logic;
SIGNAL \hex4top[5]~output_o\ : std_logic;
SIGNAL \hex4top[6]~output_o\ : std_logic;
SIGNAL \hex4top[7]~output_o\ : std_logic;
SIGNAL \hex5top[0]~output_o\ : std_logic;
SIGNAL \hex5top[1]~output_o\ : std_logic;
SIGNAL \hex5top[2]~output_o\ : std_logic;
SIGNAL \hex5top[3]~output_o\ : std_logic;
SIGNAL \hex5top[4]~output_o\ : std_logic;
SIGNAL \hex5top[5]~output_o\ : std_logic;
SIGNAL \hex5top[6]~output_o\ : std_logic;
SIGNAL \hex5top[7]~output_o\ : std_logic;
SIGNAL \clk50~input_o\ : std_logic;
SIGNAL \clk50~inputclkctrl_outclk\ : std_logic;
SIGNAL \iCtlVga|ckdiv2~0_combout\ : std_logic;
SIGNAL \iCtlVga|ckdiv2~feeder_combout\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \iCtlVga|ckdiv2~q\ : std_logic;
SIGNAL \iCtlVga|ckdiv2~clkctrl_outclk\ : std_logic;
SIGNAL \iCtlVga|cpth[0]~10_combout\ : std_logic;
SIGNAL \iCtlVga|cpth[7]~25\ : std_logic;
SIGNAL \iCtlVga|cpth[8]~26_combout\ : std_logic;
SIGNAL \iCtlVga|cpth[8]~27\ : std_logic;
SIGNAL \iCtlVga|cpth[9]~28_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan3~0_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan3~1_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan3~2_combout\ : std_logic;
SIGNAL \iCtlVga|cpth[0]~11\ : std_logic;
SIGNAL \iCtlVga|cpth[1]~12_combout\ : std_logic;
SIGNAL \iCtlVga|cpth[1]~13\ : std_logic;
SIGNAL \iCtlVga|cpth[2]~14_combout\ : std_logic;
SIGNAL \iCtlVga|cpth[2]~15\ : std_logic;
SIGNAL \iCtlVga|cpth[3]~16_combout\ : std_logic;
SIGNAL \iCtlVga|cpth[3]~17\ : std_logic;
SIGNAL \iCtlVga|cpth[4]~18_combout\ : std_logic;
SIGNAL \iCtlVga|cpth[4]~19\ : std_logic;
SIGNAL \iCtlVga|cpth[5]~20_combout\ : std_logic;
SIGNAL \iCtlVga|cpth[5]~21\ : std_logic;
SIGNAL \iCtlVga|cpth[6]~22_combout\ : std_logic;
SIGNAL \iCtlVga|cpth[6]~23\ : std_logic;
SIGNAL \iCtlVga|cpth[7]~24_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan0~0_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan0~1_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan0~2_combout\ : std_logic;
SIGNAL \iCtlVga|hsync~q\ : std_logic;
SIGNAL \iCtlVga|Add1~0_combout\ : std_logic;
SIGNAL \iCtlVga|Add1~5\ : std_logic;
SIGNAL \iCtlVga|Add1~6_combout\ : std_logic;
SIGNAL \iCtlVga|cptv[3]~7_combout\ : std_logic;
SIGNAL \iCtlVga|Add1~7\ : std_logic;
SIGNAL \iCtlVga|Add1~8_combout\ : std_logic;
SIGNAL \iCtlVga|cptv[4]~3_combout\ : std_logic;
SIGNAL \iCtlVga|Add1~9\ : std_logic;
SIGNAL \iCtlVga|Add1~10_combout\ : std_logic;
SIGNAL \iCtlVga|cptv[5]~2_combout\ : std_logic;
SIGNAL \iCtlVga|Add1~11\ : std_logic;
SIGNAL \iCtlVga|Add1~12_combout\ : std_logic;
SIGNAL \iCtlVga|cptv[6]~6_combout\ : std_logic;
SIGNAL \iCtlVga|Add1~13\ : std_logic;
SIGNAL \iCtlVga|Add1~14_combout\ : std_logic;
SIGNAL \iCtlVga|cptv[7]~5_combout\ : std_logic;
SIGNAL \iCtlVga|Add1~15\ : std_logic;
SIGNAL \iCtlVga|Add1~16_combout\ : std_logic;
SIGNAL \iCtlVga|cptv[8]~4_combout\ : std_logic;
SIGNAL \iCtlVga|Add1~17\ : std_logic;
SIGNAL \iCtlVga|Add1~18_combout\ : std_logic;
SIGNAL \iCtlVga|cptv[9]~1_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan7~0_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan7~1_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan7~2_combout\ : std_logic;
SIGNAL \iCtlVga|cptvmux[0]~1_combout\ : std_logic;
SIGNAL \iCtlVga|cptv[0]~0_combout\ : std_logic;
SIGNAL \iCtlVga|Add1~1\ : std_logic;
SIGNAL \iCtlVga|Add1~2_combout\ : std_logic;
SIGNAL \iCtlVga|cptvmux[1]~0_combout\ : std_logic;
SIGNAL \iCtlVga|Add1~3\ : std_logic;
SIGNAL \iCtlVga|Add1~4_combout\ : std_logic;
SIGNAL \iCtlVga|cptv[2]~8_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan4~2_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan4~3_combout\ : std_logic;
SIGNAL \iCtlVga|vsync~q\ : std_logic;
SIGNAL \iCtlVga|beamX[2]~9_cout\ : std_logic;
SIGNAL \iCtlVga|beamX[2]~11\ : std_logic;
SIGNAL \iCtlVga|beamX[3]~13\ : std_logic;
SIGNAL \iCtlVga|beamX[4]~15\ : std_logic;
SIGNAL \iCtlVga|beamX[5]~17\ : std_logic;
SIGNAL \iCtlVga|beamX[6]~19\ : std_logic;
SIGNAL \iCtlVga|beamX[7]~21\ : std_logic;
SIGNAL \iCtlVga|beamX[8]~23\ : std_logic;
SIGNAL \iCtlVga|beamX[9]~24_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[8]~22_combout\ : std_logic;
SIGNAL \mux[0]~6_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST08~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST08~q\ : std_logic;
SIGNAL \UUT_accel|currentState.ST01~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST01~q\ : std_logic;
SIGNAL \UUT_accel|Selector1~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.WST01~q\ : std_logic;
SIGNAL \UUT_accel|Selector2~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST02~q\ : std_logic;
SIGNAL \UUT_accel|Selector3~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.WST02~q\ : std_logic;
SIGNAL \UUT_accel|Selector15~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.WST08~q\ : std_logic;
SIGNAL \UUT_accel|Selector4~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST03~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST03~q\ : std_logic;
SIGNAL \UUT_accel|Selector5~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.WST03~q\ : std_logic;
SIGNAL \UUT_accel|Selector6~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST04~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST04~q\ : std_logic;
SIGNAL \UUT_accel|Selector7~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.WST04~q\ : std_logic;
SIGNAL \UUT_accel|Selector8~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST05~q\ : std_logic;
SIGNAL \UUT_accel|WideOr0~0_combout\ : std_logic;
SIGNAL \UUT_accel|Selector9~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.WST05~q\ : std_logic;
SIGNAL \UUT_accel|Selector10~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST06~q\ : std_logic;
SIGNAL \UUT_accel|Selector11~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.WST06~q\ : std_logic;
SIGNAL \UUT_accel|Selector12~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST07~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST07~q\ : std_logic;
SIGNAL \UUT_accel|address[1]~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|address_mux~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|address_reg[7]~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg[0]~8_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg[0]~9\ : std_logic;
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg[1]~10_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg[1]~11\ : std_logic;
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg[2]~12_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg[2]~13\ : std_logic;
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg[3]~14_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg[3]~15\ : std_logic;
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg[4]~16_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg[4]~17\ : std_logic;
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg[5]~18_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg[5]~19\ : std_logic;
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg[6]~20_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg[6]~21\ : std_logic;
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg[7]~22_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|LessThan0~1_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|LessThan0~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|LessThan0~2_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector1~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st00~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st01~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st01~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st02~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st02~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st03~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st03~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st04~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st04~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st05~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st06~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st06~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st07~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st07~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st08~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st09~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st09~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st10~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st10~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st11~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st11~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st12~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st12~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st13~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st13~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st14~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st15~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st15~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st16~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st17~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st17~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st18~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st19~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st19~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st20~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st20~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st21~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st21~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st22~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st22~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st23~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st23~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st24~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st24~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st25~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st25~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st26~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st26~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st27~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st27~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st28~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st29~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st29~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st30~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st30~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st31~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st32~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st32~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st33~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st33~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st34~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st34~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st35~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st35~q\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector0~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector0~1_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.stIDLE~q\ : std_logic;
SIGNAL \UUT_accel|Selector13~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.WST07~q\ : std_logic;
SIGNAL \UUT_accel|Selector14~0_combout\ : std_logic;
SIGNAL \UUT_accel|Selector14~0clkctrl_outclk\ : std_logic;
SIGNAL \SPI_DI~input_o\ : std_logic;
SIGNAL \UUT_accel|iacc|result_mux[0]~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_reg[0]~reg0_q\ : std_logic;
SIGNAL \UUT_accel|iacc|result_mux[1]~5_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_reg[1]~reg0_q\ : std_logic;
SIGNAL \UUT_accel|iacc|result_mux[5]~3_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_reg[5]~reg0_q\ : std_logic;
SIGNAL \UUT_accel|Selector12~0clkctrl_outclk\ : std_logic;
SIGNAL \UUT_accel|iacc|result_mux[4]~4_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_reg[4]~reg0_q\ : std_logic;
SIGNAL \UUT_accel|iacc|result_mux[6]~2_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_reg[6]~reg0_q\ : std_logic;
SIGNAL \UUT_accel|iacc|result_mux[7]~1_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_reg[7]~reg0_q\ : std_logic;
SIGNAL \Add8~0_combout\ : std_logic;
SIGNAL \Add8~1_combout\ : std_logic;
SIGNAL \Add8~2_combout\ : std_logic;
SIGNAL \Add4~1_combout\ : std_logic;
SIGNAL \muxposY[8]~9_combout\ : std_logic;
SIGNAL \muxposY[7]~1_combout\ : std_logic;
SIGNAL \Add8~4_combout\ : std_logic;
SIGNAL \Add8~3_combout\ : std_logic;
SIGNAL \muxposY[6]~2_combout\ : std_logic;
SIGNAL \Add8~7_combout\ : std_logic;
SIGNAL \muxposY[5]~3_combout\ : std_logic;
SIGNAL \muxposY[4]~4_combout\ : std_logic;
SIGNAL \muxposY[3]~5_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_mux[3]~6_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_reg[3]~reg0_q\ : std_logic;
SIGNAL \muxposY[2]~6_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_mux[2]~7_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_reg[2]~reg0_q\ : std_logic;
SIGNAL \muxposY[1]~7_combout\ : std_logic;
SIGNAL \muxposY[0]~8_combout\ : std_logic;
SIGNAL \LessThan3~3_cout\ : std_logic;
SIGNAL \LessThan3~5_cout\ : std_logic;
SIGNAL \LessThan3~7_cout\ : std_logic;
SIGNAL \LessThan3~9_cout\ : std_logic;
SIGNAL \LessThan3~11_cout\ : std_logic;
SIGNAL \LessThan3~13_cout\ : std_logic;
SIGNAL \LessThan3~15_cout\ : std_logic;
SIGNAL \LessThan3~17_cout\ : std_logic;
SIGNAL \LessThan3~18_combout\ : std_logic;
SIGNAL \LessThan3~20_combout\ : std_logic;
SIGNAL \shoot~input_o\ : std_logic;
SIGNAL \shoot_prev~q\ : std_logic;
SIGNAL \mux~0_combout\ : std_logic;
SIGNAL \Add8~8_combout\ : std_logic;
SIGNAL \muxposY[8]~0_combout\ : std_logic;
SIGNAL \Add10~1_cout\ : std_logic;
SIGNAL \Add10~3\ : std_logic;
SIGNAL \Add10~5\ : std_logic;
SIGNAL \Add10~7\ : std_logic;
SIGNAL \Add10~9\ : std_logic;
SIGNAL \Add10~11\ : std_logic;
SIGNAL \Add10~13\ : std_logic;
SIGNAL \Add10~15\ : std_logic;
SIGNAL \Add10~16_combout\ : std_logic;
SIGNAL \Add10~14_combout\ : std_logic;
SIGNAL \Add10~12_combout\ : std_logic;
SIGNAL \Add10~10_combout\ : std_logic;
SIGNAL \Add10~8_combout\ : std_logic;
SIGNAL \Add10~6_combout\ : std_logic;
SIGNAL \Add10~4_combout\ : std_logic;
SIGNAL \Add10~2_combout\ : std_logic;
SIGNAL \LessThan4~1_cout\ : std_logic;
SIGNAL \LessThan4~3_cout\ : std_logic;
SIGNAL \LessThan4~5_cout\ : std_logic;
SIGNAL \LessThan4~7_cout\ : std_logic;
SIGNAL \LessThan4~9_cout\ : std_logic;
SIGNAL \LessThan4~11_cout\ : std_logic;
SIGNAL \LessThan4~13_cout\ : std_logic;
SIGNAL \LessThan4~15_cout\ : std_logic;
SIGNAL \LessThan4~17_cout\ : std_logic;
SIGNAL \LessThan4~18_combout\ : std_logic;
SIGNAL \timer_sec[0]~6_combout\ : std_logic;
SIGNAL \timer_cpt[0]~32_combout\ : std_logic;
SIGNAL \mux_timer~0_combout\ : std_logic;
SIGNAL \timer_cpt[0]~33\ : std_logic;
SIGNAL \timer_cpt[1]~34_combout\ : std_logic;
SIGNAL \timer_cpt[1]~35\ : std_logic;
SIGNAL \timer_cpt[2]~36_combout\ : std_logic;
SIGNAL \timer_cpt[2]~37\ : std_logic;
SIGNAL \timer_cpt[3]~38_combout\ : std_logic;
SIGNAL \timer_cpt[3]~39\ : std_logic;
SIGNAL \timer_cpt[4]~40_combout\ : std_logic;
SIGNAL \timer_cpt[4]~41\ : std_logic;
SIGNAL \timer_cpt[5]~42_combout\ : std_logic;
SIGNAL \timer_cpt[5]~43\ : std_logic;
SIGNAL \timer_cpt[6]~44_combout\ : std_logic;
SIGNAL \timer_cpt[6]~45\ : std_logic;
SIGNAL \timer_cpt[7]~46_combout\ : std_logic;
SIGNAL \timer_cpt[7]~47\ : std_logic;
SIGNAL \timer_cpt[8]~48_combout\ : std_logic;
SIGNAL \timer_cpt[8]~49\ : std_logic;
SIGNAL \timer_cpt[9]~50_combout\ : std_logic;
SIGNAL \timer_cpt[9]~51\ : std_logic;
SIGNAL \timer_cpt[10]~52_combout\ : std_logic;
SIGNAL \timer_cpt[10]~53\ : std_logic;
SIGNAL \timer_cpt[11]~54_combout\ : std_logic;
SIGNAL \timer_cpt[11]~55\ : std_logic;
SIGNAL \timer_cpt[12]~56_combout\ : std_logic;
SIGNAL \timer_cpt[12]~57\ : std_logic;
SIGNAL \timer_cpt[13]~58_combout\ : std_logic;
SIGNAL \timer_cpt[13]~59\ : std_logic;
SIGNAL \timer_cpt[14]~60_combout\ : std_logic;
SIGNAL \timer_cpt[14]~61\ : std_logic;
SIGNAL \timer_cpt[15]~62_combout\ : std_logic;
SIGNAL \timer_cpt[15]~63\ : std_logic;
SIGNAL \timer_cpt[16]~64_combout\ : std_logic;
SIGNAL \timer_cpt[16]~65\ : std_logic;
SIGNAL \timer_cpt[17]~66_combout\ : std_logic;
SIGNAL \timer_cpt[17]~67\ : std_logic;
SIGNAL \timer_cpt[18]~68_combout\ : std_logic;
SIGNAL \timer_cpt[18]~69\ : std_logic;
SIGNAL \timer_cpt[19]~70_combout\ : std_logic;
SIGNAL \timer_cpt[19]~71\ : std_logic;
SIGNAL \timer_cpt[20]~72_combout\ : std_logic;
SIGNAL \timer_cpt[20]~73\ : std_logic;
SIGNAL \timer_cpt[21]~74_combout\ : std_logic;
SIGNAL \timer_cpt[21]~75\ : std_logic;
SIGNAL \timer_cpt[22]~76_combout\ : std_logic;
SIGNAL \timer_cpt[22]~77\ : std_logic;
SIGNAL \timer_cpt[23]~78_combout\ : std_logic;
SIGNAL \Equal0~6_combout\ : std_logic;
SIGNAL \Equal0~5_combout\ : std_logic;
SIGNAL \timer_cpt[23]~79\ : std_logic;
SIGNAL \timer_cpt[24]~80_combout\ : std_logic;
SIGNAL \timer_cpt[24]~81\ : std_logic;
SIGNAL \timer_cpt[25]~82_combout\ : std_logic;
SIGNAL \timer_cpt[25]~83\ : std_logic;
SIGNAL \timer_cpt[26]~84_combout\ : std_logic;
SIGNAL \timer_cpt[26]~85\ : std_logic;
SIGNAL \timer_cpt[27]~86_combout\ : std_logic;
SIGNAL \timer_cpt[27]~87\ : std_logic;
SIGNAL \timer_cpt[28]~88_combout\ : std_logic;
SIGNAL \timer_cpt[28]~89\ : std_logic;
SIGNAL \timer_cpt[29]~90_combout\ : std_logic;
SIGNAL \Equal0~8_combout\ : std_logic;
SIGNAL \Equal0~7_combout\ : std_logic;
SIGNAL \timer_cpt[29]~91\ : std_logic;
SIGNAL \timer_cpt[30]~92_combout\ : std_logic;
SIGNAL \timer_cpt[30]~93\ : std_logic;
SIGNAL \timer_cpt[31]~94_combout\ : std_logic;
SIGNAL \Equal0~9_combout\ : std_logic;
SIGNAL \Equal0~2_combout\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Equal0~3_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \Equal0~4_combout\ : std_logic;
SIGNAL \Equal0~10_combout\ : std_logic;
SIGNAL \timer_sec[0]~8_combout\ : std_logic;
SIGNAL \timer_sec[0]~7\ : std_logic;
SIGNAL \timer_sec[1]~9_combout\ : std_logic;
SIGNAL \timer_sec[1]~10\ : std_logic;
SIGNAL \timer_sec[2]~11_combout\ : std_logic;
SIGNAL \timer_sec[2]~12\ : std_logic;
SIGNAL \timer_sec[3]~13_combout\ : std_logic;
SIGNAL \timer_sec[3]~14\ : std_logic;
SIGNAL \timer_sec[4]~15_combout\ : std_logic;
SIGNAL \timer_sec[4]~16\ : std_logic;
SIGNAL \timer_sec[5]~17_combout\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \muxposX[7]~5_combout\ : std_logic;
SIGNAL \muxposX[6]~11_combout\ : std_logic;
SIGNAL \muxposX[5]~6_combout\ : std_logic;
SIGNAL \muxposX[4]~7_combout\ : std_logic;
SIGNAL \muxposX[3]~8_combout\ : std_logic;
SIGNAL \muxposX[2]~9_combout\ : std_logic;
SIGNAL \muxposX[1]~10_combout\ : std_logic;
SIGNAL \Add9~1_cout\ : std_logic;
SIGNAL \Add9~3\ : std_logic;
SIGNAL \Add9~5\ : std_logic;
SIGNAL \Add9~7\ : std_logic;
SIGNAL \Add9~9\ : std_logic;
SIGNAL \Add9~11\ : std_logic;
SIGNAL \Add9~13\ : std_logic;
SIGNAL \Add9~15\ : std_logic;
SIGNAL \Add9~16_combout\ : std_logic;
SIGNAL \UUT_accel|Selector6~0clkctrl_outclk\ : std_logic;
SIGNAL \Add6~1_cout\ : std_logic;
SIGNAL \Add6~3\ : std_logic;
SIGNAL \Add6~5\ : std_logic;
SIGNAL \Add6~7\ : std_logic;
SIGNAL \Add6~9\ : std_logic;
SIGNAL \Add6~11\ : std_logic;
SIGNAL \Add6~13\ : std_logic;
SIGNAL \Add6~14_combout\ : std_logic;
SIGNAL \UUT_accel|Selector8~0clkctrl_outclk\ : std_logic;
SIGNAL \Add6~15\ : std_logic;
SIGNAL \Add6~16_combout\ : std_logic;
SIGNAL \Add6~12_combout\ : std_logic;
SIGNAL \Add6~17\ : std_logic;
SIGNAL \Add6~18_combout\ : std_logic;
SIGNAL \Add7~2_combout\ : std_logic;
SIGNAL \Add9~14_combout\ : std_logic;
SIGNAL \Add7~3_combout\ : std_logic;
SIGNAL \Add7~4_combout\ : std_logic;
SIGNAL \Add9~12_combout\ : std_logic;
SIGNAL \Add9~10_combout\ : std_logic;
SIGNAL \Add6~10_combout\ : std_logic;
SIGNAL \Add9~8_combout\ : std_logic;
SIGNAL \Add6~8_combout\ : std_logic;
SIGNAL \Add9~6_combout\ : std_logic;
SIGNAL \Add9~4_combout\ : std_logic;
SIGNAL \Add6~6_combout\ : std_logic;
SIGNAL \Add9~2_combout\ : std_logic;
SIGNAL \Add6~4_combout\ : std_logic;
SIGNAL \Add6~2_combout\ : std_logic;
SIGNAL \muxposX[0]~12_combout\ : std_logic;
SIGNAL \LessThan2~1_cout\ : std_logic;
SIGNAL \LessThan2~3_cout\ : std_logic;
SIGNAL \LessThan2~5_cout\ : std_logic;
SIGNAL \LessThan2~7_cout\ : std_logic;
SIGNAL \LessThan2~9_cout\ : std_logic;
SIGNAL \LessThan2~11_cout\ : std_logic;
SIGNAL \LessThan2~13_cout\ : std_logic;
SIGNAL \LessThan2~15_cout\ : std_logic;
SIGNAL \LessThan2~17_cout\ : std_logic;
SIGNAL \LessThan2~18_combout\ : std_logic;
SIGNAL \mux~1_combout\ : std_logic;
SIGNAL \LessThan1~1_cout\ : std_logic;
SIGNAL \LessThan1~3_cout\ : std_logic;
SIGNAL \LessThan1~5_cout\ : std_logic;
SIGNAL \LessThan1~7_cout\ : std_logic;
SIGNAL \LessThan1~9_cout\ : std_logic;
SIGNAL \LessThan1~11_cout\ : std_logic;
SIGNAL \LessThan1~13_cout\ : std_logic;
SIGNAL \LessThan1~15_cout\ : std_logic;
SIGNAL \LessThan1~16_combout\ : std_logic;
SIGNAL \LessThan1~18_combout\ : std_logic;
SIGNAL \cptpos[1]~0_combout\ : std_logic;
SIGNAL \Add4~0_combout\ : std_logic;
SIGNAL \mux[2]~5_combout\ : std_logic;
SIGNAL \muxposX[8]~4_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[7]~20_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[6]~18_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[5]~16_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[4]~14_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[4]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[3]~12_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[3]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[2]~10_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[2]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[1]~26_combout\ : std_logic;
SIGNAL \LessThan5~1_cout\ : std_logic;
SIGNAL \LessThan5~3_cout\ : std_logic;
SIGNAL \LessThan5~5_cout\ : std_logic;
SIGNAL \LessThan5~7_cout\ : std_logic;
SIGNAL \LessThan5~9_cout\ : std_logic;
SIGNAL \LessThan5~11_cout\ : std_logic;
SIGNAL \LessThan5~13_cout\ : std_logic;
SIGNAL \LessThan5~15_cout\ : std_logic;
SIGNAL \LessThan5~16_combout\ : std_logic;
SIGNAL \iCtlVga|redComb[0]~1_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[3]~8_cout\ : std_logic;
SIGNAL \iCtlVga|beamY[3]~10\ : std_logic;
SIGNAL \iCtlVga|beamY[4]~12\ : std_logic;
SIGNAL \iCtlVga|beamY[5]~14\ : std_logic;
SIGNAL \iCtlVga|beamY[6]~16\ : std_logic;
SIGNAL \iCtlVga|beamY[7]~18\ : std_logic;
SIGNAL \iCtlVga|beamY[8]~20\ : std_logic;
SIGNAL \iCtlVga|beamY[9]~21_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[8]~19_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[7]~17_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[6]~15_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[5]~13_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[4]~11_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[3]~9_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[3]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[2]~23_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[2]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[0]~feeder_combout\ : std_logic;
SIGNAL \LessThan8~1_cout\ : std_logic;
SIGNAL \LessThan8~3_cout\ : std_logic;
SIGNAL \LessThan8~5_cout\ : std_logic;
SIGNAL \LessThan8~7_cout\ : std_logic;
SIGNAL \LessThan8~9_cout\ : std_logic;
SIGNAL \LessThan8~11_cout\ : std_logic;
SIGNAL \LessThan8~13_cout\ : std_logic;
SIGNAL \LessThan8~15_cout\ : std_logic;
SIGNAL \LessThan8~17_cout\ : std_logic;
SIGNAL \LessThan8~18_combout\ : std_logic;
SIGNAL \LessThan7~1_cout\ : std_logic;
SIGNAL \LessThan7~3_cout\ : std_logic;
SIGNAL \LessThan7~5_cout\ : std_logic;
SIGNAL \LessThan7~7_cout\ : std_logic;
SIGNAL \LessThan7~9_cout\ : std_logic;
SIGNAL \LessThan7~11_cout\ : std_logic;
SIGNAL \LessThan7~13_cout\ : std_logic;
SIGNAL \LessThan7~15_cout\ : std_logic;
SIGNAL \LessThan7~16_combout\ : std_logic;
SIGNAL \iCtlVga|blank~7_combout\ : std_logic;
SIGNAL \iCtlVga|blank~4_combout\ : std_logic;
SIGNAL \iCtlVga|blank~2_combout\ : std_logic;
SIGNAL \iCtlVga|blank~5_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan1~0_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan1~1_combout\ : std_logic;
SIGNAL \iCtlVga|blank~3_combout\ : std_logic;
SIGNAL \iCtlVga|blank~6_combout\ : std_logic;
SIGNAL \iCtlVga|redComb[0]~0_combout\ : std_logic;
SIGNAL \LessThan6~1_cout\ : std_logic;
SIGNAL \LessThan6~3_cout\ : std_logic;
SIGNAL \LessThan6~5_cout\ : std_logic;
SIGNAL \LessThan6~7_cout\ : std_logic;
SIGNAL \LessThan6~9_cout\ : std_logic;
SIGNAL \LessThan6~11_cout\ : std_logic;
SIGNAL \LessThan6~13_cout\ : std_logic;
SIGNAL \LessThan6~15_cout\ : std_logic;
SIGNAL \LessThan6~17_cout\ : std_logic;
SIGNAL \LessThan6~18_combout\ : std_logic;
SIGNAL \iCtlVga|redComb[0]~2_combout\ : std_logic;
SIGNAL \iCtlVga|rOut[0]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|rOut[1]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|rOut[2]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|rOut[3]~feeder_combout\ : std_logic;
SIGNAL \gin~11_combout\ : std_logic;
SIGNAL \gin~8_combout\ : std_logic;
SIGNAL \gin~9_combout\ : std_logic;
SIGNAL \gin~10_combout\ : std_logic;
SIGNAL \gin~12_combout\ : std_logic;
SIGNAL \Equal20~0_combout\ : std_logic;
SIGNAL \gin~7_combout\ : std_logic;
SIGNAL \Add8~5_combout\ : std_logic;
SIGNAL \Add8~6_combout\ : std_logic;
SIGNAL \Add17~1_cout\ : std_logic;
SIGNAL \Add17~3\ : std_logic;
SIGNAL \Add17~5\ : std_logic;
SIGNAL \Add17~7\ : std_logic;
SIGNAL \Add17~9\ : std_logic;
SIGNAL \Add17~11\ : std_logic;
SIGNAL \Add17~13\ : std_logic;
SIGNAL \Add17~15\ : std_logic;
SIGNAL \Add17~16_combout\ : std_logic;
SIGNAL \Add17~14_combout\ : std_logic;
SIGNAL \Add17~12_combout\ : std_logic;
SIGNAL \Add17~10_combout\ : std_logic;
SIGNAL \Add17~8_combout\ : std_logic;
SIGNAL \Add17~6_combout\ : std_logic;
SIGNAL \Add17~4_combout\ : std_logic;
SIGNAL \Add17~2_combout\ : std_logic;
SIGNAL \LessThan17~1_cout\ : std_logic;
SIGNAL \LessThan17~3_cout\ : std_logic;
SIGNAL \LessThan17~5_cout\ : std_logic;
SIGNAL \LessThan17~7_cout\ : std_logic;
SIGNAL \LessThan17~9_cout\ : std_logic;
SIGNAL \LessThan17~11_cout\ : std_logic;
SIGNAL \LessThan17~13_cout\ : std_logic;
SIGNAL \LessThan17~15_cout\ : std_logic;
SIGNAL \LessThan17~17_cout\ : std_logic;
SIGNAL \LessThan17~18_combout\ : std_logic;
SIGNAL \Add18~1\ : std_logic;
SIGNAL \Add18~3\ : std_logic;
SIGNAL \Add18~5\ : std_logic;
SIGNAL \Add18~7\ : std_logic;
SIGNAL \Add18~9\ : std_logic;
SIGNAL \Add18~11\ : std_logic;
SIGNAL \Add18~13\ : std_logic;
SIGNAL \Add18~14_combout\ : std_logic;
SIGNAL \Add18~12_combout\ : std_logic;
SIGNAL \Add18~10_combout\ : std_logic;
SIGNAL \Add18~8_combout\ : std_logic;
SIGNAL \Add18~6_combout\ : std_logic;
SIGNAL \Add18~4_combout\ : std_logic;
SIGNAL \Add18~2_combout\ : std_logic;
SIGNAL \Add18~0_combout\ : std_logic;
SIGNAL \LessThan18~1_cout\ : std_logic;
SIGNAL \LessThan18~3_cout\ : std_logic;
SIGNAL \LessThan18~5_cout\ : std_logic;
SIGNAL \LessThan18~7_cout\ : std_logic;
SIGNAL \LessThan18~9_cout\ : std_logic;
SIGNAL \LessThan18~11_cout\ : std_logic;
SIGNAL \LessThan18~13_cout\ : std_logic;
SIGNAL \LessThan18~15_cout\ : std_logic;
SIGNAL \LessThan18~17_cout\ : std_logic;
SIGNAL \LessThan18~18_combout\ : std_logic;
SIGNAL \gin~13_combout\ : std_logic;
SIGNAL \iCtlVga|greenComb[0]~0_combout\ : std_logic;
SIGNAL \gin~14_combout\ : std_logic;
SIGNAL \gin~15_combout\ : std_logic;
SIGNAL \iCtlVga|greenComb[0]~1_combout\ : std_logic;
SIGNAL \gin~1_combout\ : std_logic;
SIGNAL \gin~3_combout\ : std_logic;
SIGNAL \gin~2_combout\ : std_logic;
SIGNAL \gin~4_combout\ : std_logic;
SIGNAL \gin~0_combout\ : std_logic;
SIGNAL \gin~5_combout\ : std_logic;
SIGNAL \Equal19~0_combout\ : std_logic;
SIGNAL \Add7~0_combout\ : std_logic;
SIGNAL \Add7~1_combout\ : std_logic;
SIGNAL \Add15~1\ : std_logic;
SIGNAL \Add15~3\ : std_logic;
SIGNAL \Add15~5\ : std_logic;
SIGNAL \Add15~7\ : std_logic;
SIGNAL \Add15~9\ : std_logic;
SIGNAL \Add15~11\ : std_logic;
SIGNAL \Add15~13\ : std_logic;
SIGNAL \Add15~15\ : std_logic;
SIGNAL \Add15~16_combout\ : std_logic;
SIGNAL \Add15~14_combout\ : std_logic;
SIGNAL \Add15~12_combout\ : std_logic;
SIGNAL \Add15~10_combout\ : std_logic;
SIGNAL \Add15~8_combout\ : std_logic;
SIGNAL \Add15~6_combout\ : std_logic;
SIGNAL \Add15~4_combout\ : std_logic;
SIGNAL \Add15~2_combout\ : std_logic;
SIGNAL \Add15~0_combout\ : std_logic;
SIGNAL \LessThan15~1_cout\ : std_logic;
SIGNAL \LessThan15~3_cout\ : std_logic;
SIGNAL \LessThan15~5_cout\ : std_logic;
SIGNAL \LessThan15~7_cout\ : std_logic;
SIGNAL \LessThan15~9_cout\ : std_logic;
SIGNAL \LessThan15~11_cout\ : std_logic;
SIGNAL \LessThan15~13_cout\ : std_logic;
SIGNAL \LessThan15~15_cout\ : std_logic;
SIGNAL \LessThan15~17_cout\ : std_logic;
SIGNAL \LessThan15~18_combout\ : std_logic;
SIGNAL \Add16~1\ : std_logic;
SIGNAL \Add16~3\ : std_logic;
SIGNAL \Add16~5\ : std_logic;
SIGNAL \Add16~7\ : std_logic;
SIGNAL \Add16~9\ : std_logic;
SIGNAL \Add16~11\ : std_logic;
SIGNAL \Add16~13\ : std_logic;
SIGNAL \Add16~15\ : std_logic;
SIGNAL \Add16~16_combout\ : std_logic;
SIGNAL \Add16~14_combout\ : std_logic;
SIGNAL \Add16~12_combout\ : std_logic;
SIGNAL \Add16~10_combout\ : std_logic;
SIGNAL \Add16~8_combout\ : std_logic;
SIGNAL \Add16~6_combout\ : std_logic;
SIGNAL \Add16~4_combout\ : std_logic;
SIGNAL \Add16~2_combout\ : std_logic;
SIGNAL \Add16~0_combout\ : std_logic;
SIGNAL \LessThan16~1_cout\ : std_logic;
SIGNAL \LessThan16~3_cout\ : std_logic;
SIGNAL \LessThan16~5_cout\ : std_logic;
SIGNAL \LessThan16~7_cout\ : std_logic;
SIGNAL \LessThan16~9_cout\ : std_logic;
SIGNAL \LessThan16~11_cout\ : std_logic;
SIGNAL \LessThan16~13_cout\ : std_logic;
SIGNAL \LessThan16~15_cout\ : std_logic;
SIGNAL \LessThan16~17_cout\ : std_logic;
SIGNAL \LessThan16~18_combout\ : std_logic;
SIGNAL \gin~6_combout\ : std_logic;
SIGNAL \iCtlVga|greenComb[0]~2_combout\ : std_logic;
SIGNAL \iCtlVga|gOut[0]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|gOut[1]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|gOut[2]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|gOut[3]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|blueComb[0]~0_combout\ : std_logic;
SIGNAL \iCtlVga|bOut[0]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|bOut[1]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|bOut[2]~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|WideOr1~0_combout\ : std_logic;
SIGNAL \UUT_accel|WideOr3~combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~4_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~5_combout\ : std_logic;
SIGNAL \UUT_accel|WideOr1~combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~6_combout\ : std_logic;
SIGNAL \UUT_accel|WideOr0~combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~7_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~2_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~1_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|address_mux~1_combout\ : std_logic;
SIGNAL \UUT_accel|WideOr4~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~3_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~8_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|WideOr0~3_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|WideOr0~4_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|WideOr0~1_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|WideOr0~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|WideOr0~2_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|WideOr0~combout\ : std_logic;
SIGNAL \score[0]~7_combout\ : std_logic;
SIGNAL \ch0_reg[0]~0_combout\ : std_logic;
SIGNAL \score[1]~8_combout\ : std_logic;
SIGNAL \mux~2_combout\ : std_logic;
SIGNAL \mux~3_combout\ : std_logic;
SIGNAL \mux~4_combout\ : std_logic;
SIGNAL \ch0_reg[1]~3_combout\ : std_logic;
SIGNAL \score[1]~9\ : std_logic;
SIGNAL \score[2]~10_combout\ : std_logic;
SIGNAL \score[2]~11\ : std_logic;
SIGNAL \score[3]~12_combout\ : std_logic;
SIGNAL \ch0_reg[3]~1_combout\ : std_logic;
SIGNAL \ch0_reg[2]~2_combout\ : std_logic;
SIGNAL \iaff|hex0[0]~0_combout\ : std_logic;
SIGNAL \iaff|hex0[1]~1_combout\ : std_logic;
SIGNAL \iaff|hex0[2]~2_combout\ : std_logic;
SIGNAL \iaff|hex0[3]~3_combout\ : std_logic;
SIGNAL \iaff|hex0[4]~4_combout\ : std_logic;
SIGNAL \iaff|hex0[5]~5_combout\ : std_logic;
SIGNAL \iaff|hex0[6]~6_combout\ : std_logic;
SIGNAL \score[3]~13\ : std_logic;
SIGNAL \score[4]~14_combout\ : std_logic;
SIGNAL \ch1_reg[0]~0_combout\ : std_logic;
SIGNAL \score[4]~15\ : std_logic;
SIGNAL \score[5]~16_combout\ : std_logic;
SIGNAL \score[5]~17\ : std_logic;
SIGNAL \score[6]~18_combout\ : std_logic;
SIGNAL \ch1_reg[2]~1_combout\ : std_logic;
SIGNAL \ch1_reg[1]~2_combout\ : std_logic;
SIGNAL \score[6]~19\ : std_logic;
SIGNAL \score[7]~20_combout\ : std_logic;
SIGNAL \iaff|hex1[0]~0_combout\ : std_logic;
SIGNAL \iaff|hex1[0]~1_combout\ : std_logic;
SIGNAL \iaff|hex1[1]~2_combout\ : std_logic;
SIGNAL \iaff|hex1[2]~3_combout\ : std_logic;
SIGNAL \iaff|hex1[3]~4_combout\ : std_logic;
SIGNAL \iaff|hex1[4]~5_combout\ : std_logic;
SIGNAL \iaff|hex1[5]~6_combout\ : std_logic;
SIGNAL \iaff|hex1[6]~7_combout\ : std_logic;
SIGNAL \iCtlVga|cptv\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \UUT_accel|iacc|address_reg\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \iCtlVga|cpth\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \UUT_accel|resY1\ : std_logic_vector(7 DOWNTO 0);
SIGNAL timer_sec : std_logic_vector(5 DOWNTO 0);
SIGNAL \iCtlVga|beamX\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \UUT_accel|resX1\ : std_logic_vector(7 DOWNTO 0);
SIGNAL score : std_logic_vector(7 DOWNTO 0);
SIGNAL \iCtlVga|beamY\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \UUT_accel|resX2\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \iCtlVga|gOut\ : std_logic_vector(3 DOWNTO 0);
SIGNAL timer_cpt : std_logic_vector(31 DOWNTO 0);
SIGNAL \UUT_accel|resY2\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \iCtlVga|rOut\ : std_logic_vector(3 DOWNTO 0);
SIGNAL cptpos : std_logic_vector(3 DOWNTO 0);
SIGNAL \iCtlVga|bOut\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_reset~input_o\ : std_logic;
SIGNAL \iaff|ALT_INV_hex0[6]~6_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|ALT_INV_WideOr0~combout\ : std_logic;
SIGNAL \UUT_accel|iacc|ALT_INV_WideOr1~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|ALT_INV_currentState.stIDLE~q\ : std_logic;

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_reset <= reset;
ww_clk50 <= clk50;
hsync <= ww_hsync;
vsync <= ww_vsync;
red <= ww_red;
green <= ww_green;
blue <= ww_blue;
ww_SPI_DI <= SPI_DI;
SPI_DO <= ww_SPI_DO;
SPI_CS <= ww_SPI_CS;
SPI_CK <= ww_SPI_CK;
ww_swiX <= swiX;
ww_swiY <= swiY;
ww_swiZ <= swiZ;
hex0top <= ww_hex0top;
hex1top <= ww_hex1top;
hex2top <= ww_hex2top;
hex3top <= ww_hex3top;
hex4top <= ww_hex4top;
hex5top <= ww_hex5top;
ww_shoot <= shoot;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\~QUARTUS_CREATED_ADC1~_CHSEL_bus\ <= (\~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\);

\~QUARTUS_CREATED_ADC2~_CHSEL_bus\ <= (\~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\);

\UUT_accel|Selector8~0clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \UUT_accel|Selector8~0_combout\);

\UUT_accel|Selector6~0clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \UUT_accel|Selector6~0_combout\);

\UUT_accel|Selector12~0clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \UUT_accel|Selector12~0_combout\);

\iCtlVga|ckdiv2~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \iCtlVga|ckdiv2~q\);

\UUT_accel|Selector14~0clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \UUT_accel|Selector14~0_combout\);

\clk50~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk50~input_o\);
\ALT_INV_reset~input_o\ <= NOT \reset~input_o\;
\iaff|ALT_INV_hex0[6]~6_combout\ <= NOT \iaff|hex0[6]~6_combout\;
\UUT_accel|iacc|ALT_INV_WideOr0~combout\ <= NOT \UUT_accel|iacc|WideOr0~combout\;
\UUT_accel|iacc|ALT_INV_WideOr1~0_combout\ <= NOT \UUT_accel|iacc|WideOr1~0_combout\;
\UUT_accel|iacc|ALT_INV_currentState.stIDLE~q\ <= NOT \UUT_accel|iacc|currentState.stIDLE~q\;
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: LCCOMB_X44_Y41_N24
\~QUARTUS_CREATED_GND~I\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \~QUARTUS_CREATED_GND~I_combout\ = GND

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \~QUARTUS_CREATED_GND~I_combout\);

-- Location: IOOBUF_X0_Y18_N2
\hsync~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iCtlVga|hsync~q\,
	devoe => ww_devoe,
	o => \hsync~output_o\);

-- Location: IOOBUF_X0_Y13_N9
\vsync~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iCtlVga|vsync~q\,
	devoe => ww_devoe,
	o => \vsync~output_o\);

-- Location: IOOBUF_X18_Y0_N30
\red[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iCtlVga|rOut\(0),
	devoe => ww_devoe,
	o => \red[0]~output_o\);

-- Location: IOOBUF_X0_Y12_N9
\red[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iCtlVga|rOut\(1),
	devoe => ww_devoe,
	o => \red[1]~output_o\);

-- Location: IOOBUF_X16_Y0_N16
\red[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iCtlVga|rOut\(2),
	devoe => ww_devoe,
	o => \red[2]~output_o\);

-- Location: IOOBUF_X16_Y0_N23
\red[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iCtlVga|rOut\(3),
	devoe => ww_devoe,
	o => \red[3]~output_o\);

-- Location: IOOBUF_X0_Y9_N2
\green[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iCtlVga|gOut\(0),
	devoe => ww_devoe,
	o => \green[0]~output_o\);

-- Location: IOOBUF_X0_Y15_N9
\green[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iCtlVga|gOut\(1),
	devoe => ww_devoe,
	o => \green[1]~output_o\);

-- Location: IOOBUF_X0_Y3_N9
\green[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iCtlVga|gOut\(2),
	devoe => ww_devoe,
	o => \green[2]~output_o\);

-- Location: IOOBUF_X0_Y3_N2
\green[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iCtlVga|gOut\(3),
	devoe => ww_devoe,
	o => \green[3]~output_o\);

-- Location: IOOBUF_X0_Y13_N2
\blue[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iCtlVga|bOut\(0),
	devoe => ww_devoe,
	o => \blue[0]~output_o\);

-- Location: IOOBUF_X0_Y15_N2
\blue[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iCtlVga|bOut\(1),
	devoe => ww_devoe,
	o => \blue[1]~output_o\);

-- Location: IOOBUF_X0_Y23_N2
\blue[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iCtlVga|bOut\(2),
	devoe => ww_devoe,
	o => \blue[2]~output_o\);

-- Location: IOOBUF_X0_Y18_N9
\blue[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iCtlVga|bOut\(3),
	devoe => ww_devoe,
	o => \blue[3]~output_o\);

-- Location: IOOBUF_X38_Y0_N30
\SPI_DO~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \UUT_accel|iacc|Selector37~8_combout\,
	devoe => ww_devoe,
	o => \SPI_DO~output_o\);

-- Location: IOOBUF_X54_Y0_N2
\SPI_CS~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \UUT_accel|iacc|ALT_INV_WideOr1~0_combout\,
	devoe => ww_devoe,
	o => \SPI_CS~output_o\);

-- Location: IOOBUF_X51_Y0_N16
\SPI_CK~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \UUT_accel|iacc|ALT_INV_WideOr0~combout\,
	devoe => ww_devoe,
	o => \SPI_CK~output_o\);

-- Location: IOOBUF_X58_Y54_N16
\hex0top[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iaff|hex0[0]~0_combout\,
	devoe => ww_devoe,
	o => \hex0top[0]~output_o\);

-- Location: IOOBUF_X74_Y54_N9
\hex0top[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iaff|hex0[1]~1_combout\,
	devoe => ww_devoe,
	o => \hex0top[1]~output_o\);

-- Location: IOOBUF_X60_Y54_N2
\hex0top[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iaff|hex0[2]~2_combout\,
	devoe => ww_devoe,
	o => \hex0top[2]~output_o\);

-- Location: IOOBUF_X62_Y54_N30
\hex0top[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iaff|hex0[3]~3_combout\,
	devoe => ww_devoe,
	o => \hex0top[3]~output_o\);

-- Location: IOOBUF_X74_Y54_N2
\hex0top[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iaff|hex0[4]~4_combout\,
	devoe => ww_devoe,
	o => \hex0top[4]~output_o\);

-- Location: IOOBUF_X74_Y54_N16
\hex0top[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iaff|hex0[5]~5_combout\,
	devoe => ww_devoe,
	o => \hex0top[5]~output_o\);

-- Location: IOOBUF_X74_Y54_N23
\hex0top[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iaff|ALT_INV_hex0[6]~6_combout\,
	devoe => ww_devoe,
	o => \hex0top[6]~output_o\);

-- Location: IOOBUF_X66_Y54_N16
\hex0top[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex0top[7]~output_o\);

-- Location: IOOBUF_X69_Y54_N23
\hex1top[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iaff|hex1[0]~1_combout\,
	devoe => ww_devoe,
	o => \hex1top[0]~output_o\);

-- Location: IOOBUF_X78_Y49_N9
\hex1top[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iaff|hex1[1]~2_combout\,
	devoe => ww_devoe,
	o => \hex1top[1]~output_o\);

-- Location: IOOBUF_X78_Y49_N2
\hex1top[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iaff|hex1[2]~3_combout\,
	devoe => ww_devoe,
	o => \hex1top[2]~output_o\);

-- Location: IOOBUF_X60_Y54_N9
\hex1top[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iaff|hex1[3]~4_combout\,
	devoe => ww_devoe,
	o => \hex1top[3]~output_o\);

-- Location: IOOBUF_X64_Y54_N2
\hex1top[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iaff|hex1[4]~5_combout\,
	devoe => ww_devoe,
	o => \hex1top[4]~output_o\);

-- Location: IOOBUF_X66_Y54_N30
\hex1top[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iaff|hex1[5]~6_combout\,
	devoe => ww_devoe,
	o => \hex1top[5]~output_o\);

-- Location: IOOBUF_X69_Y54_N30
\hex1top[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \iaff|hex1[6]~7_combout\,
	devoe => ww_devoe,
	o => \hex1top[6]~output_o\);

-- Location: IOOBUF_X60_Y54_N16
\hex1top[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex1top[7]~output_o\);

-- Location: IOOBUF_X78_Y44_N9
\hex2top[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex2top[0]~output_o\);

-- Location: IOOBUF_X66_Y54_N2
\hex2top[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex2top[1]~output_o\);

-- Location: IOOBUF_X69_Y54_N16
\hex2top[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex2top[2]~output_o\);

-- Location: IOOBUF_X78_Y44_N2
\hex2top[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex2top[3]~output_o\);

-- Location: IOOBUF_X78_Y43_N2
\hex2top[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex2top[4]~output_o\);

-- Location: IOOBUF_X78_Y35_N2
\hex2top[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex2top[5]~output_o\);

-- Location: IOOBUF_X78_Y43_N9
\hex2top[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex2top[6]~output_o\);

-- Location: IOOBUF_X66_Y54_N9
\hex2top[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex2top[7]~output_o\);

-- Location: IOOBUF_X78_Y35_N23
\hex3top[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex3top[0]~output_o\);

-- Location: IOOBUF_X78_Y33_N9
\hex3top[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex3top[1]~output_o\);

-- Location: IOOBUF_X78_Y33_N2
\hex3top[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex3top[2]~output_o\);

-- Location: IOOBUF_X69_Y54_N9
\hex3top[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex3top[3]~output_o\);

-- Location: IOOBUF_X78_Y41_N9
\hex3top[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex3top[4]~output_o\);

-- Location: IOOBUF_X78_Y41_N2
\hex3top[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex3top[5]~output_o\);

-- Location: IOOBUF_X78_Y43_N16
\hex3top[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex3top[6]~output_o\);

-- Location: IOOBUF_X78_Y35_N9
\hex3top[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex3top[7]~output_o\);

-- Location: IOOBUF_X78_Y40_N16
\hex4top[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex4top[0]~output_o\);

-- Location: IOOBUF_X78_Y40_N2
\hex4top[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex4top[1]~output_o\);

-- Location: IOOBUF_X78_Y40_N23
\hex4top[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex4top[2]~output_o\);

-- Location: IOOBUF_X78_Y42_N16
\hex4top[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex4top[3]~output_o\);

-- Location: IOOBUF_X78_Y45_N23
\hex4top[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex4top[4]~output_o\);

-- Location: IOOBUF_X78_Y40_N9
\hex4top[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex4top[5]~output_o\);

-- Location: IOOBUF_X78_Y35_N16
\hex4top[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex4top[6]~output_o\);

-- Location: IOOBUF_X78_Y43_N23
\hex4top[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex4top[7]~output_o\);

-- Location: IOOBUF_X78_Y45_N9
\hex5top[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex5top[0]~output_o\);

-- Location: IOOBUF_X78_Y42_N2
\hex5top[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex5top[1]~output_o\);

-- Location: IOOBUF_X78_Y37_N16
\hex5top[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex5top[2]~output_o\);

-- Location: IOOBUF_X78_Y34_N24
\hex5top[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex5top[3]~output_o\);

-- Location: IOOBUF_X78_Y34_N9
\hex5top[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex5top[4]~output_o\);

-- Location: IOOBUF_X78_Y34_N16
\hex5top[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \hex5top[5]~output_o\);

-- Location: IOOBUF_X78_Y34_N2
\hex5top[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex5top[6]~output_o\);

-- Location: IOOBUF_X78_Y37_N9
\hex5top[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex5top[7]~output_o\);

-- Location: IOIBUF_X34_Y0_N29
\clk50~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk50,
	o => \clk50~input_o\);

-- Location: CLKCTRL_G19
\clk50~inputclkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk50~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk50~inputclkctrl_outclk\);

-- Location: LCCOMB_X45_Y51_N4
\iCtlVga|ckdiv2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|ckdiv2~0_combout\ = !\iCtlVga|ckdiv2~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \iCtlVga|ckdiv2~q\,
	combout => \iCtlVga|ckdiv2~0_combout\);

-- Location: LCCOMB_X45_Y50_N24
\iCtlVga|ckdiv2~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|ckdiv2~feeder_combout\ = \iCtlVga|ckdiv2~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|ckdiv2~0_combout\,
	combout => \iCtlVga|ckdiv2~feeder_combout\);

-- Location: IOIBUF_X51_Y54_N29
\reset~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset,
	o => \reset~input_o\);

-- Location: FF_X45_Y50_N25
\iCtlVga|ckdiv2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \iCtlVga|ckdiv2~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|ckdiv2~q\);

-- Location: CLKCTRL_G14
\iCtlVga|ckdiv2~clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \iCtlVga|ckdiv2~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \iCtlVga|ckdiv2~clkctrl_outclk\);

-- Location: LCCOMB_X49_Y36_N6
\iCtlVga|cpth[0]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cpth[0]~10_combout\ = \iCtlVga|cpth\(0) $ (VCC)
-- \iCtlVga|cpth[0]~11\ = CARRY(\iCtlVga|cpth\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(0),
	datad => VCC,
	combout => \iCtlVga|cpth[0]~10_combout\,
	cout => \iCtlVga|cpth[0]~11\);

-- Location: LCCOMB_X49_Y36_N20
\iCtlVga|cpth[7]~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cpth[7]~24_combout\ = (\iCtlVga|cpth\(7) & (!\iCtlVga|cpth[6]~23\)) # (!\iCtlVga|cpth\(7) & ((\iCtlVga|cpth[6]~23\) # (GND)))
-- \iCtlVga|cpth[7]~25\ = CARRY((!\iCtlVga|cpth[6]~23\) # (!\iCtlVga|cpth\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(7),
	datad => VCC,
	cin => \iCtlVga|cpth[6]~23\,
	combout => \iCtlVga|cpth[7]~24_combout\,
	cout => \iCtlVga|cpth[7]~25\);

-- Location: LCCOMB_X49_Y36_N22
\iCtlVga|cpth[8]~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cpth[8]~26_combout\ = (\iCtlVga|cpth\(8) & (\iCtlVga|cpth[7]~25\ $ (GND))) # (!\iCtlVga|cpth\(8) & (!\iCtlVga|cpth[7]~25\ & VCC))
-- \iCtlVga|cpth[8]~27\ = CARRY((\iCtlVga|cpth\(8) & !\iCtlVga|cpth[7]~25\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(8),
	datad => VCC,
	cin => \iCtlVga|cpth[7]~25\,
	combout => \iCtlVga|cpth[8]~26_combout\,
	cout => \iCtlVga|cpth[8]~27\);

-- Location: FF_X49_Y36_N23
\iCtlVga|cpth[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cpth[8]~26_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \iCtlVga|LessThan3~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cpth\(8));

-- Location: LCCOMB_X49_Y36_N24
\iCtlVga|cpth[9]~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cpth[9]~28_combout\ = \iCtlVga|cpth[8]~27\ $ (\iCtlVga|cpth\(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|cpth\(9),
	cin => \iCtlVga|cpth[8]~27\,
	combout => \iCtlVga|cpth[9]~28_combout\);

-- Location: FF_X49_Y36_N25
\iCtlVga|cpth[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cpth[9]~28_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \iCtlVga|LessThan3~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cpth\(9));

-- Location: LCCOMB_X49_Y36_N30
\iCtlVga|LessThan3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan3~0_combout\ = (((!\iCtlVga|cpth\(1) & !\iCtlVga|cpth\(2))) # (!\iCtlVga|cpth\(4))) # (!\iCtlVga|cpth\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(1),
	datab => \iCtlVga|cpth\(3),
	datac => \iCtlVga|cpth\(2),
	datad => \iCtlVga|cpth\(4),
	combout => \iCtlVga|LessThan3~0_combout\);

-- Location: LCCOMB_X49_Y36_N4
\iCtlVga|LessThan3~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan3~1_combout\ = (!\iCtlVga|cpth\(5) & (!\iCtlVga|cpth\(7) & !\iCtlVga|cpth\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cpth\(5),
	datac => \iCtlVga|cpth\(7),
	datad => \iCtlVga|cpth\(6),
	combout => \iCtlVga|LessThan3~1_combout\);

-- Location: LCCOMB_X49_Y36_N26
\iCtlVga|LessThan3~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan3~2_combout\ = (\iCtlVga|cpth\(8) & (\iCtlVga|cpth\(9) & ((!\iCtlVga|LessThan3~1_combout\) # (!\iCtlVga|LessThan3~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(8),
	datab => \iCtlVga|cpth\(9),
	datac => \iCtlVga|LessThan3~0_combout\,
	datad => \iCtlVga|LessThan3~1_combout\,
	combout => \iCtlVga|LessThan3~2_combout\);

-- Location: FF_X49_Y36_N7
\iCtlVga|cpth[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cpth[0]~10_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \iCtlVga|LessThan3~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cpth\(0));

-- Location: LCCOMB_X49_Y36_N8
\iCtlVga|cpth[1]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cpth[1]~12_combout\ = (\iCtlVga|cpth\(1) & (!\iCtlVga|cpth[0]~11\)) # (!\iCtlVga|cpth\(1) & ((\iCtlVga|cpth[0]~11\) # (GND)))
-- \iCtlVga|cpth[1]~13\ = CARRY((!\iCtlVga|cpth[0]~11\) # (!\iCtlVga|cpth\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(1),
	datad => VCC,
	cin => \iCtlVga|cpth[0]~11\,
	combout => \iCtlVga|cpth[1]~12_combout\,
	cout => \iCtlVga|cpth[1]~13\);

-- Location: FF_X49_Y36_N9
\iCtlVga|cpth[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cpth[1]~12_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \iCtlVga|LessThan3~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cpth\(1));

-- Location: LCCOMB_X49_Y36_N10
\iCtlVga|cpth[2]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cpth[2]~14_combout\ = (\iCtlVga|cpth\(2) & (\iCtlVga|cpth[1]~13\ $ (GND))) # (!\iCtlVga|cpth\(2) & (!\iCtlVga|cpth[1]~13\ & VCC))
-- \iCtlVga|cpth[2]~15\ = CARRY((\iCtlVga|cpth\(2) & !\iCtlVga|cpth[1]~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cpth\(2),
	datad => VCC,
	cin => \iCtlVga|cpth[1]~13\,
	combout => \iCtlVga|cpth[2]~14_combout\,
	cout => \iCtlVga|cpth[2]~15\);

-- Location: FF_X49_Y36_N11
\iCtlVga|cpth[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cpth[2]~14_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \iCtlVga|LessThan3~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cpth\(2));

-- Location: LCCOMB_X49_Y36_N12
\iCtlVga|cpth[3]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cpth[3]~16_combout\ = (\iCtlVga|cpth\(3) & (!\iCtlVga|cpth[2]~15\)) # (!\iCtlVga|cpth\(3) & ((\iCtlVga|cpth[2]~15\) # (GND)))
-- \iCtlVga|cpth[3]~17\ = CARRY((!\iCtlVga|cpth[2]~15\) # (!\iCtlVga|cpth\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cpth\(3),
	datad => VCC,
	cin => \iCtlVga|cpth[2]~15\,
	combout => \iCtlVga|cpth[3]~16_combout\,
	cout => \iCtlVga|cpth[3]~17\);

-- Location: FF_X49_Y36_N13
\iCtlVga|cpth[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cpth[3]~16_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \iCtlVga|LessThan3~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cpth\(3));

-- Location: LCCOMB_X49_Y36_N14
\iCtlVga|cpth[4]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cpth[4]~18_combout\ = (\iCtlVga|cpth\(4) & (\iCtlVga|cpth[3]~17\ $ (GND))) # (!\iCtlVga|cpth\(4) & (!\iCtlVga|cpth[3]~17\ & VCC))
-- \iCtlVga|cpth[4]~19\ = CARRY((\iCtlVga|cpth\(4) & !\iCtlVga|cpth[3]~17\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(4),
	datad => VCC,
	cin => \iCtlVga|cpth[3]~17\,
	combout => \iCtlVga|cpth[4]~18_combout\,
	cout => \iCtlVga|cpth[4]~19\);

-- Location: FF_X49_Y36_N15
\iCtlVga|cpth[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cpth[4]~18_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \iCtlVga|LessThan3~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cpth\(4));

-- Location: LCCOMB_X49_Y36_N16
\iCtlVga|cpth[5]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cpth[5]~20_combout\ = (\iCtlVga|cpth\(5) & (!\iCtlVga|cpth[4]~19\)) # (!\iCtlVga|cpth\(5) & ((\iCtlVga|cpth[4]~19\) # (GND)))
-- \iCtlVga|cpth[5]~21\ = CARRY((!\iCtlVga|cpth[4]~19\) # (!\iCtlVga|cpth\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cpth\(5),
	datad => VCC,
	cin => \iCtlVga|cpth[4]~19\,
	combout => \iCtlVga|cpth[5]~20_combout\,
	cout => \iCtlVga|cpth[5]~21\);

-- Location: FF_X49_Y36_N17
\iCtlVga|cpth[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cpth[5]~20_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \iCtlVga|LessThan3~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cpth\(5));

-- Location: LCCOMB_X49_Y36_N18
\iCtlVga|cpth[6]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cpth[6]~22_combout\ = (\iCtlVga|cpth\(6) & (\iCtlVga|cpth[5]~21\ $ (GND))) # (!\iCtlVga|cpth\(6) & (!\iCtlVga|cpth[5]~21\ & VCC))
-- \iCtlVga|cpth[6]~23\ = CARRY((\iCtlVga|cpth\(6) & !\iCtlVga|cpth[5]~21\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cpth\(6),
	datad => VCC,
	cin => \iCtlVga|cpth[5]~21\,
	combout => \iCtlVga|cpth[6]~22_combout\,
	cout => \iCtlVga|cpth[6]~23\);

-- Location: FF_X49_Y36_N19
\iCtlVga|cpth[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cpth[6]~22_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \iCtlVga|LessThan3~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cpth\(6));

-- Location: FF_X49_Y36_N21
\iCtlVga|cpth[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cpth[7]~24_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \iCtlVga|LessThan3~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cpth\(7));

-- Location: LCCOMB_X50_Y36_N30
\iCtlVga|LessThan0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan0~0_combout\ = (((!\iCtlVga|cpth\(3)) # (!\iCtlVga|cpth\(0))) # (!\iCtlVga|cpth\(1))) # (!\iCtlVga|cpth\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(4),
	datab => \iCtlVga|cpth\(1),
	datac => \iCtlVga|cpth\(0),
	datad => \iCtlVga|cpth\(3),
	combout => \iCtlVga|LessThan0~0_combout\);

-- Location: LCCOMB_X50_Y36_N28
\iCtlVga|LessThan0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan0~1_combout\ = ((!\iCtlVga|cpth\(5) & ((\iCtlVga|LessThan0~0_combout\) # (!\iCtlVga|cpth\(2))))) # (!\iCtlVga|cpth\(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|LessThan0~0_combout\,
	datab => \iCtlVga|cpth\(2),
	datac => \iCtlVga|cpth\(5),
	datad => \iCtlVga|cpth\(6),
	combout => \iCtlVga|LessThan0~1_combout\);

-- Location: LCCOMB_X50_Y36_N2
\iCtlVga|LessThan0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan0~2_combout\ = (\iCtlVga|cpth\(7)) # ((\iCtlVga|cpth\(8)) # ((\iCtlVga|cpth\(9)) # (!\iCtlVga|LessThan0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(7),
	datab => \iCtlVga|cpth\(8),
	datac => \iCtlVga|cpth\(9),
	datad => \iCtlVga|LessThan0~1_combout\,
	combout => \iCtlVga|LessThan0~2_combout\);

-- Location: FF_X50_Y36_N3
\iCtlVga|hsync\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|hsync~q\);

-- Location: LCCOMB_X44_Y36_N10
\iCtlVga|Add1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|Add1~0_combout\ = \iCtlVga|cptv\(0) $ (VCC)
-- \iCtlVga|Add1~1\ = CARRY(\iCtlVga|cptv\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(0),
	datad => VCC,
	combout => \iCtlVga|Add1~0_combout\,
	cout => \iCtlVga|Add1~1\);

-- Location: LCCOMB_X44_Y36_N14
\iCtlVga|Add1~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|Add1~4_combout\ = (\iCtlVga|cptv\(2) & (\iCtlVga|Add1~3\ $ (GND))) # (!\iCtlVga|cptv\(2) & (!\iCtlVga|Add1~3\ & VCC))
-- \iCtlVga|Add1~5\ = CARRY((\iCtlVga|cptv\(2) & !\iCtlVga|Add1~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(2),
	datad => VCC,
	cin => \iCtlVga|Add1~3\,
	combout => \iCtlVga|Add1~4_combout\,
	cout => \iCtlVga|Add1~5\);

-- Location: LCCOMB_X44_Y36_N16
\iCtlVga|Add1~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|Add1~6_combout\ = (\iCtlVga|cptv\(3) & (!\iCtlVga|Add1~5\)) # (!\iCtlVga|cptv\(3) & ((\iCtlVga|Add1~5\) # (GND)))
-- \iCtlVga|Add1~7\ = CARRY((!\iCtlVga|Add1~5\) # (!\iCtlVga|cptv\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cptv\(3),
	datad => VCC,
	cin => \iCtlVga|Add1~5\,
	combout => \iCtlVga|Add1~6_combout\,
	cout => \iCtlVga|Add1~7\);

-- Location: LCCOMB_X45_Y36_N24
\iCtlVga|cptv[3]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptv[3]~7_combout\ = (\iCtlVga|LessThan7~2_combout\ & ((\iCtlVga|LessThan3~2_combout\ & (\iCtlVga|Add1~6_combout\)) # (!\iCtlVga|LessThan3~2_combout\ & ((\iCtlVga|cptv\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|Add1~6_combout\,
	datab => \iCtlVga|LessThan7~2_combout\,
	datac => \iCtlVga|cptv\(3),
	datad => \iCtlVga|LessThan3~2_combout\,
	combout => \iCtlVga|cptv[3]~7_combout\);

-- Location: FF_X45_Y36_N25
\iCtlVga|cptv[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cptv[3]~7_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cptv\(3));

-- Location: LCCOMB_X44_Y36_N18
\iCtlVga|Add1~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|Add1~8_combout\ = (\iCtlVga|cptv\(4) & (\iCtlVga|Add1~7\ $ (GND))) # (!\iCtlVga|cptv\(4) & (!\iCtlVga|Add1~7\ & VCC))
-- \iCtlVga|Add1~9\ = CARRY((\iCtlVga|cptv\(4) & !\iCtlVga|Add1~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cptv\(4),
	datad => VCC,
	cin => \iCtlVga|Add1~7\,
	combout => \iCtlVga|Add1~8_combout\,
	cout => \iCtlVga|Add1~9\);

-- Location: LCCOMB_X45_Y36_N26
\iCtlVga|cptv[4]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptv[4]~3_combout\ = (\iCtlVga|LessThan7~2_combout\ & ((\iCtlVga|LessThan3~2_combout\ & (\iCtlVga|Add1~8_combout\)) # (!\iCtlVga|LessThan3~2_combout\ & ((\iCtlVga|cptv\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|Add1~8_combout\,
	datab => \iCtlVga|LessThan7~2_combout\,
	datac => \iCtlVga|cptv\(4),
	datad => \iCtlVga|LessThan3~2_combout\,
	combout => \iCtlVga|cptv[4]~3_combout\);

-- Location: FF_X45_Y36_N27
\iCtlVga|cptv[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cptv[4]~3_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cptv\(4));

-- Location: LCCOMB_X44_Y36_N20
\iCtlVga|Add1~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|Add1~10_combout\ = (\iCtlVga|cptv\(5) & (!\iCtlVga|Add1~9\)) # (!\iCtlVga|cptv\(5) & ((\iCtlVga|Add1~9\) # (GND)))
-- \iCtlVga|Add1~11\ = CARRY((!\iCtlVga|Add1~9\) # (!\iCtlVga|cptv\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cptv\(5),
	datad => VCC,
	cin => \iCtlVga|Add1~9\,
	combout => \iCtlVga|Add1~10_combout\,
	cout => \iCtlVga|Add1~11\);

-- Location: LCCOMB_X45_Y36_N0
\iCtlVga|cptv[5]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptv[5]~2_combout\ = (\iCtlVga|LessThan7~2_combout\ & ((\iCtlVga|LessThan3~2_combout\ & (\iCtlVga|Add1~10_combout\)) # (!\iCtlVga|LessThan3~2_combout\ & ((\iCtlVga|cptv\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|Add1~10_combout\,
	datab => \iCtlVga|LessThan7~2_combout\,
	datac => \iCtlVga|cptv\(5),
	datad => \iCtlVga|LessThan3~2_combout\,
	combout => \iCtlVga|cptv[5]~2_combout\);

-- Location: FF_X45_Y36_N1
\iCtlVga|cptv[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cptv[5]~2_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cptv\(5));

-- Location: LCCOMB_X44_Y36_N22
\iCtlVga|Add1~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|Add1~12_combout\ = (\iCtlVga|cptv\(6) & (\iCtlVga|Add1~11\ $ (GND))) # (!\iCtlVga|cptv\(6) & (!\iCtlVga|Add1~11\ & VCC))
-- \iCtlVga|Add1~13\ = CARRY((\iCtlVga|cptv\(6) & !\iCtlVga|Add1~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cptv\(6),
	datad => VCC,
	cin => \iCtlVga|Add1~11\,
	combout => \iCtlVga|Add1~12_combout\,
	cout => \iCtlVga|Add1~13\);

-- Location: LCCOMB_X46_Y36_N0
\iCtlVga|cptv[6]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptv[6]~6_combout\ = (\iCtlVga|LessThan7~2_combout\ & ((\iCtlVga|LessThan3~2_combout\ & ((\iCtlVga|Add1~12_combout\))) # (!\iCtlVga|LessThan3~2_combout\ & (\iCtlVga|cptv\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|LessThan3~2_combout\,
	datab => \iCtlVga|LessThan7~2_combout\,
	datac => \iCtlVga|cptv\(6),
	datad => \iCtlVga|Add1~12_combout\,
	combout => \iCtlVga|cptv[6]~6_combout\);

-- Location: FF_X46_Y36_N1
\iCtlVga|cptv[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cptv[6]~6_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cptv\(6));

-- Location: LCCOMB_X44_Y36_N24
\iCtlVga|Add1~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|Add1~14_combout\ = (\iCtlVga|cptv\(7) & (!\iCtlVga|Add1~13\)) # (!\iCtlVga|cptv\(7) & ((\iCtlVga|Add1~13\) # (GND)))
-- \iCtlVga|Add1~15\ = CARRY((!\iCtlVga|Add1~13\) # (!\iCtlVga|cptv\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(7),
	datad => VCC,
	cin => \iCtlVga|Add1~13\,
	combout => \iCtlVga|Add1~14_combout\,
	cout => \iCtlVga|Add1~15\);

-- Location: LCCOMB_X46_Y36_N30
\iCtlVga|cptv[7]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptv[7]~5_combout\ = (\iCtlVga|LessThan7~2_combout\ & ((\iCtlVga|LessThan3~2_combout\ & ((\iCtlVga|Add1~14_combout\))) # (!\iCtlVga|LessThan3~2_combout\ & (\iCtlVga|cptv\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|LessThan3~2_combout\,
	datab => \iCtlVga|LessThan7~2_combout\,
	datac => \iCtlVga|cptv\(7),
	datad => \iCtlVga|Add1~14_combout\,
	combout => \iCtlVga|cptv[7]~5_combout\);

-- Location: FF_X46_Y36_N31
\iCtlVga|cptv[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cptv[7]~5_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cptv\(7));

-- Location: LCCOMB_X44_Y36_N26
\iCtlVga|Add1~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|Add1~16_combout\ = (\iCtlVga|cptv\(8) & (\iCtlVga|Add1~15\ $ (GND))) # (!\iCtlVga|cptv\(8) & (!\iCtlVga|Add1~15\ & VCC))
-- \iCtlVga|Add1~17\ = CARRY((\iCtlVga|cptv\(8) & !\iCtlVga|Add1~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(8),
	datad => VCC,
	cin => \iCtlVga|Add1~15\,
	combout => \iCtlVga|Add1~16_combout\,
	cout => \iCtlVga|Add1~17\);

-- Location: LCCOMB_X46_Y36_N28
\iCtlVga|cptv[8]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptv[8]~4_combout\ = (\iCtlVga|LessThan7~2_combout\ & ((\iCtlVga|LessThan3~2_combout\ & ((\iCtlVga|Add1~16_combout\))) # (!\iCtlVga|LessThan3~2_combout\ & (\iCtlVga|cptv\(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|LessThan3~2_combout\,
	datab => \iCtlVga|LessThan7~2_combout\,
	datac => \iCtlVga|cptv\(8),
	datad => \iCtlVga|Add1~16_combout\,
	combout => \iCtlVga|cptv[8]~4_combout\);

-- Location: FF_X46_Y36_N29
\iCtlVga|cptv[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cptv[8]~4_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cptv\(8));

-- Location: LCCOMB_X44_Y36_N28
\iCtlVga|Add1~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|Add1~18_combout\ = \iCtlVga|Add1~17\ $ (\iCtlVga|cptv\(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|cptv\(9),
	cin => \iCtlVga|Add1~17\,
	combout => \iCtlVga|Add1~18_combout\);

-- Location: LCCOMB_X45_Y36_N22
\iCtlVga|cptv[9]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptv[9]~1_combout\ = (\iCtlVga|LessThan7~2_combout\ & ((\iCtlVga|LessThan3~2_combout\ & (\iCtlVga|Add1~18_combout\)) # (!\iCtlVga|LessThan3~2_combout\ & ((\iCtlVga|cptv\(9))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|Add1~18_combout\,
	datab => \iCtlVga|LessThan7~2_combout\,
	datac => \iCtlVga|cptv\(9),
	datad => \iCtlVga|LessThan3~2_combout\,
	combout => \iCtlVga|cptv[9]~1_combout\);

-- Location: FF_X45_Y36_N23
\iCtlVga|cptv[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cptv[9]~1_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cptv\(9));

-- Location: LCCOMB_X46_Y36_N14
\iCtlVga|LessThan7~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan7~0_combout\ = (!\iCtlVga|cptv\(4) & (!\iCtlVga|cptv\(6) & (!\iCtlVga|cptv\(7) & !\iCtlVga|cptv\(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(4),
	datab => \iCtlVga|cptv\(6),
	datac => \iCtlVga|cptv\(7),
	datad => \iCtlVga|cptv\(8),
	combout => \iCtlVga|LessThan7~0_combout\);

-- Location: LCCOMB_X45_Y36_N30
\iCtlVga|LessThan7~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan7~1_combout\ = (((!\iCtlVga|cptv\(1) & !\iCtlVga|cptv\(0))) # (!\iCtlVga|cptv\(2))) # (!\iCtlVga|cptv\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(3),
	datab => \iCtlVga|cptv\(2),
	datac => \iCtlVga|cptv\(1),
	datad => \iCtlVga|cptv\(0),
	combout => \iCtlVga|LessThan7~1_combout\);

-- Location: LCCOMB_X46_Y36_N24
\iCtlVga|LessThan7~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan7~2_combout\ = ((!\iCtlVga|cptv\(5) & (\iCtlVga|LessThan7~0_combout\ & \iCtlVga|LessThan7~1_combout\))) # (!\iCtlVga|cptv\(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(5),
	datab => \iCtlVga|cptv\(9),
	datac => \iCtlVga|LessThan7~0_combout\,
	datad => \iCtlVga|LessThan7~1_combout\,
	combout => \iCtlVga|LessThan7~2_combout\);

-- Location: LCCOMB_X44_Y36_N30
\iCtlVga|cptvmux[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptvmux[0]~1_combout\ = (\iCtlVga|Add1~0_combout\ & \iCtlVga|LessThan7~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|Add1~0_combout\,
	datac => \iCtlVga|LessThan7~2_combout\,
	combout => \iCtlVga|cptvmux[0]~1_combout\);

-- Location: LCCOMB_X44_Y36_N0
\iCtlVga|cptv[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptv[0]~0_combout\ = (\iCtlVga|LessThan3~2_combout\) # (!\iCtlVga|LessThan7~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \iCtlVga|LessThan7~2_combout\,
	datad => \iCtlVga|LessThan3~2_combout\,
	combout => \iCtlVga|cptv[0]~0_combout\);

-- Location: FF_X44_Y36_N31
\iCtlVga|cptv[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cptvmux[0]~1_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \iCtlVga|cptv[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cptv\(0));

-- Location: LCCOMB_X44_Y36_N12
\iCtlVga|Add1~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|Add1~2_combout\ = (\iCtlVga|cptv\(1) & (!\iCtlVga|Add1~1\)) # (!\iCtlVga|cptv\(1) & ((\iCtlVga|Add1~1\) # (GND)))
-- \iCtlVga|Add1~3\ = CARRY((!\iCtlVga|Add1~1\) # (!\iCtlVga|cptv\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(1),
	datad => VCC,
	cin => \iCtlVga|Add1~1\,
	combout => \iCtlVga|Add1~2_combout\,
	cout => \iCtlVga|Add1~3\);

-- Location: LCCOMB_X44_Y36_N6
\iCtlVga|cptvmux[1]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptvmux[1]~0_combout\ = (\iCtlVga|Add1~2_combout\ & \iCtlVga|LessThan7~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|Add1~2_combout\,
	datac => \iCtlVga|LessThan7~2_combout\,
	combout => \iCtlVga|cptvmux[1]~0_combout\);

-- Location: FF_X44_Y36_N7
\iCtlVga|cptv[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cptvmux[1]~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \iCtlVga|cptv[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cptv\(1));

-- Location: LCCOMB_X45_Y36_N2
\iCtlVga|cptv[2]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptv[2]~8_combout\ = (\iCtlVga|LessThan7~2_combout\ & ((\iCtlVga|LessThan3~2_combout\ & (\iCtlVga|Add1~4_combout\)) # (!\iCtlVga|LessThan3~2_combout\ & ((\iCtlVga|cptv\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|Add1~4_combout\,
	datab => \iCtlVga|LessThan7~2_combout\,
	datac => \iCtlVga|cptv\(2),
	datad => \iCtlVga|LessThan3~2_combout\,
	combout => \iCtlVga|cptv[2]~8_combout\);

-- Location: FF_X45_Y36_N3
\iCtlVga|cptv[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|cptv[2]~8_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cptv\(2));

-- Location: LCCOMB_X44_Y36_N4
\iCtlVga|LessThan4~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan4~2_combout\ = (\iCtlVga|cptv\(1)) # ((\iCtlVga|cptv\(9)) # (\iCtlVga|cptv\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(1),
	datab => \iCtlVga|cptv\(9),
	datac => \iCtlVga|cptv\(5),
	combout => \iCtlVga|LessThan4~2_combout\);

-- Location: LCCOMB_X44_Y36_N8
\iCtlVga|LessThan4~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan4~3_combout\ = (\iCtlVga|cptv\(2)) # ((\iCtlVga|LessThan4~2_combout\) # ((\iCtlVga|cptv\(3)) # (!\iCtlVga|LessThan7~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(2),
	datab => \iCtlVga|LessThan4~2_combout\,
	datac => \iCtlVga|LessThan7~0_combout\,
	datad => \iCtlVga|cptv\(3),
	combout => \iCtlVga|LessThan4~3_combout\);

-- Location: FF_X44_Y36_N9
\iCtlVga|vsync\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|vsync~q\);

-- Location: LCCOMB_X50_Y36_N8
\iCtlVga|beamX[2]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[2]~9_cout\ = CARRY(\iCtlVga|cpth\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cpth\(1),
	datad => VCC,
	cout => \iCtlVga|beamX[2]~9_cout\);

-- Location: LCCOMB_X50_Y36_N10
\iCtlVga|beamX[2]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[2]~10_combout\ = (\iCtlVga|cpth\(2) & (\iCtlVga|beamX[2]~9_cout\ & VCC)) # (!\iCtlVga|cpth\(2) & (!\iCtlVga|beamX[2]~9_cout\))
-- \iCtlVga|beamX[2]~11\ = CARRY((!\iCtlVga|cpth\(2) & !\iCtlVga|beamX[2]~9_cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cpth\(2),
	datad => VCC,
	cin => \iCtlVga|beamX[2]~9_cout\,
	combout => \iCtlVga|beamX[2]~10_combout\,
	cout => \iCtlVga|beamX[2]~11\);

-- Location: LCCOMB_X50_Y36_N12
\iCtlVga|beamX[3]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[3]~12_combout\ = (\iCtlVga|cpth\(3) & (\iCtlVga|beamX[2]~11\ $ (GND))) # (!\iCtlVga|cpth\(3) & (!\iCtlVga|beamX[2]~11\ & VCC))
-- \iCtlVga|beamX[3]~13\ = CARRY((\iCtlVga|cpth\(3) & !\iCtlVga|beamX[2]~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(3),
	datad => VCC,
	cin => \iCtlVga|beamX[2]~11\,
	combout => \iCtlVga|beamX[3]~12_combout\,
	cout => \iCtlVga|beamX[3]~13\);

-- Location: LCCOMB_X50_Y36_N14
\iCtlVga|beamX[4]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[4]~14_combout\ = (\iCtlVga|cpth\(4) & (\iCtlVga|beamX[3]~13\ & VCC)) # (!\iCtlVga|cpth\(4) & (!\iCtlVga|beamX[3]~13\))
-- \iCtlVga|beamX[4]~15\ = CARRY((!\iCtlVga|cpth\(4) & !\iCtlVga|beamX[3]~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cpth\(4),
	datad => VCC,
	cin => \iCtlVga|beamX[3]~13\,
	combout => \iCtlVga|beamX[4]~14_combout\,
	cout => \iCtlVga|beamX[4]~15\);

-- Location: LCCOMB_X50_Y36_N16
\iCtlVga|beamX[5]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[5]~16_combout\ = (\iCtlVga|cpth\(5) & ((GND) # (!\iCtlVga|beamX[4]~15\))) # (!\iCtlVga|cpth\(5) & (\iCtlVga|beamX[4]~15\ $ (GND)))
-- \iCtlVga|beamX[5]~17\ = CARRY((\iCtlVga|cpth\(5)) # (!\iCtlVga|beamX[4]~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(5),
	datad => VCC,
	cin => \iCtlVga|beamX[4]~15\,
	combout => \iCtlVga|beamX[5]~16_combout\,
	cout => \iCtlVga|beamX[5]~17\);

-- Location: LCCOMB_X50_Y36_N18
\iCtlVga|beamX[6]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[6]~18_combout\ = (\iCtlVga|cpth\(6) & (\iCtlVga|beamX[5]~17\ & VCC)) # (!\iCtlVga|cpth\(6) & (!\iCtlVga|beamX[5]~17\))
-- \iCtlVga|beamX[6]~19\ = CARRY((!\iCtlVga|cpth\(6) & !\iCtlVga|beamX[5]~17\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cpth\(6),
	datad => VCC,
	cin => \iCtlVga|beamX[5]~17\,
	combout => \iCtlVga|beamX[6]~18_combout\,
	cout => \iCtlVga|beamX[6]~19\);

-- Location: LCCOMB_X50_Y36_N20
\iCtlVga|beamX[7]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[7]~20_combout\ = (\iCtlVga|cpth\(7) & (\iCtlVga|beamX[6]~19\ $ (GND))) # (!\iCtlVga|cpth\(7) & (!\iCtlVga|beamX[6]~19\ & VCC))
-- \iCtlVga|beamX[7]~21\ = CARRY((\iCtlVga|cpth\(7) & !\iCtlVga|beamX[6]~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cpth\(7),
	datad => VCC,
	cin => \iCtlVga|beamX[6]~19\,
	combout => \iCtlVga|beamX[7]~20_combout\,
	cout => \iCtlVga|beamX[7]~21\);

-- Location: LCCOMB_X50_Y36_N22
\iCtlVga|beamX[8]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[8]~22_combout\ = (\iCtlVga|cpth\(8) & (\iCtlVga|beamX[7]~21\ & VCC)) # (!\iCtlVga|cpth\(8) & (!\iCtlVga|beamX[7]~21\))
-- \iCtlVga|beamX[8]~23\ = CARRY((!\iCtlVga|cpth\(8) & !\iCtlVga|beamX[7]~21\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cpth\(8),
	datad => VCC,
	cin => \iCtlVga|beamX[7]~21\,
	combout => \iCtlVga|beamX[8]~22_combout\,
	cout => \iCtlVga|beamX[8]~23\);

-- Location: LCCOMB_X50_Y36_N24
\iCtlVga|beamX[9]~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[9]~24_combout\ = \iCtlVga|cpth\(9) $ (\iCtlVga|beamX[8]~23\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cpth\(9),
	cin => \iCtlVga|beamX[8]~23\,
	combout => \iCtlVga|beamX[9]~24_combout\);

-- Location: FF_X50_Y36_N25
\iCtlVga|beamX[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \iCtlVga|beamX[9]~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamX\(9));

-- Location: FF_X50_Y36_N23
\iCtlVga|beamX[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \iCtlVga|beamX[8]~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamX\(8));

-- Location: LCCOMB_X47_Y38_N22
\mux[0]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux[0]~6_combout\ = (!\reset~input_o\ & !cptpos(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reset~input_o\,
	datad => cptpos(0),
	combout => \mux[0]~6_combout\);

-- Location: LCCOMB_X45_Y50_N4
\UUT_accel|currentState.ST08~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|currentState.ST08~feeder_combout\ = \UUT_accel|Selector14~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|Selector14~0_combout\,
	combout => \UUT_accel|currentState.ST08~feeder_combout\);

-- Location: FF_X45_Y50_N5
\UUT_accel|currentState.ST08\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|currentState.ST08~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.ST08~q\);

-- Location: LCCOMB_X46_Y50_N2
\UUT_accel|currentState.ST01~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|currentState.ST01~feeder_combout\ = VCC

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \UUT_accel|currentState.ST01~feeder_combout\);

-- Location: FF_X46_Y50_N3
\UUT_accel|currentState.ST01\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|currentState.ST01~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.ST01~q\);

-- Location: LCCOMB_X46_Y50_N30
\UUT_accel|Selector1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector1~0_combout\ = ((\UUT_accel|iacc|currentState.stIDLE~q\ & \UUT_accel|currentState.WST01~q\)) # (!\UUT_accel|currentState.ST01~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.stIDLE~q\,
	datab => \UUT_accel|currentState.ST01~q\,
	datad => \UUT_accel|currentState.WST01~q\,
	combout => \UUT_accel|Selector1~0_combout\);

-- Location: FF_X45_Y50_N27
\UUT_accel|currentState.WST01\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|Selector1~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.WST01~q\);

-- Location: LCCOMB_X45_Y50_N26
\UUT_accel|Selector2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector2~0_combout\ = (\UUT_accel|currentState.WST01~q\ & !\UUT_accel|iacc|currentState.stIDLE~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|currentState.WST01~q\,
	datad => \UUT_accel|iacc|currentState.stIDLE~q\,
	combout => \UUT_accel|Selector2~0_combout\);

-- Location: FF_X45_Y50_N19
\UUT_accel|currentState.ST02\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|Selector2~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.ST02~q\);

-- Location: LCCOMB_X46_Y50_N18
\UUT_accel|Selector3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector3~0_combout\ = (\UUT_accel|currentState.ST02~q\) # ((\UUT_accel|currentState.WST02~q\ & \UUT_accel|iacc|currentState.stIDLE~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.WST02~q\,
	datac => \UUT_accel|iacc|currentState.stIDLE~q\,
	datad => \UUT_accel|currentState.ST02~q\,
	combout => \UUT_accel|Selector3~0_combout\);

-- Location: FF_X46_Y50_N31
\UUT_accel|currentState.WST02\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|Selector3~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.WST02~q\);

-- Location: LCCOMB_X46_Y50_N22
\UUT_accel|Selector15~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector15~0_combout\ = (\UUT_accel|currentState.ST08~q\) # ((\UUT_accel|iacc|currentState.stIDLE~q\ & \UUT_accel|currentState.WST08~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.stIDLE~q\,
	datab => \UUT_accel|currentState.ST08~q\,
	datad => \UUT_accel|currentState.WST08~q\,
	combout => \UUT_accel|Selector15~0_combout\);

-- Location: FF_X46_Y50_N9
\UUT_accel|currentState.WST08\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|Selector15~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.WST08~q\);

-- Location: LCCOMB_X46_Y50_N8
\UUT_accel|Selector4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector4~0_combout\ = (\UUT_accel|currentState.WST02~q\ & ((\UUT_accel|currentState.ST03~q\) # ((!\UUT_accel|iacc|currentState.stIDLE~q\)))) # (!\UUT_accel|currentState.WST02~q\ & (\UUT_accel|currentState.WST08~q\ & 
-- ((\UUT_accel|currentState.ST03~q\) # (!\UUT_accel|iacc|currentState.stIDLE~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.WST02~q\,
	datab => \UUT_accel|currentState.ST03~q\,
	datac => \UUT_accel|currentState.WST08~q\,
	datad => \UUT_accel|iacc|currentState.stIDLE~q\,
	combout => \UUT_accel|Selector4~0_combout\);

-- Location: LCCOMB_X46_Y50_N24
\UUT_accel|currentState.ST03~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|currentState.ST03~feeder_combout\ = \UUT_accel|Selector4~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|Selector4~0_combout\,
	combout => \UUT_accel|currentState.ST03~feeder_combout\);

-- Location: FF_X46_Y50_N25
\UUT_accel|currentState.ST03\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|currentState.ST03~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.ST03~q\);

-- Location: LCCOMB_X45_Y50_N28
\UUT_accel|Selector5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector5~0_combout\ = (\UUT_accel|currentState.ST03~q\) # ((\UUT_accel|currentState.WST03~q\ & \UUT_accel|iacc|currentState.stIDLE~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|currentState.ST03~q\,
	datac => \UUT_accel|currentState.WST03~q\,
	datad => \UUT_accel|iacc|currentState.stIDLE~q\,
	combout => \UUT_accel|Selector5~0_combout\);

-- Location: FF_X45_Y50_N29
\UUT_accel|currentState.WST03\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~input_o\,
	d => \UUT_accel|Selector5~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.WST03~q\);

-- Location: LCCOMB_X45_Y50_N2
\UUT_accel|Selector6~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector6~0_combout\ = (!\UUT_accel|iacc|currentState.stIDLE~q\ & \UUT_accel|currentState.WST03~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|iacc|currentState.stIDLE~q\,
	datad => \UUT_accel|currentState.WST03~q\,
	combout => \UUT_accel|Selector6~0_combout\);

-- Location: LCCOMB_X46_Y50_N6
\UUT_accel|currentState.ST04~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|currentState.ST04~feeder_combout\ = \UUT_accel|Selector6~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|Selector6~0_combout\,
	combout => \UUT_accel|currentState.ST04~feeder_combout\);

-- Location: FF_X46_Y50_N7
\UUT_accel|currentState.ST04\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|currentState.ST04~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.ST04~q\);

-- Location: LCCOMB_X45_Y50_N6
\UUT_accel|Selector7~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector7~0_combout\ = (\UUT_accel|currentState.ST04~q\) # ((\UUT_accel|currentState.WST04~q\ & \UUT_accel|iacc|currentState.stIDLE~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.ST04~q\,
	datac => \UUT_accel|currentState.WST04~q\,
	datad => \UUT_accel|iacc|currentState.stIDLE~q\,
	combout => \UUT_accel|Selector7~0_combout\);

-- Location: FF_X45_Y50_N7
\UUT_accel|currentState.WST04\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~input_o\,
	d => \UUT_accel|Selector7~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.WST04~q\);

-- Location: LCCOMB_X45_Y50_N0
\UUT_accel|Selector8~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector8~0_combout\ = (!\UUT_accel|iacc|currentState.stIDLE~q\ & \UUT_accel|currentState.WST04~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|iacc|currentState.stIDLE~q\,
	datad => \UUT_accel|currentState.WST04~q\,
	combout => \UUT_accel|Selector8~0_combout\);

-- Location: FF_X45_Y50_N9
\UUT_accel|currentState.ST05\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|Selector8~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.ST05~q\);

-- Location: LCCOMB_X45_Y50_N10
\UUT_accel|WideOr0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|WideOr0~0_combout\ = (!\UUT_accel|currentState.ST08~q\ & !\UUT_accel|currentState.ST05~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.ST08~q\,
	datab => \UUT_accel|currentState.ST05~q\,
	combout => \UUT_accel|WideOr0~0_combout\);

-- Location: LCCOMB_X45_Y50_N8
\UUT_accel|Selector9~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector9~0_combout\ = (\UUT_accel|currentState.ST05~q\) # ((\UUT_accel|iacc|currentState.stIDLE~q\ & \UUT_accel|currentState.WST05~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.stIDLE~q\,
	datac => \UUT_accel|currentState.ST05~q\,
	datad => \UUT_accel|currentState.WST05~q\,
	combout => \UUT_accel|Selector9~0_combout\);

-- Location: FF_X45_Y50_N11
\UUT_accel|currentState.WST05\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|Selector9~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.WST05~q\);

-- Location: LCCOMB_X45_Y50_N18
\UUT_accel|Selector10~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector10~0_combout\ = (!\UUT_accel|iacc|currentState.stIDLE~q\ & \UUT_accel|currentState.WST05~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|currentState.stIDLE~q\,
	datad => \UUT_accel|currentState.WST05~q\,
	combout => \UUT_accel|Selector10~0_combout\);

-- Location: FF_X46_Y50_N23
\UUT_accel|currentState.ST06\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|Selector10~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.ST06~q\);

-- Location: LCCOMB_X45_Y50_N12
\UUT_accel|Selector11~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector11~0_combout\ = (\UUT_accel|currentState.ST06~q\) # ((\UUT_accel|currentState.WST06~q\ & \UUT_accel|iacc|currentState.stIDLE~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|currentState.ST06~q\,
	datac => \UUT_accel|currentState.WST06~q\,
	datad => \UUT_accel|iacc|currentState.stIDLE~q\,
	combout => \UUT_accel|Selector11~0_combout\);

-- Location: FF_X45_Y50_N13
\UUT_accel|currentState.WST06\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~input_o\,
	d => \UUT_accel|Selector11~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.WST06~q\);

-- Location: LCCOMB_X45_Y50_N16
\UUT_accel|Selector12~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector12~0_combout\ = (!\UUT_accel|iacc|currentState.stIDLE~q\ & \UUT_accel|currentState.WST06~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|iacc|currentState.stIDLE~q\,
	datad => \UUT_accel|currentState.WST06~q\,
	combout => \UUT_accel|Selector12~0_combout\);

-- Location: LCCOMB_X46_Y50_N4
\UUT_accel|currentState.ST07~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|currentState.ST07~feeder_combout\ = \UUT_accel|Selector12~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|Selector12~0_combout\,
	combout => \UUT_accel|currentState.ST07~feeder_combout\);

-- Location: FF_X46_Y50_N5
\UUT_accel|currentState.ST07\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|currentState.ST07~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.ST07~q\);

-- Location: LCCOMB_X46_Y50_N14
\UUT_accel|address[1]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|address[1]~0_combout\ = (\UUT_accel|currentState.ST03~q\) # (\UUT_accel|currentState.ST04~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|currentState.ST03~q\,
	datad => \UUT_accel|currentState.ST04~q\,
	combout => \UUT_accel|address[1]~0_combout\);

-- Location: LCCOMB_X46_Y50_N10
\UUT_accel|iacc|address_mux~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|address_mux~0_combout\ = (\UUT_accel|currentState.ST06~q\) # ((\UUT_accel|currentState.ST07~q\) # ((\UUT_accel|address[1]~0_combout\) # (!\UUT_accel|currentState.ST01~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.ST06~q\,
	datab => \UUT_accel|currentState.ST07~q\,
	datac => \UUT_accel|address[1]~0_combout\,
	datad => \UUT_accel|currentState.ST01~q\,
	combout => \UUT_accel|iacc|address_mux~0_combout\);

-- Location: LCCOMB_X46_Y50_N28
\UUT_accel|iacc|address_reg[7]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|address_reg[7]~0_combout\ = (!\UUT_accel|iacc|currentState.stIDLE~q\ & (((\UUT_accel|currentState.ST02~q\) # (\UUT_accel|iacc|address_mux~0_combout\)) # (!\UUT_accel|WideOr0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|WideOr0~0_combout\,
	datab => \UUT_accel|currentState.ST02~q\,
	datac => \UUT_accel|iacc|currentState.stIDLE~q\,
	datad => \UUT_accel|iacc|address_mux~0_combout\,
	combout => \UUT_accel|iacc|address_reg[7]~0_combout\);

-- Location: LCCOMB_X46_Y42_N12
\UUT_accel|iacc|cpt1Mhz_reg[0]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|cpt1Mhz_reg[0]~8_combout\ = \UUT_accel|iacc|cpt1Mhz_reg\(0) $ (VCC)
-- \UUT_accel|iacc|cpt1Mhz_reg[0]~9\ = CARRY(\UUT_accel|iacc|cpt1Mhz_reg\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|cpt1Mhz_reg\(0),
	datad => VCC,
	combout => \UUT_accel|iacc|cpt1Mhz_reg[0]~8_combout\,
	cout => \UUT_accel|iacc|cpt1Mhz_reg[0]~9\);

-- Location: FF_X46_Y42_N13
\UUT_accel|iacc|cpt1Mhz_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|cpt1Mhz_reg[0]~8_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|cpt1Mhz_reg\(0));

-- Location: LCCOMB_X46_Y42_N14
\UUT_accel|iacc|cpt1Mhz_reg[1]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|cpt1Mhz_reg[1]~10_combout\ = (\UUT_accel|iacc|cpt1Mhz_reg\(1) & (!\UUT_accel|iacc|cpt1Mhz_reg[0]~9\)) # (!\UUT_accel|iacc|cpt1Mhz_reg\(1) & ((\UUT_accel|iacc|cpt1Mhz_reg[0]~9\) # (GND)))
-- \UUT_accel|iacc|cpt1Mhz_reg[1]~11\ = CARRY((!\UUT_accel|iacc|cpt1Mhz_reg[0]~9\) # (!\UUT_accel|iacc|cpt1Mhz_reg\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|cpt1Mhz_reg\(1),
	datad => VCC,
	cin => \UUT_accel|iacc|cpt1Mhz_reg[0]~9\,
	combout => \UUT_accel|iacc|cpt1Mhz_reg[1]~10_combout\,
	cout => \UUT_accel|iacc|cpt1Mhz_reg[1]~11\);

-- Location: FF_X46_Y42_N15
\UUT_accel|iacc|cpt1Mhz_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|cpt1Mhz_reg[1]~10_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|cpt1Mhz_reg\(1));

-- Location: LCCOMB_X46_Y42_N16
\UUT_accel|iacc|cpt1Mhz_reg[2]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|cpt1Mhz_reg[2]~12_combout\ = (\UUT_accel|iacc|cpt1Mhz_reg\(2) & (\UUT_accel|iacc|cpt1Mhz_reg[1]~11\ $ (GND))) # (!\UUT_accel|iacc|cpt1Mhz_reg\(2) & (!\UUT_accel|iacc|cpt1Mhz_reg[1]~11\ & VCC))
-- \UUT_accel|iacc|cpt1Mhz_reg[2]~13\ = CARRY((\UUT_accel|iacc|cpt1Mhz_reg\(2) & !\UUT_accel|iacc|cpt1Mhz_reg[1]~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|cpt1Mhz_reg\(2),
	datad => VCC,
	cin => \UUT_accel|iacc|cpt1Mhz_reg[1]~11\,
	combout => \UUT_accel|iacc|cpt1Mhz_reg[2]~12_combout\,
	cout => \UUT_accel|iacc|cpt1Mhz_reg[2]~13\);

-- Location: FF_X46_Y42_N17
\UUT_accel|iacc|cpt1Mhz_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|cpt1Mhz_reg[2]~12_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|cpt1Mhz_reg\(2));

-- Location: LCCOMB_X46_Y42_N18
\UUT_accel|iacc|cpt1Mhz_reg[3]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|cpt1Mhz_reg[3]~14_combout\ = (\UUT_accel|iacc|cpt1Mhz_reg\(3) & (!\UUT_accel|iacc|cpt1Mhz_reg[2]~13\)) # (!\UUT_accel|iacc|cpt1Mhz_reg\(3) & ((\UUT_accel|iacc|cpt1Mhz_reg[2]~13\) # (GND)))
-- \UUT_accel|iacc|cpt1Mhz_reg[3]~15\ = CARRY((!\UUT_accel|iacc|cpt1Mhz_reg[2]~13\) # (!\UUT_accel|iacc|cpt1Mhz_reg\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|cpt1Mhz_reg\(3),
	datad => VCC,
	cin => \UUT_accel|iacc|cpt1Mhz_reg[2]~13\,
	combout => \UUT_accel|iacc|cpt1Mhz_reg[3]~14_combout\,
	cout => \UUT_accel|iacc|cpt1Mhz_reg[3]~15\);

-- Location: FF_X46_Y42_N19
\UUT_accel|iacc|cpt1Mhz_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|cpt1Mhz_reg[3]~14_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|cpt1Mhz_reg\(3));

-- Location: LCCOMB_X46_Y42_N20
\UUT_accel|iacc|cpt1Mhz_reg[4]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|cpt1Mhz_reg[4]~16_combout\ = (\UUT_accel|iacc|cpt1Mhz_reg\(4) & (\UUT_accel|iacc|cpt1Mhz_reg[3]~15\ $ (GND))) # (!\UUT_accel|iacc|cpt1Mhz_reg\(4) & (!\UUT_accel|iacc|cpt1Mhz_reg[3]~15\ & VCC))
-- \UUT_accel|iacc|cpt1Mhz_reg[4]~17\ = CARRY((\UUT_accel|iacc|cpt1Mhz_reg\(4) & !\UUT_accel|iacc|cpt1Mhz_reg[3]~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|cpt1Mhz_reg\(4),
	datad => VCC,
	cin => \UUT_accel|iacc|cpt1Mhz_reg[3]~15\,
	combout => \UUT_accel|iacc|cpt1Mhz_reg[4]~16_combout\,
	cout => \UUT_accel|iacc|cpt1Mhz_reg[4]~17\);

-- Location: FF_X46_Y42_N21
\UUT_accel|iacc|cpt1Mhz_reg[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|cpt1Mhz_reg[4]~16_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|cpt1Mhz_reg\(4));

-- Location: LCCOMB_X46_Y42_N22
\UUT_accel|iacc|cpt1Mhz_reg[5]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|cpt1Mhz_reg[5]~18_combout\ = (\UUT_accel|iacc|cpt1Mhz_reg\(5) & (!\UUT_accel|iacc|cpt1Mhz_reg[4]~17\)) # (!\UUT_accel|iacc|cpt1Mhz_reg\(5) & ((\UUT_accel|iacc|cpt1Mhz_reg[4]~17\) # (GND)))
-- \UUT_accel|iacc|cpt1Mhz_reg[5]~19\ = CARRY((!\UUT_accel|iacc|cpt1Mhz_reg[4]~17\) # (!\UUT_accel|iacc|cpt1Mhz_reg\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|cpt1Mhz_reg\(5),
	datad => VCC,
	cin => \UUT_accel|iacc|cpt1Mhz_reg[4]~17\,
	combout => \UUT_accel|iacc|cpt1Mhz_reg[5]~18_combout\,
	cout => \UUT_accel|iacc|cpt1Mhz_reg[5]~19\);

-- Location: FF_X46_Y42_N23
\UUT_accel|iacc|cpt1Mhz_reg[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|cpt1Mhz_reg[5]~18_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|cpt1Mhz_reg\(5));

-- Location: LCCOMB_X46_Y42_N24
\UUT_accel|iacc|cpt1Mhz_reg[6]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|cpt1Mhz_reg[6]~20_combout\ = (\UUT_accel|iacc|cpt1Mhz_reg\(6) & (\UUT_accel|iacc|cpt1Mhz_reg[5]~19\ $ (GND))) # (!\UUT_accel|iacc|cpt1Mhz_reg\(6) & (!\UUT_accel|iacc|cpt1Mhz_reg[5]~19\ & VCC))
-- \UUT_accel|iacc|cpt1Mhz_reg[6]~21\ = CARRY((\UUT_accel|iacc|cpt1Mhz_reg\(6) & !\UUT_accel|iacc|cpt1Mhz_reg[5]~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|cpt1Mhz_reg\(6),
	datad => VCC,
	cin => \UUT_accel|iacc|cpt1Mhz_reg[5]~19\,
	combout => \UUT_accel|iacc|cpt1Mhz_reg[6]~20_combout\,
	cout => \UUT_accel|iacc|cpt1Mhz_reg[6]~21\);

-- Location: FF_X46_Y42_N25
\UUT_accel|iacc|cpt1Mhz_reg[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|cpt1Mhz_reg[6]~20_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|cpt1Mhz_reg\(6));

-- Location: LCCOMB_X46_Y42_N26
\UUT_accel|iacc|cpt1Mhz_reg[7]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|cpt1Mhz_reg[7]~22_combout\ = \UUT_accel|iacc|cpt1Mhz_reg\(7) $ (\UUT_accel|iacc|cpt1Mhz_reg[6]~21\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|cpt1Mhz_reg\(7),
	cin => \UUT_accel|iacc|cpt1Mhz_reg[6]~21\,
	combout => \UUT_accel|iacc|cpt1Mhz_reg[7]~22_combout\);

-- Location: FF_X46_Y42_N27
\UUT_accel|iacc|cpt1Mhz_reg[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|cpt1Mhz_reg[7]~22_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sclr => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|cpt1Mhz_reg\(7));

-- Location: LCCOMB_X46_Y42_N30
\UUT_accel|iacc|LessThan0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|LessThan0~1_combout\ = (\UUT_accel|iacc|cpt1Mhz_reg\(5) & \UUT_accel|iacc|cpt1Mhz_reg\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|iacc|cpt1Mhz_reg\(5),
	datad => \UUT_accel|iacc|cpt1Mhz_reg\(4),
	combout => \UUT_accel|iacc|LessThan0~1_combout\);

-- Location: LCCOMB_X46_Y42_N28
\UUT_accel|iacc|LessThan0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|LessThan0~0_combout\ = (\UUT_accel|iacc|cpt1Mhz_reg\(3)) # ((\UUT_accel|iacc|cpt1Mhz_reg\(2)) # ((\UUT_accel|iacc|cpt1Mhz_reg\(0) & \UUT_accel|iacc|cpt1Mhz_reg\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|cpt1Mhz_reg\(0),
	datab => \UUT_accel|iacc|cpt1Mhz_reg\(3),
	datac => \UUT_accel|iacc|cpt1Mhz_reg\(1),
	datad => \UUT_accel|iacc|cpt1Mhz_reg\(2),
	combout => \UUT_accel|iacc|LessThan0~0_combout\);

-- Location: LCCOMB_X46_Y42_N4
\UUT_accel|iacc|LessThan0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|LessThan0~2_combout\ = (\UUT_accel|iacc|cpt1Mhz_reg\(7)) # ((\UUT_accel|iacc|cpt1Mhz_reg\(6)) # ((\UUT_accel|iacc|LessThan0~1_combout\ & \UUT_accel|iacc|LessThan0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|cpt1Mhz_reg\(7),
	datab => \UUT_accel|iacc|cpt1Mhz_reg\(6),
	datac => \UUT_accel|iacc|LessThan0~1_combout\,
	datad => \UUT_accel|iacc|LessThan0~0_combout\,
	combout => \UUT_accel|iacc|LessThan0~2_combout\);

-- Location: LCCOMB_X46_Y50_N16
\UUT_accel|iacc|Selector1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector1~0_combout\ = (\UUT_accel|iacc|address_reg[7]~0_combout\) # ((\UUT_accel|iacc|currentState.stIDLE~q\ & (\UUT_accel|iacc|currentState.st00~q\ & !\UUT_accel|iacc|LessThan0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.stIDLE~q\,
	datab => \UUT_accel|iacc|address_reg[7]~0_combout\,
	datac => \UUT_accel|iacc|currentState.st00~q\,
	datad => \UUT_accel|iacc|LessThan0~2_combout\,
	combout => \UUT_accel|iacc|Selector1~0_combout\);

-- Location: FF_X46_Y50_N17
\UUT_accel|iacc|currentState.st00\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|Selector1~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st00~q\);

-- Location: LCCOMB_X46_Y46_N20
\UUT_accel|iacc|currentState.st01~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st01~feeder_combout\ = \UUT_accel|iacc|currentState.st00~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st00~q\,
	combout => \UUT_accel|iacc|currentState.st01~feeder_combout\);

-- Location: FF_X46_Y46_N21
\UUT_accel|iacc|currentState.st01\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st01~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st01~q\);

-- Location: LCCOMB_X47_Y42_N14
\UUT_accel|iacc|currentState.st02~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st02~feeder_combout\ = \UUT_accel|iacc|currentState.st01~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st01~q\,
	combout => \UUT_accel|iacc|currentState.st02~feeder_combout\);

-- Location: FF_X47_Y42_N15
\UUT_accel|iacc|currentState.st02\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st02~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st02~q\);

-- Location: LCCOMB_X45_Y42_N6
\UUT_accel|iacc|currentState.st03~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st03~feeder_combout\ = \UUT_accel|iacc|currentState.st02~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st02~q\,
	combout => \UUT_accel|iacc|currentState.st03~feeder_combout\);

-- Location: FF_X45_Y42_N7
\UUT_accel|iacc|currentState.st03\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st03~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st03~q\);

-- Location: LCCOMB_X45_Y42_N4
\UUT_accel|iacc|currentState.st04~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st04~feeder_combout\ = \UUT_accel|iacc|currentState.st03~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st03~q\,
	combout => \UUT_accel|iacc|currentState.st04~feeder_combout\);

-- Location: FF_X45_Y42_N5
\UUT_accel|iacc|currentState.st04\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st04~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st04~q\);

-- Location: FF_X45_Y42_N13
\UUT_accel|iacc|currentState.st05\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|iacc|currentState.st04~q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st05~q\);

-- Location: LCCOMB_X46_Y42_N2
\UUT_accel|iacc|currentState.st06~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st06~feeder_combout\ = \UUT_accel|iacc|currentState.st05~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st05~q\,
	combout => \UUT_accel|iacc|currentState.st06~feeder_combout\);

-- Location: FF_X46_Y42_N3
\UUT_accel|iacc|currentState.st06\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st06~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st06~q\);

-- Location: LCCOMB_X45_Y42_N22
\UUT_accel|iacc|currentState.st07~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st07~feeder_combout\ = \UUT_accel|iacc|currentState.st06~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st06~q\,
	combout => \UUT_accel|iacc|currentState.st07~feeder_combout\);

-- Location: FF_X45_Y42_N23
\UUT_accel|iacc|currentState.st07\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st07~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st07~q\);

-- Location: FF_X45_Y42_N17
\UUT_accel|iacc|currentState.st08\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|iacc|currentState.st07~q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st08~q\);

-- Location: LCCOMB_X45_Y42_N10
\UUT_accel|iacc|currentState.st09~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st09~feeder_combout\ = \UUT_accel|iacc|currentState.st08~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st08~q\,
	combout => \UUT_accel|iacc|currentState.st09~feeder_combout\);

-- Location: FF_X45_Y42_N11
\UUT_accel|iacc|currentState.st09\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st09~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st09~q\);

-- Location: LCCOMB_X45_Y42_N20
\UUT_accel|iacc|currentState.st10~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st10~feeder_combout\ = \UUT_accel|iacc|currentState.st09~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st09~q\,
	combout => \UUT_accel|iacc|currentState.st10~feeder_combout\);

-- Location: FF_X45_Y42_N21
\UUT_accel|iacc|currentState.st10\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st10~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st10~q\);

-- Location: LCCOMB_X47_Y42_N2
\UUT_accel|iacc|currentState.st11~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st11~feeder_combout\ = \UUT_accel|iacc|currentState.st10~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st10~q\,
	combout => \UUT_accel|iacc|currentState.st11~feeder_combout\);

-- Location: FF_X47_Y42_N3
\UUT_accel|iacc|currentState.st11\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st11~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st11~q\);

-- Location: LCCOMB_X47_Y42_N8
\UUT_accel|iacc|currentState.st12~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st12~feeder_combout\ = \UUT_accel|iacc|currentState.st11~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st11~q\,
	combout => \UUT_accel|iacc|currentState.st12~feeder_combout\);

-- Location: FF_X47_Y42_N9
\UUT_accel|iacc|currentState.st12\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st12~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st12~q\);

-- Location: LCCOMB_X45_Y42_N8
\UUT_accel|iacc|currentState.st13~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st13~feeder_combout\ = \UUT_accel|iacc|currentState.st12~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st12~q\,
	combout => \UUT_accel|iacc|currentState.st13~feeder_combout\);

-- Location: FF_X45_Y42_N9
\UUT_accel|iacc|currentState.st13\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st13~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st13~q\);

-- Location: FF_X47_Y42_N7
\UUT_accel|iacc|currentState.st14\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|iacc|currentState.st13~q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st14~q\);

-- Location: LCCOMB_X47_Y42_N22
\UUT_accel|iacc|currentState.st15~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st15~feeder_combout\ = \UUT_accel|iacc|currentState.st14~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st14~q\,
	combout => \UUT_accel|iacc|currentState.st15~feeder_combout\);

-- Location: FF_X47_Y42_N23
\UUT_accel|iacc|currentState.st15\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st15~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st15~q\);

-- Location: FF_X47_Y42_N13
\UUT_accel|iacc|currentState.st16\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|iacc|currentState.st15~q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st16~q\);

-- Location: LCCOMB_X47_Y42_N26
\UUT_accel|iacc|currentState.st17~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st17~feeder_combout\ = \UUT_accel|iacc|currentState.st16~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st16~q\,
	combout => \UUT_accel|iacc|currentState.st17~feeder_combout\);

-- Location: FF_X47_Y42_N27
\UUT_accel|iacc|currentState.st17\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st17~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st17~q\);

-- Location: FF_X47_Y42_N25
\UUT_accel|iacc|currentState.st18\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|iacc|currentState.st17~q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st18~q\);

-- Location: LCCOMB_X47_Y42_N28
\UUT_accel|iacc|currentState.st19~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st19~feeder_combout\ = \UUT_accel|iacc|currentState.st18~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st18~q\,
	combout => \UUT_accel|iacc|currentState.st19~feeder_combout\);

-- Location: FF_X47_Y42_N29
\UUT_accel|iacc|currentState.st19\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st19~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st19~q\);

-- Location: LCCOMB_X46_Y42_N0
\UUT_accel|iacc|currentState.st20~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st20~feeder_combout\ = \UUT_accel|iacc|currentState.st19~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st19~q\,
	combout => \UUT_accel|iacc|currentState.st20~feeder_combout\);

-- Location: FF_X46_Y42_N1
\UUT_accel|iacc|currentState.st20\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st20~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st20~q\);

-- Location: LCCOMB_X45_Y42_N26
\UUT_accel|iacc|currentState.st21~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st21~feeder_combout\ = \UUT_accel|iacc|currentState.st20~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st20~q\,
	combout => \UUT_accel|iacc|currentState.st21~feeder_combout\);

-- Location: FF_X45_Y42_N27
\UUT_accel|iacc|currentState.st21\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st21~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st21~q\);

-- Location: LCCOMB_X45_Y42_N0
\UUT_accel|iacc|currentState.st22~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st22~feeder_combout\ = \UUT_accel|iacc|currentState.st21~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|iacc|currentState.st21~q\,
	combout => \UUT_accel|iacc|currentState.st22~feeder_combout\);

-- Location: FF_X45_Y42_N1
\UUT_accel|iacc|currentState.st22\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st22~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st22~q\);

-- Location: LCCOMB_X46_Y42_N6
\UUT_accel|iacc|currentState.st23~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st23~feeder_combout\ = \UUT_accel|iacc|currentState.st22~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|iacc|currentState.st22~q\,
	combout => \UUT_accel|iacc|currentState.st23~feeder_combout\);

-- Location: FF_X46_Y42_N7
\UUT_accel|iacc|currentState.st23\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st23~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st23~q\);

-- Location: LCCOMB_X46_Y42_N10
\UUT_accel|iacc|currentState.st24~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st24~feeder_combout\ = \UUT_accel|iacc|currentState.st23~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st23~q\,
	combout => \UUT_accel|iacc|currentState.st24~feeder_combout\);

-- Location: FF_X46_Y42_N11
\UUT_accel|iacc|currentState.st24\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st24~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st24~q\);

-- Location: LCCOMB_X47_Y42_N10
\UUT_accel|iacc|currentState.st25~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st25~feeder_combout\ = \UUT_accel|iacc|currentState.st24~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st24~q\,
	combout => \UUT_accel|iacc|currentState.st25~feeder_combout\);

-- Location: FF_X47_Y42_N11
\UUT_accel|iacc|currentState.st25\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st25~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st25~q\);

-- Location: LCCOMB_X47_Y42_N4
\UUT_accel|iacc|currentState.st26~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st26~feeder_combout\ = \UUT_accel|iacc|currentState.st25~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st25~q\,
	combout => \UUT_accel|iacc|currentState.st26~feeder_combout\);

-- Location: FF_X47_Y42_N5
\UUT_accel|iacc|currentState.st26\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st26~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st26~q\);

-- Location: LCCOMB_X47_Y42_N30
\UUT_accel|iacc|currentState.st27~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st27~feeder_combout\ = \UUT_accel|iacc|currentState.st26~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|iacc|currentState.st26~q\,
	combout => \UUT_accel|iacc|currentState.st27~feeder_combout\);

-- Location: FF_X47_Y42_N31
\UUT_accel|iacc|currentState.st27\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st27~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st27~q\);

-- Location: FF_X47_Y42_N19
\UUT_accel|iacc|currentState.st28\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|iacc|currentState.st27~q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st28~q\);

-- Location: LCCOMB_X47_Y42_N16
\UUT_accel|iacc|currentState.st29~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st29~feeder_combout\ = \UUT_accel|iacc|currentState.st28~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st28~q\,
	combout => \UUT_accel|iacc|currentState.st29~feeder_combout\);

-- Location: FF_X47_Y42_N17
\UUT_accel|iacc|currentState.st29\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st29~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st29~q\);

-- Location: LCCOMB_X47_Y42_N20
\UUT_accel|iacc|currentState.st30~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st30~feeder_combout\ = \UUT_accel|iacc|currentState.st29~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st29~q\,
	combout => \UUT_accel|iacc|currentState.st30~feeder_combout\);

-- Location: FF_X47_Y42_N21
\UUT_accel|iacc|currentState.st30\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st30~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st30~q\);

-- Location: FF_X47_Y39_N25
\UUT_accel|iacc|currentState.st31\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|iacc|currentState.st30~q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st31~q\);

-- Location: LCCOMB_X45_Y42_N18
\UUT_accel|iacc|currentState.st32~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st32~feeder_combout\ = \UUT_accel|iacc|currentState.st31~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st31~q\,
	combout => \UUT_accel|iacc|currentState.st32~feeder_combout\);

-- Location: FF_X45_Y42_N19
\UUT_accel|iacc|currentState.st32\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st32~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st32~q\);

-- Location: LCCOMB_X45_Y42_N14
\UUT_accel|iacc|currentState.st33~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st33~feeder_combout\ = \UUT_accel|iacc|currentState.st32~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st32~q\,
	combout => \UUT_accel|iacc|currentState.st33~feeder_combout\);

-- Location: FF_X45_Y42_N15
\UUT_accel|iacc|currentState.st33\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st33~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st33~q\);

-- Location: LCCOMB_X45_Y42_N28
\UUT_accel|iacc|currentState.st34~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st34~feeder_combout\ = \UUT_accel|iacc|currentState.st33~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|iacc|currentState.st33~q\,
	combout => \UUT_accel|iacc|currentState.st34~feeder_combout\);

-- Location: FF_X45_Y42_N29
\UUT_accel|iacc|currentState.st34\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st34~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st34~q\);

-- Location: LCCOMB_X46_Y42_N8
\UUT_accel|iacc|currentState.st35~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st35~feeder_combout\ = \UUT_accel|iacc|currentState.st34~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st34~q\,
	combout => \UUT_accel|iacc|currentState.st35~feeder_combout\);

-- Location: FF_X46_Y42_N9
\UUT_accel|iacc|currentState.st35\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st35~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st35~q\);

-- Location: LCCOMB_X45_Y50_N30
\UUT_accel|iacc|Selector0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector0~0_combout\ = (!\UUT_accel|currentState.ST02~q\ & (\UUT_accel|WideOr0~0_combout\ & (!\UUT_accel|iacc|currentState.stIDLE~q\ & !\UUT_accel|iacc|address_mux~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.ST02~q\,
	datab => \UUT_accel|WideOr0~0_combout\,
	datac => \UUT_accel|iacc|currentState.stIDLE~q\,
	datad => \UUT_accel|iacc|address_mux~0_combout\,
	combout => \UUT_accel|iacc|Selector0~0_combout\);

-- Location: LCCOMB_X45_Y50_N22
\UUT_accel|iacc|Selector0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector0~1_combout\ = (!\UUT_accel|iacc|Selector0~0_combout\ & ((!\UUT_accel|iacc|LessThan0~2_combout\) # (!\UUT_accel|iacc|currentState.st35~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|currentState.st35~q\,
	datac => \UUT_accel|iacc|Selector0~0_combout\,
	datad => \UUT_accel|iacc|LessThan0~2_combout\,
	combout => \UUT_accel|iacc|Selector0~1_combout\);

-- Location: FF_X45_Y50_N23
\UUT_accel|iacc|currentState.stIDLE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|Selector0~1_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.stIDLE~q\);

-- Location: LCCOMB_X45_Y50_N20
\UUT_accel|Selector13~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector13~0_combout\ = (\UUT_accel|currentState.ST07~q\) # ((\UUT_accel|currentState.WST07~q\ & \UUT_accel|iacc|currentState.stIDLE~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.ST07~q\,
	datac => \UUT_accel|currentState.WST07~q\,
	datad => \UUT_accel|iacc|currentState.stIDLE~q\,
	combout => \UUT_accel|Selector13~0_combout\);

-- Location: FF_X45_Y50_N21
\UUT_accel|currentState.WST07\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~input_o\,
	d => \UUT_accel|Selector13~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.WST07~q\);

-- Location: LCCOMB_X45_Y50_N14
\UUT_accel|Selector14~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector14~0_combout\ = (!\UUT_accel|iacc|currentState.stIDLE~q\ & \UUT_accel|currentState.WST07~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|iacc|currentState.stIDLE~q\,
	datad => \UUT_accel|currentState.WST07~q\,
	combout => \UUT_accel|Selector14~0_combout\);

-- Location: CLKCTRL_G12
\UUT_accel|Selector14~0clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \UUT_accel|Selector14~0clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \UUT_accel|Selector14~0clkctrl_outclk\);

-- Location: IOIBUF_X38_Y0_N22
\SPI_DI~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SPI_DI,
	o => \SPI_DI~input_o\);

-- Location: LCCOMB_X49_Y39_N26
\UUT_accel|iacc|result_mux[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|result_mux[0]~0_combout\ = (\UUT_accel|iacc|currentState.st33~q\ & (\SPI_DI~input_o\)) # (!\UUT_accel|iacc|currentState.st33~q\ & ((\UUT_accel|iacc|result_reg[0]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SPI_DI~input_o\,
	datac => \UUT_accel|iacc|result_reg[0]~reg0_q\,
	datad => \UUT_accel|iacc|currentState.st33~q\,
	combout => \UUT_accel|iacc|result_mux[0]~0_combout\);

-- Location: FF_X49_Y39_N27
\UUT_accel|iacc|result_reg[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|result_mux[0]~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|result_reg[0]~reg0_q\);

-- Location: LCCOMB_X45_Y39_N0
\UUT_accel|resY2[0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY2\(0) = (GLOBAL(\UUT_accel|Selector14~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[0]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector14~0clkctrl_outclk\) & (\UUT_accel|resY2\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY2\(0),
	datac => \UUT_accel|Selector14~0clkctrl_outclk\,
	datad => \UUT_accel|iacc|result_reg[0]~reg0_q\,
	combout => \UUT_accel|resY2\(0));

-- Location: LCCOMB_X47_Y39_N2
\UUT_accel|iacc|result_mux[1]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|result_mux[1]~5_combout\ = (\UUT_accel|iacc|currentState.st31~q\ & (\SPI_DI~input_o\)) # (!\UUT_accel|iacc|currentState.st31~q\ & ((\UUT_accel|iacc|result_reg[1]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SPI_DI~input_o\,
	datac => \UUT_accel|iacc|result_reg[1]~reg0_q\,
	datad => \UUT_accel|iacc|currentState.st31~q\,
	combout => \UUT_accel|iacc|result_mux[1]~5_combout\);

-- Location: FF_X47_Y39_N3
\UUT_accel|iacc|result_reg[1]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|result_mux[1]~5_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|result_reg[1]~reg0_q\);

-- Location: LCCOMB_X47_Y39_N26
\UUT_accel|resY2[1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY2\(1) = (GLOBAL(\UUT_accel|Selector14~0clkctrl_outclk\) & (\UUT_accel|iacc|result_reg[1]~reg0_q\)) # (!GLOBAL(\UUT_accel|Selector14~0clkctrl_outclk\) & ((\UUT_accel|resY2\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|result_reg[1]~reg0_q\,
	datac => \UUT_accel|resY2\(1),
	datad => \UUT_accel|Selector14~0clkctrl_outclk\,
	combout => \UUT_accel|resY2\(1));

-- Location: LCCOMB_X45_Y39_N2
\UUT_accel|iacc|result_mux[5]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|result_mux[5]~3_combout\ = (\UUT_accel|iacc|currentState.st23~q\ & (\SPI_DI~input_o\)) # (!\UUT_accel|iacc|currentState.st23~q\ & ((\UUT_accel|iacc|result_reg[5]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SPI_DI~input_o\,
	datac => \UUT_accel|iacc|result_reg[5]~reg0_q\,
	datad => \UUT_accel|iacc|currentState.st23~q\,
	combout => \UUT_accel|iacc|result_mux[5]~3_combout\);

-- Location: FF_X45_Y39_N3
\UUT_accel|iacc|result_reg[5]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|result_mux[5]~3_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|result_reg[5]~reg0_q\);

-- Location: CLKCTRL_G11
\UUT_accel|Selector12~0clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \UUT_accel|Selector12~0clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \UUT_accel|Selector12~0clkctrl_outclk\);

-- Location: LCCOMB_X45_Y39_N4
\UUT_accel|resY1[5]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY1\(5) = (GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & (\UUT_accel|iacc|result_reg[5]~reg0_q\)) # (!GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & ((\UUT_accel|resY1\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|result_reg[5]~reg0_q\,
	datac => \UUT_accel|resY1\(5),
	datad => \UUT_accel|Selector12~0clkctrl_outclk\,
	combout => \UUT_accel|resY1\(5));

-- Location: LCCOMB_X47_Y40_N30
\UUT_accel|iacc|result_mux[4]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|result_mux[4]~4_combout\ = (\UUT_accel|iacc|currentState.st25~q\ & (\SPI_DI~input_o\)) # (!\UUT_accel|iacc|currentState.st25~q\ & ((\UUT_accel|iacc|result_reg[4]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SPI_DI~input_o\,
	datac => \UUT_accel|iacc|result_reg[4]~reg0_q\,
	datad => \UUT_accel|iacc|currentState.st25~q\,
	combout => \UUT_accel|iacc|result_mux[4]~4_combout\);

-- Location: FF_X47_Y40_N31
\UUT_accel|iacc|result_reg[4]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|result_mux[4]~4_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|result_reg[4]~reg0_q\);

-- Location: LCCOMB_X47_Y40_N18
\UUT_accel|resY1[4]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY1\(4) = (GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & (\UUT_accel|iacc|result_reg[4]~reg0_q\)) # (!GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & ((\UUT_accel|resY1\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|result_reg[4]~reg0_q\,
	datac => \UUT_accel|Selector12~0clkctrl_outclk\,
	datad => \UUT_accel|resY1\(4),
	combout => \UUT_accel|resY1\(4));

-- Location: LCCOMB_X49_Y40_N20
\UUT_accel|iacc|result_mux[6]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|result_mux[6]~2_combout\ = (\UUT_accel|iacc|currentState.st21~q\ & (\SPI_DI~input_o\)) # (!\UUT_accel|iacc|currentState.st21~q\ & ((\UUT_accel|iacc|result_reg[6]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SPI_DI~input_o\,
	datac => \UUT_accel|iacc|result_reg[6]~reg0_q\,
	datad => \UUT_accel|iacc|currentState.st21~q\,
	combout => \UUT_accel|iacc|result_mux[6]~2_combout\);

-- Location: FF_X49_Y40_N21
\UUT_accel|iacc|result_reg[6]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|result_mux[6]~2_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|result_reg[6]~reg0_q\);

-- Location: LCCOMB_X46_Y40_N26
\UUT_accel|resY1[6]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY1\(6) = (GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[6]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & (\UUT_accel|resY1\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(6),
	datac => \UUT_accel|Selector12~0clkctrl_outclk\,
	datad => \UUT_accel|iacc|result_reg[6]~reg0_q\,
	combout => \UUT_accel|resY1\(6));

-- Location: LCCOMB_X47_Y40_N20
\UUT_accel|iacc|result_mux[7]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|result_mux[7]~1_combout\ = (\UUT_accel|iacc|currentState.st19~q\ & (\SPI_DI~input_o\)) # (!\UUT_accel|iacc|currentState.st19~q\ & ((\UUT_accel|iacc|result_reg[7]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st19~q\,
	datab => \SPI_DI~input_o\,
	datac => \UUT_accel|iacc|result_reg[7]~reg0_q\,
	combout => \UUT_accel|iacc|result_mux[7]~1_combout\);

-- Location: FF_X46_Y40_N5
\UUT_accel|iacc|result_reg[7]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|iacc|result_mux[7]~1_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|result_reg[7]~reg0_q\);

-- Location: LCCOMB_X46_Y40_N6
\UUT_accel|resY1[7]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY1\(7) = (GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[7]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & (\UUT_accel|resY1\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(7),
	datac => \UUT_accel|iacc|result_reg[7]~reg0_q\,
	datad => \UUT_accel|Selector12~0clkctrl_outclk\,
	combout => \UUT_accel|resY1\(7));

-- Location: LCCOMB_X47_Y40_N28
\Add8~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add8~0_combout\ = (\UUT_accel|resY1\(5)) # ((\UUT_accel|resY1\(4)) # ((\UUT_accel|resY1\(6)) # (\UUT_accel|resY1\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(5),
	datab => \UUT_accel|resY1\(4),
	datac => \UUT_accel|resY1\(6),
	datad => \UUT_accel|resY1\(7),
	combout => \Add8~0_combout\);

-- Location: LCCOMB_X46_Y40_N4
\Add8~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add8~1_combout\ = (\UUT_accel|resY1\(6)) # ((\UUT_accel|resY1\(4)) # (\UUT_accel|resY1\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(6),
	datab => \UUT_accel|resY1\(4),
	datad => \UUT_accel|resY1\(5),
	combout => \Add8~1_combout\);

-- Location: LCCOMB_X45_Y40_N4
\Add8~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add8~2_combout\ = \UUT_accel|resY2\(0) $ (((\UUT_accel|resY1\(7)) # (\Add8~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(7),
	datac => \UUT_accel|resY2\(0),
	datad => \Add8~1_combout\,
	combout => \Add8~2_combout\);

-- Location: LCCOMB_X46_Y38_N6
\Add4~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add4~1_combout\ = cptpos(3) $ (((cptpos(0) & (cptpos(1) & cptpos(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(0),
	datab => cptpos(1),
	datac => cptpos(3),
	datad => cptpos(2),
	combout => \Add4~1_combout\);

-- Location: FF_X46_Y38_N7
\cptpos[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \Add4~1_combout\,
	sclr => \reset~input_o\,
	ena => \cptpos[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cptpos(3));

-- Location: LCCOMB_X44_Y38_N26
\muxposY[8]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[8]~9_combout\ = (cptpos(1) & (cptpos(3) & ((cptpos(2)) # (!cptpos(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(0),
	datac => cptpos(3),
	datad => cptpos(2),
	combout => \muxposY[8]~9_combout\);

-- Location: LCCOMB_X45_Y38_N2
\muxposY[7]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[7]~1_combout\ = (cptpos(1) & ((cptpos(2) & (!cptpos(3))) # (!cptpos(2) & ((cptpos(0)))))) # (!cptpos(1) & ((cptpos(3) & (cptpos(2))) # (!cptpos(3) & ((!cptpos(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101001110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(3),
	datac => cptpos(2),
	datad => cptpos(0),
	combout => \muxposY[7]~1_combout\);

-- Location: LCCOMB_X45_Y40_N8
\Add8~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add8~4_combout\ = \UUT_accel|resY1\(7) $ (((\UUT_accel|resY1\(6)) # ((\UUT_accel|resY1\(5)) # (\UUT_accel|resY1\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(7),
	datab => \UUT_accel|resY1\(6),
	datac => \UUT_accel|resY1\(5),
	datad => \UUT_accel|resY1\(4),
	combout => \Add8~4_combout\);

-- Location: LCCOMB_X45_Y40_N6
\Add8~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add8~3_combout\ = \UUT_accel|resY1\(6) $ (((\UUT_accel|resY1\(5)) # (\UUT_accel|resY1\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY1\(6),
	datac => \UUT_accel|resY1\(5),
	datad => \UUT_accel|resY1\(4),
	combout => \Add8~3_combout\);

-- Location: LCCOMB_X44_Y38_N0
\muxposY[6]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[6]~2_combout\ = (cptpos(0) & ((cptpos(3) $ (cptpos(2))))) # (!cptpos(0) & ((cptpos(3) & (!cptpos(1) & cptpos(2))) # (!cptpos(3) & ((!cptpos(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110011000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(0),
	datac => cptpos(3),
	datad => cptpos(2),
	combout => \muxposY[6]~2_combout\);

-- Location: LCCOMB_X45_Y40_N30
\Add8~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add8~7_combout\ = \UUT_accel|resY1\(5) $ (\UUT_accel|resY1\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|resY1\(5),
	datad => \UUT_accel|resY1\(4),
	combout => \Add8~7_combout\);

-- Location: LCCOMB_X45_Y38_N24
\muxposY[5]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[5]~3_combout\ = (cptpos(0) & ((cptpos(3)) # (cptpos(1) $ (!cptpos(2))))) # (!cptpos(0) & ((cptpos(2) & (!cptpos(1))) # (!cptpos(2) & ((cptpos(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(0),
	datab => cptpos(1),
	datac => cptpos(2),
	datad => cptpos(3),
	combout => \muxposY[5]~3_combout\);

-- Location: LCCOMB_X45_Y38_N28
\muxposY[4]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[4]~4_combout\ = (cptpos(1) & (cptpos(3) $ (((!cptpos(2)) # (!cptpos(0)))))) # (!cptpos(1) & ((cptpos(3) & (cptpos(0))) # (!cptpos(3) & ((cptpos(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010001111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(0),
	datac => cptpos(2),
	datad => cptpos(3),
	combout => \muxposY[4]~4_combout\);

-- Location: LCCOMB_X45_Y38_N26
\muxposY[3]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[3]~5_combout\ = (cptpos(0) & ((cptpos(1) $ (!cptpos(2))) # (!cptpos(3)))) # (!cptpos(0) & (((cptpos(2) & !cptpos(3))) # (!cptpos(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(0),
	datac => cptpos(2),
	datad => cptpos(3),
	combout => \muxposY[3]~5_combout\);

-- Location: LCCOMB_X49_Y40_N26
\UUT_accel|iacc|result_mux[3]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|result_mux[3]~6_combout\ = (\UUT_accel|iacc|currentState.st27~q\ & (\SPI_DI~input_o\)) # (!\UUT_accel|iacc|currentState.st27~q\ & ((\UUT_accel|iacc|result_reg[3]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SPI_DI~input_o\,
	datac => \UUT_accel|iacc|result_reg[3]~reg0_q\,
	datad => \UUT_accel|iacc|currentState.st27~q\,
	combout => \UUT_accel|iacc|result_mux[3]~6_combout\);

-- Location: FF_X49_Y40_N27
\UUT_accel|iacc|result_reg[3]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|result_mux[3]~6_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|result_reg[3]~reg0_q\);

-- Location: LCCOMB_X47_Y40_N24
\UUT_accel|resY1[3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY1\(3) = (GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[3]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & (\UUT_accel|resY1\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY1\(3),
	datac => \UUT_accel|Selector12~0clkctrl_outclk\,
	datad => \UUT_accel|iacc|result_reg[3]~reg0_q\,
	combout => \UUT_accel|resY1\(3));

-- Location: LCCOMB_X45_Y38_N4
\muxposY[2]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[2]~6_combout\ = (cptpos(0) & (!cptpos(3) & ((cptpos(1)) # (!cptpos(2))))) # (!cptpos(0) & ((cptpos(1) & (!cptpos(2))) # (!cptpos(1) & (cptpos(2) & cptpos(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001010001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(0),
	datac => cptpos(2),
	datad => cptpos(3),
	combout => \muxposY[2]~6_combout\);

-- Location: LCCOMB_X47_Y39_N0
\UUT_accel|iacc|result_mux[2]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|result_mux[2]~7_combout\ = (\UUT_accel|iacc|currentState.st29~q\ & (\SPI_DI~input_o\)) # (!\UUT_accel|iacc|currentState.st29~q\ & ((\UUT_accel|iacc|result_reg[2]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SPI_DI~input_o\,
	datac => \UUT_accel|iacc|result_reg[2]~reg0_q\,
	datad => \UUT_accel|iacc|currentState.st29~q\,
	combout => \UUT_accel|iacc|result_mux[2]~7_combout\);

-- Location: FF_X47_Y39_N1
\UUT_accel|iacc|result_reg[2]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|result_mux[2]~7_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|result_reg[2]~reg0_q\);

-- Location: LCCOMB_X46_Y40_N30
\UUT_accel|resY1[2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY1\(2) = (GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[2]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & (\UUT_accel|resY1\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(2),
	datac => \UUT_accel|Selector12~0clkctrl_outclk\,
	datad => \UUT_accel|iacc|result_reg[2]~reg0_q\,
	combout => \UUT_accel|resY1\(2));

-- Location: LCCOMB_X47_Y40_N22
\UUT_accel|resY1[1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY1\(1) = (GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[1]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & (\UUT_accel|resY1\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(1),
	datac => \UUT_accel|Selector12~0clkctrl_outclk\,
	datad => \UUT_accel|iacc|result_reg[1]~reg0_q\,
	combout => \UUT_accel|resY1\(1));

-- Location: LCCOMB_X45_Y38_N30
\muxposY[1]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[1]~7_combout\ = (cptpos(1) & ((cptpos(0) & (cptpos(2))) # (!cptpos(0) & ((!cptpos(3)) # (!cptpos(2)))))) # (!cptpos(1) & ((cptpos(0) & ((cptpos(3)))) # (!cptpos(0) & (cptpos(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101011010110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(0),
	datac => cptpos(2),
	datad => cptpos(3),
	combout => \muxposY[1]~7_combout\);

-- Location: LCCOMB_X49_Y39_N0
\UUT_accel|resY1[0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY1\(0) = (GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & (\UUT_accel|iacc|result_reg[0]~reg0_q\)) # (!GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & ((\UUT_accel|resY1\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|result_reg[0]~reg0_q\,
	datac => \UUT_accel|Selector12~0clkctrl_outclk\,
	datad => \UUT_accel|resY1\(0),
	combout => \UUT_accel|resY1\(0));

-- Location: LCCOMB_X44_Y38_N22
\muxposY[0]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[0]~8_combout\ = (cptpos(0) & (cptpos(3) $ (((cptpos(1)) # (cptpos(2)))))) # (!cptpos(0) & (!cptpos(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110101011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(0),
	datac => cptpos(3),
	datad => cptpos(2),
	combout => \muxposY[0]~8_combout\);

-- Location: LCCOMB_X45_Y40_N12
\LessThan3~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~3_cout\ = CARRY((!\UUT_accel|resY1\(0) & \muxposY[0]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(0),
	datab => \muxposY[0]~8_combout\,
	datad => VCC,
	cout => \LessThan3~3_cout\);

-- Location: LCCOMB_X45_Y40_N14
\LessThan3~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~5_cout\ = CARRY((\UUT_accel|resY1\(1) & ((!\LessThan3~3_cout\) # (!\muxposY[1]~7_combout\))) # (!\UUT_accel|resY1\(1) & (!\muxposY[1]~7_combout\ & !\LessThan3~3_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(1),
	datab => \muxposY[1]~7_combout\,
	datad => VCC,
	cin => \LessThan3~3_cout\,
	cout => \LessThan3~5_cout\);

-- Location: LCCOMB_X45_Y40_N16
\LessThan3~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~7_cout\ = CARRY((\muxposY[2]~6_combout\ & ((!\LessThan3~5_cout\) # (!\UUT_accel|resY1\(2)))) # (!\muxposY[2]~6_combout\ & (!\UUT_accel|resY1\(2) & !\LessThan3~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[2]~6_combout\,
	datab => \UUT_accel|resY1\(2),
	datad => VCC,
	cin => \LessThan3~5_cout\,
	cout => \LessThan3~7_cout\);

-- Location: LCCOMB_X45_Y40_N18
\LessThan3~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~9_cout\ = CARRY((\muxposY[3]~5_combout\ & (\UUT_accel|resY1\(3) & !\LessThan3~7_cout\)) # (!\muxposY[3]~5_combout\ & ((\UUT_accel|resY1\(3)) # (!\LessThan3~7_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[3]~5_combout\,
	datab => \UUT_accel|resY1\(3),
	datad => VCC,
	cin => \LessThan3~7_cout\,
	cout => \LessThan3~9_cout\);

-- Location: LCCOMB_X45_Y40_N20
\LessThan3~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~11_cout\ = CARRY((\muxposY[4]~4_combout\ & ((\UUT_accel|resY1\(4)) # (!\LessThan3~9_cout\))) # (!\muxposY[4]~4_combout\ & (\UUT_accel|resY1\(4) & !\LessThan3~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[4]~4_combout\,
	datab => \UUT_accel|resY1\(4),
	datad => VCC,
	cin => \LessThan3~9_cout\,
	cout => \LessThan3~11_cout\);

-- Location: LCCOMB_X45_Y40_N22
\LessThan3~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~13_cout\ = CARRY((\Add8~7_combout\ & (!\muxposY[5]~3_combout\ & !\LessThan3~11_cout\)) # (!\Add8~7_combout\ & ((!\LessThan3~11_cout\) # (!\muxposY[5]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add8~7_combout\,
	datab => \muxposY[5]~3_combout\,
	datad => VCC,
	cin => \LessThan3~11_cout\,
	cout => \LessThan3~13_cout\);

-- Location: LCCOMB_X45_Y40_N24
\LessThan3~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~15_cout\ = CARRY((\Add8~3_combout\ & ((\muxposY[6]~2_combout\) # (!\LessThan3~13_cout\))) # (!\Add8~3_combout\ & (\muxposY[6]~2_combout\ & !\LessThan3~13_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add8~3_combout\,
	datab => \muxposY[6]~2_combout\,
	datad => VCC,
	cin => \LessThan3~13_cout\,
	cout => \LessThan3~15_cout\);

-- Location: LCCOMB_X45_Y40_N26
\LessThan3~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~17_cout\ = CARRY((\muxposY[7]~1_combout\ & (!\Add8~4_combout\ & !\LessThan3~15_cout\)) # (!\muxposY[7]~1_combout\ & ((!\LessThan3~15_cout\) # (!\Add8~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[7]~1_combout\,
	datab => \Add8~4_combout\,
	datad => VCC,
	cin => \LessThan3~15_cout\,
	cout => \LessThan3~17_cout\);

-- Location: LCCOMB_X45_Y40_N28
\LessThan3~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~18_combout\ = (\Add8~2_combout\ & (!\LessThan3~17_cout\ & \muxposY[8]~9_combout\)) # (!\Add8~2_combout\ & ((\muxposY[8]~9_combout\) # (!\LessThan3~17_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \Add8~2_combout\,
	datad => \muxposY[8]~9_combout\,
	cin => \LessThan3~17_cout\,
	combout => \LessThan3~18_combout\);

-- Location: LCCOMB_X46_Y39_N6
\LessThan3~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~20_combout\ = (\LessThan3~18_combout\ & (\UUT_accel|resY2\(1) $ (((!\Add8~0_combout\) # (!\UUT_accel|resY2\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY2\(0),
	datab => \UUT_accel|resY2\(1),
	datac => \Add8~0_combout\,
	datad => \LessThan3~18_combout\,
	combout => \LessThan3~20_combout\);

-- Location: IOIBUF_X49_Y54_N29
\shoot~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_shoot,
	o => \shoot~input_o\);

-- Location: FF_X45_Y39_N11
shoot_prev : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \shoot~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \shoot_prev~q\);

-- Location: LCCOMB_X45_Y39_N10
\mux~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux~0_combout\ = (\shoot_prev~q\) # (!\shoot~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \shoot~input_o\,
	datac => \shoot_prev~q\,
	combout => \mux~0_combout\);

-- Location: LCCOMB_X46_Y39_N0
\Add8~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add8~8_combout\ = \UUT_accel|resY2\(1) $ (((\UUT_accel|resY2\(0) & \Add8~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY2\(0),
	datac => \Add8~0_combout\,
	datad => \UUT_accel|resY2\(1),
	combout => \Add8~8_combout\);

-- Location: LCCOMB_X45_Y38_N0
\muxposY[8]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[8]~0_combout\ = (cptpos(3) & (((cptpos(2) & cptpos(1))) # (!cptpos(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(2),
	datab => cptpos(1),
	datac => cptpos(0),
	datad => cptpos(3),
	combout => \muxposY[8]~0_combout\);

-- Location: LCCOMB_X45_Y38_N6
\Add10~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add10~1_cout\ = CARRY(\muxposY[1]~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[1]~7_combout\,
	datad => VCC,
	cout => \Add10~1_cout\);

-- Location: LCCOMB_X45_Y38_N8
\Add10~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add10~2_combout\ = (\muxposY[2]~6_combout\ & (\Add10~1_cout\ & VCC)) # (!\muxposY[2]~6_combout\ & (!\Add10~1_cout\))
-- \Add10~3\ = CARRY((!\muxposY[2]~6_combout\ & !\Add10~1_cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposY[2]~6_combout\,
	datad => VCC,
	cin => \Add10~1_cout\,
	combout => \Add10~2_combout\,
	cout => \Add10~3\);

-- Location: LCCOMB_X45_Y38_N10
\Add10~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add10~4_combout\ = (\muxposY[3]~5_combout\ & ((GND) # (!\Add10~3\))) # (!\muxposY[3]~5_combout\ & (\Add10~3\ $ (GND)))
-- \Add10~5\ = CARRY((\muxposY[3]~5_combout\) # (!\Add10~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[3]~5_combout\,
	datad => VCC,
	cin => \Add10~3\,
	combout => \Add10~4_combout\,
	cout => \Add10~5\);

-- Location: LCCOMB_X45_Y38_N12
\Add10~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add10~6_combout\ = (\muxposY[4]~4_combout\ & (\Add10~5\ & VCC)) # (!\muxposY[4]~4_combout\ & (!\Add10~5\))
-- \Add10~7\ = CARRY((!\muxposY[4]~4_combout\ & !\Add10~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposY[4]~4_combout\,
	datad => VCC,
	cin => \Add10~5\,
	combout => \Add10~6_combout\,
	cout => \Add10~7\);

-- Location: LCCOMB_X45_Y38_N14
\Add10~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add10~8_combout\ = (\muxposY[5]~3_combout\ & (\Add10~7\ $ (GND))) # (!\muxposY[5]~3_combout\ & (!\Add10~7\ & VCC))
-- \Add10~9\ = CARRY((\muxposY[5]~3_combout\ & !\Add10~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposY[5]~3_combout\,
	datad => VCC,
	cin => \Add10~7\,
	combout => \Add10~8_combout\,
	cout => \Add10~9\);

-- Location: LCCOMB_X45_Y38_N16
\Add10~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add10~10_combout\ = (\muxposY[6]~2_combout\ & (!\Add10~9\)) # (!\muxposY[6]~2_combout\ & ((\Add10~9\) # (GND)))
-- \Add10~11\ = CARRY((!\Add10~9\) # (!\muxposY[6]~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[6]~2_combout\,
	datad => VCC,
	cin => \Add10~9\,
	combout => \Add10~10_combout\,
	cout => \Add10~11\);

-- Location: LCCOMB_X45_Y38_N18
\Add10~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add10~12_combout\ = (\muxposY[7]~1_combout\ & (\Add10~11\ $ (GND))) # (!\muxposY[7]~1_combout\ & (!\Add10~11\ & VCC))
-- \Add10~13\ = CARRY((\muxposY[7]~1_combout\ & !\Add10~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposY[7]~1_combout\,
	datad => VCC,
	cin => \Add10~11\,
	combout => \Add10~12_combout\,
	cout => \Add10~13\);

-- Location: LCCOMB_X45_Y38_N20
\Add10~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add10~14_combout\ = (\Add10~13\ & (((!\muxposY[8]~0_combout\)) # (!cptpos(1)))) # (!\Add10~13\ & (((cptpos(1) & \muxposY[8]~0_combout\)) # (GND)))
-- \Add10~15\ = CARRY(((!\Add10~13\) # (!\muxposY[8]~0_combout\)) # (!cptpos(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100001111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => \muxposY[8]~0_combout\,
	datad => VCC,
	cin => \Add10~13\,
	combout => \Add10~14_combout\,
	cout => \Add10~15\);

-- Location: LCCOMB_X45_Y38_N22
\Add10~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add10~16_combout\ = !\Add10~15\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Add10~15\,
	combout => \Add10~16_combout\);

-- Location: LCCOMB_X46_Y39_N10
\LessThan4~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan4~1_cout\ = CARRY((!\muxposY[0]~8_combout\ & \UUT_accel|resY1\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[0]~8_combout\,
	datab => \UUT_accel|resY1\(0),
	datad => VCC,
	cout => \LessThan4~1_cout\);

-- Location: LCCOMB_X46_Y39_N12
\LessThan4~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan4~3_cout\ = CARRY((\UUT_accel|resY1\(1) & (!\muxposY[1]~7_combout\ & !\LessThan4~1_cout\)) # (!\UUT_accel|resY1\(1) & ((!\LessThan4~1_cout\) # (!\muxposY[1]~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(1),
	datab => \muxposY[1]~7_combout\,
	datad => VCC,
	cin => \LessThan4~1_cout\,
	cout => \LessThan4~3_cout\);

-- Location: LCCOMB_X46_Y39_N14
\LessThan4~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan4~5_cout\ = CARRY((\UUT_accel|resY1\(2) & ((!\LessThan4~3_cout\) # (!\Add10~2_combout\))) # (!\UUT_accel|resY1\(2) & (!\Add10~2_combout\ & !\LessThan4~3_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(2),
	datab => \Add10~2_combout\,
	datad => VCC,
	cin => \LessThan4~3_cout\,
	cout => \LessThan4~5_cout\);

-- Location: LCCOMB_X46_Y39_N16
\LessThan4~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan4~7_cout\ = CARRY((\UUT_accel|resY1\(3) & (\Add10~4_combout\ & !\LessThan4~5_cout\)) # (!\UUT_accel|resY1\(3) & ((\Add10~4_combout\) # (!\LessThan4~5_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(3),
	datab => \Add10~4_combout\,
	datad => VCC,
	cin => \LessThan4~5_cout\,
	cout => \LessThan4~7_cout\);

-- Location: LCCOMB_X46_Y39_N18
\LessThan4~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan4~9_cout\ = CARRY((\UUT_accel|resY1\(4) & (!\Add10~6_combout\ & !\LessThan4~7_cout\)) # (!\UUT_accel|resY1\(4) & ((!\LessThan4~7_cout\) # (!\Add10~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(4),
	datab => \Add10~6_combout\,
	datad => VCC,
	cin => \LessThan4~7_cout\,
	cout => \LessThan4~9_cout\);

-- Location: LCCOMB_X46_Y39_N20
\LessThan4~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan4~11_cout\ = CARRY((\Add10~8_combout\ & ((\Add8~7_combout\) # (!\LessThan4~9_cout\))) # (!\Add10~8_combout\ & (\Add8~7_combout\ & !\LessThan4~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add10~8_combout\,
	datab => \Add8~7_combout\,
	datad => VCC,
	cin => \LessThan4~9_cout\,
	cout => \LessThan4~11_cout\);

-- Location: LCCOMB_X46_Y39_N22
\LessThan4~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan4~13_cout\ = CARRY((\Add8~3_combout\ & (!\Add10~10_combout\ & !\LessThan4~11_cout\)) # (!\Add8~3_combout\ & ((!\LessThan4~11_cout\) # (!\Add10~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add8~3_combout\,
	datab => \Add10~10_combout\,
	datad => VCC,
	cin => \LessThan4~11_cout\,
	cout => \LessThan4~13_cout\);

-- Location: LCCOMB_X46_Y39_N24
\LessThan4~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan4~15_cout\ = CARRY((\Add8~4_combout\ & ((\Add10~12_combout\) # (!\LessThan4~13_cout\))) # (!\Add8~4_combout\ & (\Add10~12_combout\ & !\LessThan4~13_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add8~4_combout\,
	datab => \Add10~12_combout\,
	datad => VCC,
	cin => \LessThan4~13_cout\,
	cout => \LessThan4~15_cout\);

-- Location: LCCOMB_X46_Y39_N26
\LessThan4~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan4~17_cout\ = CARRY((\Add10~14_combout\ & (\Add8~2_combout\ & !\LessThan4~15_cout\)) # (!\Add10~14_combout\ & ((\Add8~2_combout\) # (!\LessThan4~15_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add10~14_combout\,
	datab => \Add8~2_combout\,
	datad => VCC,
	cin => \LessThan4~15_cout\,
	cout => \LessThan4~17_cout\);

-- Location: LCCOMB_X46_Y39_N28
\LessThan4~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan4~18_combout\ = (\Add8~8_combout\ & ((\LessThan4~17_cout\) # (!\Add10~16_combout\))) # (!\Add8~8_combout\ & (\LessThan4~17_cout\ & !\Add10~16_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \Add8~8_combout\,
	datad => \Add10~16_combout\,
	cin => \LessThan4~17_cout\,
	combout => \LessThan4~18_combout\);

-- Location: LCCOMB_X52_Y43_N18
\timer_sec[0]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_sec[0]~6_combout\ = timer_sec(0) $ (VCC)
-- \timer_sec[0]~7\ = CARRY(timer_sec(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => timer_sec(0),
	datad => VCC,
	combout => \timer_sec[0]~6_combout\,
	cout => \timer_sec[0]~7\);

-- Location: LCCOMB_X55_Y43_N0
\timer_cpt[0]~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[0]~32_combout\ = timer_cpt(0) $ (VCC)
-- \timer_cpt[0]~33\ = CARRY(timer_cpt(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(0),
	datad => VCC,
	combout => \timer_cpt[0]~32_combout\,
	cout => \timer_cpt[0]~33\);

-- Location: LCCOMB_X54_Y43_N8
\mux_timer~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_timer~0_combout\ = (\reset~input_o\) # (\Equal0~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datac => \Equal0~10_combout\,
	combout => \mux_timer~0_combout\);

-- Location: FF_X55_Y43_N1
\timer_cpt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[0]~32_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(0));

-- Location: LCCOMB_X55_Y43_N2
\timer_cpt[1]~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[1]~34_combout\ = (timer_cpt(1) & (!\timer_cpt[0]~33\)) # (!timer_cpt(1) & ((\timer_cpt[0]~33\) # (GND)))
-- \timer_cpt[1]~35\ = CARRY((!\timer_cpt[0]~33\) # (!timer_cpt(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(1),
	datad => VCC,
	cin => \timer_cpt[0]~33\,
	combout => \timer_cpt[1]~34_combout\,
	cout => \timer_cpt[1]~35\);

-- Location: FF_X55_Y43_N3
\timer_cpt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[1]~34_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(1));

-- Location: LCCOMB_X55_Y43_N4
\timer_cpt[2]~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[2]~36_combout\ = (timer_cpt(2) & (\timer_cpt[1]~35\ $ (GND))) # (!timer_cpt(2) & (!\timer_cpt[1]~35\ & VCC))
-- \timer_cpt[2]~37\ = CARRY((timer_cpt(2) & !\timer_cpt[1]~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(2),
	datad => VCC,
	cin => \timer_cpt[1]~35\,
	combout => \timer_cpt[2]~36_combout\,
	cout => \timer_cpt[2]~37\);

-- Location: FF_X55_Y43_N5
\timer_cpt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[2]~36_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(2));

-- Location: LCCOMB_X55_Y43_N6
\timer_cpt[3]~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[3]~38_combout\ = (timer_cpt(3) & (!\timer_cpt[2]~37\)) # (!timer_cpt(3) & ((\timer_cpt[2]~37\) # (GND)))
-- \timer_cpt[3]~39\ = CARRY((!\timer_cpt[2]~37\) # (!timer_cpt(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(3),
	datad => VCC,
	cin => \timer_cpt[2]~37\,
	combout => \timer_cpt[3]~38_combout\,
	cout => \timer_cpt[3]~39\);

-- Location: FF_X55_Y43_N7
\timer_cpt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[3]~38_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(3));

-- Location: LCCOMB_X55_Y43_N8
\timer_cpt[4]~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[4]~40_combout\ = (timer_cpt(4) & (\timer_cpt[3]~39\ $ (GND))) # (!timer_cpt(4) & (!\timer_cpt[3]~39\ & VCC))
-- \timer_cpt[4]~41\ = CARRY((timer_cpt(4) & !\timer_cpt[3]~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(4),
	datad => VCC,
	cin => \timer_cpt[3]~39\,
	combout => \timer_cpt[4]~40_combout\,
	cout => \timer_cpt[4]~41\);

-- Location: FF_X55_Y43_N9
\timer_cpt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[4]~40_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(4));

-- Location: LCCOMB_X55_Y43_N10
\timer_cpt[5]~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[5]~42_combout\ = (timer_cpt(5) & (!\timer_cpt[4]~41\)) # (!timer_cpt(5) & ((\timer_cpt[4]~41\) # (GND)))
-- \timer_cpt[5]~43\ = CARRY((!\timer_cpt[4]~41\) # (!timer_cpt(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(5),
	datad => VCC,
	cin => \timer_cpt[4]~41\,
	combout => \timer_cpt[5]~42_combout\,
	cout => \timer_cpt[5]~43\);

-- Location: FF_X55_Y43_N11
\timer_cpt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[5]~42_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(5));

-- Location: LCCOMB_X55_Y43_N12
\timer_cpt[6]~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[6]~44_combout\ = (timer_cpt(6) & (\timer_cpt[5]~43\ $ (GND))) # (!timer_cpt(6) & (!\timer_cpt[5]~43\ & VCC))
-- \timer_cpt[6]~45\ = CARRY((timer_cpt(6) & !\timer_cpt[5]~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(6),
	datad => VCC,
	cin => \timer_cpt[5]~43\,
	combout => \timer_cpt[6]~44_combout\,
	cout => \timer_cpt[6]~45\);

-- Location: FF_X55_Y43_N13
\timer_cpt[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[6]~44_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(6));

-- Location: LCCOMB_X55_Y43_N14
\timer_cpt[7]~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[7]~46_combout\ = (timer_cpt(7) & (!\timer_cpt[6]~45\)) # (!timer_cpt(7) & ((\timer_cpt[6]~45\) # (GND)))
-- \timer_cpt[7]~47\ = CARRY((!\timer_cpt[6]~45\) # (!timer_cpt(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(7),
	datad => VCC,
	cin => \timer_cpt[6]~45\,
	combout => \timer_cpt[7]~46_combout\,
	cout => \timer_cpt[7]~47\);

-- Location: FF_X55_Y43_N15
\timer_cpt[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[7]~46_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(7));

-- Location: LCCOMB_X55_Y43_N16
\timer_cpt[8]~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[8]~48_combout\ = (timer_cpt(8) & (\timer_cpt[7]~47\ $ (GND))) # (!timer_cpt(8) & (!\timer_cpt[7]~47\ & VCC))
-- \timer_cpt[8]~49\ = CARRY((timer_cpt(8) & !\timer_cpt[7]~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(8),
	datad => VCC,
	cin => \timer_cpt[7]~47\,
	combout => \timer_cpt[8]~48_combout\,
	cout => \timer_cpt[8]~49\);

-- Location: FF_X55_Y43_N17
\timer_cpt[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[8]~48_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(8));

-- Location: LCCOMB_X55_Y43_N18
\timer_cpt[9]~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[9]~50_combout\ = (timer_cpt(9) & (!\timer_cpt[8]~49\)) # (!timer_cpt(9) & ((\timer_cpt[8]~49\) # (GND)))
-- \timer_cpt[9]~51\ = CARRY((!\timer_cpt[8]~49\) # (!timer_cpt(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(9),
	datad => VCC,
	cin => \timer_cpt[8]~49\,
	combout => \timer_cpt[9]~50_combout\,
	cout => \timer_cpt[9]~51\);

-- Location: FF_X55_Y43_N19
\timer_cpt[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[9]~50_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(9));

-- Location: LCCOMB_X55_Y43_N20
\timer_cpt[10]~52\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[10]~52_combout\ = (timer_cpt(10) & (\timer_cpt[9]~51\ $ (GND))) # (!timer_cpt(10) & (!\timer_cpt[9]~51\ & VCC))
-- \timer_cpt[10]~53\ = CARRY((timer_cpt(10) & !\timer_cpt[9]~51\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(10),
	datad => VCC,
	cin => \timer_cpt[9]~51\,
	combout => \timer_cpt[10]~52_combout\,
	cout => \timer_cpt[10]~53\);

-- Location: FF_X55_Y43_N21
\timer_cpt[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[10]~52_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(10));

-- Location: LCCOMB_X55_Y43_N22
\timer_cpt[11]~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[11]~54_combout\ = (timer_cpt(11) & (!\timer_cpt[10]~53\)) # (!timer_cpt(11) & ((\timer_cpt[10]~53\) # (GND)))
-- \timer_cpt[11]~55\ = CARRY((!\timer_cpt[10]~53\) # (!timer_cpt(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(11),
	datad => VCC,
	cin => \timer_cpt[10]~53\,
	combout => \timer_cpt[11]~54_combout\,
	cout => \timer_cpt[11]~55\);

-- Location: FF_X55_Y43_N23
\timer_cpt[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[11]~54_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(11));

-- Location: LCCOMB_X55_Y43_N24
\timer_cpt[12]~56\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[12]~56_combout\ = (timer_cpt(12) & (\timer_cpt[11]~55\ $ (GND))) # (!timer_cpt(12) & (!\timer_cpt[11]~55\ & VCC))
-- \timer_cpt[12]~57\ = CARRY((timer_cpt(12) & !\timer_cpt[11]~55\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(12),
	datad => VCC,
	cin => \timer_cpt[11]~55\,
	combout => \timer_cpt[12]~56_combout\,
	cout => \timer_cpt[12]~57\);

-- Location: FF_X55_Y43_N25
\timer_cpt[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[12]~56_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(12));

-- Location: LCCOMB_X55_Y43_N26
\timer_cpt[13]~58\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[13]~58_combout\ = (timer_cpt(13) & (!\timer_cpt[12]~57\)) # (!timer_cpt(13) & ((\timer_cpt[12]~57\) # (GND)))
-- \timer_cpt[13]~59\ = CARRY((!\timer_cpt[12]~57\) # (!timer_cpt(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(13),
	datad => VCC,
	cin => \timer_cpt[12]~57\,
	combout => \timer_cpt[13]~58_combout\,
	cout => \timer_cpt[13]~59\);

-- Location: FF_X55_Y43_N27
\timer_cpt[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[13]~58_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(13));

-- Location: LCCOMB_X55_Y43_N28
\timer_cpt[14]~60\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[14]~60_combout\ = (timer_cpt(14) & (\timer_cpt[13]~59\ $ (GND))) # (!timer_cpt(14) & (!\timer_cpt[13]~59\ & VCC))
-- \timer_cpt[14]~61\ = CARRY((timer_cpt(14) & !\timer_cpt[13]~59\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(14),
	datad => VCC,
	cin => \timer_cpt[13]~59\,
	combout => \timer_cpt[14]~60_combout\,
	cout => \timer_cpt[14]~61\);

-- Location: FF_X55_Y43_N29
\timer_cpt[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[14]~60_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(14));

-- Location: LCCOMB_X55_Y43_N30
\timer_cpt[15]~62\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[15]~62_combout\ = (timer_cpt(15) & (!\timer_cpt[14]~61\)) # (!timer_cpt(15) & ((\timer_cpt[14]~61\) # (GND)))
-- \timer_cpt[15]~63\ = CARRY((!\timer_cpt[14]~61\) # (!timer_cpt(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(15),
	datad => VCC,
	cin => \timer_cpt[14]~61\,
	combout => \timer_cpt[15]~62_combout\,
	cout => \timer_cpt[15]~63\);

-- Location: FF_X55_Y43_N31
\timer_cpt[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[15]~62_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(15));

-- Location: LCCOMB_X55_Y42_N0
\timer_cpt[16]~64\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[16]~64_combout\ = (timer_cpt(16) & (\timer_cpt[15]~63\ $ (GND))) # (!timer_cpt(16) & (!\timer_cpt[15]~63\ & VCC))
-- \timer_cpt[16]~65\ = CARRY((timer_cpt(16) & !\timer_cpt[15]~63\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(16),
	datad => VCC,
	cin => \timer_cpt[15]~63\,
	combout => \timer_cpt[16]~64_combout\,
	cout => \timer_cpt[16]~65\);

-- Location: FF_X55_Y42_N1
\timer_cpt[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[16]~64_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(16));

-- Location: LCCOMB_X55_Y42_N2
\timer_cpt[17]~66\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[17]~66_combout\ = (timer_cpt(17) & (!\timer_cpt[16]~65\)) # (!timer_cpt(17) & ((\timer_cpt[16]~65\) # (GND)))
-- \timer_cpt[17]~67\ = CARRY((!\timer_cpt[16]~65\) # (!timer_cpt(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(17),
	datad => VCC,
	cin => \timer_cpt[16]~65\,
	combout => \timer_cpt[17]~66_combout\,
	cout => \timer_cpt[17]~67\);

-- Location: FF_X55_Y42_N3
\timer_cpt[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[17]~66_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(17));

-- Location: LCCOMB_X55_Y42_N4
\timer_cpt[18]~68\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[18]~68_combout\ = (timer_cpt(18) & (\timer_cpt[17]~67\ $ (GND))) # (!timer_cpt(18) & (!\timer_cpt[17]~67\ & VCC))
-- \timer_cpt[18]~69\ = CARRY((timer_cpt(18) & !\timer_cpt[17]~67\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(18),
	datad => VCC,
	cin => \timer_cpt[17]~67\,
	combout => \timer_cpt[18]~68_combout\,
	cout => \timer_cpt[18]~69\);

-- Location: FF_X55_Y42_N5
\timer_cpt[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[18]~68_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(18));

-- Location: LCCOMB_X55_Y42_N6
\timer_cpt[19]~70\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[19]~70_combout\ = (timer_cpt(19) & (!\timer_cpt[18]~69\)) # (!timer_cpt(19) & ((\timer_cpt[18]~69\) # (GND)))
-- \timer_cpt[19]~71\ = CARRY((!\timer_cpt[18]~69\) # (!timer_cpt(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(19),
	datad => VCC,
	cin => \timer_cpt[18]~69\,
	combout => \timer_cpt[19]~70_combout\,
	cout => \timer_cpt[19]~71\);

-- Location: FF_X55_Y42_N7
\timer_cpt[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[19]~70_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(19));

-- Location: LCCOMB_X55_Y42_N8
\timer_cpt[20]~72\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[20]~72_combout\ = (timer_cpt(20) & (\timer_cpt[19]~71\ $ (GND))) # (!timer_cpt(20) & (!\timer_cpt[19]~71\ & VCC))
-- \timer_cpt[20]~73\ = CARRY((timer_cpt(20) & !\timer_cpt[19]~71\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(20),
	datad => VCC,
	cin => \timer_cpt[19]~71\,
	combout => \timer_cpt[20]~72_combout\,
	cout => \timer_cpt[20]~73\);

-- Location: FF_X55_Y42_N9
\timer_cpt[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[20]~72_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(20));

-- Location: LCCOMB_X55_Y42_N10
\timer_cpt[21]~74\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[21]~74_combout\ = (timer_cpt(21) & (!\timer_cpt[20]~73\)) # (!timer_cpt(21) & ((\timer_cpt[20]~73\) # (GND)))
-- \timer_cpt[21]~75\ = CARRY((!\timer_cpt[20]~73\) # (!timer_cpt(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(21),
	datad => VCC,
	cin => \timer_cpt[20]~73\,
	combout => \timer_cpt[21]~74_combout\,
	cout => \timer_cpt[21]~75\);

-- Location: FF_X55_Y42_N11
\timer_cpt[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[21]~74_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(21));

-- Location: LCCOMB_X55_Y42_N12
\timer_cpt[22]~76\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[22]~76_combout\ = (timer_cpt(22) & (\timer_cpt[21]~75\ $ (GND))) # (!timer_cpt(22) & (!\timer_cpt[21]~75\ & VCC))
-- \timer_cpt[22]~77\ = CARRY((timer_cpt(22) & !\timer_cpt[21]~75\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(22),
	datad => VCC,
	cin => \timer_cpt[21]~75\,
	combout => \timer_cpt[22]~76_combout\,
	cout => \timer_cpt[22]~77\);

-- Location: FF_X55_Y42_N13
\timer_cpt[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[22]~76_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(22));

-- Location: LCCOMB_X55_Y42_N14
\timer_cpt[23]~78\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[23]~78_combout\ = (timer_cpt(23) & (!\timer_cpt[22]~77\)) # (!timer_cpt(23) & ((\timer_cpt[22]~77\) # (GND)))
-- \timer_cpt[23]~79\ = CARRY((!\timer_cpt[22]~77\) # (!timer_cpt(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(23),
	datad => VCC,
	cin => \timer_cpt[22]~77\,
	combout => \timer_cpt[23]~78_combout\,
	cout => \timer_cpt[23]~79\);

-- Location: FF_X55_Y42_N15
\timer_cpt[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[23]~78_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(23));

-- Location: LCCOMB_X54_Y42_N14
\Equal0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~6_combout\ = (timer_cpt(23) & (timer_cpt(21) & (timer_cpt(20) & timer_cpt(22))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(23),
	datab => timer_cpt(21),
	datac => timer_cpt(20),
	datad => timer_cpt(22),
	combout => \Equal0~6_combout\);

-- Location: LCCOMB_X54_Y42_N0
\Equal0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~5_combout\ = (!timer_cpt(18) & (timer_cpt(19) & (!timer_cpt(16) & timer_cpt(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(18),
	datab => timer_cpt(19),
	datac => timer_cpt(16),
	datad => timer_cpt(17),
	combout => \Equal0~5_combout\);

-- Location: LCCOMB_X55_Y42_N16
\timer_cpt[24]~80\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[24]~80_combout\ = (timer_cpt(24) & (\timer_cpt[23]~79\ $ (GND))) # (!timer_cpt(24) & (!\timer_cpt[23]~79\ & VCC))
-- \timer_cpt[24]~81\ = CARRY((timer_cpt(24) & !\timer_cpt[23]~79\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(24),
	datad => VCC,
	cin => \timer_cpt[23]~79\,
	combout => \timer_cpt[24]~80_combout\,
	cout => \timer_cpt[24]~81\);

-- Location: FF_X55_Y42_N17
\timer_cpt[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[24]~80_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(24));

-- Location: LCCOMB_X55_Y42_N18
\timer_cpt[25]~82\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[25]~82_combout\ = (timer_cpt(25) & (!\timer_cpt[24]~81\)) # (!timer_cpt(25) & ((\timer_cpt[24]~81\) # (GND)))
-- \timer_cpt[25]~83\ = CARRY((!\timer_cpt[24]~81\) # (!timer_cpt(25)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(25),
	datad => VCC,
	cin => \timer_cpt[24]~81\,
	combout => \timer_cpt[25]~82_combout\,
	cout => \timer_cpt[25]~83\);

-- Location: FF_X55_Y42_N19
\timer_cpt[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[25]~82_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(25));

-- Location: LCCOMB_X55_Y42_N20
\timer_cpt[26]~84\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[26]~84_combout\ = (timer_cpt(26) & (\timer_cpt[25]~83\ $ (GND))) # (!timer_cpt(26) & (!\timer_cpt[25]~83\ & VCC))
-- \timer_cpt[26]~85\ = CARRY((timer_cpt(26) & !\timer_cpt[25]~83\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(26),
	datad => VCC,
	cin => \timer_cpt[25]~83\,
	combout => \timer_cpt[26]~84_combout\,
	cout => \timer_cpt[26]~85\);

-- Location: FF_X55_Y42_N21
\timer_cpt[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[26]~84_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(26));

-- Location: LCCOMB_X55_Y42_N22
\timer_cpt[27]~86\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[27]~86_combout\ = (timer_cpt(27) & (!\timer_cpt[26]~85\)) # (!timer_cpt(27) & ((\timer_cpt[26]~85\) # (GND)))
-- \timer_cpt[27]~87\ = CARRY((!\timer_cpt[26]~85\) # (!timer_cpt(27)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(27),
	datad => VCC,
	cin => \timer_cpt[26]~85\,
	combout => \timer_cpt[27]~86_combout\,
	cout => \timer_cpt[27]~87\);

-- Location: FF_X55_Y42_N23
\timer_cpt[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[27]~86_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(27));

-- Location: LCCOMB_X55_Y42_N24
\timer_cpt[28]~88\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[28]~88_combout\ = (timer_cpt(28) & (\timer_cpt[27]~87\ $ (GND))) # (!timer_cpt(28) & (!\timer_cpt[27]~87\ & VCC))
-- \timer_cpt[28]~89\ = CARRY((timer_cpt(28) & !\timer_cpt[27]~87\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(28),
	datad => VCC,
	cin => \timer_cpt[27]~87\,
	combout => \timer_cpt[28]~88_combout\,
	cout => \timer_cpt[28]~89\);

-- Location: FF_X55_Y42_N25
\timer_cpt[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[28]~88_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(28));

-- Location: LCCOMB_X55_Y42_N26
\timer_cpt[29]~90\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[29]~90_combout\ = (timer_cpt(29) & (!\timer_cpt[28]~89\)) # (!timer_cpt(29) & ((\timer_cpt[28]~89\) # (GND)))
-- \timer_cpt[29]~91\ = CARRY((!\timer_cpt[28]~89\) # (!timer_cpt(29)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(29),
	datad => VCC,
	cin => \timer_cpt[28]~89\,
	combout => \timer_cpt[29]~90_combout\,
	cout => \timer_cpt[29]~91\);

-- Location: FF_X55_Y42_N27
\timer_cpt[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[29]~90_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(29));

-- Location: LCCOMB_X54_Y42_N6
\Equal0~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~8_combout\ = (!timer_cpt(29) & !timer_cpt(28))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(29),
	datad => timer_cpt(28),
	combout => \Equal0~8_combout\);

-- Location: LCCOMB_X54_Y42_N28
\Equal0~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~7_combout\ = (!timer_cpt(27) & (timer_cpt(25) & (!timer_cpt(26) & !timer_cpt(24))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(27),
	datab => timer_cpt(25),
	datac => timer_cpt(26),
	datad => timer_cpt(24),
	combout => \Equal0~7_combout\);

-- Location: LCCOMB_X55_Y42_N28
\timer_cpt[30]~92\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[30]~92_combout\ = (timer_cpt(30) & (\timer_cpt[29]~91\ $ (GND))) # (!timer_cpt(30) & (!\timer_cpt[29]~91\ & VCC))
-- \timer_cpt[30]~93\ = CARRY((timer_cpt(30) & !\timer_cpt[29]~91\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_cpt(30),
	datad => VCC,
	cin => \timer_cpt[29]~91\,
	combout => \timer_cpt[30]~92_combout\,
	cout => \timer_cpt[30]~93\);

-- Location: FF_X55_Y42_N29
\timer_cpt[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[30]~92_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(30));

-- Location: LCCOMB_X55_Y42_N30
\timer_cpt[31]~94\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_cpt[31]~94_combout\ = timer_cpt(31) $ (\timer_cpt[30]~93\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(31),
	cin => \timer_cpt[30]~93\,
	combout => \timer_cpt[31]~94_combout\);

-- Location: FF_X55_Y42_N31
\timer_cpt[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_cpt[31]~94_combout\,
	sclr => \mux_timer~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_cpt(31));

-- Location: LCCOMB_X54_Y42_N12
\Equal0~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~9_combout\ = (\Equal0~8_combout\ & (\Equal0~7_combout\ & (!timer_cpt(31) & !timer_cpt(30))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~8_combout\,
	datab => \Equal0~7_combout\,
	datac => timer_cpt(31),
	datad => timer_cpt(30),
	combout => \Equal0~9_combout\);

-- Location: LCCOMB_X54_Y43_N12
\Equal0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~2_combout\ = (!timer_cpt(11) & (!timer_cpt(9) & (!timer_cpt(10) & !timer_cpt(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(11),
	datab => timer_cpt(9),
	datac => timer_cpt(10),
	datad => timer_cpt(8),
	combout => \Equal0~2_combout\);

-- Location: LCCOMB_X54_Y43_N18
\Equal0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = (timer_cpt(7) & (!timer_cpt(5) & (!timer_cpt(4) & !timer_cpt(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(7),
	datab => timer_cpt(5),
	datac => timer_cpt(4),
	datad => timer_cpt(6),
	combout => \Equal0~1_combout\);

-- Location: LCCOMB_X54_Y43_N30
\Equal0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~3_combout\ = (timer_cpt(13) & (timer_cpt(14) & (timer_cpt(15) & timer_cpt(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(13),
	datab => timer_cpt(14),
	datac => timer_cpt(15),
	datad => timer_cpt(12),
	combout => \Equal0~3_combout\);

-- Location: LCCOMB_X54_Y43_N28
\Equal0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = (!timer_cpt(2) & (!timer_cpt(3) & (!timer_cpt(0) & !timer_cpt(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => timer_cpt(2),
	datab => timer_cpt(3),
	datac => timer_cpt(0),
	datad => timer_cpt(1),
	combout => \Equal0~0_combout\);

-- Location: LCCOMB_X54_Y43_N16
\Equal0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~4_combout\ = (\Equal0~2_combout\ & (\Equal0~1_combout\ & (\Equal0~3_combout\ & \Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~2_combout\,
	datab => \Equal0~1_combout\,
	datac => \Equal0~3_combout\,
	datad => \Equal0~0_combout\,
	combout => \Equal0~4_combout\);

-- Location: LCCOMB_X54_Y43_N14
\Equal0~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~10_combout\ = (\Equal0~6_combout\ & (\Equal0~5_combout\ & (\Equal0~9_combout\ & \Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~6_combout\,
	datab => \Equal0~5_combout\,
	datac => \Equal0~9_combout\,
	datad => \Equal0~4_combout\,
	combout => \Equal0~10_combout\);

-- Location: LCCOMB_X52_Y43_N10
\timer_sec[0]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_sec[0]~8_combout\ = (\reset~input_o\) # ((\LessThan0~0_combout\ & \Equal0~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan0~0_combout\,
	datac => \reset~input_o\,
	datad => \Equal0~10_combout\,
	combout => \timer_sec[0]~8_combout\);

-- Location: FF_X52_Y43_N19
\timer_sec[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_sec[0]~6_combout\,
	sclr => \reset~input_o\,
	ena => \timer_sec[0]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_sec(0));

-- Location: LCCOMB_X52_Y43_N20
\timer_sec[1]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_sec[1]~9_combout\ = (timer_sec(1) & (!\timer_sec[0]~7\)) # (!timer_sec(1) & ((\timer_sec[0]~7\) # (GND)))
-- \timer_sec[1]~10\ = CARRY((!\timer_sec[0]~7\) # (!timer_sec(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_sec(1),
	datad => VCC,
	cin => \timer_sec[0]~7\,
	combout => \timer_sec[1]~9_combout\,
	cout => \timer_sec[1]~10\);

-- Location: FF_X52_Y43_N21
\timer_sec[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_sec[1]~9_combout\,
	sclr => \reset~input_o\,
	ena => \timer_sec[0]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_sec(1));

-- Location: LCCOMB_X52_Y43_N22
\timer_sec[2]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_sec[2]~11_combout\ = (timer_sec(2) & (\timer_sec[1]~10\ $ (GND))) # (!timer_sec(2) & (!\timer_sec[1]~10\ & VCC))
-- \timer_sec[2]~12\ = CARRY((timer_sec(2) & !\timer_sec[1]~10\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => timer_sec(2),
	datad => VCC,
	cin => \timer_sec[1]~10\,
	combout => \timer_sec[2]~11_combout\,
	cout => \timer_sec[2]~12\);

-- Location: FF_X52_Y43_N23
\timer_sec[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_sec[2]~11_combout\,
	sclr => \reset~input_o\,
	ena => \timer_sec[0]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_sec(2));

-- Location: LCCOMB_X52_Y43_N24
\timer_sec[3]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_sec[3]~13_combout\ = (timer_sec(3) & (!\timer_sec[2]~12\)) # (!timer_sec(3) & ((\timer_sec[2]~12\) # (GND)))
-- \timer_sec[3]~14\ = CARRY((!\timer_sec[2]~12\) # (!timer_sec(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_sec(3),
	datad => VCC,
	cin => \timer_sec[2]~12\,
	combout => \timer_sec[3]~13_combout\,
	cout => \timer_sec[3]~14\);

-- Location: FF_X52_Y43_N25
\timer_sec[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_sec[3]~13_combout\,
	sclr => \reset~input_o\,
	ena => \timer_sec[0]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_sec(3));

-- Location: LCCOMB_X52_Y43_N26
\timer_sec[4]~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_sec[4]~15_combout\ = (timer_sec(4) & (\timer_sec[3]~14\ $ (GND))) # (!timer_sec(4) & (!\timer_sec[3]~14\ & VCC))
-- \timer_sec[4]~16\ = CARRY((timer_sec(4) & !\timer_sec[3]~14\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => timer_sec(4),
	datad => VCC,
	cin => \timer_sec[3]~14\,
	combout => \timer_sec[4]~15_combout\,
	cout => \timer_sec[4]~16\);

-- Location: FF_X52_Y43_N27
\timer_sec[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_sec[4]~15_combout\,
	sclr => \reset~input_o\,
	ena => \timer_sec[0]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_sec(4));

-- Location: LCCOMB_X52_Y43_N28
\timer_sec[5]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \timer_sec[5]~17_combout\ = \timer_sec[4]~16\ $ (timer_sec(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => timer_sec(5),
	cin => \timer_sec[4]~16\,
	combout => \timer_sec[5]~17_combout\);

-- Location: FF_X52_Y43_N29
\timer_sec[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \timer_sec[5]~17_combout\,
	sclr => \reset~input_o\,
	ena => \timer_sec[0]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_sec(5));

-- Location: LCCOMB_X52_Y43_N12
\LessThan0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = (((!timer_sec(3)) # (!timer_sec(2))) # (!timer_sec(5))) # (!timer_sec(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => timer_sec(4),
	datab => timer_sec(5),
	datac => timer_sec(2),
	datad => timer_sec(3),
	combout => \LessThan0~0_combout\);

-- Location: LCCOMB_X46_Y38_N8
\muxposX[7]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[7]~5_combout\ = (cptpos(3) & (cptpos(0) $ (((!cptpos(1) & cptpos(2)))))) # (!cptpos(3) & (cptpos(0) & ((cptpos(2)) # (!cptpos(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(3),
	datab => cptpos(1),
	datac => cptpos(0),
	datad => cptpos(2),
	combout => \muxposX[7]~5_combout\);

-- Location: LCCOMB_X47_Y38_N24
\muxposX[6]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[6]~11_combout\ = (cptpos(0) & ((cptpos(1) $ (cptpos(3))))) # (!cptpos(0) & (((!cptpos(3))) # (!cptpos(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110001011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(2),
	datab => cptpos(1),
	datac => cptpos(3),
	datad => cptpos(0),
	combout => \muxposX[6]~11_combout\);

-- Location: LCCOMB_X47_Y38_N30
\muxposX[5]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[5]~6_combout\ = (cptpos(0) & (cptpos(1) $ (((cptpos(3)) # (!cptpos(2)))))) # (!cptpos(0) & (((cptpos(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(2),
	datab => cptpos(3),
	datac => cptpos(1),
	datad => cptpos(0),
	combout => \muxposX[5]~6_combout\);

-- Location: LCCOMB_X46_Y38_N2
\muxposX[4]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[4]~7_combout\ = (cptpos(1) & (cptpos(3) $ (((!cptpos(0) & !cptpos(2)))))) # (!cptpos(1) & (((!cptpos(3) & !cptpos(2))) # (!cptpos(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101110010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(3),
	datab => cptpos(1),
	datac => cptpos(0),
	datad => cptpos(2),
	combout => \muxposX[4]~7_combout\);

-- Location: LCCOMB_X46_Y38_N28
\muxposX[3]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[3]~8_combout\ = (cptpos(3) & ((cptpos(0) & (!cptpos(1))) # (!cptpos(0) & ((cptpos(2)))))) # (!cptpos(3) & ((cptpos(1) & (!cptpos(0))) # (!cptpos(1) & ((cptpos(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(3),
	datab => cptpos(1),
	datac => cptpos(0),
	datad => cptpos(2),
	combout => \muxposX[3]~8_combout\);

-- Location: LCCOMB_X46_Y38_N0
\muxposX[2]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[2]~9_combout\ = (cptpos(1) & (cptpos(2) $ (((cptpos(0)) # (!cptpos(3)))))) # (!cptpos(1) & ((cptpos(3) & (cptpos(0) & cptpos(2))) # (!cptpos(3) & (!cptpos(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100111000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(3),
	datab => cptpos(1),
	datac => cptpos(0),
	datad => cptpos(2),
	combout => \muxposX[2]~9_combout\);

-- Location: LCCOMB_X46_Y38_N30
\muxposX[1]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[1]~10_combout\ = (cptpos(3) & (((!cptpos(1) & !cptpos(0))) # (!cptpos(2)))) # (!cptpos(3) & ((cptpos(0) & (cptpos(1) & cptpos(2))) # (!cptpos(0) & ((!cptpos(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100001010101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(3),
	datab => cptpos(1),
	datac => cptpos(0),
	datad => cptpos(2),
	combout => \muxposX[1]~10_combout\);

-- Location: LCCOMB_X46_Y38_N10
\Add9~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add9~1_cout\ = CARRY(\muxposX[1]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[1]~10_combout\,
	datad => VCC,
	cout => \Add9~1_cout\);

-- Location: LCCOMB_X46_Y38_N12
\Add9~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add9~2_combout\ = (\muxposX[2]~9_combout\ & (\Add9~1_cout\ & VCC)) # (!\muxposX[2]~9_combout\ & (!\Add9~1_cout\))
-- \Add9~3\ = CARRY((!\muxposX[2]~9_combout\ & !\Add9~1_cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposX[2]~9_combout\,
	datad => VCC,
	cin => \Add9~1_cout\,
	combout => \Add9~2_combout\,
	cout => \Add9~3\);

-- Location: LCCOMB_X46_Y38_N14
\Add9~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add9~4_combout\ = (\muxposX[3]~8_combout\ & ((GND) # (!\Add9~3\))) # (!\muxposX[3]~8_combout\ & (\Add9~3\ $ (GND)))
-- \Add9~5\ = CARRY((\muxposX[3]~8_combout\) # (!\Add9~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposX[3]~8_combout\,
	datad => VCC,
	cin => \Add9~3\,
	combout => \Add9~4_combout\,
	cout => \Add9~5\);

-- Location: LCCOMB_X46_Y38_N16
\Add9~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add9~6_combout\ = (\muxposX[4]~7_combout\ & (\Add9~5\ & VCC)) # (!\muxposX[4]~7_combout\ & (!\Add9~5\))
-- \Add9~7\ = CARRY((!\muxposX[4]~7_combout\ & !\Add9~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposX[4]~7_combout\,
	datad => VCC,
	cin => \Add9~5\,
	combout => \Add9~6_combout\,
	cout => \Add9~7\);

-- Location: LCCOMB_X46_Y38_N18
\Add9~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add9~8_combout\ = (\muxposX[5]~6_combout\ & (\Add9~7\ $ (GND))) # (!\muxposX[5]~6_combout\ & (!\Add9~7\ & VCC))
-- \Add9~9\ = CARRY((\muxposX[5]~6_combout\ & !\Add9~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[5]~6_combout\,
	datad => VCC,
	cin => \Add9~7\,
	combout => \Add9~8_combout\,
	cout => \Add9~9\);

-- Location: LCCOMB_X46_Y38_N20
\Add9~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add9~10_combout\ = (\muxposX[6]~11_combout\ & (!\Add9~9\)) # (!\muxposX[6]~11_combout\ & ((\Add9~9\) # (GND)))
-- \Add9~11\ = CARRY((!\Add9~9\) # (!\muxposX[6]~11_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposX[6]~11_combout\,
	datad => VCC,
	cin => \Add9~9\,
	combout => \Add9~10_combout\,
	cout => \Add9~11\);

-- Location: LCCOMB_X46_Y38_N22
\Add9~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add9~12_combout\ = (\muxposX[7]~5_combout\ & (\Add9~11\ $ (GND))) # (!\muxposX[7]~5_combout\ & (!\Add9~11\ & VCC))
-- \Add9~13\ = CARRY((\muxposX[7]~5_combout\ & !\Add9~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[7]~5_combout\,
	datad => VCC,
	cin => \Add9~11\,
	combout => \Add9~12_combout\,
	cout => \Add9~13\);

-- Location: LCCOMB_X46_Y38_N24
\Add9~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add9~14_combout\ = (\muxposX[8]~4_combout\ & (!\Add9~13\)) # (!\muxposX[8]~4_combout\ & ((\Add9~13\) # (GND)))
-- \Add9~15\ = CARRY((!\Add9~13\) # (!\muxposX[8]~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[8]~4_combout\,
	datad => VCC,
	cin => \Add9~13\,
	combout => \Add9~14_combout\,
	cout => \Add9~15\);

-- Location: LCCOMB_X46_Y38_N26
\Add9~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add9~16_combout\ = !\Add9~15\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Add9~15\,
	combout => \Add9~16_combout\);

-- Location: CLKCTRL_G13
\UUT_accel|Selector6~0clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \UUT_accel|Selector6~0clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \UUT_accel|Selector6~0clkctrl_outclk\);

-- Location: LCCOMB_X46_Y40_N0
\UUT_accel|resX1[7]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX1\(7) = (GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[7]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & (\UUT_accel|resX1\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resX1\(7),
	datac => \UUT_accel|iacc|result_reg[7]~reg0_q\,
	datad => \UUT_accel|Selector6~0clkctrl_outclk\,
	combout => \UUT_accel|resX1\(7));

-- Location: LCCOMB_X50_Y39_N28
\UUT_accel|resX1[6]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX1\(6) = (GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[6]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & (\UUT_accel|resX1\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resX1\(6),
	datac => \UUT_accel|Selector6~0clkctrl_outclk\,
	datad => \UUT_accel|iacc|result_reg[6]~reg0_q\,
	combout => \UUT_accel|resX1\(6));

-- Location: LCCOMB_X50_Y39_N22
\UUT_accel|resX1[5]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX1\(5) = (GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[5]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & (\UUT_accel|resX1\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(5),
	datac => \UUT_accel|Selector6~0clkctrl_outclk\,
	datad => \UUT_accel|iacc|result_reg[5]~reg0_q\,
	combout => \UUT_accel|resX1\(5));

-- Location: LCCOMB_X50_Y39_N24
\UUT_accel|resX1[4]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX1\(4) = (GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[4]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & (\UUT_accel|resX1\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resX1\(4),
	datac => \UUT_accel|Selector6~0clkctrl_outclk\,
	datad => \UUT_accel|iacc|result_reg[4]~reg0_q\,
	combout => \UUT_accel|resX1\(4));

-- Location: LCCOMB_X50_Y39_N30
\UUT_accel|resX1[3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX1\(3) = (GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[3]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & (\UUT_accel|resX1\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(3),
	datac => \UUT_accel|iacc|result_reg[3]~reg0_q\,
	datad => \UUT_accel|Selector6~0clkctrl_outclk\,
	combout => \UUT_accel|resX1\(3));

-- Location: LCCOMB_X50_Y39_N20
\UUT_accel|resX1[2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX1\(2) = (GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & (\UUT_accel|iacc|result_reg[2]~reg0_q\)) # (!GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & ((\UUT_accel|resX1\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|result_reg[2]~reg0_q\,
	datab => \UUT_accel|resX1\(2),
	datad => \UUT_accel|Selector6~0clkctrl_outclk\,
	combout => \UUT_accel|resX1\(2));

-- Location: LCCOMB_X49_Y39_N6
\UUT_accel|resX1[1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX1\(1) = (GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[1]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & (\UUT_accel|resX1\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(1),
	datac => \UUT_accel|iacc|result_reg[1]~reg0_q\,
	datad => \UUT_accel|Selector6~0clkctrl_outclk\,
	combout => \UUT_accel|resX1\(1));

-- Location: LCCOMB_X50_Y39_N26
\UUT_accel|resX1[0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX1\(0) = (GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[0]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & (\UUT_accel|resX1\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(0),
	datac => \UUT_accel|iacc|result_reg[0]~reg0_q\,
	datad => \UUT_accel|Selector6~0clkctrl_outclk\,
	combout => \UUT_accel|resX1\(0));

-- Location: LCCOMB_X50_Y39_N0
\Add6~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~1_cout\ = CARRY(!\UUT_accel|resX1\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(0),
	datad => VCC,
	cout => \Add6~1_cout\);

-- Location: LCCOMB_X50_Y39_N2
\Add6~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~2_combout\ = (\UUT_accel|resX1\(1) & ((\Add6~1_cout\) # (GND))) # (!\UUT_accel|resX1\(1) & (!\Add6~1_cout\))
-- \Add6~3\ = CARRY((\UUT_accel|resX1\(1)) # (!\Add6~1_cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resX1\(1),
	datad => VCC,
	cin => \Add6~1_cout\,
	combout => \Add6~2_combout\,
	cout => \Add6~3\);

-- Location: LCCOMB_X50_Y39_N4
\Add6~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~4_combout\ = (\UUT_accel|resX1\(2) & (!\Add6~3\ & VCC)) # (!\UUT_accel|resX1\(2) & (\Add6~3\ $ (GND)))
-- \Add6~5\ = CARRY((!\UUT_accel|resX1\(2) & !\Add6~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resX1\(2),
	datad => VCC,
	cin => \Add6~3\,
	combout => \Add6~4_combout\,
	cout => \Add6~5\);

-- Location: LCCOMB_X50_Y39_N6
\Add6~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~6_combout\ = (\UUT_accel|resX1\(3) & ((\Add6~5\) # (GND))) # (!\UUT_accel|resX1\(3) & (!\Add6~5\))
-- \Add6~7\ = CARRY((\UUT_accel|resX1\(3)) # (!\Add6~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(3),
	datad => VCC,
	cin => \Add6~5\,
	combout => \Add6~6_combout\,
	cout => \Add6~7\);

-- Location: LCCOMB_X50_Y39_N8
\Add6~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~8_combout\ = (\UUT_accel|resX1\(4) & (!\Add6~7\ & VCC)) # (!\UUT_accel|resX1\(4) & (\Add6~7\ $ (GND)))
-- \Add6~9\ = CARRY((!\UUT_accel|resX1\(4) & !\Add6~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resX1\(4),
	datad => VCC,
	cin => \Add6~7\,
	combout => \Add6~8_combout\,
	cout => \Add6~9\);

-- Location: LCCOMB_X50_Y39_N10
\Add6~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~10_combout\ = (\UUT_accel|resX1\(5) & ((\Add6~9\) # (GND))) # (!\UUT_accel|resX1\(5) & (!\Add6~9\))
-- \Add6~11\ = CARRY((\UUT_accel|resX1\(5)) # (!\Add6~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(5),
	datad => VCC,
	cin => \Add6~9\,
	combout => \Add6~10_combout\,
	cout => \Add6~11\);

-- Location: LCCOMB_X50_Y39_N12
\Add6~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~12_combout\ = (\UUT_accel|resX1\(6) & (!\Add6~11\ & VCC)) # (!\UUT_accel|resX1\(6) & (\Add6~11\ $ (GND)))
-- \Add6~13\ = CARRY((!\UUT_accel|resX1\(6) & !\Add6~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resX1\(6),
	datad => VCC,
	cin => \Add6~11\,
	combout => \Add6~12_combout\,
	cout => \Add6~13\);

-- Location: LCCOMB_X50_Y39_N14
\Add6~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~14_combout\ = (\UUT_accel|resX1\(7) & ((\Add6~13\) # (GND))) # (!\UUT_accel|resX1\(7) & (!\Add6~13\))
-- \Add6~15\ = CARRY((\UUT_accel|resX1\(7)) # (!\Add6~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(7),
	datad => VCC,
	cin => \Add6~13\,
	combout => \Add6~14_combout\,
	cout => \Add6~15\);

-- Location: CLKCTRL_G10
\UUT_accel|Selector8~0clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \UUT_accel|Selector8~0clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \UUT_accel|Selector8~0clkctrl_outclk\);

-- Location: LCCOMB_X49_Y39_N16
\UUT_accel|resX2[0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX2\(0) = (GLOBAL(\UUT_accel|Selector8~0clkctrl_outclk\) & (\UUT_accel|iacc|result_reg[0]~reg0_q\)) # (!GLOBAL(\UUT_accel|Selector8~0clkctrl_outclk\) & ((\UUT_accel|resX2\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|result_reg[0]~reg0_q\,
	datab => \UUT_accel|resX2\(0),
	datad => \UUT_accel|Selector8~0clkctrl_outclk\,
	combout => \UUT_accel|resX2\(0));

-- Location: LCCOMB_X50_Y39_N16
\Add6~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~16_combout\ = (\UUT_accel|resX2\(0) & (!\Add6~15\ & VCC)) # (!\UUT_accel|resX2\(0) & (\Add6~15\ $ (GND)))
-- \Add6~17\ = CARRY((!\UUT_accel|resX2\(0) & !\Add6~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX2\(0),
	datad => VCC,
	cin => \Add6~15\,
	combout => \Add6~16_combout\,
	cout => \Add6~17\);

-- Location: LCCOMB_X47_Y39_N24
\UUT_accel|resX2[1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX2\(1) = (GLOBAL(\UUT_accel|Selector8~0clkctrl_outclk\) & (\UUT_accel|iacc|result_reg[1]~reg0_q\)) # (!GLOBAL(\UUT_accel|Selector8~0clkctrl_outclk\) & ((\UUT_accel|resX2\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|result_reg[1]~reg0_q\,
	datab => \UUT_accel|resX2\(1),
	datad => \UUT_accel|Selector8~0clkctrl_outclk\,
	combout => \UUT_accel|resX2\(1));

-- Location: LCCOMB_X50_Y39_N18
\Add6~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~18_combout\ = \Add6~17\ $ (!\UUT_accel|resX2\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|resX2\(1),
	cin => \Add6~17\,
	combout => \Add6~18_combout\);

-- Location: LCCOMB_X49_Y39_N28
\Add7~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add7~2_combout\ = \Add6~18_combout\ $ (((\Add6~16_combout\) # ((\Add6~14_combout\ & \Add6~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~14_combout\,
	datab => \Add6~16_combout\,
	datac => \Add6~12_combout\,
	datad => \Add6~18_combout\,
	combout => \Add7~2_combout\);

-- Location: LCCOMB_X47_Y39_N30
\Add7~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add7~3_combout\ = \Add6~16_combout\ $ (((\Add6~12_combout\ & \Add6~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Add6~12_combout\,
	datac => \Add6~16_combout\,
	datad => \Add6~14_combout\,
	combout => \Add7~3_combout\);

-- Location: LCCOMB_X47_Y39_N28
\Add7~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add7~4_combout\ = \Add6~12_combout\ $ (\Add6~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Add6~12_combout\,
	datad => \Add6~14_combout\,
	combout => \Add7~4_combout\);

-- Location: LCCOMB_X44_Y38_N24
\muxposX[0]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[0]~12_combout\ = (cptpos(3) & (((cptpos(1) & cptpos(0))) # (!cptpos(2)))) # (!cptpos(3) & (cptpos(1) $ (((cptpos(0)) # (cptpos(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010111110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(0),
	datac => cptpos(3),
	datad => cptpos(2),
	combout => \muxposX[0]~12_combout\);

-- Location: LCCOMB_X47_Y39_N4
\LessThan2~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~1_cout\ = CARRY((\UUT_accel|resX1\(0) & !\muxposX[0]~12_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(0),
	datab => \muxposX[0]~12_combout\,
	datad => VCC,
	cout => \LessThan2~1_cout\);

-- Location: LCCOMB_X47_Y39_N6
\LessThan2~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~3_cout\ = CARRY((\muxposX[1]~10_combout\ & (!\Add6~2_combout\ & !\LessThan2~1_cout\)) # (!\muxposX[1]~10_combout\ & ((!\LessThan2~1_cout\) # (!\Add6~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[1]~10_combout\,
	datab => \Add6~2_combout\,
	datad => VCC,
	cin => \LessThan2~1_cout\,
	cout => \LessThan2~3_cout\);

-- Location: LCCOMB_X47_Y39_N8
\LessThan2~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~5_cout\ = CARRY((\Add9~2_combout\ & (\Add6~4_combout\ & !\LessThan2~3_cout\)) # (!\Add9~2_combout\ & ((\Add6~4_combout\) # (!\LessThan2~3_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add9~2_combout\,
	datab => \Add6~4_combout\,
	datad => VCC,
	cin => \LessThan2~3_cout\,
	cout => \LessThan2~5_cout\);

-- Location: LCCOMB_X47_Y39_N10
\LessThan2~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~7_cout\ = CARRY((\Add9~4_combout\ & ((!\LessThan2~5_cout\) # (!\Add6~6_combout\))) # (!\Add9~4_combout\ & (!\Add6~6_combout\ & !\LessThan2~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add9~4_combout\,
	datab => \Add6~6_combout\,
	datad => VCC,
	cin => \LessThan2~5_cout\,
	cout => \LessThan2~7_cout\);

-- Location: LCCOMB_X47_Y39_N12
\LessThan2~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~9_cout\ = CARRY((\Add6~8_combout\ & ((!\LessThan2~7_cout\) # (!\Add9~6_combout\))) # (!\Add6~8_combout\ & (!\Add9~6_combout\ & !\LessThan2~7_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~8_combout\,
	datab => \Add9~6_combout\,
	datad => VCC,
	cin => \LessThan2~7_cout\,
	cout => \LessThan2~9_cout\);

-- Location: LCCOMB_X47_Y39_N14
\LessThan2~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~11_cout\ = CARRY((\Add6~10_combout\ & (\Add9~8_combout\ & !\LessThan2~9_cout\)) # (!\Add6~10_combout\ & ((\Add9~8_combout\) # (!\LessThan2~9_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~10_combout\,
	datab => \Add9~8_combout\,
	datad => VCC,
	cin => \LessThan2~9_cout\,
	cout => \LessThan2~11_cout\);

-- Location: LCCOMB_X47_Y39_N16
\LessThan2~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~13_cout\ = CARRY((\Add9~10_combout\ & (!\Add6~12_combout\ & !\LessThan2~11_cout\)) # (!\Add9~10_combout\ & ((!\LessThan2~11_cout\) # (!\Add6~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add9~10_combout\,
	datab => \Add6~12_combout\,
	datad => VCC,
	cin => \LessThan2~11_cout\,
	cout => \LessThan2~13_cout\);

-- Location: LCCOMB_X47_Y39_N18
\LessThan2~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~15_cout\ = CARRY((\Add7~4_combout\ & (\Add9~12_combout\ & !\LessThan2~13_cout\)) # (!\Add7~4_combout\ & ((\Add9~12_combout\) # (!\LessThan2~13_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add7~4_combout\,
	datab => \Add9~12_combout\,
	datad => VCC,
	cin => \LessThan2~13_cout\,
	cout => \LessThan2~15_cout\);

-- Location: LCCOMB_X47_Y39_N20
\LessThan2~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~17_cout\ = CARRY((\Add9~14_combout\ & (!\Add7~3_combout\ & !\LessThan2~15_cout\)) # (!\Add9~14_combout\ & ((!\LessThan2~15_cout\) # (!\Add7~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add9~14_combout\,
	datab => \Add7~3_combout\,
	datad => VCC,
	cin => \LessThan2~15_cout\,
	cout => \LessThan2~17_cout\);

-- Location: LCCOMB_X47_Y39_N22
\LessThan2~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~18_combout\ = (\Add9~16_combout\ & (\LessThan2~17_cout\ & \Add7~2_combout\)) # (!\Add9~16_combout\ & ((\LessThan2~17_cout\) # (\Add7~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010101010000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add9~16_combout\,
	datad => \Add7~2_combout\,
	cin => \LessThan2~17_cout\,
	combout => \LessThan2~18_combout\);

-- Location: LCCOMB_X46_Y39_N30
\mux~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux~1_combout\ = (\mux~0_combout\) # ((\LessThan4~18_combout\) # ((\LessThan2~18_combout\) # (!\LessThan0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux~0_combout\,
	datab => \LessThan4~18_combout\,
	datac => \LessThan0~0_combout\,
	datad => \LessThan2~18_combout\,
	combout => \mux~1_combout\);

-- Location: LCCOMB_X44_Y39_N14
\LessThan1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~1_cout\ = CARRY((!\UUT_accel|resX1\(0) & \muxposX[0]~12_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(0),
	datab => \muxposX[0]~12_combout\,
	datad => VCC,
	cout => \LessThan1~1_cout\);

-- Location: LCCOMB_X44_Y39_N16
\LessThan1~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~3_cout\ = CARRY((\muxposX[1]~10_combout\ & (\Add6~2_combout\ & !\LessThan1~1_cout\)) # (!\muxposX[1]~10_combout\ & ((\Add6~2_combout\) # (!\LessThan1~1_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[1]~10_combout\,
	datab => \Add6~2_combout\,
	datad => VCC,
	cin => \LessThan1~1_cout\,
	cout => \LessThan1~3_cout\);

-- Location: LCCOMB_X44_Y39_N18
\LessThan1~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~5_cout\ = CARRY((\muxposX[2]~9_combout\ & ((!\LessThan1~3_cout\) # (!\Add6~4_combout\))) # (!\muxposX[2]~9_combout\ & (!\Add6~4_combout\ & !\LessThan1~3_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[2]~9_combout\,
	datab => \Add6~4_combout\,
	datad => VCC,
	cin => \LessThan1~3_cout\,
	cout => \LessThan1~5_cout\);

-- Location: LCCOMB_X44_Y39_N20
\LessThan1~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~7_cout\ = CARRY((\muxposX[3]~8_combout\ & (\Add6~6_combout\ & !\LessThan1~5_cout\)) # (!\muxposX[3]~8_combout\ & ((\Add6~6_combout\) # (!\LessThan1~5_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[3]~8_combout\,
	datab => \Add6~6_combout\,
	datad => VCC,
	cin => \LessThan1~5_cout\,
	cout => \LessThan1~7_cout\);

-- Location: LCCOMB_X44_Y39_N22
\LessThan1~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~9_cout\ = CARRY((\muxposX[4]~7_combout\ & ((!\LessThan1~7_cout\) # (!\Add6~8_combout\))) # (!\muxposX[4]~7_combout\ & (!\Add6~8_combout\ & !\LessThan1~7_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[4]~7_combout\,
	datab => \Add6~8_combout\,
	datad => VCC,
	cin => \LessThan1~7_cout\,
	cout => \LessThan1~9_cout\);

-- Location: LCCOMB_X44_Y39_N24
\LessThan1~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~11_cout\ = CARRY((\Add6~10_combout\ & ((!\LessThan1~9_cout\) # (!\muxposX[5]~6_combout\))) # (!\Add6~10_combout\ & (!\muxposX[5]~6_combout\ & !\LessThan1~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~10_combout\,
	datab => \muxposX[5]~6_combout\,
	datad => VCC,
	cin => \LessThan1~9_cout\,
	cout => \LessThan1~11_cout\);

-- Location: LCCOMB_X44_Y39_N26
\LessThan1~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~13_cout\ = CARRY((\muxposX[6]~11_combout\ & ((\Add6~12_combout\) # (!\LessThan1~11_cout\))) # (!\muxposX[6]~11_combout\ & (\Add6~12_combout\ & !\LessThan1~11_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[6]~11_combout\,
	datab => \Add6~12_combout\,
	datad => VCC,
	cin => \LessThan1~11_cout\,
	cout => \LessThan1~13_cout\);

-- Location: LCCOMB_X44_Y39_N28
\LessThan1~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~15_cout\ = CARRY((\Add7~4_combout\ & ((!\LessThan1~13_cout\) # (!\muxposX[7]~5_combout\))) # (!\Add7~4_combout\ & (!\muxposX[7]~5_combout\ & !\LessThan1~13_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add7~4_combout\,
	datab => \muxposX[7]~5_combout\,
	datad => VCC,
	cin => \LessThan1~13_cout\,
	cout => \LessThan1~15_cout\);

-- Location: LCCOMB_X44_Y39_N30
\LessThan1~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~16_combout\ = (\muxposX[8]~4_combout\ & ((\Add7~3_combout\) # (!\LessThan1~15_cout\))) # (!\muxposX[8]~4_combout\ & (!\LessThan1~15_cout\ & \Add7~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[8]~4_combout\,
	datad => \Add7~3_combout\,
	cin => \LessThan1~15_cout\,
	combout => \LessThan1~16_combout\);

-- Location: LCCOMB_X45_Y39_N28
\LessThan1~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~18_combout\ = (!\Add7~2_combout\ & \LessThan1~16_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Add7~2_combout\,
	datad => \LessThan1~16_combout\,
	combout => \LessThan1~18_combout\);

-- Location: LCCOMB_X46_Y39_N8
\cptpos[1]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cptpos[1]~0_combout\ = (\reset~input_o\) # ((!\LessThan3~20_combout\ & (!\mux~1_combout\ & !\LessThan1~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan3~20_combout\,
	datab => \reset~input_o\,
	datac => \mux~1_combout\,
	datad => \LessThan1~18_combout\,
	combout => \cptpos[1]~0_combout\);

-- Location: FF_X45_Y38_N1
\cptpos[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \mux[0]~6_combout\,
	sload => VCC,
	ena => \cptpos[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cptpos(0));

-- Location: LCCOMB_X46_Y38_N4
\Add4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add4~0_combout\ = cptpos(0) $ (cptpos(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(0),
	datac => cptpos(1),
	combout => \Add4~0_combout\);

-- Location: FF_X46_Y38_N5
\cptpos[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \Add4~0_combout\,
	sclr => \reset~input_o\,
	ena => \cptpos[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cptpos(1));

-- Location: LCCOMB_X47_Y38_N28
\mux[2]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux[2]~5_combout\ = (!\reset~input_o\ & (cptpos(2) $ (((cptpos(1) & cptpos(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => cptpos(1),
	datac => cptpos(2),
	datad => cptpos(0),
	combout => \mux[2]~5_combout\);

-- Location: FF_X47_Y38_N29
\cptpos[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \mux[2]~5_combout\,
	ena => \cptpos[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cptpos(2));

-- Location: LCCOMB_X47_Y38_N2
\muxposX[8]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[8]~4_combout\ = (cptpos(2) & ((cptpos(0)) # ((cptpos(1) & cptpos(3))))) # (!cptpos(2) & (cptpos(0) & (cptpos(1) $ (cptpos(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(2),
	datab => cptpos(1),
	datac => cptpos(3),
	datad => cptpos(0),
	combout => \muxposX[8]~4_combout\);

-- Location: FF_X50_Y36_N21
\iCtlVga|beamX[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \iCtlVga|beamX[7]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamX\(7));

-- Location: FF_X50_Y36_N19
\iCtlVga|beamX[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \iCtlVga|beamX[6]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamX\(6));

-- Location: FF_X50_Y36_N17
\iCtlVga|beamX[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \iCtlVga|beamX[5]~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamX\(5));

-- Location: LCCOMB_X50_Y36_N4
\iCtlVga|beamX[4]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[4]~feeder_combout\ = \iCtlVga|beamX[4]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \iCtlVga|beamX[4]~14_combout\,
	combout => \iCtlVga|beamX[4]~feeder_combout\);

-- Location: FF_X50_Y36_N5
\iCtlVga|beamX[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \iCtlVga|beamX[4]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamX\(4));

-- Location: LCCOMB_X50_Y36_N26
\iCtlVga|beamX[3]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[3]~feeder_combout\ = \iCtlVga|beamX[3]~12_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|beamX[3]~12_combout\,
	combout => \iCtlVga|beamX[3]~feeder_combout\);

-- Location: FF_X50_Y36_N27
\iCtlVga|beamX[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \iCtlVga|beamX[3]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamX\(3));

-- Location: LCCOMB_X50_Y36_N0
\iCtlVga|beamX[2]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[2]~feeder_combout\ = \iCtlVga|beamX[2]~10_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|beamX[2]~10_combout\,
	combout => \iCtlVga|beamX[2]~feeder_combout\);

-- Location: FF_X50_Y36_N1
\iCtlVga|beamX[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \iCtlVga|beamX[2]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamX\(2));

-- Location: LCCOMB_X49_Y38_N22
\iCtlVga|beamX[1]~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[1]~26_combout\ = !\iCtlVga|cpth\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|cpth\(1),
	combout => \iCtlVga|beamX[1]~26_combout\);

-- Location: FF_X49_Y38_N3
\iCtlVga|beamX[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \iCtlVga|beamX[1]~26_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamX\(1));

-- Location: FF_X49_Y38_N29
\iCtlVga|beamX[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \iCtlVga|cpth\(0),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamX\(0));

-- Location: LCCOMB_X47_Y38_N4
\LessThan5~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan5~1_cout\ = CARRY((\muxposX[0]~12_combout\ & !\iCtlVga|beamX\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[0]~12_combout\,
	datab => \iCtlVga|beamX\(0),
	datad => VCC,
	cout => \LessThan5~1_cout\);

-- Location: LCCOMB_X47_Y38_N6
\LessThan5~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan5~3_cout\ = CARRY((\iCtlVga|beamX\(1) & ((!\LessThan5~1_cout\) # (!\muxposX[1]~10_combout\))) # (!\iCtlVga|beamX\(1) & (!\muxposX[1]~10_combout\ & !\LessThan5~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(1),
	datab => \muxposX[1]~10_combout\,
	datad => VCC,
	cin => \LessThan5~1_cout\,
	cout => \LessThan5~3_cout\);

-- Location: LCCOMB_X47_Y38_N8
\LessThan5~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan5~5_cout\ = CARRY((\muxposX[2]~9_combout\ & ((!\LessThan5~3_cout\) # (!\iCtlVga|beamX\(2)))) # (!\muxposX[2]~9_combout\ & (!\iCtlVga|beamX\(2) & !\LessThan5~3_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[2]~9_combout\,
	datab => \iCtlVga|beamX\(2),
	datad => VCC,
	cin => \LessThan5~3_cout\,
	cout => \LessThan5~5_cout\);

-- Location: LCCOMB_X47_Y38_N10
\LessThan5~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan5~7_cout\ = CARRY((\iCtlVga|beamX\(3) & ((!\LessThan5~5_cout\) # (!\muxposX[3]~8_combout\))) # (!\iCtlVga|beamX\(3) & (!\muxposX[3]~8_combout\ & !\LessThan5~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(3),
	datab => \muxposX[3]~8_combout\,
	datad => VCC,
	cin => \LessThan5~5_cout\,
	cout => \LessThan5~7_cout\);

-- Location: LCCOMB_X47_Y38_N12
\LessThan5~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan5~9_cout\ = CARRY((\iCtlVga|beamX\(4) & (\muxposX[4]~7_combout\ & !\LessThan5~7_cout\)) # (!\iCtlVga|beamX\(4) & ((\muxposX[4]~7_combout\) # (!\LessThan5~7_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(4),
	datab => \muxposX[4]~7_combout\,
	datad => VCC,
	cin => \LessThan5~7_cout\,
	cout => \LessThan5~9_cout\);

-- Location: LCCOMB_X47_Y38_N14
\LessThan5~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan5~11_cout\ = CARRY((\muxposX[5]~6_combout\ & (\iCtlVga|beamX\(5) & !\LessThan5~9_cout\)) # (!\muxposX[5]~6_combout\ & ((\iCtlVga|beamX\(5)) # (!\LessThan5~9_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[5]~6_combout\,
	datab => \iCtlVga|beamX\(5),
	datad => VCC,
	cin => \LessThan5~9_cout\,
	cout => \LessThan5~11_cout\);

-- Location: LCCOMB_X47_Y38_N16
\LessThan5~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan5~13_cout\ = CARRY((\iCtlVga|beamX\(6) & (\muxposX[6]~11_combout\ & !\LessThan5~11_cout\)) # (!\iCtlVga|beamX\(6) & ((\muxposX[6]~11_combout\) # (!\LessThan5~11_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(6),
	datab => \muxposX[6]~11_combout\,
	datad => VCC,
	cin => \LessThan5~11_cout\,
	cout => \LessThan5~13_cout\);

-- Location: LCCOMB_X47_Y38_N18
\LessThan5~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan5~15_cout\ = CARRY((\iCtlVga|beamX\(7) & ((!\LessThan5~13_cout\) # (!\muxposX[7]~5_combout\))) # (!\iCtlVga|beamX\(7) & (!\muxposX[7]~5_combout\ & !\LessThan5~13_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(7),
	datab => \muxposX[7]~5_combout\,
	datad => VCC,
	cin => \LessThan5~13_cout\,
	cout => \LessThan5~15_cout\);

-- Location: LCCOMB_X47_Y38_N20
\LessThan5~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan5~16_combout\ = (\iCtlVga|beamX\(8) & (!\LessThan5~15_cout\ & \muxposX[8]~4_combout\)) # (!\iCtlVga|beamX\(8) & ((\muxposX[8]~4_combout\) # (!\LessThan5~15_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|beamX\(8),
	datad => \muxposX[8]~4_combout\,
	cin => \LessThan5~15_cout\,
	combout => \LessThan5~16_combout\);

-- Location: LCCOMB_X47_Y38_N0
\iCtlVga|redComb[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|redComb[0]~1_combout\ = (\iCtlVga|beamX\(9)) # (!\LessThan5~16_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \iCtlVga|beamX\(9),
	datad => \LessThan5~16_combout\,
	combout => \iCtlVga|redComb[0]~1_combout\);

-- Location: LCCOMB_X45_Y36_N6
\iCtlVga|beamY[3]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamY[3]~8_cout\ = CARRY(\iCtlVga|cptv\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(2),
	datad => VCC,
	cout => \iCtlVga|beamY[3]~8_cout\);

-- Location: LCCOMB_X45_Y36_N8
\iCtlVga|beamY[3]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamY[3]~9_combout\ = (\iCtlVga|cptv\(3) & (\iCtlVga|beamY[3]~8_cout\ & VCC)) # (!\iCtlVga|cptv\(3) & (!\iCtlVga|beamY[3]~8_cout\))
-- \iCtlVga|beamY[3]~10\ = CARRY((!\iCtlVga|cptv\(3) & !\iCtlVga|beamY[3]~8_cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(3),
	datad => VCC,
	cin => \iCtlVga|beamY[3]~8_cout\,
	combout => \iCtlVga|beamY[3]~9_combout\,
	cout => \iCtlVga|beamY[3]~10\);

-- Location: LCCOMB_X45_Y36_N10
\iCtlVga|beamY[4]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamY[4]~11_combout\ = (\iCtlVga|cptv\(4) & ((GND) # (!\iCtlVga|beamY[3]~10\))) # (!\iCtlVga|cptv\(4) & (\iCtlVga|beamY[3]~10\ $ (GND)))
-- \iCtlVga|beamY[4]~12\ = CARRY((\iCtlVga|cptv\(4)) # (!\iCtlVga|beamY[3]~10\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cptv\(4),
	datad => VCC,
	cin => \iCtlVga|beamY[3]~10\,
	combout => \iCtlVga|beamY[4]~11_combout\,
	cout => \iCtlVga|beamY[4]~12\);

-- Location: LCCOMB_X45_Y36_N12
\iCtlVga|beamY[5]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamY[5]~13_combout\ = (\iCtlVga|cptv\(5) & (!\iCtlVga|beamY[4]~12\)) # (!\iCtlVga|cptv\(5) & ((\iCtlVga|beamY[4]~12\) # (GND)))
-- \iCtlVga|beamY[5]~14\ = CARRY((!\iCtlVga|beamY[4]~12\) # (!\iCtlVga|cptv\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(5),
	datad => VCC,
	cin => \iCtlVga|beamY[4]~12\,
	combout => \iCtlVga|beamY[5]~13_combout\,
	cout => \iCtlVga|beamY[5]~14\);

-- Location: LCCOMB_X45_Y36_N14
\iCtlVga|beamY[6]~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamY[6]~15_combout\ = (\iCtlVga|cptv\(6) & ((GND) # (!\iCtlVga|beamY[5]~14\))) # (!\iCtlVga|cptv\(6) & (\iCtlVga|beamY[5]~14\ $ (GND)))
-- \iCtlVga|beamY[6]~16\ = CARRY((\iCtlVga|cptv\(6)) # (!\iCtlVga|beamY[5]~14\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(6),
	datad => VCC,
	cin => \iCtlVga|beamY[5]~14\,
	combout => \iCtlVga|beamY[6]~15_combout\,
	cout => \iCtlVga|beamY[6]~16\);

-- Location: LCCOMB_X45_Y36_N16
\iCtlVga|beamY[7]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamY[7]~17_combout\ = (\iCtlVga|cptv\(7) & (\iCtlVga|beamY[6]~16\ & VCC)) # (!\iCtlVga|cptv\(7) & (!\iCtlVga|beamY[6]~16\))
-- \iCtlVga|beamY[7]~18\ = CARRY((!\iCtlVga|cptv\(7) & !\iCtlVga|beamY[6]~16\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(7),
	datad => VCC,
	cin => \iCtlVga|beamY[6]~16\,
	combout => \iCtlVga|beamY[7]~17_combout\,
	cout => \iCtlVga|beamY[7]~18\);

-- Location: LCCOMB_X45_Y36_N18
\iCtlVga|beamY[8]~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamY[8]~19_combout\ = (\iCtlVga|cptv\(8) & ((GND) # (!\iCtlVga|beamY[7]~18\))) # (!\iCtlVga|cptv\(8) & (\iCtlVga|beamY[7]~18\ $ (GND)))
-- \iCtlVga|beamY[8]~20\ = CARRY((\iCtlVga|cptv\(8)) # (!\iCtlVga|beamY[7]~18\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cptv\(8),
	datad => VCC,
	cin => \iCtlVga|beamY[7]~18\,
	combout => \iCtlVga|beamY[8]~19_combout\,
	cout => \iCtlVga|beamY[8]~20\);

-- Location: LCCOMB_X45_Y36_N20
\iCtlVga|beamY[9]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamY[9]~21_combout\ = \iCtlVga|cptv\(9) $ (!\iCtlVga|beamY[8]~20\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cptv\(9),
	cin => \iCtlVga|beamY[8]~20\,
	combout => \iCtlVga|beamY[9]~21_combout\);

-- Location: FF_X45_Y36_N21
\iCtlVga|beamY[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \iCtlVga|beamY[9]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamY\(9));

-- Location: FF_X45_Y36_N19
\iCtlVga|beamY[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \iCtlVga|beamY[8]~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamY\(8));

-- Location: FF_X45_Y36_N17
\iCtlVga|beamY[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \iCtlVga|beamY[7]~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamY\(7));

-- Location: FF_X45_Y36_N15
\iCtlVga|beamY[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \iCtlVga|beamY[6]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamY\(6));

-- Location: FF_X45_Y36_N29
\iCtlVga|beamY[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \iCtlVga|beamY[5]~13_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamY\(5));

-- Location: FF_X45_Y36_N13
\iCtlVga|beamY[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \iCtlVga|beamY[4]~11_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamY\(4));

-- Location: LCCOMB_X45_Y37_N0
\iCtlVga|beamY[3]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamY[3]~feeder_combout\ = \iCtlVga|beamY[3]~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|beamY[3]~9_combout\,
	combout => \iCtlVga|beamY[3]~feeder_combout\);

-- Location: FF_X45_Y37_N1
\iCtlVga|beamY[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \iCtlVga|beamY[3]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamY\(3));

-- Location: LCCOMB_X44_Y36_N2
\iCtlVga|beamY[2]~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamY[2]~23_combout\ = !\iCtlVga|cptv\(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|cptv\(2),
	combout => \iCtlVga|beamY[2]~23_combout\);

-- Location: LCCOMB_X44_Y38_N30
\iCtlVga|beamY[2]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamY[2]~feeder_combout\ = \iCtlVga|beamY[2]~23_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|beamY[2]~23_combout\,
	combout => \iCtlVga|beamY[2]~feeder_combout\);

-- Location: FF_X44_Y38_N31
\iCtlVga|beamY[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \iCtlVga|beamY[2]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamY\(2));

-- Location: FF_X45_Y37_N7
\iCtlVga|beamY[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \iCtlVga|cptv\(1),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamY\(1));

-- Location: LCCOMB_X44_Y38_N28
\iCtlVga|beamY[0]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamY[0]~feeder_combout\ = \iCtlVga|cptv\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|cptv\(0),
	combout => \iCtlVga|beamY[0]~feeder_combout\);

-- Location: FF_X44_Y38_N29
\iCtlVga|beamY[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \iCtlVga|beamY[0]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamY\(0));

-- Location: LCCOMB_X46_Y34_N10
\LessThan8~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan8~1_cout\ = CARRY((\iCtlVga|beamY\(0) & !\muxposY[0]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(0),
	datab => \muxposY[0]~8_combout\,
	datad => VCC,
	cout => \LessThan8~1_cout\);

-- Location: LCCOMB_X46_Y34_N12
\LessThan8~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan8~3_cout\ = CARRY((\iCtlVga|beamY\(1) & (!\muxposY[1]~7_combout\ & !\LessThan8~1_cout\)) # (!\iCtlVga|beamY\(1) & ((!\LessThan8~1_cout\) # (!\muxposY[1]~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(1),
	datab => \muxposY[1]~7_combout\,
	datad => VCC,
	cin => \LessThan8~1_cout\,
	cout => \LessThan8~3_cout\);

-- Location: LCCOMB_X46_Y34_N14
\LessThan8~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan8~5_cout\ = CARRY((\Add10~2_combout\ & (\iCtlVga|beamY\(2) & !\LessThan8~3_cout\)) # (!\Add10~2_combout\ & ((\iCtlVga|beamY\(2)) # (!\LessThan8~3_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add10~2_combout\,
	datab => \iCtlVga|beamY\(2),
	datad => VCC,
	cin => \LessThan8~3_cout\,
	cout => \LessThan8~5_cout\);

-- Location: LCCOMB_X46_Y34_N16
\LessThan8~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan8~7_cout\ = CARRY((\iCtlVga|beamY\(3) & (\Add10~4_combout\ & !\LessThan8~5_cout\)) # (!\iCtlVga|beamY\(3) & ((\Add10~4_combout\) # (!\LessThan8~5_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(3),
	datab => \Add10~4_combout\,
	datad => VCC,
	cin => \LessThan8~5_cout\,
	cout => \LessThan8~7_cout\);

-- Location: LCCOMB_X46_Y34_N18
\LessThan8~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan8~9_cout\ = CARRY((\Add10~6_combout\ & (\iCtlVga|beamY\(4) & !\LessThan8~7_cout\)) # (!\Add10~6_combout\ & ((\iCtlVga|beamY\(4)) # (!\LessThan8~7_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add10~6_combout\,
	datab => \iCtlVga|beamY\(4),
	datad => VCC,
	cin => \LessThan8~7_cout\,
	cout => \LessThan8~9_cout\);

-- Location: LCCOMB_X46_Y34_N20
\LessThan8~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan8~11_cout\ = CARRY((\Add10~8_combout\ & ((!\LessThan8~9_cout\) # (!\iCtlVga|beamY\(5)))) # (!\Add10~8_combout\ & (!\iCtlVga|beamY\(5) & !\LessThan8~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add10~8_combout\,
	datab => \iCtlVga|beamY\(5),
	datad => VCC,
	cin => \LessThan8~9_cout\,
	cout => \LessThan8~11_cout\);

-- Location: LCCOMB_X46_Y34_N22
\LessThan8~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan8~13_cout\ = CARRY((\iCtlVga|beamY\(6) & ((!\LessThan8~11_cout\) # (!\Add10~10_combout\))) # (!\iCtlVga|beamY\(6) & (!\Add10~10_combout\ & !\LessThan8~11_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(6),
	datab => \Add10~10_combout\,
	datad => VCC,
	cin => \LessThan8~11_cout\,
	cout => \LessThan8~13_cout\);

-- Location: LCCOMB_X46_Y34_N24
\LessThan8~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan8~15_cout\ = CARRY((\Add10~12_combout\ & ((!\LessThan8~13_cout\) # (!\iCtlVga|beamY\(7)))) # (!\Add10~12_combout\ & (!\iCtlVga|beamY\(7) & !\LessThan8~13_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add10~12_combout\,
	datab => \iCtlVga|beamY\(7),
	datad => VCC,
	cin => \LessThan8~13_cout\,
	cout => \LessThan8~15_cout\);

-- Location: LCCOMB_X46_Y34_N26
\LessThan8~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan8~17_cout\ = CARRY((\iCtlVga|beamY\(8) & ((!\LessThan8~15_cout\) # (!\Add10~14_combout\))) # (!\iCtlVga|beamY\(8) & (!\Add10~14_combout\ & !\LessThan8~15_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(8),
	datab => \Add10~14_combout\,
	datad => VCC,
	cin => \LessThan8~15_cout\,
	cout => \LessThan8~17_cout\);

-- Location: LCCOMB_X46_Y34_N28
\LessThan8~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan8~18_combout\ = (\iCtlVga|beamY\(9) & ((\LessThan8~17_cout\) # (!\Add10~16_combout\))) # (!\iCtlVga|beamY\(9) & (\LessThan8~17_cout\ & !\Add10~16_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011111010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(9),
	datad => \Add10~16_combout\,
	cin => \LessThan8~17_cout\,
	combout => \LessThan8~18_combout\);

-- Location: LCCOMB_X44_Y38_N4
\LessThan7~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan7~1_cout\ = CARRY((\muxposY[0]~8_combout\ & !\iCtlVga|beamY\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[0]~8_combout\,
	datab => \iCtlVga|beamY\(0),
	datad => VCC,
	cout => \LessThan7~1_cout\);

-- Location: LCCOMB_X44_Y38_N6
\LessThan7~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan7~3_cout\ = CARRY((\muxposY[1]~7_combout\ & (\iCtlVga|beamY\(1) & !\LessThan7~1_cout\)) # (!\muxposY[1]~7_combout\ & ((\iCtlVga|beamY\(1)) # (!\LessThan7~1_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[1]~7_combout\,
	datab => \iCtlVga|beamY\(1),
	datad => VCC,
	cin => \LessThan7~1_cout\,
	cout => \LessThan7~3_cout\);

-- Location: LCCOMB_X44_Y38_N8
\LessThan7~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan7~5_cout\ = CARRY((\iCtlVga|beamY\(2) & (\muxposY[2]~6_combout\ & !\LessThan7~3_cout\)) # (!\iCtlVga|beamY\(2) & ((\muxposY[2]~6_combout\) # (!\LessThan7~3_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(2),
	datab => \muxposY[2]~6_combout\,
	datad => VCC,
	cin => \LessThan7~3_cout\,
	cout => \LessThan7~5_cout\);

-- Location: LCCOMB_X44_Y38_N10
\LessThan7~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan7~7_cout\ = CARRY((\iCtlVga|beamY\(3) & ((!\LessThan7~5_cout\) # (!\muxposY[3]~5_combout\))) # (!\iCtlVga|beamY\(3) & (!\muxposY[3]~5_combout\ & !\LessThan7~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(3),
	datab => \muxposY[3]~5_combout\,
	datad => VCC,
	cin => \LessThan7~5_cout\,
	cout => \LessThan7~7_cout\);

-- Location: LCCOMB_X44_Y38_N12
\LessThan7~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan7~9_cout\ = CARRY((\iCtlVga|beamY\(4) & (\muxposY[4]~4_combout\ & !\LessThan7~7_cout\)) # (!\iCtlVga|beamY\(4) & ((\muxposY[4]~4_combout\) # (!\LessThan7~7_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(4),
	datab => \muxposY[4]~4_combout\,
	datad => VCC,
	cin => \LessThan7~7_cout\,
	cout => \LessThan7~9_cout\);

-- Location: LCCOMB_X44_Y38_N14
\LessThan7~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan7~11_cout\ = CARRY((\muxposY[5]~3_combout\ & (\iCtlVga|beamY\(5) & !\LessThan7~9_cout\)) # (!\muxposY[5]~3_combout\ & ((\iCtlVga|beamY\(5)) # (!\LessThan7~9_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[5]~3_combout\,
	datab => \iCtlVga|beamY\(5),
	datad => VCC,
	cin => \LessThan7~9_cout\,
	cout => \LessThan7~11_cout\);

-- Location: LCCOMB_X44_Y38_N16
\LessThan7~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan7~13_cout\ = CARRY((\iCtlVga|beamY\(6) & (\muxposY[6]~2_combout\ & !\LessThan7~11_cout\)) # (!\iCtlVga|beamY\(6) & ((\muxposY[6]~2_combout\) # (!\LessThan7~11_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(6),
	datab => \muxposY[6]~2_combout\,
	datad => VCC,
	cin => \LessThan7~11_cout\,
	cout => \LessThan7~13_cout\);

-- Location: LCCOMB_X44_Y38_N18
\LessThan7~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan7~15_cout\ = CARRY((\muxposY[7]~1_combout\ & (\iCtlVga|beamY\(7) & !\LessThan7~13_cout\)) # (!\muxposY[7]~1_combout\ & ((\iCtlVga|beamY\(7)) # (!\LessThan7~13_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[7]~1_combout\,
	datab => \iCtlVga|beamY\(7),
	datad => VCC,
	cin => \LessThan7~13_cout\,
	cout => \LessThan7~15_cout\);

-- Location: LCCOMB_X44_Y38_N20
\LessThan7~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan7~16_combout\ = (\muxposY[8]~9_combout\ & ((!\iCtlVga|beamY\(8)) # (!\LessThan7~15_cout\))) # (!\muxposY[8]~9_combout\ & (!\LessThan7~15_cout\ & !\iCtlVga|beamY\(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[8]~9_combout\,
	datad => \iCtlVga|beamY\(8),
	cin => \LessThan7~15_cout\,
	combout => \LessThan7~16_combout\);

-- Location: LCCOMB_X46_Y36_N6
\iCtlVga|blank~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|blank~7_combout\ = (\iCtlVga|cptv\(9) & ((\iCtlVga|cptv\(3)) # ((\iCtlVga|cptv\(2)) # (!\iCtlVga|LessThan7~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(3),
	datab => \iCtlVga|cptv\(9),
	datac => \iCtlVga|LessThan7~0_combout\,
	datad => \iCtlVga|cptv\(2),
	combout => \iCtlVga|blank~7_combout\);

-- Location: LCCOMB_X46_Y36_N16
\iCtlVga|blank~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|blank~4_combout\ = (!\iCtlVga|cptv\(6) & (!\iCtlVga|cptv\(7) & !\iCtlVga|cptv\(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cptv\(6),
	datac => \iCtlVga|cptv\(7),
	datad => \iCtlVga|cptv\(8),
	combout => \iCtlVga|blank~4_combout\);

-- Location: LCCOMB_X45_Y36_N28
\iCtlVga|blank~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|blank~2_combout\ = (!\iCtlVga|cptv\(3) & !\iCtlVga|cptv\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cptv\(3),
	datad => \iCtlVga|cptv\(2),
	combout => \iCtlVga|blank~2_combout\);

-- Location: LCCOMB_X45_Y36_N4
\iCtlVga|blank~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|blank~5_combout\ = (\iCtlVga|cptv\(5) & (!\iCtlVga|cptv\(4) & ((\iCtlVga|blank~2_combout\)))) # (!\iCtlVga|cptv\(5) & (((!\iCtlVga|cptv\(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100011100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(4),
	datab => \iCtlVga|cptv\(5),
	datac => \iCtlVga|cptv\(9),
	datad => \iCtlVga|blank~2_combout\,
	combout => \iCtlVga|blank~5_combout\);

-- Location: LCCOMB_X49_Y36_N28
\iCtlVga|LessThan1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan1~0_combout\ = (!\iCtlVga|cpth\(4) & (((!\iCtlVga|cpth\(2) & !\iCtlVga|cpth\(1))) # (!\iCtlVga|cpth\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(3),
	datab => \iCtlVga|cpth\(2),
	datac => \iCtlVga|cpth\(4),
	datad => \iCtlVga|cpth\(1),
	combout => \iCtlVga|LessThan1~0_combout\);

-- Location: LCCOMB_X49_Y36_N2
\iCtlVga|LessThan1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan1~1_combout\ = (!\iCtlVga|cpth\(5) & (!\iCtlVga|cpth\(6) & \iCtlVga|LessThan1~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cpth\(5),
	datac => \iCtlVga|cpth\(6),
	datad => \iCtlVga|LessThan1~0_combout\,
	combout => \iCtlVga|LessThan1~1_combout\);

-- Location: LCCOMB_X49_Y36_N0
\iCtlVga|blank~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|blank~3_combout\ = (\iCtlVga|cpth\(9) & (\iCtlVga|cpth\(8) & ((\iCtlVga|cpth\(7)) # (!\iCtlVga|LessThan1~1_combout\)))) # (!\iCtlVga|cpth\(9) & (!\iCtlVga|cpth\(8) & ((\iCtlVga|LessThan1~1_combout\) # (!\iCtlVga|cpth\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001111000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(7),
	datab => \iCtlVga|cpth\(9),
	datac => \iCtlVga|cpth\(8),
	datad => \iCtlVga|LessThan1~1_combout\,
	combout => \iCtlVga|blank~3_combout\);

-- Location: LCCOMB_X46_Y36_N18
\iCtlVga|blank~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|blank~6_combout\ = (\iCtlVga|blank~7_combout\) # ((\iCtlVga|blank~3_combout\) # ((\iCtlVga|blank~4_combout\ & \iCtlVga|blank~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|blank~7_combout\,
	datab => \iCtlVga|blank~4_combout\,
	datac => \iCtlVga|blank~5_combout\,
	datad => \iCtlVga|blank~3_combout\,
	combout => \iCtlVga|blank~6_combout\);

-- Location: LCCOMB_X46_Y34_N8
\iCtlVga|redComb[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|redComb[0]~0_combout\ = (\LessThan0~0_combout\ & (!\iCtlVga|blank~6_combout\ & ((\iCtlVga|beamY\(9)) # (!\LessThan7~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan0~0_combout\,
	datab => \LessThan7~16_combout\,
	datac => \iCtlVga|beamY\(9),
	datad => \iCtlVga|blank~6_combout\,
	combout => \iCtlVga|redComb[0]~0_combout\);

-- Location: LCCOMB_X47_Y34_N0
\LessThan6~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan6~1_cout\ = CARRY((!\muxposX[0]~12_combout\ & \iCtlVga|beamX\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[0]~12_combout\,
	datab => \iCtlVga|beamX\(0),
	datad => VCC,
	cout => \LessThan6~1_cout\);

-- Location: LCCOMB_X47_Y34_N2
\LessThan6~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan6~3_cout\ = CARRY((\iCtlVga|beamX\(1) & (!\muxposX[1]~10_combout\ & !\LessThan6~1_cout\)) # (!\iCtlVga|beamX\(1) & ((!\LessThan6~1_cout\) # (!\muxposX[1]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(1),
	datab => \muxposX[1]~10_combout\,
	datad => VCC,
	cin => \LessThan6~1_cout\,
	cout => \LessThan6~3_cout\);

-- Location: LCCOMB_X47_Y34_N4
\LessThan6~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan6~5_cout\ = CARRY((\Add9~2_combout\ & (\iCtlVga|beamX\(2) & !\LessThan6~3_cout\)) # (!\Add9~2_combout\ & ((\iCtlVga|beamX\(2)) # (!\LessThan6~3_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add9~2_combout\,
	datab => \iCtlVga|beamX\(2),
	datad => VCC,
	cin => \LessThan6~3_cout\,
	cout => \LessThan6~5_cout\);

-- Location: LCCOMB_X47_Y34_N6
\LessThan6~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan6~7_cout\ = CARRY((\iCtlVga|beamX\(3) & (\Add9~4_combout\ & !\LessThan6~5_cout\)) # (!\iCtlVga|beamX\(3) & ((\Add9~4_combout\) # (!\LessThan6~5_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(3),
	datab => \Add9~4_combout\,
	datad => VCC,
	cin => \LessThan6~5_cout\,
	cout => \LessThan6~7_cout\);

-- Location: LCCOMB_X47_Y34_N8
\LessThan6~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan6~9_cout\ = CARRY((\Add9~6_combout\ & (\iCtlVga|beamX\(4) & !\LessThan6~7_cout\)) # (!\Add9~6_combout\ & ((\iCtlVga|beamX\(4)) # (!\LessThan6~7_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add9~6_combout\,
	datab => \iCtlVga|beamX\(4),
	datad => VCC,
	cin => \LessThan6~7_cout\,
	cout => \LessThan6~9_cout\);

-- Location: LCCOMB_X47_Y34_N10
\LessThan6~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan6~11_cout\ = CARRY((\iCtlVga|beamX\(5) & (\Add9~8_combout\ & !\LessThan6~9_cout\)) # (!\iCtlVga|beamX\(5) & ((\Add9~8_combout\) # (!\LessThan6~9_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(5),
	datab => \Add9~8_combout\,
	datad => VCC,
	cin => \LessThan6~9_cout\,
	cout => \LessThan6~11_cout\);

-- Location: LCCOMB_X47_Y34_N12
\LessThan6~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan6~13_cout\ = CARRY((\Add9~10_combout\ & (\iCtlVga|beamX\(6) & !\LessThan6~11_cout\)) # (!\Add9~10_combout\ & ((\iCtlVga|beamX\(6)) # (!\LessThan6~11_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add9~10_combout\,
	datab => \iCtlVga|beamX\(6),
	datad => VCC,
	cin => \LessThan6~11_cout\,
	cout => \LessThan6~13_cout\);

-- Location: LCCOMB_X47_Y34_N14
\LessThan6~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan6~15_cout\ = CARRY((\iCtlVga|beamX\(7) & (\Add9~12_combout\ & !\LessThan6~13_cout\)) # (!\iCtlVga|beamX\(7) & ((\Add9~12_combout\) # (!\LessThan6~13_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(7),
	datab => \Add9~12_combout\,
	datad => VCC,
	cin => \LessThan6~13_cout\,
	cout => \LessThan6~15_cout\);

-- Location: LCCOMB_X47_Y34_N16
\LessThan6~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan6~17_cout\ = CARRY((\iCtlVga|beamX\(8) & ((!\LessThan6~15_cout\) # (!\Add9~14_combout\))) # (!\iCtlVga|beamX\(8) & (!\Add9~14_combout\ & !\LessThan6~15_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(8),
	datab => \Add9~14_combout\,
	datad => VCC,
	cin => \LessThan6~15_cout\,
	cout => \LessThan6~17_cout\);

-- Location: LCCOMB_X47_Y34_N18
\LessThan6~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan6~18_combout\ = (\iCtlVga|beamX\(9) & ((\LessThan6~17_cout\) # (!\Add9~16_combout\))) # (!\iCtlVga|beamX\(9) & (\LessThan6~17_cout\ & !\Add9~16_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011111010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(9),
	datad => \Add9~16_combout\,
	cin => \LessThan6~17_cout\,
	combout => \LessThan6~18_combout\);

-- Location: LCCOMB_X46_Y34_N2
\iCtlVga|redComb[0]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|redComb[0]~2_combout\ = (\iCtlVga|redComb[0]~1_combout\ & (!\LessThan8~18_combout\ & (\iCtlVga|redComb[0]~0_combout\ & !\LessThan6~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|redComb[0]~1_combout\,
	datab => \LessThan8~18_combout\,
	datac => \iCtlVga|redComb[0]~0_combout\,
	datad => \LessThan6~18_combout\,
	combout => \iCtlVga|redComb[0]~2_combout\);

-- Location: LCCOMB_X46_Y34_N4
\iCtlVga|rOut[0]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|rOut[0]~feeder_combout\ = \iCtlVga|redComb[0]~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|redComb[0]~2_combout\,
	combout => \iCtlVga|rOut[0]~feeder_combout\);

-- Location: FF_X46_Y34_N5
\iCtlVga|rOut[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|rOut[0]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|rOut\(0));

-- Location: LCCOMB_X46_Y34_N6
\iCtlVga|rOut[1]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|rOut[1]~feeder_combout\ = \iCtlVga|redComb[0]~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|redComb[0]~2_combout\,
	combout => \iCtlVga|rOut[1]~feeder_combout\);

-- Location: FF_X46_Y34_N7
\iCtlVga|rOut[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|rOut[1]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|rOut\(1));

-- Location: LCCOMB_X46_Y34_N0
\iCtlVga|rOut[2]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|rOut[2]~feeder_combout\ = \iCtlVga|redComb[0]~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|redComb[0]~2_combout\,
	combout => \iCtlVga|rOut[2]~feeder_combout\);

-- Location: FF_X46_Y34_N1
\iCtlVga|rOut[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|rOut[2]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|rOut\(2));

-- Location: LCCOMB_X46_Y34_N30
\iCtlVga|rOut[3]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|rOut[3]~feeder_combout\ = \iCtlVga|redComb[0]~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|redComb[0]~2_combout\,
	combout => \iCtlVga|rOut[3]~feeder_combout\);

-- Location: FF_X46_Y34_N31
\iCtlVga|rOut[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|rOut[3]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|rOut\(3));

-- Location: LCCOMB_X49_Y38_N26
\gin~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~11_combout\ = (\Add6~10_combout\ & (\iCtlVga|beamX\(5) & (\iCtlVga|beamX\(4) $ (!\Add6~8_combout\)))) # (!\Add6~10_combout\ & (!\iCtlVga|beamX\(5) & (\iCtlVga|beamX\(4) $ (!\Add6~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~10_combout\,
	datab => \iCtlVga|beamX\(4),
	datac => \iCtlVga|beamX\(5),
	datad => \Add6~8_combout\,
	combout => \gin~11_combout\);

-- Location: LCCOMB_X49_Y38_N28
\gin~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~8_combout\ = (\UUT_accel|resX1\(0) & (\iCtlVga|beamX\(0) & (\Add6~2_combout\ $ (!\iCtlVga|beamX\(1))))) # (!\UUT_accel|resX1\(0) & (!\iCtlVga|beamX\(0) & (\Add6~2_combout\ $ (!\iCtlVga|beamX\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(0),
	datab => \Add6~2_combout\,
	datac => \iCtlVga|beamX\(0),
	datad => \iCtlVga|beamX\(1),
	combout => \gin~8_combout\);

-- Location: LCCOMB_X49_Y38_N30
\gin~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~9_combout\ = (\Add6~6_combout\ & (\iCtlVga|beamX\(3) & (\Add6~4_combout\ $ (!\iCtlVga|beamX\(2))))) # (!\Add6~6_combout\ & (!\iCtlVga|beamX\(3) & (\Add6~4_combout\ $ (!\iCtlVga|beamX\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~6_combout\,
	datab => \iCtlVga|beamX\(3),
	datac => \Add6~4_combout\,
	datad => \iCtlVga|beamX\(2),
	combout => \gin~9_combout\);

-- Location: LCCOMB_X49_Y38_N24
\gin~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~10_combout\ = (\iCtlVga|beamX\(6) & (!\Add6~12_combout\ & (\Add6~14_combout\ $ (!\iCtlVga|beamX\(7))))) # (!\iCtlVga|beamX\(6) & (\Add6~12_combout\ & (\Add6~14_combout\ $ (\iCtlVga|beamX\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010010001000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(6),
	datab => \Add6~12_combout\,
	datac => \Add6~14_combout\,
	datad => \iCtlVga|beamX\(7),
	combout => \gin~10_combout\);

-- Location: LCCOMB_X49_Y38_N20
\gin~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~12_combout\ = (\gin~11_combout\ & (\gin~8_combout\ & (\gin~9_combout\ & \gin~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gin~11_combout\,
	datab => \gin~8_combout\,
	datac => \gin~9_combout\,
	datad => \gin~10_combout\,
	combout => \gin~12_combout\);

-- Location: LCCOMB_X49_Y37_N26
\Equal20~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal20~0_combout\ = \Add6~16_combout\ $ (\iCtlVga|beamX\(8) $ (((\Add6~12_combout\ & \Add6~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~12_combout\,
	datab => \Add6~16_combout\,
	datac => \iCtlVga|beamX\(8),
	datad => \Add6~14_combout\,
	combout => \Equal20~0_combout\);

-- Location: LCCOMB_X49_Y37_N28
\gin~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~7_combout\ = (\Equal20~0_combout\ & (\LessThan0~0_combout\ & (\iCtlVga|beamX\(9) $ (!\Add7~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal20~0_combout\,
	datab => \iCtlVga|beamX\(9),
	datac => \Add7~2_combout\,
	datad => \LessThan0~0_combout\,
	combout => \gin~7_combout\);

-- Location: LCCOMB_X46_Y40_N2
\Add8~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add8~5_combout\ = (\UUT_accel|resY1\(4)) # (\UUT_accel|resY1\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY1\(4),
	datad => \UUT_accel|resY1\(5),
	combout => \Add8~5_combout\);

-- Location: LCCOMB_X46_Y40_N28
\Add8~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add8~6_combout\ = (\UUT_accel|resY2\(0) & ((\UUT_accel|resY1\(7)) # ((\UUT_accel|resY1\(6)) # (\Add8~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(7),
	datab => \UUT_accel|resY2\(0),
	datac => \UUT_accel|resY1\(6),
	datad => \Add8~5_combout\,
	combout => \Add8~6_combout\);

-- Location: LCCOMB_X46_Y40_N8
\Add17~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add17~1_cout\ = CARRY(\UUT_accel|resY1\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY1\(1),
	datad => VCC,
	cout => \Add17~1_cout\);

-- Location: LCCOMB_X46_Y40_N10
\Add17~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add17~2_combout\ = (\UUT_accel|resY1\(2) & (\Add17~1_cout\ & VCC)) # (!\UUT_accel|resY1\(2) & (!\Add17~1_cout\))
-- \Add17~3\ = CARRY((!\UUT_accel|resY1\(2) & !\Add17~1_cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(2),
	datad => VCC,
	cin => \Add17~1_cout\,
	combout => \Add17~2_combout\,
	cout => \Add17~3\);

-- Location: LCCOMB_X46_Y40_N12
\Add17~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add17~4_combout\ = (\UUT_accel|resY1\(3) & (\Add17~3\ $ (GND))) # (!\UUT_accel|resY1\(3) & (!\Add17~3\ & VCC))
-- \Add17~5\ = CARRY((\UUT_accel|resY1\(3) & !\Add17~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY1\(3),
	datad => VCC,
	cin => \Add17~3\,
	combout => \Add17~4_combout\,
	cout => \Add17~5\);

-- Location: LCCOMB_X46_Y40_N14
\Add17~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add17~6_combout\ = (\UUT_accel|resY1\(4) & (!\Add17~5\)) # (!\UUT_accel|resY1\(4) & (\Add17~5\ & VCC))
-- \Add17~7\ = CARRY((\UUT_accel|resY1\(4) & !\Add17~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY1\(4),
	datad => VCC,
	cin => \Add17~5\,
	combout => \Add17~6_combout\,
	cout => \Add17~7\);

-- Location: LCCOMB_X46_Y40_N16
\Add17~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add17~8_combout\ = (\Add17~7\ & (\UUT_accel|resY1\(5) $ (\UUT_accel|resY1\(4) $ (GND)))) # (!\Add17~7\ & ((\UUT_accel|resY1\(5) $ (!\UUT_accel|resY1\(4))) # (GND)))
-- \Add17~9\ = CARRY((\UUT_accel|resY1\(5) $ (!\UUT_accel|resY1\(4))) # (!\Add17~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(5),
	datab => \UUT_accel|resY1\(4),
	datad => VCC,
	cin => \Add17~7\,
	combout => \Add17~8_combout\,
	cout => \Add17~9\);

-- Location: LCCOMB_X46_Y40_N18
\Add17~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add17~10_combout\ = (\Add17~9\ & ((\UUT_accel|resY1\(6) $ (!\Add8~5_combout\)))) # (!\Add17~9\ & (\UUT_accel|resY1\(6) $ ((\Add8~5_combout\))))
-- \Add17~11\ = CARRY((!\Add17~9\ & (\UUT_accel|resY1\(6) $ (\Add8~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000000110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(6),
	datab => \Add8~5_combout\,
	datad => VCC,
	cin => \Add17~9\,
	combout => \Add17~10_combout\,
	cout => \Add17~11\);

-- Location: LCCOMB_X46_Y40_N20
\Add17~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add17~12_combout\ = (\Add17~11\ & (\UUT_accel|resY1\(7) $ (\Add8~1_combout\ $ (GND)))) # (!\Add17~11\ & ((\UUT_accel|resY1\(7) $ (!\Add8~1_combout\)) # (GND)))
-- \Add17~13\ = CARRY((\UUT_accel|resY1\(7) $ (!\Add8~1_combout\)) # (!\Add17~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(7),
	datab => \Add8~1_combout\,
	datad => VCC,
	cin => \Add17~11\,
	combout => \Add17~12_combout\,
	cout => \Add17~13\);

-- Location: LCCOMB_X46_Y40_N22
\Add17~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add17~14_combout\ = (\Add17~13\ & ((\Add8~0_combout\ $ (\UUT_accel|resY2\(0))))) # (!\Add17~13\ & (\Add8~0_combout\ $ ((!\UUT_accel|resY2\(0)))))
-- \Add17~15\ = CARRY((!\Add17~13\ & (\Add8~0_combout\ $ (!\UUT_accel|resY2\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100001001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add8~0_combout\,
	datab => \UUT_accel|resY2\(0),
	datad => VCC,
	cin => \Add17~13\,
	combout => \Add17~14_combout\,
	cout => \Add17~15\);

-- Location: LCCOMB_X46_Y40_N24
\Add17~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add17~16_combout\ = \UUT_accel|resY2\(1) $ (\Add17~15\ $ (\Add8~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY2\(1),
	datad => \Add8~6_combout\,
	cin => \Add17~15\,
	combout => \Add17~16_combout\);

-- Location: LCCOMB_X45_Y37_N8
\LessThan17~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan17~1_cout\ = CARRY((!\iCtlVga|beamY\(0) & \UUT_accel|resY1\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(0),
	datab => \UUT_accel|resY1\(0),
	datad => VCC,
	cout => \LessThan17~1_cout\);

-- Location: LCCOMB_X45_Y37_N10
\LessThan17~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan17~3_cout\ = CARRY((\UUT_accel|resY1\(1) & ((\iCtlVga|beamY\(1)) # (!\LessThan17~1_cout\))) # (!\UUT_accel|resY1\(1) & (\iCtlVga|beamY\(1) & !\LessThan17~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(1),
	datab => \iCtlVga|beamY\(1),
	datad => VCC,
	cin => \LessThan17~1_cout\,
	cout => \LessThan17~3_cout\);

-- Location: LCCOMB_X45_Y37_N12
\LessThan17~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan17~5_cout\ = CARRY((\iCtlVga|beamY\(2) & (\Add17~2_combout\ & !\LessThan17~3_cout\)) # (!\iCtlVga|beamY\(2) & ((\Add17~2_combout\) # (!\LessThan17~3_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(2),
	datab => \Add17~2_combout\,
	datad => VCC,
	cin => \LessThan17~3_cout\,
	cout => \LessThan17~5_cout\);

-- Location: LCCOMB_X45_Y37_N14
\LessThan17~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan17~7_cout\ = CARRY((\Add17~4_combout\ & (\iCtlVga|beamY\(3) & !\LessThan17~5_cout\)) # (!\Add17~4_combout\ & ((\iCtlVga|beamY\(3)) # (!\LessThan17~5_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add17~4_combout\,
	datab => \iCtlVga|beamY\(3),
	datad => VCC,
	cin => \LessThan17~5_cout\,
	cout => \LessThan17~7_cout\);

-- Location: LCCOMB_X45_Y37_N16
\LessThan17~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan17~9_cout\ = CARRY((\Add17~6_combout\ & ((!\LessThan17~7_cout\) # (!\iCtlVga|beamY\(4)))) # (!\Add17~6_combout\ & (!\iCtlVga|beamY\(4) & !\LessThan17~7_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add17~6_combout\,
	datab => \iCtlVga|beamY\(4),
	datad => VCC,
	cin => \LessThan17~7_cout\,
	cout => \LessThan17~9_cout\);

-- Location: LCCOMB_X45_Y37_N18
\LessThan17~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan17~11_cout\ = CARRY((\iCtlVga|beamY\(5) & ((!\LessThan17~9_cout\) # (!\Add17~8_combout\))) # (!\iCtlVga|beamY\(5) & (!\Add17~8_combout\ & !\LessThan17~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(5),
	datab => \Add17~8_combout\,
	datad => VCC,
	cin => \LessThan17~9_cout\,
	cout => \LessThan17~11_cout\);

-- Location: LCCOMB_X45_Y37_N20
\LessThan17~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan17~13_cout\ = CARRY((\Add17~10_combout\ & ((!\LessThan17~11_cout\) # (!\iCtlVga|beamY\(6)))) # (!\Add17~10_combout\ & (!\iCtlVga|beamY\(6) & !\LessThan17~11_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add17~10_combout\,
	datab => \iCtlVga|beamY\(6),
	datad => VCC,
	cin => \LessThan17~11_cout\,
	cout => \LessThan17~13_cout\);

-- Location: LCCOMB_X45_Y37_N22
\LessThan17~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan17~15_cout\ = CARRY((\iCtlVga|beamY\(7) & ((!\LessThan17~13_cout\) # (!\Add17~12_combout\))) # (!\iCtlVga|beamY\(7) & (!\Add17~12_combout\ & !\LessThan17~13_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(7),
	datab => \Add17~12_combout\,
	datad => VCC,
	cin => \LessThan17~13_cout\,
	cout => \LessThan17~15_cout\);

-- Location: LCCOMB_X45_Y37_N24
\LessThan17~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan17~17_cout\ = CARRY((\Add17~14_combout\ & ((!\LessThan17~15_cout\) # (!\iCtlVga|beamY\(8)))) # (!\Add17~14_combout\ & (!\iCtlVga|beamY\(8) & !\LessThan17~15_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add17~14_combout\,
	datab => \iCtlVga|beamY\(8),
	datad => VCC,
	cin => \LessThan17~15_cout\,
	cout => \LessThan17~17_cout\);

-- Location: LCCOMB_X45_Y37_N26
\LessThan17~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan17~18_combout\ = (\iCtlVga|beamY\(9) & (\LessThan17~17_cout\ & \Add17~16_combout\)) # (!\iCtlVga|beamY\(9) & ((\LessThan17~17_cout\) # (\Add17~16_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010101010000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(9),
	datad => \Add17~16_combout\,
	cin => \LessThan17~17_cout\,
	combout => \LessThan17~18_combout\);

-- Location: LCCOMB_X47_Y40_N0
\Add18~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add18~0_combout\ = (\UUT_accel|resY1\(1) & (\UUT_accel|resY1\(2) $ (VCC))) # (!\UUT_accel|resY1\(1) & (\UUT_accel|resY1\(2) & VCC))
-- \Add18~1\ = CARRY((\UUT_accel|resY1\(1) & \UUT_accel|resY1\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(1),
	datab => \UUT_accel|resY1\(2),
	datad => VCC,
	combout => \Add18~0_combout\,
	cout => \Add18~1\);

-- Location: LCCOMB_X47_Y40_N2
\Add18~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add18~2_combout\ = (\UUT_accel|resY1\(3) & (\Add18~1\ & VCC)) # (!\UUT_accel|resY1\(3) & (!\Add18~1\))
-- \Add18~3\ = CARRY((!\UUT_accel|resY1\(3) & !\Add18~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY1\(3),
	datad => VCC,
	cin => \Add18~1\,
	combout => \Add18~2_combout\,
	cout => \Add18~3\);

-- Location: LCCOMB_X47_Y40_N4
\Add18~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add18~4_combout\ = (\UUT_accel|resY1\(4) & (!\Add18~3\ & VCC)) # (!\UUT_accel|resY1\(4) & (\Add18~3\ $ (GND)))
-- \Add18~5\ = CARRY((!\UUT_accel|resY1\(4) & !\Add18~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY1\(4),
	datad => VCC,
	cin => \Add18~3\,
	combout => \Add18~4_combout\,
	cout => \Add18~5\);

-- Location: LCCOMB_X47_Y40_N6
\Add18~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add18~6_combout\ = (\Add18~5\ & (\UUT_accel|resY1\(5) $ ((\UUT_accel|resY1\(4))))) # (!\Add18~5\ & ((\UUT_accel|resY1\(5) $ (!\UUT_accel|resY1\(4))) # (GND)))
-- \Add18~7\ = CARRY((\UUT_accel|resY1\(5) $ (\UUT_accel|resY1\(4))) # (!\Add18~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(5),
	datab => \UUT_accel|resY1\(4),
	datad => VCC,
	cin => \Add18~5\,
	combout => \Add18~6_combout\,
	cout => \Add18~7\);

-- Location: LCCOMB_X47_Y40_N8
\Add18~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add18~8_combout\ = (\Add18~7\ & ((\Add8~5_combout\ $ (!\UUT_accel|resY1\(6))))) # (!\Add18~7\ & (\Add8~5_combout\ $ (\UUT_accel|resY1\(6) $ (GND))))
-- \Add18~9\ = CARRY((!\Add18~7\ & (\Add8~5_combout\ $ (!\UUT_accel|resY1\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000001001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add8~5_combout\,
	datab => \UUT_accel|resY1\(6),
	datad => VCC,
	cin => \Add18~7\,
	combout => \Add18~8_combout\,
	cout => \Add18~9\);

-- Location: LCCOMB_X47_Y40_N10
\Add18~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add18~10_combout\ = (\Add18~9\ & (\UUT_accel|resY1\(7) $ ((\Add8~1_combout\)))) # (!\Add18~9\ & ((\UUT_accel|resY1\(7) $ (!\Add8~1_combout\)) # (GND)))
-- \Add18~11\ = CARRY((\UUT_accel|resY1\(7) $ (\Add8~1_combout\)) # (!\Add18~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(7),
	datab => \Add8~1_combout\,
	datad => VCC,
	cin => \Add18~9\,
	combout => \Add18~10_combout\,
	cout => \Add18~11\);

-- Location: LCCOMB_X47_Y40_N12
\Add18~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add18~12_combout\ = (\Add18~11\ & ((\UUT_accel|resY2\(0) $ (\Add8~0_combout\)))) # (!\Add18~11\ & (\UUT_accel|resY2\(0) $ (\Add8~0_combout\ $ (VCC))))
-- \Add18~13\ = CARRY((!\Add18~11\ & (\UUT_accel|resY2\(0) $ (\Add8~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100000110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY2\(0),
	datab => \Add8~0_combout\,
	datad => VCC,
	cin => \Add18~11\,
	combout => \Add18~12_combout\,
	cout => \Add18~13\);

-- Location: LCCOMB_X47_Y40_N14
\Add18~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add18~14_combout\ = \UUT_accel|resY2\(1) $ (\Add18~13\ $ (\Add8~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY2\(1),
	datad => \Add8~6_combout\,
	cin => \Add18~13\,
	combout => \Add18~14_combout\);

-- Location: LCCOMB_X46_Y37_N0
\LessThan18~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan18~1_cout\ = CARRY((\iCtlVga|beamY\(0) & !\UUT_accel|resY1\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(0),
	datab => \UUT_accel|resY1\(0),
	datad => VCC,
	cout => \LessThan18~1_cout\);

-- Location: LCCOMB_X46_Y37_N2
\LessThan18~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan18~3_cout\ = CARRY((\UUT_accel|resY1\(1) & (!\iCtlVga|beamY\(1) & !\LessThan18~1_cout\)) # (!\UUT_accel|resY1\(1) & ((!\LessThan18~1_cout\) # (!\iCtlVga|beamY\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(1),
	datab => \iCtlVga|beamY\(1),
	datad => VCC,
	cin => \LessThan18~1_cout\,
	cout => \LessThan18~3_cout\);

-- Location: LCCOMB_X46_Y37_N4
\LessThan18~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan18~5_cout\ = CARRY((\iCtlVga|beamY\(2) & ((!\LessThan18~3_cout\) # (!\Add18~0_combout\))) # (!\iCtlVga|beamY\(2) & (!\Add18~0_combout\ & !\LessThan18~3_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(2),
	datab => \Add18~0_combout\,
	datad => VCC,
	cin => \LessThan18~3_cout\,
	cout => \LessThan18~5_cout\);

-- Location: LCCOMB_X46_Y37_N6
\LessThan18~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan18~7_cout\ = CARRY((\iCtlVga|beamY\(3) & (\Add18~2_combout\ & !\LessThan18~5_cout\)) # (!\iCtlVga|beamY\(3) & ((\Add18~2_combout\) # (!\LessThan18~5_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(3),
	datab => \Add18~2_combout\,
	datad => VCC,
	cin => \LessThan18~5_cout\,
	cout => \LessThan18~7_cout\);

-- Location: LCCOMB_X46_Y37_N8
\LessThan18~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan18~9_cout\ = CARRY((\Add18~4_combout\ & (\iCtlVga|beamY\(4) & !\LessThan18~7_cout\)) # (!\Add18~4_combout\ & ((\iCtlVga|beamY\(4)) # (!\LessThan18~7_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add18~4_combout\,
	datab => \iCtlVga|beamY\(4),
	datad => VCC,
	cin => \LessThan18~7_cout\,
	cout => \LessThan18~9_cout\);

-- Location: LCCOMB_X46_Y37_N10
\LessThan18~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan18~11_cout\ = CARRY((\Add18~6_combout\ & ((!\LessThan18~9_cout\) # (!\iCtlVga|beamY\(5)))) # (!\Add18~6_combout\ & (!\iCtlVga|beamY\(5) & !\LessThan18~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add18~6_combout\,
	datab => \iCtlVga|beamY\(5),
	datad => VCC,
	cin => \LessThan18~9_cout\,
	cout => \LessThan18~11_cout\);

-- Location: LCCOMB_X46_Y37_N12
\LessThan18~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan18~13_cout\ = CARRY((\iCtlVga|beamY\(6) & ((!\LessThan18~11_cout\) # (!\Add18~8_combout\))) # (!\iCtlVga|beamY\(6) & (!\Add18~8_combout\ & !\LessThan18~11_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(6),
	datab => \Add18~8_combout\,
	datad => VCC,
	cin => \LessThan18~11_cout\,
	cout => \LessThan18~13_cout\);

-- Location: LCCOMB_X46_Y37_N14
\LessThan18~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan18~15_cout\ = CARRY((\iCtlVga|beamY\(7) & (\Add18~10_combout\ & !\LessThan18~13_cout\)) # (!\iCtlVga|beamY\(7) & ((\Add18~10_combout\) # (!\LessThan18~13_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(7),
	datab => \Add18~10_combout\,
	datad => VCC,
	cin => \LessThan18~13_cout\,
	cout => \LessThan18~15_cout\);

-- Location: LCCOMB_X46_Y37_N16
\LessThan18~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan18~17_cout\ = CARRY((\Add18~12_combout\ & (\iCtlVga|beamY\(8) & !\LessThan18~15_cout\)) # (!\Add18~12_combout\ & ((\iCtlVga|beamY\(8)) # (!\LessThan18~15_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add18~12_combout\,
	datab => \iCtlVga|beamY\(8),
	datad => VCC,
	cin => \LessThan18~15_cout\,
	cout => \LessThan18~17_cout\);

-- Location: LCCOMB_X46_Y37_N18
\LessThan18~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan18~18_combout\ = (\iCtlVga|beamY\(9) & ((\LessThan18~17_cout\) # (!\Add18~14_combout\))) # (!\iCtlVga|beamY\(9) & (\LessThan18~17_cout\ & !\Add18~14_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011111010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(9),
	datad => \Add18~14_combout\,
	cin => \LessThan18~17_cout\,
	combout => \LessThan18~18_combout\);

-- Location: LCCOMB_X49_Y37_N6
\gin~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~13_combout\ = (\gin~12_combout\ & (\gin~7_combout\ & (!\LessThan17~18_combout\ & !\LessThan18~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gin~12_combout\,
	datab => \gin~7_combout\,
	datac => \LessThan17~18_combout\,
	datad => \LessThan18~18_combout\,
	combout => \gin~13_combout\);

-- Location: LCCOMB_X46_Y37_N26
\iCtlVga|greenComb[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|greenComb[0]~0_combout\ = (!\iCtlVga|beamY\(9) & (!\shoot~input_o\ & (\iCtlVga|beamY\(6) & \iCtlVga|beamY\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(9),
	datab => \shoot~input_o\,
	datac => \iCtlVga|beamY\(6),
	datad => \iCtlVga|beamY\(7),
	combout => \iCtlVga|greenComb[0]~0_combout\);

-- Location: LCCOMB_X45_Y37_N6
\gin~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~14_combout\ = (\iCtlVga|beamY\(4)) # ((\iCtlVga|beamY\(5) & ((\iCtlVga|beamY\(0)) # (\iCtlVga|beamY\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(0),
	datab => \iCtlVga|beamY\(4),
	datac => \iCtlVga|beamY\(1),
	datad => \iCtlVga|beamY\(5),
	combout => \gin~14_combout\);

-- Location: LCCOMB_X45_Y37_N2
\gin~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~15_combout\ = (\iCtlVga|beamY\(5) & (!\iCtlVga|beamY\(2) & (!\iCtlVga|beamY\(3) & !\gin~14_combout\))) # (!\iCtlVga|beamY\(5) & ((\gin~14_combout\) # ((\iCtlVga|beamY\(2) & \iCtlVga|beamY\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(2),
	datab => \iCtlVga|beamY\(3),
	datac => \iCtlVga|beamY\(5),
	datad => \gin~14_combout\,
	combout => \gin~15_combout\);

-- Location: LCCOMB_X46_Y37_N20
\iCtlVga|greenComb[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|greenComb[0]~1_combout\ = (\iCtlVga|greenComb[0]~0_combout\ & (\iCtlVga|beamY\(8) & (\LessThan0~0_combout\ & \gin~15_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|greenComb[0]~0_combout\,
	datab => \iCtlVga|beamY\(8),
	datac => \LessThan0~0_combout\,
	datad => \gin~15_combout\,
	combout => \iCtlVga|greenComb[0]~1_combout\);

-- Location: LCCOMB_X46_Y37_N30
\gin~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~1_combout\ = (\iCtlVga|beamY\(4) & (!\UUT_accel|resY1\(4) & (\UUT_accel|resY1\(5) $ (\iCtlVga|beamY\(5))))) # (!\iCtlVga|beamY\(4) & (\UUT_accel|resY1\(4) & (\UUT_accel|resY1\(5) $ (!\iCtlVga|beamY\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100101100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(5),
	datab => \iCtlVga|beamY\(5),
	datac => \iCtlVga|beamY\(4),
	datad => \UUT_accel|resY1\(4),
	combout => \gin~1_combout\);

-- Location: LCCOMB_X45_Y37_N30
\gin~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~3_combout\ = (\Add8~3_combout\ & (!\iCtlVga|beamY\(6) & (\iCtlVga|beamY\(7) $ (\Add8~4_combout\)))) # (!\Add8~3_combout\ & (\iCtlVga|beamY\(6) & (\iCtlVga|beamY\(7) $ (\Add8~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add8~3_combout\,
	datab => \iCtlVga|beamY\(7),
	datac => \Add8~4_combout\,
	datad => \iCtlVga|beamY\(6),
	combout => \gin~3_combout\);

-- Location: LCCOMB_X45_Y37_N28
\gin~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~2_combout\ = (\UUT_accel|resY1\(1) & (\iCtlVga|beamY\(1) & (\UUT_accel|resY1\(0) $ (!\iCtlVga|beamY\(0))))) # (!\UUT_accel|resY1\(1) & (!\iCtlVga|beamY\(1) & (\UUT_accel|resY1\(0) $ (!\iCtlVga|beamY\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(1),
	datab => \iCtlVga|beamY\(1),
	datac => \UUT_accel|resY1\(0),
	datad => \iCtlVga|beamY\(0),
	combout => \gin~2_combout\);

-- Location: LCCOMB_X45_Y37_N4
\gin~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~4_combout\ = (\gin~3_combout\ & (\gin~2_combout\ & (\iCtlVga|beamY\(8) $ (!\Add8~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gin~3_combout\,
	datab => \iCtlVga|beamY\(8),
	datac => \Add8~2_combout\,
	datad => \gin~2_combout\,
	combout => \gin~4_combout\);

-- Location: LCCOMB_X46_Y37_N24
\gin~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~0_combout\ = (\iCtlVga|beamY\(3) & (\UUT_accel|resY1\(3) & (\UUT_accel|resY1\(2) $ (!\iCtlVga|beamY\(2))))) # (!\iCtlVga|beamY\(3) & (!\UUT_accel|resY1\(3) & (\UUT_accel|resY1\(2) $ (!\iCtlVga|beamY\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(3),
	datab => \UUT_accel|resY1\(3),
	datac => \UUT_accel|resY1\(2),
	datad => \iCtlVga|beamY\(2),
	combout => \gin~0_combout\);

-- Location: LCCOMB_X46_Y37_N28
\gin~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~5_combout\ = (\gin~1_combout\ & (\gin~4_combout\ & (\LessThan0~0_combout\ & \gin~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gin~1_combout\,
	datab => \gin~4_combout\,
	datac => \LessThan0~0_combout\,
	datad => \gin~0_combout\,
	combout => \gin~5_combout\);

-- Location: LCCOMB_X45_Y39_N6
\Equal19~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal19~0_combout\ = \iCtlVga|beamY\(9) $ (\UUT_accel|resY2\(1) $ (((\UUT_accel|resY2\(0) & \Add8~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(9),
	datab => \UUT_accel|resY2\(0),
	datac => \Add8~0_combout\,
	datad => \UUT_accel|resY2\(1),
	combout => \Equal19~0_combout\);

-- Location: LCCOMB_X50_Y38_N30
\Add7~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add7~0_combout\ = (\Add6~16_combout\) # ((\Add6~12_combout\ & \Add6~14_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~12_combout\,
	datab => \Add6~14_combout\,
	datac => \Add6~16_combout\,
	combout => \Add7~0_combout\);

-- Location: LCCOMB_X50_Y38_N28
\Add7~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add7~1_combout\ = (\Add6~12_combout\ & \Add6~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Add6~12_combout\,
	datad => \Add6~14_combout\,
	combout => \Add7~1_combout\);

-- Location: LCCOMB_X51_Y37_N14
\Add15~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~0_combout\ = \Add6~2_combout\ $ (VCC)
-- \Add15~1\ = CARRY(\Add6~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~2_combout\,
	datad => VCC,
	combout => \Add15~0_combout\,
	cout => \Add15~1\);

-- Location: LCCOMB_X51_Y37_N16
\Add15~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~2_combout\ = (\Add6~4_combout\ & (\Add15~1\ & VCC)) # (!\Add6~4_combout\ & (!\Add15~1\))
-- \Add15~3\ = CARRY((!\Add6~4_combout\ & !\Add15~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \Add6~4_combout\,
	datad => VCC,
	cin => \Add15~1\,
	combout => \Add15~2_combout\,
	cout => \Add15~3\);

-- Location: LCCOMB_X51_Y37_N18
\Add15~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~4_combout\ = (\Add6~6_combout\ & (\Add15~3\ $ (GND))) # (!\Add6~6_combout\ & (!\Add15~3\ & VCC))
-- \Add15~5\ = CARRY((\Add6~6_combout\ & !\Add15~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~6_combout\,
	datad => VCC,
	cin => \Add15~3\,
	combout => \Add15~4_combout\,
	cout => \Add15~5\);

-- Location: LCCOMB_X51_Y37_N20
\Add15~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~6_combout\ = (\Add6~8_combout\ & (\Add15~5\ & VCC)) # (!\Add6~8_combout\ & (!\Add15~5\))
-- \Add15~7\ = CARRY((!\Add6~8_combout\ & !\Add15~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~8_combout\,
	datad => VCC,
	cin => \Add15~5\,
	combout => \Add15~6_combout\,
	cout => \Add15~7\);

-- Location: LCCOMB_X51_Y37_N22
\Add15~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~8_combout\ = (\Add6~10_combout\ & ((GND) # (!\Add15~7\))) # (!\Add6~10_combout\ & (\Add15~7\ $ (GND)))
-- \Add15~9\ = CARRY((\Add6~10_combout\) # (!\Add15~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \Add6~10_combout\,
	datad => VCC,
	cin => \Add15~7\,
	combout => \Add15~8_combout\,
	cout => \Add15~9\);

-- Location: LCCOMB_X51_Y37_N24
\Add15~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~10_combout\ = (\Add6~12_combout\ & (!\Add15~9\)) # (!\Add6~12_combout\ & (\Add15~9\ & VCC))
-- \Add15~11\ = CARRY((\Add6~12_combout\ & !\Add15~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~12_combout\,
	datad => VCC,
	cin => \Add15~9\,
	combout => \Add15~10_combout\,
	cout => \Add15~11\);

-- Location: LCCOMB_X51_Y37_N26
\Add15~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~12_combout\ = (\Add15~11\ & (\Add6~12_combout\ $ (\Add6~14_combout\ $ (VCC)))) # (!\Add15~11\ & ((\Add6~12_combout\ $ (\Add6~14_combout\)) # (GND)))
-- \Add15~13\ = CARRY((\Add6~12_combout\ $ (\Add6~14_combout\)) # (!\Add15~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~12_combout\,
	datab => \Add6~14_combout\,
	datad => VCC,
	cin => \Add15~11\,
	combout => \Add15~12_combout\,
	cout => \Add15~13\);

-- Location: LCCOMB_X51_Y37_N28
\Add15~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~14_combout\ = (\Add15~13\ & ((\Add7~1_combout\ $ (!\Add6~16_combout\)))) # (!\Add15~13\ & (\Add7~1_combout\ $ ((\Add6~16_combout\))))
-- \Add15~15\ = CARRY((!\Add15~13\ & (\Add7~1_combout\ $ (\Add6~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000000110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add7~1_combout\,
	datab => \Add6~16_combout\,
	datad => VCC,
	cin => \Add15~13\,
	combout => \Add15~14_combout\,
	cout => \Add15~15\);

-- Location: LCCOMB_X51_Y37_N30
\Add15~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~16_combout\ = \Add6~18_combout\ $ (\Add15~15\ $ (\Add7~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~18_combout\,
	datad => \Add7~0_combout\,
	cin => \Add15~15\,
	combout => \Add15~16_combout\);

-- Location: LCCOMB_X50_Y37_N4
\LessThan15~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan15~1_cout\ = CARRY((\UUT_accel|resX1\(0) & !\iCtlVga|beamX\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(0),
	datab => \iCtlVga|beamX\(0),
	datad => VCC,
	cout => \LessThan15~1_cout\);

-- Location: LCCOMB_X50_Y37_N6
\LessThan15~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan15~3_cout\ = CARRY((\iCtlVga|beamX\(1) & ((!\LessThan15~1_cout\) # (!\Add15~0_combout\))) # (!\iCtlVga|beamX\(1) & (!\Add15~0_combout\ & !\LessThan15~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(1),
	datab => \Add15~0_combout\,
	datad => VCC,
	cin => \LessThan15~1_cout\,
	cout => \LessThan15~3_cout\);

-- Location: LCCOMB_X50_Y37_N8
\LessThan15~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan15~5_cout\ = CARRY((\iCtlVga|beamX\(2) & (\Add15~2_combout\ & !\LessThan15~3_cout\)) # (!\iCtlVga|beamX\(2) & ((\Add15~2_combout\) # (!\LessThan15~3_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(2),
	datab => \Add15~2_combout\,
	datad => VCC,
	cin => \LessThan15~3_cout\,
	cout => \LessThan15~5_cout\);

-- Location: LCCOMB_X50_Y37_N10
\LessThan15~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan15~7_cout\ = CARRY((\iCtlVga|beamX\(3) & ((!\LessThan15~5_cout\) # (!\Add15~4_combout\))) # (!\iCtlVga|beamX\(3) & (!\Add15~4_combout\ & !\LessThan15~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(3),
	datab => \Add15~4_combout\,
	datad => VCC,
	cin => \LessThan15~5_cout\,
	cout => \LessThan15~7_cout\);

-- Location: LCCOMB_X50_Y37_N12
\LessThan15~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan15~9_cout\ = CARRY((\Add15~6_combout\ & ((!\LessThan15~7_cout\) # (!\iCtlVga|beamX\(4)))) # (!\Add15~6_combout\ & (!\iCtlVga|beamX\(4) & !\LessThan15~7_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add15~6_combout\,
	datab => \iCtlVga|beamX\(4),
	datad => VCC,
	cin => \LessThan15~7_cout\,
	cout => \LessThan15~9_cout\);

-- Location: LCCOMB_X50_Y37_N14
\LessThan15~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan15~11_cout\ = CARRY((\iCtlVga|beamX\(5) & ((!\LessThan15~9_cout\) # (!\Add15~8_combout\))) # (!\iCtlVga|beamX\(5) & (!\Add15~8_combout\ & !\LessThan15~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(5),
	datab => \Add15~8_combout\,
	datad => VCC,
	cin => \LessThan15~9_cout\,
	cout => \LessThan15~11_cout\);

-- Location: LCCOMB_X50_Y37_N16
\LessThan15~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan15~13_cout\ = CARRY((\Add15~10_combout\ & ((!\LessThan15~11_cout\) # (!\iCtlVga|beamX\(6)))) # (!\Add15~10_combout\ & (!\iCtlVga|beamX\(6) & !\LessThan15~11_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add15~10_combout\,
	datab => \iCtlVga|beamX\(6),
	datad => VCC,
	cin => \LessThan15~11_cout\,
	cout => \LessThan15~13_cout\);

-- Location: LCCOMB_X50_Y37_N18
\LessThan15~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan15~15_cout\ = CARRY((\iCtlVga|beamX\(7) & ((!\LessThan15~13_cout\) # (!\Add15~12_combout\))) # (!\iCtlVga|beamX\(7) & (!\Add15~12_combout\ & !\LessThan15~13_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(7),
	datab => \Add15~12_combout\,
	datad => VCC,
	cin => \LessThan15~13_cout\,
	cout => \LessThan15~15_cout\);

-- Location: LCCOMB_X50_Y37_N20
\LessThan15~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan15~17_cout\ = CARRY((\iCtlVga|beamX\(8) & (\Add15~14_combout\ & !\LessThan15~15_cout\)) # (!\iCtlVga|beamX\(8) & ((\Add15~14_combout\) # (!\LessThan15~15_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(8),
	datab => \Add15~14_combout\,
	datad => VCC,
	cin => \LessThan15~15_cout\,
	cout => \LessThan15~17_cout\);

-- Location: LCCOMB_X50_Y37_N22
\LessThan15~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan15~18_combout\ = (\iCtlVga|beamX\(9) & (\LessThan15~17_cout\ & \Add15~16_combout\)) # (!\iCtlVga|beamX\(9) & ((\LessThan15~17_cout\) # (\Add15~16_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001100110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|beamX\(9),
	datad => \Add15~16_combout\,
	cin => \LessThan15~17_cout\,
	combout => \LessThan15~18_combout\);

-- Location: LCCOMB_X50_Y38_N0
\Add16~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add16~0_combout\ = \Add6~2_combout\ $ (VCC)
-- \Add16~1\ = CARRY(\Add6~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~2_combout\,
	datad => VCC,
	combout => \Add16~0_combout\,
	cout => \Add16~1\);

-- Location: LCCOMB_X50_Y38_N2
\Add16~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add16~2_combout\ = (\Add6~4_combout\ & (!\Add16~1\)) # (!\Add6~4_combout\ & ((\Add16~1\) # (GND)))
-- \Add16~3\ = CARRY((!\Add16~1\) # (!\Add6~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \Add6~4_combout\,
	datad => VCC,
	cin => \Add16~1\,
	combout => \Add16~2_combout\,
	cout => \Add16~3\);

-- Location: LCCOMB_X50_Y38_N4
\Add16~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add16~4_combout\ = (\Add6~6_combout\ & ((GND) # (!\Add16~3\))) # (!\Add6~6_combout\ & (\Add16~3\ $ (GND)))
-- \Add16~5\ = CARRY((\Add6~6_combout\) # (!\Add16~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~6_combout\,
	datad => VCC,
	cin => \Add16~3\,
	combout => \Add16~4_combout\,
	cout => \Add16~5\);

-- Location: LCCOMB_X50_Y38_N6
\Add16~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add16~6_combout\ = (\Add6~8_combout\ & (!\Add16~5\)) # (!\Add6~8_combout\ & ((\Add16~5\) # (GND)))
-- \Add16~7\ = CARRY((!\Add16~5\) # (!\Add6~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \Add6~8_combout\,
	datad => VCC,
	cin => \Add16~5\,
	combout => \Add16~6_combout\,
	cout => \Add16~7\);

-- Location: LCCOMB_X50_Y38_N8
\Add16~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add16~8_combout\ = (\Add6~10_combout\ & (\Add16~7\ $ (GND))) # (!\Add6~10_combout\ & (!\Add16~7\ & VCC))
-- \Add16~9\ = CARRY((\Add6~10_combout\ & !\Add16~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \Add6~10_combout\,
	datad => VCC,
	cin => \Add16~7\,
	combout => \Add16~8_combout\,
	cout => \Add16~9\);

-- Location: LCCOMB_X50_Y38_N10
\Add16~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add16~10_combout\ = (\Add6~12_combout\ & ((\Add16~9\) # (GND))) # (!\Add6~12_combout\ & (!\Add16~9\))
-- \Add16~11\ = CARRY((\Add6~12_combout\) # (!\Add16~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~12_combout\,
	datad => VCC,
	cin => \Add16~9\,
	combout => \Add16~10_combout\,
	cout => \Add16~11\);

-- Location: LCCOMB_X50_Y38_N12
\Add16~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add16~12_combout\ = (\Add16~11\ & ((\Add6~12_combout\ $ (\Add6~14_combout\)))) # (!\Add16~11\ & (\Add6~12_combout\ $ (\Add6~14_combout\ $ (VCC))))
-- \Add16~13\ = CARRY((!\Add16~11\ & (\Add6~12_combout\ $ (\Add6~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100000110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~12_combout\,
	datab => \Add6~14_combout\,
	datad => VCC,
	cin => \Add16~11\,
	combout => \Add16~12_combout\,
	cout => \Add16~13\);

-- Location: LCCOMB_X50_Y38_N14
\Add16~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add16~14_combout\ = (\Add16~13\ & (\Add6~16_combout\ $ ((\Add7~1_combout\)))) # (!\Add16~13\ & ((\Add6~16_combout\ $ (!\Add7~1_combout\)) # (GND)))
-- \Add16~15\ = CARRY((\Add6~16_combout\ $ (\Add7~1_combout\)) # (!\Add16~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~16_combout\,
	datab => \Add7~1_combout\,
	datad => VCC,
	cin => \Add16~13\,
	combout => \Add16~14_combout\,
	cout => \Add16~15\);

-- Location: LCCOMB_X50_Y38_N16
\Add16~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add16~16_combout\ = \Add6~18_combout\ $ (\Add16~15\ $ (!\Add7~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \Add6~18_combout\,
	datad => \Add7~0_combout\,
	cin => \Add16~15\,
	combout => \Add16~16_combout\);

-- Location: LCCOMB_X49_Y38_N0
\LessThan16~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan16~1_cout\ = CARRY((!\UUT_accel|resX1\(0) & \iCtlVga|beamX\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(0),
	datab => \iCtlVga|beamX\(0),
	datad => VCC,
	cout => \LessThan16~1_cout\);

-- Location: LCCOMB_X49_Y38_N2
\LessThan16~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan16~3_cout\ = CARRY((\iCtlVga|beamX\(1) & (\Add16~0_combout\ & !\LessThan16~1_cout\)) # (!\iCtlVga|beamX\(1) & ((\Add16~0_combout\) # (!\LessThan16~1_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(1),
	datab => \Add16~0_combout\,
	datad => VCC,
	cin => \LessThan16~1_cout\,
	cout => \LessThan16~3_cout\);

-- Location: LCCOMB_X49_Y38_N4
\LessThan16~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan16~5_cout\ = CARRY((\Add16~2_combout\ & (\iCtlVga|beamX\(2) & !\LessThan16~3_cout\)) # (!\Add16~2_combout\ & ((\iCtlVga|beamX\(2)) # (!\LessThan16~3_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add16~2_combout\,
	datab => \iCtlVga|beamX\(2),
	datad => VCC,
	cin => \LessThan16~3_cout\,
	cout => \LessThan16~5_cout\);

-- Location: LCCOMB_X49_Y38_N6
\LessThan16~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan16~7_cout\ = CARRY((\Add16~4_combout\ & ((!\LessThan16~5_cout\) # (!\iCtlVga|beamX\(3)))) # (!\Add16~4_combout\ & (!\iCtlVga|beamX\(3) & !\LessThan16~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add16~4_combout\,
	datab => \iCtlVga|beamX\(3),
	datad => VCC,
	cin => \LessThan16~5_cout\,
	cout => \LessThan16~7_cout\);

-- Location: LCCOMB_X49_Y38_N8
\LessThan16~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan16~9_cout\ = CARRY((\Add16~6_combout\ & (\iCtlVga|beamX\(4) & !\LessThan16~7_cout\)) # (!\Add16~6_combout\ & ((\iCtlVga|beamX\(4)) # (!\LessThan16~7_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add16~6_combout\,
	datab => \iCtlVga|beamX\(4),
	datad => VCC,
	cin => \LessThan16~7_cout\,
	cout => \LessThan16~9_cout\);

-- Location: LCCOMB_X49_Y38_N10
\LessThan16~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan16~11_cout\ = CARRY((\iCtlVga|beamX\(5) & (\Add16~8_combout\ & !\LessThan16~9_cout\)) # (!\iCtlVga|beamX\(5) & ((\Add16~8_combout\) # (!\LessThan16~9_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(5),
	datab => \Add16~8_combout\,
	datad => VCC,
	cin => \LessThan16~9_cout\,
	cout => \LessThan16~11_cout\);

-- Location: LCCOMB_X49_Y38_N12
\LessThan16~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan16~13_cout\ = CARRY((\iCtlVga|beamX\(6) & ((!\LessThan16~11_cout\) # (!\Add16~10_combout\))) # (!\iCtlVga|beamX\(6) & (!\Add16~10_combout\ & !\LessThan16~11_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(6),
	datab => \Add16~10_combout\,
	datad => VCC,
	cin => \LessThan16~11_cout\,
	cout => \LessThan16~13_cout\);

-- Location: LCCOMB_X49_Y38_N14
\LessThan16~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan16~15_cout\ = CARRY((\iCtlVga|beamX\(7) & (\Add16~12_combout\ & !\LessThan16~13_cout\)) # (!\iCtlVga|beamX\(7) & ((\Add16~12_combout\) # (!\LessThan16~13_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(7),
	datab => \Add16~12_combout\,
	datad => VCC,
	cin => \LessThan16~13_cout\,
	cout => \LessThan16~15_cout\);

-- Location: LCCOMB_X49_Y38_N16
\LessThan16~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan16~17_cout\ = CARRY((\iCtlVga|beamX\(8) & ((!\LessThan16~15_cout\) # (!\Add16~14_combout\))) # (!\iCtlVga|beamX\(8) & (!\Add16~14_combout\ & !\LessThan16~15_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(8),
	datab => \Add16~14_combout\,
	datad => VCC,
	cin => \LessThan16~15_cout\,
	cout => \LessThan16~17_cout\);

-- Location: LCCOMB_X49_Y38_N18
\LessThan16~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan16~18_combout\ = (\iCtlVga|beamX\(9) & ((\LessThan16~17_cout\) # (!\Add16~16_combout\))) # (!\iCtlVga|beamX\(9) & (\LessThan16~17_cout\ & !\Add16~16_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|beamX\(9),
	datad => \Add16~16_combout\,
	cin => \LessThan16~17_cout\,
	combout => \LessThan16~18_combout\);

-- Location: LCCOMB_X49_Y37_N16
\gin~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~6_combout\ = (\gin~5_combout\ & (!\Equal19~0_combout\ & (!\LessThan15~18_combout\ & !\LessThan16~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gin~5_combout\,
	datab => \Equal19~0_combout\,
	datac => \LessThan15~18_combout\,
	datad => \LessThan16~18_combout\,
	combout => \gin~6_combout\);

-- Location: LCCOMB_X49_Y37_N24
\iCtlVga|greenComb[0]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|greenComb[0]~2_combout\ = (!\iCtlVga|blank~6_combout\ & ((\gin~13_combout\) # ((\iCtlVga|greenComb[0]~1_combout\) # (\gin~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gin~13_combout\,
	datab => \iCtlVga|greenComb[0]~1_combout\,
	datac => \iCtlVga|blank~6_combout\,
	datad => \gin~6_combout\,
	combout => \iCtlVga|greenComb[0]~2_combout\);

-- Location: LCCOMB_X49_Y37_N8
\iCtlVga|gOut[0]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|gOut[0]~feeder_combout\ = \iCtlVga|greenComb[0]~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|greenComb[0]~2_combout\,
	combout => \iCtlVga|gOut[0]~feeder_combout\);

-- Location: FF_X49_Y37_N9
\iCtlVga|gOut[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|gOut[0]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|gOut\(0));

-- Location: LCCOMB_X49_Y37_N22
\iCtlVga|gOut[1]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|gOut[1]~feeder_combout\ = \iCtlVga|greenComb[0]~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|greenComb[0]~2_combout\,
	combout => \iCtlVga|gOut[1]~feeder_combout\);

-- Location: FF_X49_Y37_N23
\iCtlVga|gOut[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|gOut[1]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|gOut\(1));

-- Location: LCCOMB_X49_Y37_N20
\iCtlVga|gOut[2]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|gOut[2]~feeder_combout\ = \iCtlVga|greenComb[0]~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|greenComb[0]~2_combout\,
	combout => \iCtlVga|gOut[2]~feeder_combout\);

-- Location: FF_X49_Y37_N21
\iCtlVga|gOut[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|gOut[2]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|gOut\(2));

-- Location: LCCOMB_X49_Y37_N30
\iCtlVga|gOut[3]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|gOut[3]~feeder_combout\ = \iCtlVga|greenComb[0]~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|greenComb[0]~2_combout\,
	combout => \iCtlVga|gOut[3]~feeder_combout\);

-- Location: FF_X49_Y37_N31
\iCtlVga|gOut[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|gOut[3]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|gOut\(3));

-- Location: LCCOMB_X49_Y37_N2
\iCtlVga|blueComb[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|blueComb[0]~0_combout\ = (!\iCtlVga|blank~6_combout\ & ((\gin~13_combout\) # (\gin~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gin~13_combout\,
	datac => \iCtlVga|blank~6_combout\,
	datad => \gin~6_combout\,
	combout => \iCtlVga|blueComb[0]~0_combout\);

-- Location: LCCOMB_X49_Y37_N4
\iCtlVga|bOut[0]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|bOut[0]~feeder_combout\ = \iCtlVga|blueComb[0]~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|blueComb[0]~0_combout\,
	combout => \iCtlVga|bOut[0]~feeder_combout\);

-- Location: FF_X49_Y37_N5
\iCtlVga|bOut[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|bOut[0]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|bOut\(0));

-- Location: LCCOMB_X49_Y37_N10
\iCtlVga|bOut[1]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|bOut[1]~feeder_combout\ = \iCtlVga|blueComb[0]~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|blueComb[0]~0_combout\,
	combout => \iCtlVga|bOut[1]~feeder_combout\);

-- Location: FF_X49_Y37_N11
\iCtlVga|bOut[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|bOut[1]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|bOut\(1));

-- Location: LCCOMB_X49_Y37_N12
\iCtlVga|bOut[2]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|bOut[2]~feeder_combout\ = \iCtlVga|blueComb[0]~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|blueComb[0]~0_combout\,
	combout => \iCtlVga|bOut[2]~feeder_combout\);

-- Location: FF_X49_Y37_N13
\iCtlVga|bOut[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|bOut[2]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|bOut\(2));

-- Location: FF_X49_Y37_N3
\iCtlVga|bOut[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|blueComb[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|bOut\(3));

-- Location: LCCOMB_X46_Y46_N10
\UUT_accel|iacc|WideOr1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|WideOr1~0_combout\ = (\UUT_accel|iacc|currentState.stIDLE~q\ & (!\UUT_accel|iacc|currentState.st35~q\ & !\UUT_accel|iacc|currentState.st00~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.stIDLE~q\,
	datac => \UUT_accel|iacc|currentState.st35~q\,
	datad => \UUT_accel|iacc|currentState.st00~q\,
	combout => \UUT_accel|iacc|WideOr1~0_combout\);

-- Location: FF_X46_Y50_N11
\UUT_accel|iacc|address_reg[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|address_mux~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|address_reg[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|address_reg\(4));

-- Location: LCCOMB_X46_Y50_N12
\UUT_accel|WideOr3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|WideOr3~combout\ = (\UUT_accel|currentState.ST07~q\) # ((\UUT_accel|currentState.ST06~q\) # (\UUT_accel|currentState.ST02~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|currentState.ST07~q\,
	datac => \UUT_accel|currentState.ST06~q\,
	datad => \UUT_accel|currentState.ST02~q\,
	combout => \UUT_accel|WideOr3~combout\);

-- Location: FF_X46_Y50_N13
\UUT_accel|iacc|address_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|WideOr3~combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|address_reg[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|address_reg\(2));

-- Location: LCCOMB_X47_Y42_N6
\UUT_accel|iacc|Selector37~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~4_combout\ = (\UUT_accel|iacc|address_reg\(2) & ((\UUT_accel|iacc|currentState.st13~q\) # (\UUT_accel|iacc|currentState.st14~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|currentState.st13~q\,
	datac => \UUT_accel|iacc|currentState.st14~q\,
	datad => \UUT_accel|iacc|address_reg\(2),
	combout => \UUT_accel|iacc|Selector37~4_combout\);

-- Location: LCCOMB_X46_Y46_N18
\UUT_accel|iacc|Selector37~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~5_combout\ = (\UUT_accel|iacc|Selector37~4_combout\) # ((\UUT_accel|iacc|address_reg\(4) & ((\UUT_accel|iacc|currentState.st10~q\) # (\UUT_accel|iacc|currentState.st09~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st10~q\,
	datab => \UUT_accel|iacc|currentState.st09~q\,
	datac => \UUT_accel|iacc|address_reg\(4),
	datad => \UUT_accel|iacc|Selector37~4_combout\,
	combout => \UUT_accel|iacc|Selector37~5_combout\);

-- Location: LCCOMB_X46_Y50_N0
\UUT_accel|WideOr1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|WideOr1~combout\ = (\UUT_accel|iacc|address_mux~0_combout\) # (\UUT_accel|currentState.ST02~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|address_mux~0_combout\,
	datad => \UUT_accel|currentState.ST02~q\,
	combout => \UUT_accel|WideOr1~combout\);

-- Location: FF_X46_Y50_N1
\UUT_accel|iacc|address_reg[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|WideOr1~combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|address_reg[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|address_reg\(5));

-- Location: LCCOMB_X45_Y42_N16
\UUT_accel|iacc|Selector37~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~6_combout\ = (\UUT_accel|iacc|address_reg\(5) & ((\UUT_accel|iacc|currentState.st07~q\) # (\UUT_accel|iacc|currentState.st08~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st07~q\,
	datab => \UUT_accel|iacc|address_reg\(5),
	datac => \UUT_accel|iacc|currentState.st08~q\,
	combout => \UUT_accel|iacc|Selector37~6_combout\);

-- Location: LCCOMB_X46_Y50_N26
\UUT_accel|WideOr0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|WideOr0~combout\ = (\UUT_accel|currentState.ST06~q\) # ((\UUT_accel|address[1]~0_combout\) # ((\UUT_accel|currentState.ST07~q\) # (!\UUT_accel|WideOr0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.ST06~q\,
	datab => \UUT_accel|address[1]~0_combout\,
	datac => \UUT_accel|currentState.ST07~q\,
	datad => \UUT_accel|WideOr0~0_combout\,
	combout => \UUT_accel|WideOr0~combout\);

-- Location: FF_X46_Y50_N27
\UUT_accel|iacc|address_reg[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|WideOr0~combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|address_reg[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|address_reg\(7));

-- Location: LCCOMB_X46_Y46_N4
\UUT_accel|iacc|Selector37~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~7_combout\ = (\UUT_accel|iacc|Selector37~6_combout\) # ((\UUT_accel|iacc|address_reg\(7) & ((\UUT_accel|iacc|currentState.st04~q\) # (\UUT_accel|iacc|currentState.st03~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st04~q\,
	datab => \UUT_accel|iacc|Selector37~6_combout\,
	datac => \UUT_accel|iacc|currentState.st03~q\,
	datad => \UUT_accel|iacc|address_reg\(7),
	combout => \UUT_accel|iacc|Selector37~7_combout\);

-- Location: LCCOMB_X47_Y42_N18
\UUT_accel|iacc|Selector37~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~2_combout\ = (\UUT_accel|iacc|currentState.st27~q\) # ((\UUT_accel|iacc|currentState.st12~q\) # ((\UUT_accel|iacc|currentState.st28~q\) # (\UUT_accel|iacc|currentState.st11~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st27~q\,
	datab => \UUT_accel|iacc|currentState.st12~q\,
	datac => \UUT_accel|iacc|currentState.st28~q\,
	datad => \UUT_accel|iacc|currentState.st11~q\,
	combout => \UUT_accel|iacc|Selector37~2_combout\);

-- Location: FF_X46_Y50_N15
\UUT_accel|iacc|address_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|address[1]~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|address_reg[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|address_reg\(1));

-- Location: LCCOMB_X47_Y42_N12
\UUT_accel|iacc|Selector37~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~1_combout\ = (\UUT_accel|iacc|currentState.st02~q\) # ((\UUT_accel|iacc|address_reg\(1) & ((\UUT_accel|iacc|currentState.st15~q\) # (\UUT_accel|iacc|currentState.st16~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st15~q\,
	datab => \UUT_accel|iacc|currentState.st02~q\,
	datac => \UUT_accel|iacc|currentState.st16~q\,
	datad => \UUT_accel|iacc|address_reg\(1),
	combout => \UUT_accel|iacc|Selector37~1_combout\);

-- Location: LCCOMB_X46_Y46_N30
\UUT_accel|iacc|address_mux~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|address_mux~1_combout\ = (\UUT_accel|currentState.ST02~q\) # ((\UUT_accel|WideOr0~0_combout\ & (\UUT_accel|iacc|address_reg\(3) & !\UUT_accel|iacc|address_mux~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.ST02~q\,
	datab => \UUT_accel|WideOr0~0_combout\,
	datac => \UUT_accel|iacc|address_reg\(3),
	datad => \UUT_accel|iacc|address_mux~0_combout\,
	combout => \UUT_accel|iacc|address_mux~1_combout\);

-- Location: FF_X46_Y46_N31
\UUT_accel|iacc|address_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|address_mux~1_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|ALT_INV_currentState.stIDLE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|address_reg\(3));

-- Location: LCCOMB_X46_Y50_N20
\UUT_accel|WideOr4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|WideOr4~0_combout\ = (\UUT_accel|currentState.ST04~q\) # ((\UUT_accel|currentState.ST02~q\) # ((\UUT_accel|currentState.ST07~q\) # (!\UUT_accel|currentState.ST01~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.ST04~q\,
	datab => \UUT_accel|currentState.ST02~q\,
	datac => \UUT_accel|currentState.ST07~q\,
	datad => \UUT_accel|currentState.ST01~q\,
	combout => \UUT_accel|WideOr4~0_combout\);

-- Location: FF_X46_Y50_N21
\UUT_accel|iacc|address_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|WideOr4~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|address_reg[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|address_reg\(0));

-- Location: LCCOMB_X47_Y42_N24
\UUT_accel|iacc|Selector37~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~0_combout\ = (\UUT_accel|iacc|currentState.st01~q\) # ((\UUT_accel|iacc|address_reg\(0) & ((\UUT_accel|iacc|currentState.st17~q\) # (\UUT_accel|iacc|currentState.st18~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st17~q\,
	datab => \UUT_accel|iacc|address_reg\(0),
	datac => \UUT_accel|iacc|currentState.st18~q\,
	datad => \UUT_accel|iacc|currentState.st01~q\,
	combout => \UUT_accel|iacc|Selector37~0_combout\);

-- Location: LCCOMB_X46_Y46_N12
\UUT_accel|iacc|Selector37~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~3_combout\ = (\UUT_accel|iacc|Selector37~1_combout\) # ((\UUT_accel|iacc|Selector37~0_combout\) # ((\UUT_accel|iacc|Selector37~2_combout\ & \UUT_accel|iacc|address_reg\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|Selector37~2_combout\,
	datab => \UUT_accel|iacc|Selector37~1_combout\,
	datac => \UUT_accel|iacc|address_reg\(3),
	datad => \UUT_accel|iacc|Selector37~0_combout\,
	combout => \UUT_accel|iacc|Selector37~3_combout\);

-- Location: LCCOMB_X46_Y46_N8
\UUT_accel|iacc|Selector37~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~8_combout\ = ((\UUT_accel|iacc|Selector37~5_combout\) # ((\UUT_accel|iacc|Selector37~7_combout\) # (\UUT_accel|iacc|Selector37~3_combout\))) # (!\UUT_accel|iacc|WideOr1~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|WideOr1~0_combout\,
	datab => \UUT_accel|iacc|Selector37~5_combout\,
	datac => \UUT_accel|iacc|Selector37~7_combout\,
	datad => \UUT_accel|iacc|Selector37~3_combout\,
	combout => \UUT_accel|iacc|Selector37~8_combout\);

-- Location: LCCOMB_X46_Y44_N8
\UUT_accel|iacc|WideOr0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|WideOr0~3_combout\ = (\UUT_accel|iacc|currentState.st21~q\) # ((\UUT_accel|iacc|currentState.st15~q\) # ((\UUT_accel|iacc|currentState.st17~q\) # (\UUT_accel|iacc|currentState.st19~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st21~q\,
	datab => \UUT_accel|iacc|currentState.st15~q\,
	datac => \UUT_accel|iacc|currentState.st17~q\,
	datad => \UUT_accel|iacc|currentState.st19~q\,
	combout => \UUT_accel|iacc|WideOr0~3_combout\);

-- Location: LCCOMB_X46_Y43_N8
\UUT_accel|iacc|WideOr0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|WideOr0~4_combout\ = (\UUT_accel|iacc|currentState.st29~q\) # ((\UUT_accel|iacc|currentState.st25~q\) # ((\UUT_accel|iacc|currentState.st23~q\) # (\UUT_accel|iacc|currentState.st31~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st29~q\,
	datab => \UUT_accel|iacc|currentState.st25~q\,
	datac => \UUT_accel|iacc|currentState.st23~q\,
	datad => \UUT_accel|iacc|currentState.st31~q\,
	combout => \UUT_accel|iacc|WideOr0~4_combout\);

-- Location: LCCOMB_X45_Y42_N12
\UUT_accel|iacc|WideOr0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|WideOr0~1_combout\ = (\UUT_accel|iacc|currentState.st07~q\) # ((\UUT_accel|iacc|currentState.st13~q\) # ((\UUT_accel|iacc|currentState.st05~q\) # (\UUT_accel|iacc|currentState.st09~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st07~q\,
	datab => \UUT_accel|iacc|currentState.st13~q\,
	datac => \UUT_accel|iacc|currentState.st05~q\,
	datad => \UUT_accel|iacc|currentState.st09~q\,
	combout => \UUT_accel|iacc|WideOr0~1_combout\);

-- Location: LCCOMB_X46_Y43_N12
\UUT_accel|iacc|WideOr0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|WideOr0~0_combout\ = (\UUT_accel|iacc|currentState.st02~q\) # ((\UUT_accel|iacc|currentState.st03~q\) # ((\UUT_accel|iacc|currentState.st11~q\) # (\UUT_accel|iacc|currentState.st27~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st02~q\,
	datab => \UUT_accel|iacc|currentState.st03~q\,
	datac => \UUT_accel|iacc|currentState.st11~q\,
	datad => \UUT_accel|iacc|currentState.st27~q\,
	combout => \UUT_accel|iacc|WideOr0~0_combout\);

-- Location: LCCOMB_X46_Y43_N18
\UUT_accel|iacc|WideOr0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|WideOr0~2_combout\ = (\UUT_accel|iacc|WideOr0~1_combout\) # (\UUT_accel|iacc|WideOr0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|iacc|WideOr0~1_combout\,
	datad => \UUT_accel|iacc|WideOr0~0_combout\,
	combout => \UUT_accel|iacc|WideOr0~2_combout\);

-- Location: LCCOMB_X46_Y43_N14
\UUT_accel|iacc|WideOr0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|WideOr0~combout\ = (\UUT_accel|iacc|currentState.st33~q\) # ((\UUT_accel|iacc|WideOr0~3_combout\) # ((\UUT_accel|iacc|WideOr0~4_combout\) # (\UUT_accel|iacc|WideOr0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st33~q\,
	datab => \UUT_accel|iacc|WideOr0~3_combout\,
	datac => \UUT_accel|iacc|WideOr0~4_combout\,
	datad => \UUT_accel|iacc|WideOr0~2_combout\,
	combout => \UUT_accel|iacc|WideOr0~combout\);

-- Location: LCCOMB_X45_Y39_N8
\score[0]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \score[0]~7_combout\ = score(0) $ (((!\mux~1_combout\ & (!\LessThan3~20_combout\ & !\LessThan1~18_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux~1_combout\,
	datab => \LessThan3~20_combout\,
	datac => score(0),
	datad => \LessThan1~18_combout\,
	combout => \score[0]~7_combout\);

-- Location: FF_X45_Y39_N9
\score[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \score[0]~7_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => score(0));

-- Location: LCCOMB_X52_Y43_N30
\ch0_reg[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ch0_reg[0]~0_combout\ = (\LessThan0~0_combout\ & ((timer_sec(0)))) # (!\LessThan0~0_combout\ & (score(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan0~0_combout\,
	datac => score(0),
	datad => timer_sec(0),
	combout => \ch0_reg[0]~0_combout\);

-- Location: LCCOMB_X45_Y39_N14
\score[1]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \score[1]~8_combout\ = (score(0) & (score(1) $ (VCC))) # (!score(0) & (score(1) & VCC))
-- \score[1]~9\ = CARRY((score(0) & score(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => score(0),
	datab => score(1),
	datad => VCC,
	combout => \score[1]~8_combout\,
	cout => \score[1]~9\);

-- Location: LCCOMB_X46_Y39_N4
\mux~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux~2_combout\ = (\mux~0_combout\) # (((!\Add8~8_combout\ & \LessThan3~18_combout\)) # (!\LessThan0~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux~0_combout\,
	datab => \Add8~8_combout\,
	datac => \LessThan0~0_combout\,
	datad => \LessThan3~18_combout\,
	combout => \mux~2_combout\);

-- Location: LCCOMB_X46_Y39_N2
\mux~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux~3_combout\ = (\mux~2_combout\) # (\LessThan4~18_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \mux~2_combout\,
	datad => \LessThan4~18_combout\,
	combout => \mux~3_combout\);

-- Location: LCCOMB_X45_Y39_N12
\mux~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux~4_combout\ = (!\LessThan2~18_combout\ & (!\mux~3_combout\ & ((\Add7~2_combout\) # (!\LessThan1~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add7~2_combout\,
	datab => \LessThan1~16_combout\,
	datac => \LessThan2~18_combout\,
	datad => \mux~3_combout\,
	combout => \mux~4_combout\);

-- Location: FF_X45_Y39_N15
\score[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \score[1]~8_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \mux~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => score(1));

-- Location: LCCOMB_X52_Y43_N16
\ch0_reg[1]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ch0_reg[1]~3_combout\ = (\LessThan0~0_combout\ & ((timer_sec(1)))) # (!\LessThan0~0_combout\ & (score(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan0~0_combout\,
	datac => score(1),
	datad => timer_sec(1),
	combout => \ch0_reg[1]~3_combout\);

-- Location: LCCOMB_X45_Y39_N16
\score[2]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \score[2]~10_combout\ = (score(2) & (!\score[1]~9\)) # (!score(2) & ((\score[1]~9\) # (GND)))
-- \score[2]~11\ = CARRY((!\score[1]~9\) # (!score(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => score(2),
	datad => VCC,
	cin => \score[1]~9\,
	combout => \score[2]~10_combout\,
	cout => \score[2]~11\);

-- Location: FF_X45_Y39_N17
\score[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \score[2]~10_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \mux~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => score(2));

-- Location: LCCOMB_X45_Y39_N18
\score[3]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \score[3]~12_combout\ = (score(3) & (\score[2]~11\ $ (GND))) # (!score(3) & (!\score[2]~11\ & VCC))
-- \score[3]~13\ = CARRY((score(3) & !\score[2]~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => score(3),
	datad => VCC,
	cin => \score[2]~11\,
	combout => \score[3]~12_combout\,
	cout => \score[3]~13\);

-- Location: FF_X45_Y39_N19
\score[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \score[3]~12_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \mux~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => score(3));

-- Location: LCCOMB_X52_Y43_N0
\ch0_reg[3]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ch0_reg[3]~1_combout\ = (\LessThan0~0_combout\ & ((timer_sec(3)))) # (!\LessThan0~0_combout\ & (score(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan0~0_combout\,
	datac => score(3),
	datad => timer_sec(3),
	combout => \ch0_reg[3]~1_combout\);

-- Location: LCCOMB_X52_Y43_N14
\ch0_reg[2]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ch0_reg[2]~2_combout\ = (\LessThan0~0_combout\ & ((timer_sec(2)))) # (!\LessThan0~0_combout\ & (score(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => score(2),
	datac => timer_sec(2),
	datad => \LessThan0~0_combout\,
	combout => \ch0_reg[2]~2_combout\);

-- Location: LCCOMB_X60_Y50_N12
\iaff|hex0[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iaff|hex0[0]~0_combout\ = (\ch0_reg[3]~1_combout\ & (\ch0_reg[0]~0_combout\ & (\ch0_reg[1]~3_combout\ $ (\ch0_reg[2]~2_combout\)))) # (!\ch0_reg[3]~1_combout\ & (!\ch0_reg[1]~3_combout\ & (\ch0_reg[0]~0_combout\ $ (\ch0_reg[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ch0_reg[0]~0_combout\,
	datab => \ch0_reg[1]~3_combout\,
	datac => \ch0_reg[3]~1_combout\,
	datad => \ch0_reg[2]~2_combout\,
	combout => \iaff|hex0[0]~0_combout\);

-- Location: LCCOMB_X60_Y50_N18
\iaff|hex0[1]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iaff|hex0[1]~1_combout\ = (\ch0_reg[1]~3_combout\ & ((\ch0_reg[0]~0_combout\ & (\ch0_reg[3]~1_combout\)) # (!\ch0_reg[0]~0_combout\ & ((\ch0_reg[2]~2_combout\))))) # (!\ch0_reg[1]~3_combout\ & (\ch0_reg[2]~2_combout\ & (\ch0_reg[0]~0_combout\ $ 
-- (\ch0_reg[3]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101011010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ch0_reg[0]~0_combout\,
	datab => \ch0_reg[1]~3_combout\,
	datac => \ch0_reg[3]~1_combout\,
	datad => \ch0_reg[2]~2_combout\,
	combout => \iaff|hex0[1]~1_combout\);

-- Location: LCCOMB_X60_Y50_N16
\iaff|hex0[2]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iaff|hex0[2]~2_combout\ = (\ch0_reg[3]~1_combout\ & (\ch0_reg[2]~2_combout\ & ((\ch0_reg[1]~3_combout\) # (!\ch0_reg[0]~0_combout\)))) # (!\ch0_reg[3]~1_combout\ & (!\ch0_reg[0]~0_combout\ & (\ch0_reg[1]~3_combout\ & !\ch0_reg[2]~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ch0_reg[0]~0_combout\,
	datab => \ch0_reg[1]~3_combout\,
	datac => \ch0_reg[3]~1_combout\,
	datad => \ch0_reg[2]~2_combout\,
	combout => \iaff|hex0[2]~2_combout\);

-- Location: LCCOMB_X60_Y50_N10
\iaff|hex0[3]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iaff|hex0[3]~3_combout\ = (\ch0_reg[1]~3_combout\ & ((\ch0_reg[0]~0_combout\ & ((\ch0_reg[2]~2_combout\))) # (!\ch0_reg[0]~0_combout\ & (\ch0_reg[3]~1_combout\ & !\ch0_reg[2]~2_combout\)))) # (!\ch0_reg[1]~3_combout\ & (!\ch0_reg[3]~1_combout\ & 
-- (\ch0_reg[0]~0_combout\ $ (\ch0_reg[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100101000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ch0_reg[0]~0_combout\,
	datab => \ch0_reg[1]~3_combout\,
	datac => \ch0_reg[3]~1_combout\,
	datad => \ch0_reg[2]~2_combout\,
	combout => \iaff|hex0[3]~3_combout\);

-- Location: LCCOMB_X60_Y50_N4
\iaff|hex0[4]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iaff|hex0[4]~4_combout\ = (\ch0_reg[1]~3_combout\ & (\ch0_reg[0]~0_combout\ & (!\ch0_reg[3]~1_combout\))) # (!\ch0_reg[1]~3_combout\ & ((\ch0_reg[2]~2_combout\ & ((!\ch0_reg[3]~1_combout\))) # (!\ch0_reg[2]~2_combout\ & (\ch0_reg[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101100101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ch0_reg[0]~0_combout\,
	datab => \ch0_reg[1]~3_combout\,
	datac => \ch0_reg[3]~1_combout\,
	datad => \ch0_reg[2]~2_combout\,
	combout => \iaff|hex0[4]~4_combout\);

-- Location: LCCOMB_X60_Y50_N22
\iaff|hex0[5]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iaff|hex0[5]~5_combout\ = (\ch0_reg[0]~0_combout\ & (\ch0_reg[3]~1_combout\ $ (((\ch0_reg[1]~3_combout\) # (!\ch0_reg[2]~2_combout\))))) # (!\ch0_reg[0]~0_combout\ & (\ch0_reg[1]~3_combout\ & (!\ch0_reg[3]~1_combout\ & !\ch0_reg[2]~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100000001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ch0_reg[0]~0_combout\,
	datab => \ch0_reg[1]~3_combout\,
	datac => \ch0_reg[3]~1_combout\,
	datad => \ch0_reg[2]~2_combout\,
	combout => \iaff|hex0[5]~5_combout\);

-- Location: LCCOMB_X60_Y50_N8
\iaff|hex0[6]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iaff|hex0[6]~6_combout\ = (\ch0_reg[0]~0_combout\ & ((\ch0_reg[3]~1_combout\) # (\ch0_reg[1]~3_combout\ $ (\ch0_reg[2]~2_combout\)))) # (!\ch0_reg[0]~0_combout\ & ((\ch0_reg[1]~3_combout\) # (\ch0_reg[3]~1_combout\ $ (\ch0_reg[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ch0_reg[0]~0_combout\,
	datab => \ch0_reg[1]~3_combout\,
	datac => \ch0_reg[3]~1_combout\,
	datad => \ch0_reg[2]~2_combout\,
	combout => \iaff|hex0[6]~6_combout\);

-- Location: LCCOMB_X45_Y39_N20
\score[4]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \score[4]~14_combout\ = (score(4) & (!\score[3]~13\)) # (!score(4) & ((\score[3]~13\) # (GND)))
-- \score[4]~15\ = CARRY((!\score[3]~13\) # (!score(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => score(4),
	datad => VCC,
	cin => \score[3]~13\,
	combout => \score[4]~14_combout\,
	cout => \score[4]~15\);

-- Location: FF_X45_Y39_N21
\score[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \score[4]~14_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \mux~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => score(4));

-- Location: LCCOMB_X52_Y43_N2
\ch1_reg[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ch1_reg[0]~0_combout\ = (\LessThan0~0_combout\ & ((timer_sec(4)))) # (!\LessThan0~0_combout\ & (score(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => score(4),
	datac => timer_sec(4),
	datad => \LessThan0~0_combout\,
	combout => \ch1_reg[0]~0_combout\);

-- Location: LCCOMB_X45_Y39_N22
\score[5]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \score[5]~16_combout\ = (score(5) & (\score[4]~15\ $ (GND))) # (!score(5) & (!\score[4]~15\ & VCC))
-- \score[5]~17\ = CARRY((score(5) & !\score[4]~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => score(5),
	datad => VCC,
	cin => \score[4]~15\,
	combout => \score[5]~16_combout\,
	cout => \score[5]~17\);

-- Location: FF_X45_Y39_N23
\score[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \score[5]~16_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \mux~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => score(5));

-- Location: LCCOMB_X45_Y39_N24
\score[6]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \score[6]~18_combout\ = (score(6) & (!\score[5]~17\)) # (!score(6) & ((\score[5]~17\) # (GND)))
-- \score[6]~19\ = CARRY((!\score[5]~17\) # (!score(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => score(6),
	datad => VCC,
	cin => \score[5]~17\,
	combout => \score[6]~18_combout\,
	cout => \score[6]~19\);

-- Location: FF_X45_Y39_N25
\score[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \score[6]~18_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \mux~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => score(6));

-- Location: LCCOMB_X61_Y49_N18
\ch1_reg[2]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ch1_reg[2]~1_combout\ = (score(6) & !\LessThan0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => score(6),
	datad => \LessThan0~0_combout\,
	combout => \ch1_reg[2]~1_combout\);

-- Location: LCCOMB_X52_Y43_N8
\ch1_reg[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ch1_reg[1]~2_combout\ = (\LessThan0~0_combout\ & ((timer_sec(5)))) # (!\LessThan0~0_combout\ & (score(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan0~0_combout\,
	datac => score(5),
	datad => timer_sec(5),
	combout => \ch1_reg[1]~2_combout\);

-- Location: LCCOMB_X45_Y39_N26
\score[7]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \score[7]~20_combout\ = score(7) $ (!\score[6]~19\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => score(7),
	cin => \score[6]~19\,
	combout => \score[7]~20_combout\);

-- Location: FF_X45_Y39_N27
\score[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \score[7]~20_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \mux~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => score(7));

-- Location: LCCOMB_X61_Y49_N20
\iaff|hex1[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iaff|hex1[0]~0_combout\ = (score(7) & !\LessThan0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => score(7),
	datad => \LessThan0~0_combout\,
	combout => \iaff|hex1[0]~0_combout\);

-- Location: LCCOMB_X61_Y49_N16
\iaff|hex1[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iaff|hex1[0]~1_combout\ = (\ch1_reg[2]~1_combout\ & (!\ch1_reg[1]~2_combout\ & (\ch1_reg[0]~0_combout\ $ (!\iaff|hex1[0]~0_combout\)))) # (!\ch1_reg[2]~1_combout\ & (\ch1_reg[0]~0_combout\ & (\ch1_reg[1]~2_combout\ $ (!\iaff|hex1[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ch1_reg[0]~0_combout\,
	datab => \ch1_reg[2]~1_combout\,
	datac => \ch1_reg[1]~2_combout\,
	datad => \iaff|hex1[0]~0_combout\,
	combout => \iaff|hex1[0]~1_combout\);

-- Location: LCCOMB_X61_Y49_N10
\iaff|hex1[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iaff|hex1[1]~2_combout\ = (\ch1_reg[1]~2_combout\ & ((\ch1_reg[0]~0_combout\ & ((\iaff|hex1[0]~0_combout\))) # (!\ch1_reg[0]~0_combout\ & (\ch1_reg[2]~1_combout\)))) # (!\ch1_reg[1]~2_combout\ & (\ch1_reg[2]~1_combout\ & (\ch1_reg[0]~0_combout\ $ 
-- (\iaff|hex1[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ch1_reg[0]~0_combout\,
	datab => \ch1_reg[2]~1_combout\,
	datac => \ch1_reg[1]~2_combout\,
	datad => \iaff|hex1[0]~0_combout\,
	combout => \iaff|hex1[1]~2_combout\);

-- Location: LCCOMB_X61_Y49_N28
\iaff|hex1[2]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iaff|hex1[2]~3_combout\ = (\ch1_reg[2]~1_combout\ & (\iaff|hex1[0]~0_combout\ & ((\ch1_reg[1]~2_combout\) # (!\ch1_reg[0]~0_combout\)))) # (!\ch1_reg[2]~1_combout\ & (!\ch1_reg[0]~0_combout\ & (\ch1_reg[1]~2_combout\ & !\iaff|hex1[0]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ch1_reg[0]~0_combout\,
	datab => \ch1_reg[2]~1_combout\,
	datac => \ch1_reg[1]~2_combout\,
	datad => \iaff|hex1[0]~0_combout\,
	combout => \iaff|hex1[2]~3_combout\);

-- Location: LCCOMB_X61_Y49_N6
\iaff|hex1[3]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iaff|hex1[3]~4_combout\ = (\ch1_reg[1]~2_combout\ & ((\ch1_reg[0]~0_combout\ & (\ch1_reg[2]~1_combout\)) # (!\ch1_reg[0]~0_combout\ & (!\ch1_reg[2]~1_combout\ & \iaff|hex1[0]~0_combout\)))) # (!\ch1_reg[1]~2_combout\ & (!\iaff|hex1[0]~0_combout\ & 
-- (\ch1_reg[0]~0_combout\ $ (\ch1_reg[2]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000010000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ch1_reg[0]~0_combout\,
	datab => \ch1_reg[2]~1_combout\,
	datac => \ch1_reg[1]~2_combout\,
	datad => \iaff|hex1[0]~0_combout\,
	combout => \iaff|hex1[3]~4_combout\);

-- Location: LCCOMB_X61_Y49_N12
\iaff|hex1[4]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iaff|hex1[4]~5_combout\ = (\ch1_reg[1]~2_combout\ & (\ch1_reg[0]~0_combout\ & ((!\iaff|hex1[0]~0_combout\)))) # (!\ch1_reg[1]~2_combout\ & ((\ch1_reg[2]~1_combout\ & ((!\iaff|hex1[0]~0_combout\))) # (!\ch1_reg[2]~1_combout\ & (\ch1_reg[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001010101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ch1_reg[0]~0_combout\,
	datab => \ch1_reg[2]~1_combout\,
	datac => \ch1_reg[1]~2_combout\,
	datad => \iaff|hex1[0]~0_combout\,
	combout => \iaff|hex1[4]~5_combout\);

-- Location: LCCOMB_X61_Y49_N22
\iaff|hex1[5]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iaff|hex1[5]~6_combout\ = (\ch1_reg[0]~0_combout\ & (\iaff|hex1[0]~0_combout\ $ (((\ch1_reg[1]~2_combout\) # (!\ch1_reg[2]~1_combout\))))) # (!\ch1_reg[0]~0_combout\ & (!\ch1_reg[2]~1_combout\ & (\ch1_reg[1]~2_combout\ & !\iaff|hex1[0]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ch1_reg[0]~0_combout\,
	datab => \ch1_reg[2]~1_combout\,
	datac => \ch1_reg[1]~2_combout\,
	datad => \iaff|hex1[0]~0_combout\,
	combout => \iaff|hex1[5]~6_combout\);

-- Location: LCCOMB_X61_Y49_N4
\iaff|hex1[6]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iaff|hex1[6]~7_combout\ = (\ch1_reg[0]~0_combout\ & (!\iaff|hex1[0]~0_combout\ & (\ch1_reg[2]~1_combout\ $ (!\ch1_reg[1]~2_combout\)))) # (!\ch1_reg[0]~0_combout\ & (!\ch1_reg[1]~2_combout\ & (\ch1_reg[2]~1_combout\ $ (!\iaff|hex1[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010010000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ch1_reg[0]~0_combout\,
	datab => \ch1_reg[2]~1_combout\,
	datac => \ch1_reg[1]~2_combout\,
	datad => \iaff|hex1[0]~0_combout\,
	combout => \iaff|hex1[6]~7_combout\);

-- Location: IOIBUF_X51_Y54_N22
\swiX~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_swiX,
	o => \swiX~input_o\);

-- Location: IOIBUF_X51_Y54_N1
\swiY~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_swiY,
	o => \swiY~input_o\);

-- Location: IOIBUF_X54_Y54_N29
\swiZ~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_swiZ,
	o => \swiZ~input_o\);

-- Location: UNVM_X0_Y40_N40
\~QUARTUS_CREATED_UNVM~\ : fiftyfivenm_unvm
-- pragma translate_off
GENERIC MAP (
	addr_range1_end_addr => -1,
	addr_range1_offset => -1,
	addr_range2_end_addr => -1,
	addr_range2_offset => -1,
	addr_range3_offset => -1,
	is_compressed_image => "false",
	is_dual_boot => "false",
	is_eram_skip => "false",
	max_ufm_valid_addr => -1,
	max_valid_addr => -1,
	min_ufm_valid_addr => -1,
	min_valid_addr => -1,
	part_name => "quartus_created_unvm",
	reserve_block => "true")
-- pragma translate_on
PORT MAP (
	nosc_ena => \~QUARTUS_CREATED_GND~I_combout\,
	xe_ye => \~QUARTUS_CREATED_GND~I_combout\,
	se => \~QUARTUS_CREATED_GND~I_combout\,
	busy => \~QUARTUS_CREATED_UNVM~~busy\);

-- Location: ADCBLOCK_X43_Y52_N0
\~QUARTUS_CREATED_ADC1~\ : fiftyfivenm_adcblock
-- pragma translate_off
GENERIC MAP (
	analog_input_pin_mask => 0,
	clkdiv => 1,
	device_partname_fivechar_prefix => "none",
	is_this_first_or_second_adc => 1,
	prescalar => 0,
	pwd => 1,
	refsel => 0,
	reserve_block => "true",
	testbits => 66,
	tsclkdiv => 1,
	tsclksel => 0)
-- pragma translate_on
PORT MAP (
	soc => \~QUARTUS_CREATED_GND~I_combout\,
	usr_pwd => VCC,
	tsen => \~QUARTUS_CREATED_GND~I_combout\,
	chsel => \~QUARTUS_CREATED_ADC1~_CHSEL_bus\,
	eoc => \~QUARTUS_CREATED_ADC1~~eoc\);

-- Location: ADCBLOCK_X43_Y51_N0
\~QUARTUS_CREATED_ADC2~\ : fiftyfivenm_adcblock
-- pragma translate_off
GENERIC MAP (
	analog_input_pin_mask => 0,
	clkdiv => 1,
	device_partname_fivechar_prefix => "none",
	is_this_first_or_second_adc => 2,
	prescalar => 0,
	pwd => 1,
	refsel => 0,
	reserve_block => "true",
	testbits => 66,
	tsclkdiv => 1,
	tsclksel => 0)
-- pragma translate_on
PORT MAP (
	soc => \~QUARTUS_CREATED_GND~I_combout\,
	usr_pwd => VCC,
	tsen => \~QUARTUS_CREATED_GND~I_combout\,
	chsel => \~QUARTUS_CREATED_ADC2~_CHSEL_bus\,
	eoc => \~QUARTUS_CREATED_ADC2~~eoc\);

ww_hsync <= \hsync~output_o\;

ww_vsync <= \vsync~output_o\;

ww_red(0) <= \red[0]~output_o\;

ww_red(1) <= \red[1]~output_o\;

ww_red(2) <= \red[2]~output_o\;

ww_red(3) <= \red[3]~output_o\;

ww_green(0) <= \green[0]~output_o\;

ww_green(1) <= \green[1]~output_o\;

ww_green(2) <= \green[2]~output_o\;

ww_green(3) <= \green[3]~output_o\;

ww_blue(0) <= \blue[0]~output_o\;

ww_blue(1) <= \blue[1]~output_o\;

ww_blue(2) <= \blue[2]~output_o\;

ww_blue(3) <= \blue[3]~output_o\;

ww_SPI_DO <= \SPI_DO~output_o\;

ww_SPI_CS <= \SPI_CS~output_o\;

ww_SPI_CK <= \SPI_CK~output_o\;

ww_hex0top(0) <= \hex0top[0]~output_o\;

ww_hex0top(1) <= \hex0top[1]~output_o\;

ww_hex0top(2) <= \hex0top[2]~output_o\;

ww_hex0top(3) <= \hex0top[3]~output_o\;

ww_hex0top(4) <= \hex0top[4]~output_o\;

ww_hex0top(5) <= \hex0top[5]~output_o\;

ww_hex0top(6) <= \hex0top[6]~output_o\;

ww_hex0top(7) <= \hex0top[7]~output_o\;

ww_hex1top(0) <= \hex1top[0]~output_o\;

ww_hex1top(1) <= \hex1top[1]~output_o\;

ww_hex1top(2) <= \hex1top[2]~output_o\;

ww_hex1top(3) <= \hex1top[3]~output_o\;

ww_hex1top(4) <= \hex1top[4]~output_o\;

ww_hex1top(5) <= \hex1top[5]~output_o\;

ww_hex1top(6) <= \hex1top[6]~output_o\;

ww_hex1top(7) <= \hex1top[7]~output_o\;

ww_hex2top(0) <= \hex2top[0]~output_o\;

ww_hex2top(1) <= \hex2top[1]~output_o\;

ww_hex2top(2) <= \hex2top[2]~output_o\;

ww_hex2top(3) <= \hex2top[3]~output_o\;

ww_hex2top(4) <= \hex2top[4]~output_o\;

ww_hex2top(5) <= \hex2top[5]~output_o\;

ww_hex2top(6) <= \hex2top[6]~output_o\;

ww_hex2top(7) <= \hex2top[7]~output_o\;

ww_hex3top(0) <= \hex3top[0]~output_o\;

ww_hex3top(1) <= \hex3top[1]~output_o\;

ww_hex3top(2) <= \hex3top[2]~output_o\;

ww_hex3top(3) <= \hex3top[3]~output_o\;

ww_hex3top(4) <= \hex3top[4]~output_o\;

ww_hex3top(5) <= \hex3top[5]~output_o\;

ww_hex3top(6) <= \hex3top[6]~output_o\;

ww_hex3top(7) <= \hex3top[7]~output_o\;

ww_hex4top(0) <= \hex4top[0]~output_o\;

ww_hex4top(1) <= \hex4top[1]~output_o\;

ww_hex4top(2) <= \hex4top[2]~output_o\;

ww_hex4top(3) <= \hex4top[3]~output_o\;

ww_hex4top(4) <= \hex4top[4]~output_o\;

ww_hex4top(5) <= \hex4top[5]~output_o\;

ww_hex4top(6) <= \hex4top[6]~output_o\;

ww_hex4top(7) <= \hex4top[7]~output_o\;

ww_hex5top(0) <= \hex5top[0]~output_o\;

ww_hex5top(1) <= \hex5top[1]~output_o\;

ww_hex5top(2) <= \hex5top[2]~output_o\;

ww_hex5top(3) <= \hex5top[3]~output_o\;

ww_hex5top(4) <= \hex5top[4]~output_o\;

ww_hex5top(5) <= \hex5top[5]~output_o\;

ww_hex5top(6) <= \hex5top[6]~output_o\;

ww_hex5top(7) <= \hex5top[7]~output_o\;
END structure;


