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

-- DATE "11/10/2025 18:20:08"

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
SIGNAL \iCtlVga|LessThan3~0_combout\ : std_logic;
SIGNAL \iCtlVga|cpth[6]~23\ : std_logic;
SIGNAL \iCtlVga|cpth[7]~24_combout\ : std_logic;
SIGNAL \iCtlVga|cpth[7]~25\ : std_logic;
SIGNAL \iCtlVga|cpth[8]~26_combout\ : std_logic;
SIGNAL \iCtlVga|cpth[8]~27\ : std_logic;
SIGNAL \iCtlVga|cpth[9]~28_combout\ : std_logic;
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
SIGNAL \iCtlVga|LessThan0~0_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan0~1_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan0~2_combout\ : std_logic;
SIGNAL \iCtlVga|hsync~q\ : std_logic;
SIGNAL \iCtlVga|Add1~0_combout\ : std_logic;
SIGNAL \iCtlVga|cptvmux[0]~1_combout\ : std_logic;
SIGNAL \iCtlVga|cptv[4]~0_combout\ : std_logic;
SIGNAL \iCtlVga|Add1~1\ : std_logic;
SIGNAL \iCtlVga|Add1~2_combout\ : std_logic;
SIGNAL \iCtlVga|cptvmux[1]~0_combout\ : std_logic;
SIGNAL \iCtlVga|Add1~3\ : std_logic;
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
SIGNAL \iCtlVga|LessThan7~1_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan7~0_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan7~2_combout\ : std_logic;
SIGNAL \iCtlVga|Add1~4_combout\ : std_logic;
SIGNAL \iCtlVga|cptv[2]~8_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan4~2_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan4~3_combout\ : std_logic;
SIGNAL \iCtlVga|vsync~q\ : std_logic;
SIGNAL \iCtlVga|beamY[3]~8_cout\ : std_logic;
SIGNAL \iCtlVga|beamY[3]~10\ : std_logic;
SIGNAL \iCtlVga|beamY[4]~12\ : std_logic;
SIGNAL \iCtlVga|beamY[5]~14\ : std_logic;
SIGNAL \iCtlVga|beamY[6]~16\ : std_logic;
SIGNAL \iCtlVga|beamY[7]~18\ : std_logic;
SIGNAL \iCtlVga|beamY[8]~20\ : std_logic;
SIGNAL \iCtlVga|beamY[9]~21_combout\ : std_logic;
SIGNAL \add2[0]~0_combout\ : std_logic;
SIGNAL \mux2[0]~12_combout\ : std_logic;
SIGNAL \add2[0]~1\ : std_logic;
SIGNAL \add2[1]~2_combout\ : std_logic;
SIGNAL \Equal0~7_combout\ : std_logic;
SIGNAL \add2[1]~3\ : std_logic;
SIGNAL \add2[2]~4_combout\ : std_logic;
SIGNAL \add2[2]~5\ : std_logic;
SIGNAL \add2[3]~6_combout\ : std_logic;
SIGNAL \add2[3]~7\ : std_logic;
SIGNAL \add2[4]~8_combout\ : std_logic;
SIGNAL \add2[4]~9\ : std_logic;
SIGNAL \add2[5]~10_combout\ : std_logic;
SIGNAL \add2[5]~11\ : std_logic;
SIGNAL \add2[6]~12_combout\ : std_logic;
SIGNAL \add2[6]~13\ : std_logic;
SIGNAL \add2[7]~14_combout\ : std_logic;
SIGNAL \mux2[7]~11_combout\ : std_logic;
SIGNAL \add2[7]~15\ : std_logic;
SIGNAL \add2[8]~16_combout\ : std_logic;
SIGNAL \add2[8]~17\ : std_logic;
SIGNAL \add2[9]~18_combout\ : std_logic;
SIGNAL \Equal0~5_combout\ : std_logic;
SIGNAL \Equal0~6_combout\ : std_logic;
SIGNAL \add2[9]~19\ : std_logic;
SIGNAL \add2[10]~20_combout\ : std_logic;
SIGNAL \add2[10]~21\ : std_logic;
SIGNAL \add2[11]~22_combout\ : std_logic;
SIGNAL \add2[11]~23\ : std_logic;
SIGNAL \add2[12]~24_combout\ : std_logic;
SIGNAL \mux2[12]~10_combout\ : std_logic;
SIGNAL \add2[12]~25\ : std_logic;
SIGNAL \add2[13]~26_combout\ : std_logic;
SIGNAL \mux2[13]~9_combout\ : std_logic;
SIGNAL \add2[13]~27\ : std_logic;
SIGNAL \add2[14]~28_combout\ : std_logic;
SIGNAL \mux2[14]~8_combout\ : std_logic;
SIGNAL \add2[14]~29\ : std_logic;
SIGNAL \add2[15]~30_combout\ : std_logic;
SIGNAL \mux2[15]~7_combout\ : std_logic;
SIGNAL \add2[15]~31\ : std_logic;
SIGNAL \add2[16]~32_combout\ : std_logic;
SIGNAL \add2[16]~33\ : std_logic;
SIGNAL \add2[17]~34_combout\ : std_logic;
SIGNAL \mux2[17]~6_combout\ : std_logic;
SIGNAL \add2[17]~35\ : std_logic;
SIGNAL \add2[18]~36_combout\ : std_logic;
SIGNAL \add2[18]~37\ : std_logic;
SIGNAL \add2[19]~38_combout\ : std_logic;
SIGNAL \mux2[19]~5_combout\ : std_logic;
SIGNAL \add2[19]~39\ : std_logic;
SIGNAL \add2[20]~40_combout\ : std_logic;
SIGNAL \mux2[20]~4_combout\ : std_logic;
SIGNAL \add2[20]~41\ : std_logic;
SIGNAL \add2[21]~42_combout\ : std_logic;
SIGNAL \mux2[21]~3_combout\ : std_logic;
SIGNAL \add2[21]~43\ : std_logic;
SIGNAL \add2[22]~44_combout\ : std_logic;
SIGNAL \mux2[22]~2_combout\ : std_logic;
SIGNAL \add2[22]~45\ : std_logic;
SIGNAL \add2[23]~46_combout\ : std_logic;
SIGNAL \mux2[23]~1_combout\ : std_logic;
SIGNAL \add2[23]~47\ : std_logic;
SIGNAL \add2[24]~48_combout\ : std_logic;
SIGNAL \add2[24]~49\ : std_logic;
SIGNAL \add2[25]~50_combout\ : std_logic;
SIGNAL \mux2[25]~0_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \Equal0~2_combout\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Equal0~3_combout\ : std_logic;
SIGNAL \Equal0~4_combout\ : std_logic;
SIGNAL \Equal0~8_combout\ : std_logic;
SIGNAL \cptpos[0]~2_combout\ : std_logic;
SIGNAL \cptpos[1]~4_combout\ : std_logic;
SIGNAL \cptpos[2]~3_combout\ : std_logic;
SIGNAL \cptpos[2]~6_combout\ : std_logic;
SIGNAL \cptpos[3]~5_combout\ : std_logic;
SIGNAL \muxposY[8]~0_combout\ : std_logic;
SIGNAL \muxposY[7]~1_combout\ : std_logic;
SIGNAL \muxposY[6]~2_combout\ : std_logic;
SIGNAL \muxposY[5]~3_combout\ : std_logic;
SIGNAL \muxposY[4]~4_combout\ : std_logic;
SIGNAL \muxposY[3]~5_combout\ : std_logic;
SIGNAL \muxposY[2]~6_combout\ : std_logic;
SIGNAL \muxposY[1]~7_combout\ : std_logic;
SIGNAL \Add7~1_cout\ : std_logic;
SIGNAL \Add7~3\ : std_logic;
SIGNAL \Add7~5\ : std_logic;
SIGNAL \Add7~7\ : std_logic;
SIGNAL \Add7~9\ : std_logic;
SIGNAL \Add7~11\ : std_logic;
SIGNAL \Add7~13\ : std_logic;
SIGNAL \Add7~15\ : std_logic;
SIGNAL \Add7~16_combout\ : std_logic;
SIGNAL \Add7~14_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[8]~19_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[7]~17_combout\ : std_logic;
SIGNAL \Add7~12_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[6]~15_combout\ : std_logic;
SIGNAL \Add7~10_combout\ : std_logic;
SIGNAL \Add7~8_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[5]~13_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[4]~11_combout\ : std_logic;
SIGNAL \Add7~6_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[3]~9_combout\ : std_logic;
SIGNAL \Add7~4_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[2]~23_combout\ : std_logic;
SIGNAL \iCtlVga|beamY[2]~feeder_combout\ : std_logic;
SIGNAL \Add7~2_combout\ : std_logic;
SIGNAL \muxposY[0]~8_combout\ : std_logic;
SIGNAL \LessThan3~1_cout\ : std_logic;
SIGNAL \LessThan3~3_cout\ : std_logic;
SIGNAL \LessThan3~5_cout\ : std_logic;
SIGNAL \LessThan3~7_cout\ : std_logic;
SIGNAL \LessThan3~9_cout\ : std_logic;
SIGNAL \LessThan3~11_cout\ : std_logic;
SIGNAL \LessThan3~13_cout\ : std_logic;
SIGNAL \LessThan3~15_cout\ : std_logic;
SIGNAL \LessThan3~17_cout\ : std_logic;
SIGNAL \LessThan3~18_combout\ : std_logic;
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
SIGNAL \muxposX[8]~0_combout\ : std_logic;
SIGNAL \muxposX[7]~1_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[7]~20_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[6]~18_combout\ : std_logic;
SIGNAL \muxposX[6]~2_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[5]~16_combout\ : std_logic;
SIGNAL \muxposX[5]~3_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[4]~14_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[4]~feeder_combout\ : std_logic;
SIGNAL \muxposX[4]~4_combout\ : std_logic;
SIGNAL \muxposX[3]~5_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[3]~12_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[3]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[2]~10_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[2]~feeder_combout\ : std_logic;
SIGNAL \muxposX[2]~6_combout\ : std_logic;
SIGNAL \muxposX[1]~7_combout\ : std_logic;
SIGNAL \iCtlVga|beamX[1]~26_combout\ : std_logic;
SIGNAL \muxposX[0]~8_combout\ : std_logic;
SIGNAL \LessThan0~1_cout\ : std_logic;
SIGNAL \LessThan0~3_cout\ : std_logic;
SIGNAL \LessThan0~5_cout\ : std_logic;
SIGNAL \LessThan0~7_cout\ : std_logic;
SIGNAL \LessThan0~9_cout\ : std_logic;
SIGNAL \LessThan0~11_cout\ : std_logic;
SIGNAL \LessThan0~13_cout\ : std_logic;
SIGNAL \LessThan0~15_cout\ : std_logic;
SIGNAL \LessThan0~16_combout\ : std_logic;
SIGNAL \LessThan2~1_cout\ : std_logic;
SIGNAL \LessThan2~3_cout\ : std_logic;
SIGNAL \LessThan2~5_cout\ : std_logic;
SIGNAL \LessThan2~7_cout\ : std_logic;
SIGNAL \LessThan2~9_cout\ : std_logic;
SIGNAL \LessThan2~11_cout\ : std_logic;
SIGNAL \LessThan2~13_cout\ : std_logic;
SIGNAL \LessThan2~15_cout\ : std_logic;
SIGNAL \LessThan2~16_combout\ : std_logic;
SIGNAL \iCtlVga|redComb[0]~0_combout\ : std_logic;
SIGNAL \Add6~1_cout\ : std_logic;
SIGNAL \Add6~3\ : std_logic;
SIGNAL \Add6~5\ : std_logic;
SIGNAL \Add6~7\ : std_logic;
SIGNAL \Add6~9\ : std_logic;
SIGNAL \Add6~11\ : std_logic;
SIGNAL \Add6~13\ : std_logic;
SIGNAL \Add6~15\ : std_logic;
SIGNAL \Add6~16_combout\ : std_logic;
SIGNAL \Add6~14_combout\ : std_logic;
SIGNAL \Add6~12_combout\ : std_logic;
SIGNAL \Add6~10_combout\ : std_logic;
SIGNAL \Add6~8_combout\ : std_logic;
SIGNAL \Add6~6_combout\ : std_logic;
SIGNAL \Add6~4_combout\ : std_logic;
SIGNAL \Add6~2_combout\ : std_logic;
SIGNAL \LessThan1~1_cout\ : std_logic;
SIGNAL \LessThan1~3_cout\ : std_logic;
SIGNAL \LessThan1~5_cout\ : std_logic;
SIGNAL \LessThan1~7_cout\ : std_logic;
SIGNAL \LessThan1~9_cout\ : std_logic;
SIGNAL \LessThan1~11_cout\ : std_logic;
SIGNAL \LessThan1~13_cout\ : std_logic;
SIGNAL \LessThan1~15_cout\ : std_logic;
SIGNAL \LessThan1~17_cout\ : std_logic;
SIGNAL \LessThan1~18_combout\ : std_logic;
SIGNAL \iCtlVga|blank~2_combout\ : std_logic;
SIGNAL \iCtlVga|blank~5_combout\ : std_logic;
SIGNAL \iCtlVga|blank~4_combout\ : std_logic;
SIGNAL \iCtlVga|blank~7_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan1~0_combout\ : std_logic;
SIGNAL \iCtlVga|LessThan1~1_combout\ : std_logic;
SIGNAL \iCtlVga|blank~3_combout\ : std_logic;
SIGNAL \iCtlVga|blank~6_combout\ : std_logic;
SIGNAL \iCtlVga|redComb[0]~1_combout\ : std_logic;
SIGNAL \iCtlVga|rOut[0]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|rOut[1]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|rOut[2]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|rOut[3]~feeder_combout\ : std_logic;
SIGNAL \SPI_DI~input_o\ : std_logic;
SIGNAL \UUT_accel|currentState.ST01~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST01~q\ : std_logic;
SIGNAL \UUT_accel|Selector1~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.WST01~q\ : std_logic;
SIGNAL \UUT_accel|Selector2~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST02~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST02~q\ : std_logic;
SIGNAL \UUT_accel|Selector9~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.WST05~q\ : std_logic;
SIGNAL \UUT_accel|Selector10~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST06~q\ : std_logic;
SIGNAL \UUT_accel|Selector11~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.WST06~q\ : std_logic;
SIGNAL \UUT_accel|Selector12~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST07~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST07~q\ : std_logic;
SIGNAL \UUT_accel|Selector13~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.WST07~q\ : std_logic;
SIGNAL \UUT_accel|Selector14~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST08~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.ST08~q\ : std_logic;
SIGNAL \UUT_accel|Selector15~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.WST08~q\ : std_logic;
SIGNAL \UUT_accel|Selector3~0_combout\ : std_logic;
SIGNAL \UUT_accel|currentState.WST02~q\ : std_logic;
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
SIGNAL \UUT_accel|address[1]~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|address_mux~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector0~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st24~feeder_combout\ : std_logic;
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
SIGNAL \UUT_accel|iacc|currentState.st31~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st31~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st32~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st32~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st33~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st33~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st34~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st34~q\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st35~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.st35~q\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector0~1_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|currentState.stIDLE~q\ : std_logic;
SIGNAL \UUT_accel|iacc|address_reg[7]~0_combout\ : std_logic;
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
SIGNAL \UUT_accel|iacc|currentState.st16~feeder_combout\ : std_logic;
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
SIGNAL \UUT_accel|iacc|result_mux[5]~4_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_reg[5]~reg0_q\ : std_logic;
SIGNAL \UUT_accel|Selector6~0clkctrl_outclk\ : std_logic;
SIGNAL \UUT_accel|iacc|result_mux[4]~5_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_reg[4]~reg0_q\ : std_logic;
SIGNAL \UUT_accel|iacc|result_mux[3]~6_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_reg[3]~reg0_q\ : std_logic;
SIGNAL \UUT_accel|iacc|result_mux[2]~7_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_reg[2]~reg0_q\ : std_logic;
SIGNAL \UUT_accel|iacc|result_mux[1]~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_reg[1]~reg0_q\ : std_logic;
SIGNAL \UUT_accel|iacc|result_mux[0]~1_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_reg[0]~reg0_q\ : std_logic;
SIGNAL \Add3~1_cout\ : std_logic;
SIGNAL \Add3~3\ : std_logic;
SIGNAL \Add3~5\ : std_logic;
SIGNAL \Add3~7\ : std_logic;
SIGNAL \Add3~9\ : std_logic;
SIGNAL \Add3~10_combout\ : std_logic;
SIGNAL \Add3~8_combout\ : std_logic;
SIGNAL \Equal36~0_combout\ : std_logic;
SIGNAL \Add3~4_combout\ : std_logic;
SIGNAL \Add3~6_combout\ : std_logic;
SIGNAL \gin~10_combout\ : std_logic;
SIGNAL \gin~11_combout\ : std_logic;
SIGNAL \shoot~input_o\ : std_logic;
SIGNAL \iCtlVga|greenComb[0]~0_combout\ : std_logic;
SIGNAL \iCtlVga|greenComb[0]~1_combout\ : std_logic;
SIGNAL \iCtlVga|greenComb[0]~2_combout\ : std_logic;
SIGNAL \iCtlVga|greenComb[0]~3_combout\ : std_logic;
SIGNAL \UUT_accel|Selector8~0clkctrl_outclk\ : std_logic;
SIGNAL \UUT_accel|iacc|result_mux[7]~2_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_reg[7]~reg0_q\ : std_logic;
SIGNAL \UUT_accel|iacc|result_mux[6]~3_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|result_reg[6]~reg0_q\ : std_logic;
SIGNAL \Add3~11\ : std_logic;
SIGNAL \Add3~13\ : std_logic;
SIGNAL \Add3~15\ : std_logic;
SIGNAL \Add3~17\ : std_logic;
SIGNAL \Add3~18_combout\ : std_logic;
SIGNAL \Add3~16_combout\ : std_logic;
SIGNAL \Add3~12_combout\ : std_logic;
SIGNAL \Add3~14_combout\ : std_logic;
SIGNAL \Add4~1_combout\ : std_logic;
SIGNAL \Add3~2_combout\ : std_logic;
SIGNAL \gin~7_combout\ : std_logic;
SIGNAL \gin~8_combout\ : std_logic;
SIGNAL \Add4~0_combout\ : std_logic;
SIGNAL \gin~9_combout\ : std_logic;
SIGNAL \iCtlVga|greenComb[0]~4_combout\ : std_logic;
SIGNAL \UUT_accel|Selector14~0clkctrl_outclk\ : std_logic;
SIGNAL \UUT_accel|Selector12~0clkctrl_outclk\ : std_logic;
SIGNAL \Add5~1_combout\ : std_logic;
SIGNAL \Add5~3_combout\ : std_logic;
SIGNAL \Add5~2_combout\ : std_logic;
SIGNAL \Add5~0_combout\ : std_logic;
SIGNAL \Add14~1_cout\ : std_logic;
SIGNAL \Add14~3\ : std_logic;
SIGNAL \Add14~5\ : std_logic;
SIGNAL \Add14~7\ : std_logic;
SIGNAL \Add14~9\ : std_logic;
SIGNAL \Add14~11\ : std_logic;
SIGNAL \Add14~13\ : std_logic;
SIGNAL \Add14~15\ : std_logic;
SIGNAL \Add14~16_combout\ : std_logic;
SIGNAL \Add14~14_combout\ : std_logic;
SIGNAL \Add14~12_combout\ : std_logic;
SIGNAL \Add14~10_combout\ : std_logic;
SIGNAL \Add14~8_combout\ : std_logic;
SIGNAL \Add14~6_combout\ : std_logic;
SIGNAL \Add14~4_combout\ : std_logic;
SIGNAL \Add14~2_combout\ : std_logic;
SIGNAL \LessThan12~1_cout\ : std_logic;
SIGNAL \LessThan12~3_cout\ : std_logic;
SIGNAL \LessThan12~5_cout\ : std_logic;
SIGNAL \LessThan12~7_cout\ : std_logic;
SIGNAL \LessThan12~9_cout\ : std_logic;
SIGNAL \LessThan12~11_cout\ : std_logic;
SIGNAL \LessThan12~13_cout\ : std_logic;
SIGNAL \LessThan12~15_cout\ : std_logic;
SIGNAL \LessThan12~17_cout\ : std_logic;
SIGNAL \LessThan12~18_combout\ : std_logic;
SIGNAL \gin~12_combout\ : std_logic;
SIGNAL \Add15~1\ : std_logic;
SIGNAL \Add15~3\ : std_logic;
SIGNAL \Add15~5\ : std_logic;
SIGNAL \Add15~7\ : std_logic;
SIGNAL \Add15~9\ : std_logic;
SIGNAL \Add15~11\ : std_logic;
SIGNAL \Add15~13\ : std_logic;
SIGNAL \Add15~14_combout\ : std_logic;
SIGNAL \Add15~12_combout\ : std_logic;
SIGNAL \Add15~10_combout\ : std_logic;
SIGNAL \Add15~8_combout\ : std_logic;
SIGNAL \Add15~6_combout\ : std_logic;
SIGNAL \Add15~4_combout\ : std_logic;
SIGNAL \Add15~2_combout\ : std_logic;
SIGNAL \Add15~0_combout\ : std_logic;
SIGNAL \LessThan13~1_cout\ : std_logic;
SIGNAL \LessThan13~3_cout\ : std_logic;
SIGNAL \LessThan13~5_cout\ : std_logic;
SIGNAL \LessThan13~7_cout\ : std_logic;
SIGNAL \LessThan13~9_cout\ : std_logic;
SIGNAL \LessThan13~11_cout\ : std_logic;
SIGNAL \LessThan13~13_cout\ : std_logic;
SIGNAL \LessThan13~15_cout\ : std_logic;
SIGNAL \LessThan13~17_cout\ : std_logic;
SIGNAL \LessThan13~18_combout\ : std_logic;
SIGNAL \gin~13_combout\ : std_logic;
SIGNAL \iCtlVga|greenComb[0]~5_combout\ : std_logic;
SIGNAL \Equal35~0_combout\ : std_logic;
SIGNAL \gin~5_combout\ : std_logic;
SIGNAL \gin~6_combout\ : std_logic;
SIGNAL \gin~4_combout\ : std_logic;
SIGNAL \Add12~1\ : std_logic;
SIGNAL \Add12~3\ : std_logic;
SIGNAL \Add12~5\ : std_logic;
SIGNAL \Add12~7\ : std_logic;
SIGNAL \Add12~9\ : std_logic;
SIGNAL \Add12~11\ : std_logic;
SIGNAL \Add12~13\ : std_logic;
SIGNAL \Add12~15\ : std_logic;
SIGNAL \Add12~16_combout\ : std_logic;
SIGNAL \Add12~14_combout\ : std_logic;
SIGNAL \Add12~12_combout\ : std_logic;
SIGNAL \Add12~10_combout\ : std_logic;
SIGNAL \Add12~8_combout\ : std_logic;
SIGNAL \Add12~6_combout\ : std_logic;
SIGNAL \Add12~4_combout\ : std_logic;
SIGNAL \Add12~2_combout\ : std_logic;
SIGNAL \Add12~0_combout\ : std_logic;
SIGNAL \LessThan10~1_cout\ : std_logic;
SIGNAL \LessThan10~3_cout\ : std_logic;
SIGNAL \LessThan10~5_cout\ : std_logic;
SIGNAL \LessThan10~7_cout\ : std_logic;
SIGNAL \LessThan10~9_cout\ : std_logic;
SIGNAL \LessThan10~11_cout\ : std_logic;
SIGNAL \LessThan10~13_cout\ : std_logic;
SIGNAL \LessThan10~15_cout\ : std_logic;
SIGNAL \LessThan10~17_cout\ : std_logic;
SIGNAL \LessThan10~18_combout\ : std_logic;
SIGNAL \gin~14_combout\ : std_logic;
SIGNAL \gin~3_combout\ : std_logic;
SIGNAL \gin~2_combout\ : std_logic;
SIGNAL \Add13~1\ : std_logic;
SIGNAL \Add13~3\ : std_logic;
SIGNAL \Add13~5\ : std_logic;
SIGNAL \Add13~7\ : std_logic;
SIGNAL \Add13~9\ : std_logic;
SIGNAL \Add13~11\ : std_logic;
SIGNAL \Add13~13\ : std_logic;
SIGNAL \Add13~15\ : std_logic;
SIGNAL \Add13~16_combout\ : std_logic;
SIGNAL \Add13~14_combout\ : std_logic;
SIGNAL \Add13~12_combout\ : std_logic;
SIGNAL \Add13~10_combout\ : std_logic;
SIGNAL \Add13~8_combout\ : std_logic;
SIGNAL \Add13~6_combout\ : std_logic;
SIGNAL \Add13~4_combout\ : std_logic;
SIGNAL \Add13~2_combout\ : std_logic;
SIGNAL \Add13~0_combout\ : std_logic;
SIGNAL \LessThan11~1_cout\ : std_logic;
SIGNAL \LessThan11~3_cout\ : std_logic;
SIGNAL \LessThan11~5_cout\ : std_logic;
SIGNAL \LessThan11~7_cout\ : std_logic;
SIGNAL \LessThan11~9_cout\ : std_logic;
SIGNAL \LessThan11~11_cout\ : std_logic;
SIGNAL \LessThan11~13_cout\ : std_logic;
SIGNAL \LessThan11~15_cout\ : std_logic;
SIGNAL \LessThan11~17_cout\ : std_logic;
SIGNAL \LessThan11~18_combout\ : std_logic;
SIGNAL \gin~15_combout\ : std_logic;
SIGNAL \gin~16_combout\ : std_logic;
SIGNAL \iCtlVga|greenComb[0]~6_combout\ : std_logic;
SIGNAL \iCtlVga|gOut[2]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|gOut[3]~feeder_combout\ : std_logic;
SIGNAL \iCtlVga|blueComb[0]~0_combout\ : std_logic;
SIGNAL \iCtlVga|blueComb[0]~1_combout\ : std_logic;
SIGNAL \iCtlVga|bOut[0]~feeder_combout\ : std_logic;
SIGNAL \UUT_accel|WideOr3~combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~4_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~5_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~1_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|address_mux~1_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~2_combout\ : std_logic;
SIGNAL \UUT_accel|WideOr4~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~3_combout\ : std_logic;
SIGNAL \UUT_accel|WideOr0~combout\ : std_logic;
SIGNAL \UUT_accel|WideOr1~combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~6_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~7_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|WideOr1~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|Selector37~8_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|WideOr0~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|WideOr0~1_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|WideOr0~2_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|WideOr0~4_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|WideOr0~3_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|WideOr0~combout\ : std_logic;
SIGNAL \UUT_accel|resY1\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \UUT_accel|resX1\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \UUT_accel|iacc|cpt1Mhz_reg\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \iCtlVga|beamY\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \UUT_accel|iacc|address_reg\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \UUT_accel|resY2\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \iCtlVga|rOut\ : std_logic_vector(3 DOWNTO 0);
SIGNAL cpt2 : std_logic_vector(25 DOWNTO 0);
SIGNAL \iCtlVga|cpth\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \iCtlVga|beamX\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \UUT_accel|resX2\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \iCtlVga|gOut\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \iCtlVga|cptv\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \iCtlVga|bOut\ : std_logic_vector(3 DOWNTO 0);
SIGNAL cptpos : std_logic_vector(3 DOWNTO 0);
SIGNAL \UUT_accel|iacc|ALT_INV_WideOr0~combout\ : std_logic;
SIGNAL \UUT_accel|iacc|ALT_INV_WideOr1~0_combout\ : std_logic;
SIGNAL \UUT_accel|iacc|ALT_INV_currentState.stIDLE~q\ : std_logic;
SIGNAL \ALT_INV_reset~input_o\ : std_logic;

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
\UUT_accel|iacc|ALT_INV_WideOr0~combout\ <= NOT \UUT_accel|iacc|WideOr0~combout\;
\UUT_accel|iacc|ALT_INV_WideOr1~0_combout\ <= NOT \UUT_accel|iacc|WideOr1~0_combout\;
\UUT_accel|iacc|ALT_INV_currentState.stIDLE~q\ <= NOT \UUT_accel|iacc|currentState.stIDLE~q\;
\ALT_INV_reset~input_o\ <= NOT \reset~input_o\;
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
	i => GND,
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
	i => VCC,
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
	i => VCC,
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
	i => VCC,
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
	i => GND,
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
	i => GND,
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
	i => GND,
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
	i => GND,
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
	i => VCC,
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
	i => VCC,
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
	i => VCC,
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
	i => GND,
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
	i => GND,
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
	i => GND,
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

-- Location: LCCOMB_X45_Y50_N30
\iCtlVga|ckdiv2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|ckdiv2~0_combout\ = !\iCtlVga|ckdiv2~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|ckdiv2~q\,
	combout => \iCtlVga|ckdiv2~0_combout\);

-- Location: LCCOMB_X45_Y50_N22
\iCtlVga|ckdiv2~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|ckdiv2~feeder_combout\ = \iCtlVga|ckdiv2~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \iCtlVga|ckdiv2~0_combout\,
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

-- Location: FF_X45_Y50_N23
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

-- Location: CLKCTRL_G10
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

-- Location: LCCOMB_X47_Y36_N12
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

-- Location: LCCOMB_X47_Y36_N10
\iCtlVga|LessThan3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan3~0_combout\ = (((!\iCtlVga|cpth\(1) & !\iCtlVga|cpth\(2))) # (!\iCtlVga|cpth\(3))) # (!\iCtlVga|cpth\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(4),
	datab => \iCtlVga|cpth\(1),
	datac => \iCtlVga|cpth\(3),
	datad => \iCtlVga|cpth\(2),
	combout => \iCtlVga|LessThan3~0_combout\);

-- Location: LCCOMB_X47_Y36_N24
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

-- Location: LCCOMB_X47_Y36_N26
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

-- Location: FF_X47_Y36_N27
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

-- Location: LCCOMB_X47_Y36_N28
\iCtlVga|cpth[8]~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cpth[8]~26_combout\ = (\iCtlVga|cpth\(8) & (\iCtlVga|cpth[7]~25\ $ (GND))) # (!\iCtlVga|cpth\(8) & (!\iCtlVga|cpth[7]~25\ & VCC))
-- \iCtlVga|cpth[8]~27\ = CARRY((\iCtlVga|cpth\(8) & !\iCtlVga|cpth[7]~25\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cpth\(8),
	datad => VCC,
	cin => \iCtlVga|cpth[7]~25\,
	combout => \iCtlVga|cpth[8]~26_combout\,
	cout => \iCtlVga|cpth[8]~27\);

-- Location: FF_X47_Y36_N29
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

-- Location: LCCOMB_X47_Y36_N30
\iCtlVga|cpth[9]~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cpth[9]~28_combout\ = \iCtlVga|cpth\(9) $ (\iCtlVga|cpth[8]~27\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(9),
	cin => \iCtlVga|cpth[8]~27\,
	combout => \iCtlVga|cpth[9]~28_combout\);

-- Location: FF_X47_Y36_N31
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

-- Location: LCCOMB_X47_Y36_N0
\iCtlVga|LessThan3~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan3~1_combout\ = (!\iCtlVga|cpth\(5) & (!\iCtlVga|cpth\(7) & !\iCtlVga|cpth\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(5),
	datac => \iCtlVga|cpth\(7),
	datad => \iCtlVga|cpth\(6),
	combout => \iCtlVga|LessThan3~1_combout\);

-- Location: LCCOMB_X47_Y36_N6
\iCtlVga|LessThan3~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan3~2_combout\ = (\iCtlVga|cpth\(8) & (\iCtlVga|cpth\(9) & ((!\iCtlVga|LessThan3~1_combout\) # (!\iCtlVga|LessThan3~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|LessThan3~0_combout\,
	datab => \iCtlVga|cpth\(8),
	datac => \iCtlVga|cpth\(9),
	datad => \iCtlVga|LessThan3~1_combout\,
	combout => \iCtlVga|LessThan3~2_combout\);

-- Location: FF_X47_Y36_N13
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

-- Location: LCCOMB_X47_Y36_N14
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

-- Location: FF_X47_Y36_N15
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

-- Location: LCCOMB_X47_Y36_N16
\iCtlVga|cpth[2]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cpth[2]~14_combout\ = (\iCtlVga|cpth\(2) & (\iCtlVga|cpth[1]~13\ $ (GND))) # (!\iCtlVga|cpth\(2) & (!\iCtlVga|cpth[1]~13\ & VCC))
-- \iCtlVga|cpth[2]~15\ = CARRY((\iCtlVga|cpth\(2) & !\iCtlVga|cpth[1]~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(2),
	datad => VCC,
	cin => \iCtlVga|cpth[1]~13\,
	combout => \iCtlVga|cpth[2]~14_combout\,
	cout => \iCtlVga|cpth[2]~15\);

-- Location: FF_X47_Y36_N17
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

-- Location: LCCOMB_X47_Y36_N18
\iCtlVga|cpth[3]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cpth[3]~16_combout\ = (\iCtlVga|cpth\(3) & (!\iCtlVga|cpth[2]~15\)) # (!\iCtlVga|cpth\(3) & ((\iCtlVga|cpth[2]~15\) # (GND)))
-- \iCtlVga|cpth[3]~17\ = CARRY((!\iCtlVga|cpth[2]~15\) # (!\iCtlVga|cpth\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(3),
	datad => VCC,
	cin => \iCtlVga|cpth[2]~15\,
	combout => \iCtlVga|cpth[3]~16_combout\,
	cout => \iCtlVga|cpth[3]~17\);

-- Location: FF_X47_Y36_N19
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

-- Location: LCCOMB_X47_Y36_N20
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

-- Location: FF_X47_Y36_N21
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

-- Location: LCCOMB_X47_Y36_N22
\iCtlVga|cpth[5]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cpth[5]~20_combout\ = (\iCtlVga|cpth\(5) & (!\iCtlVga|cpth[4]~19\)) # (!\iCtlVga|cpth\(5) & ((\iCtlVga|cpth[4]~19\) # (GND)))
-- \iCtlVga|cpth[5]~21\ = CARRY((!\iCtlVga|cpth[4]~19\) # (!\iCtlVga|cpth\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(5),
	datad => VCC,
	cin => \iCtlVga|cpth[4]~19\,
	combout => \iCtlVga|cpth[5]~20_combout\,
	cout => \iCtlVga|cpth[5]~21\);

-- Location: FF_X47_Y36_N23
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

-- Location: FF_X47_Y36_N25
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

-- Location: LCCOMB_X47_Y36_N2
\iCtlVga|LessThan0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan0~0_combout\ = (((!\iCtlVga|cpth\(1)) # (!\iCtlVga|cpth\(3))) # (!\iCtlVga|cpth\(4))) # (!\iCtlVga|cpth\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(0),
	datab => \iCtlVga|cpth\(4),
	datac => \iCtlVga|cpth\(3),
	datad => \iCtlVga|cpth\(1),
	combout => \iCtlVga|LessThan0~0_combout\);

-- Location: LCCOMB_X46_Y36_N6
\iCtlVga|LessThan0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan0~1_combout\ = ((!\iCtlVga|cpth\(5) & ((\iCtlVga|LessThan0~0_combout\) # (!\iCtlVga|cpth\(2))))) # (!\iCtlVga|cpth\(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011101010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(6),
	datab => \iCtlVga|cpth\(5),
	datac => \iCtlVga|cpth\(2),
	datad => \iCtlVga|LessThan0~0_combout\,
	combout => \iCtlVga|LessThan0~1_combout\);

-- Location: LCCOMB_X46_Y36_N4
\iCtlVga|LessThan0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan0~2_combout\ = ((\iCtlVga|cpth\(7)) # ((\iCtlVga|cpth\(9)) # (\iCtlVga|cpth\(8)))) # (!\iCtlVga|LessThan0~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|LessThan0~1_combout\,
	datab => \iCtlVga|cpth\(7),
	datac => \iCtlVga|cpth\(9),
	datad => \iCtlVga|cpth\(8),
	combout => \iCtlVga|LessThan0~2_combout\);

-- Location: FF_X46_Y36_N5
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

-- Location: LCCOMB_X49_Y38_N0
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

-- Location: LCCOMB_X47_Y38_N16
\iCtlVga|cptvmux[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptvmux[0]~1_combout\ = (\iCtlVga|Add1~0_combout\ & \iCtlVga|LessThan7~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \iCtlVga|Add1~0_combout\,
	datad => \iCtlVga|LessThan7~2_combout\,
	combout => \iCtlVga|cptvmux[0]~1_combout\);

-- Location: LCCOMB_X47_Y38_N14
\iCtlVga|cptv[4]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptv[4]~0_combout\ = (\iCtlVga|LessThan3~2_combout\) # (!\iCtlVga|LessThan7~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \iCtlVga|LessThan3~2_combout\,
	datad => \iCtlVga|LessThan7~2_combout\,
	combout => \iCtlVga|cptv[4]~0_combout\);

-- Location: FF_X47_Y38_N17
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
	ena => \iCtlVga|cptv[4]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cptv\(0));

-- Location: LCCOMB_X49_Y38_N2
\iCtlVga|Add1~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|Add1~2_combout\ = (\iCtlVga|cptv\(1) & (!\iCtlVga|Add1~1\)) # (!\iCtlVga|cptv\(1) & ((\iCtlVga|Add1~1\) # (GND)))
-- \iCtlVga|Add1~3\ = CARRY((!\iCtlVga|Add1~1\) # (!\iCtlVga|cptv\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cptv\(1),
	datad => VCC,
	cin => \iCtlVga|Add1~1\,
	combout => \iCtlVga|Add1~2_combout\,
	cout => \iCtlVga|Add1~3\);

-- Location: LCCOMB_X49_Y38_N28
\iCtlVga|cptvmux[1]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptvmux[1]~0_combout\ = (\iCtlVga|LessThan7~2_combout\ & \iCtlVga|Add1~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|LessThan7~2_combout\,
	datad => \iCtlVga|Add1~2_combout\,
	combout => \iCtlVga|cptvmux[1]~0_combout\);

-- Location: FF_X49_Y38_N29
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
	ena => \iCtlVga|cptv[4]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|cptv\(1));

-- Location: LCCOMB_X49_Y38_N4
\iCtlVga|Add1~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|Add1~4_combout\ = (\iCtlVga|cptv\(2) & (\iCtlVga|Add1~3\ $ (GND))) # (!\iCtlVga|cptv\(2) & (!\iCtlVga|Add1~3\ & VCC))
-- \iCtlVga|Add1~5\ = CARRY((\iCtlVga|cptv\(2) & !\iCtlVga|Add1~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cptv\(2),
	datad => VCC,
	cin => \iCtlVga|Add1~3\,
	combout => \iCtlVga|Add1~4_combout\,
	cout => \iCtlVga|Add1~5\);

-- Location: LCCOMB_X49_Y38_N6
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

-- Location: LCCOMB_X46_Y38_N28
\iCtlVga|cptv[3]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptv[3]~7_combout\ = (\iCtlVga|LessThan7~2_combout\ & ((\iCtlVga|LessThan3~2_combout\ & ((\iCtlVga|Add1~6_combout\))) # (!\iCtlVga|LessThan3~2_combout\ & (\iCtlVga|cptv\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|LessThan3~2_combout\,
	datab => \iCtlVga|LessThan7~2_combout\,
	datac => \iCtlVga|cptv\(3),
	datad => \iCtlVga|Add1~6_combout\,
	combout => \iCtlVga|cptv[3]~7_combout\);

-- Location: FF_X46_Y38_N29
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

-- Location: LCCOMB_X49_Y38_N8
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

-- Location: LCCOMB_X46_Y38_N2
\iCtlVga|cptv[4]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptv[4]~3_combout\ = (\iCtlVga|LessThan7~2_combout\ & ((\iCtlVga|LessThan3~2_combout\ & ((\iCtlVga|Add1~8_combout\))) # (!\iCtlVga|LessThan3~2_combout\ & (\iCtlVga|cptv\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|LessThan3~2_combout\,
	datab => \iCtlVga|LessThan7~2_combout\,
	datac => \iCtlVga|cptv\(4),
	datad => \iCtlVga|Add1~8_combout\,
	combout => \iCtlVga|cptv[4]~3_combout\);

-- Location: FF_X46_Y38_N3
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

-- Location: LCCOMB_X49_Y38_N10
\iCtlVga|Add1~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|Add1~10_combout\ = (\iCtlVga|cptv\(5) & (!\iCtlVga|Add1~9\)) # (!\iCtlVga|cptv\(5) & ((\iCtlVga|Add1~9\) # (GND)))
-- \iCtlVga|Add1~11\ = CARRY((!\iCtlVga|Add1~9\) # (!\iCtlVga|cptv\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(5),
	datad => VCC,
	cin => \iCtlVga|Add1~9\,
	combout => \iCtlVga|Add1~10_combout\,
	cout => \iCtlVga|Add1~11\);

-- Location: LCCOMB_X46_Y38_N24
\iCtlVga|cptv[5]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptv[5]~2_combout\ = (\iCtlVga|LessThan7~2_combout\ & ((\iCtlVga|LessThan3~2_combout\ & ((\iCtlVga|Add1~10_combout\))) # (!\iCtlVga|LessThan3~2_combout\ & (\iCtlVga|cptv\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|LessThan3~2_combout\,
	datab => \iCtlVga|LessThan7~2_combout\,
	datac => \iCtlVga|cptv\(5),
	datad => \iCtlVga|Add1~10_combout\,
	combout => \iCtlVga|cptv[5]~2_combout\);

-- Location: FF_X46_Y38_N25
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

-- Location: LCCOMB_X49_Y38_N12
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

-- Location: LCCOMB_X47_Y38_N26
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

-- Location: FF_X47_Y38_N27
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

-- Location: LCCOMB_X49_Y38_N14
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

-- Location: LCCOMB_X47_Y38_N8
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

-- Location: FF_X47_Y38_N9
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

-- Location: LCCOMB_X49_Y38_N16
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

-- Location: LCCOMB_X47_Y38_N22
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

-- Location: FF_X47_Y38_N23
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

-- Location: LCCOMB_X49_Y38_N18
\iCtlVga|Add1~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|Add1~18_combout\ = \iCtlVga|cptv\(9) $ (\iCtlVga|Add1~17\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cptv\(9),
	cin => \iCtlVga|Add1~17\,
	combout => \iCtlVga|Add1~18_combout\);

-- Location: LCCOMB_X47_Y38_N10
\iCtlVga|cptv[9]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptv[9]~1_combout\ = (\iCtlVga|LessThan7~2_combout\ & ((\iCtlVga|LessThan3~2_combout\ & ((\iCtlVga|Add1~18_combout\))) # (!\iCtlVga|LessThan3~2_combout\ & (\iCtlVga|cptv\(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|LessThan3~2_combout\,
	datab => \iCtlVga|LessThan7~2_combout\,
	datac => \iCtlVga|cptv\(9),
	datad => \iCtlVga|Add1~18_combout\,
	combout => \iCtlVga|cptv[9]~1_combout\);

-- Location: FF_X47_Y38_N11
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

-- Location: LCCOMB_X47_Y38_N30
\iCtlVga|LessThan7~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan7~1_combout\ = (((!\iCtlVga|cptv\(0) & !\iCtlVga|cptv\(1))) # (!\iCtlVga|cptv\(2))) # (!\iCtlVga|cptv\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(0),
	datab => \iCtlVga|cptv\(3),
	datac => \iCtlVga|cptv\(2),
	datad => \iCtlVga|cptv\(1),
	combout => \iCtlVga|LessThan7~1_combout\);

-- Location: LCCOMB_X47_Y38_N20
\iCtlVga|LessThan7~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan7~0_combout\ = (!\iCtlVga|cptv\(6) & (!\iCtlVga|cptv\(7) & (!\iCtlVga|cptv\(8) & !\iCtlVga|cptv\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(6),
	datab => \iCtlVga|cptv\(7),
	datac => \iCtlVga|cptv\(8),
	datad => \iCtlVga|cptv\(4),
	combout => \iCtlVga|LessThan7~0_combout\);

-- Location: LCCOMB_X47_Y38_N28
\iCtlVga|LessThan7~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan7~2_combout\ = ((!\iCtlVga|cptv\(5) & (\iCtlVga|LessThan7~1_combout\ & \iCtlVga|LessThan7~0_combout\))) # (!\iCtlVga|cptv\(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(5),
	datab => \iCtlVga|cptv\(9),
	datac => \iCtlVga|LessThan7~1_combout\,
	datad => \iCtlVga|LessThan7~0_combout\,
	combout => \iCtlVga|LessThan7~2_combout\);

-- Location: LCCOMB_X46_Y38_N22
\iCtlVga|cptv[2]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|cptv[2]~8_combout\ = (\iCtlVga|LessThan7~2_combout\ & ((\iCtlVga|LessThan3~2_combout\ & ((\iCtlVga|Add1~4_combout\))) # (!\iCtlVga|LessThan3~2_combout\ & (\iCtlVga|cptv\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|LessThan3~2_combout\,
	datab => \iCtlVga|LessThan7~2_combout\,
	datac => \iCtlVga|cptv\(2),
	datad => \iCtlVga|Add1~4_combout\,
	combout => \iCtlVga|cptv[2]~8_combout\);

-- Location: FF_X46_Y38_N23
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

-- Location: LCCOMB_X47_Y38_N24
\iCtlVga|LessThan4~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan4~2_combout\ = (\iCtlVga|cptv\(5)) # ((\iCtlVga|cptv\(9)) # (\iCtlVga|cptv\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(5),
	datac => \iCtlVga|cptv\(9),
	datad => \iCtlVga|cptv\(1),
	combout => \iCtlVga|LessThan4~2_combout\);

-- Location: LCCOMB_X47_Y38_N4
\iCtlVga|LessThan4~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan4~3_combout\ = (\iCtlVga|cptv\(2)) # (((\iCtlVga|cptv\(3)) # (\iCtlVga|LessThan4~2_combout\)) # (!\iCtlVga|LessThan7~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(2),
	datab => \iCtlVga|LessThan7~0_combout\,
	datac => \iCtlVga|cptv\(3),
	datad => \iCtlVga|LessThan4~2_combout\,
	combout => \iCtlVga|LessThan4~3_combout\);

-- Location: FF_X47_Y38_N5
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

-- Location: LCCOMB_X46_Y38_N6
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

-- Location: LCCOMB_X46_Y38_N8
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

-- Location: LCCOMB_X46_Y38_N10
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

-- Location: LCCOMB_X46_Y38_N12
\iCtlVga|beamY[5]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamY[5]~13_combout\ = (\iCtlVga|cptv\(5) & (!\iCtlVga|beamY[4]~12\)) # (!\iCtlVga|cptv\(5) & ((\iCtlVga|beamY[4]~12\) # (GND)))
-- \iCtlVga|beamY[5]~14\ = CARRY((!\iCtlVga|beamY[4]~12\) # (!\iCtlVga|cptv\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cptv\(5),
	datad => VCC,
	cin => \iCtlVga|beamY[4]~12\,
	combout => \iCtlVga|beamY[5]~13_combout\,
	cout => \iCtlVga|beamY[5]~14\);

-- Location: LCCOMB_X46_Y38_N14
\iCtlVga|beamY[6]~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamY[6]~15_combout\ = (\iCtlVga|cptv\(6) & ((GND) # (!\iCtlVga|beamY[5]~14\))) # (!\iCtlVga|cptv\(6) & (\iCtlVga|beamY[5]~14\ $ (GND)))
-- \iCtlVga|beamY[6]~16\ = CARRY((\iCtlVga|cptv\(6)) # (!\iCtlVga|beamY[5]~14\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cptv\(6),
	datad => VCC,
	cin => \iCtlVga|beamY[5]~14\,
	combout => \iCtlVga|beamY[6]~15_combout\,
	cout => \iCtlVga|beamY[6]~16\);

-- Location: LCCOMB_X46_Y38_N16
\iCtlVga|beamY[7]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamY[7]~17_combout\ = (\iCtlVga|cptv\(7) & (\iCtlVga|beamY[6]~16\ & VCC)) # (!\iCtlVga|cptv\(7) & (!\iCtlVga|beamY[6]~16\))
-- \iCtlVga|beamY[7]~18\ = CARRY((!\iCtlVga|cptv\(7) & !\iCtlVga|beamY[6]~16\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cptv\(7),
	datad => VCC,
	cin => \iCtlVga|beamY[6]~16\,
	combout => \iCtlVga|beamY[7]~17_combout\,
	cout => \iCtlVga|beamY[7]~18\);

-- Location: LCCOMB_X46_Y38_N18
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

-- Location: LCCOMB_X46_Y38_N20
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

-- Location: FF_X46_Y38_N21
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

-- Location: LCCOMB_X55_Y39_N6
\add2[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[0]~0_combout\ = cpt2(0) $ (VCC)
-- \add2[0]~1\ = CARRY(cpt2(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => cpt2(0),
	datad => VCC,
	combout => \add2[0]~0_combout\,
	cout => \add2[0]~1\);

-- Location: LCCOMB_X55_Y39_N4
\mux2[0]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux2[0]~12_combout\ = (!\Equal0~8_combout\ & \add2[0]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Equal0~8_combout\,
	datad => \add2[0]~0_combout\,
	combout => \mux2[0]~12_combout\);

-- Location: FF_X55_Y39_N5
\cpt2[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \mux2[0]~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(0));

-- Location: LCCOMB_X55_Y39_N8
\add2[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[1]~2_combout\ = (cpt2(1) & (!\add2[0]~1\)) # (!cpt2(1) & ((\add2[0]~1\) # (GND)))
-- \add2[1]~3\ = CARRY((!\add2[0]~1\) # (!cpt2(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt2(1),
	datad => VCC,
	cin => \add2[0]~1\,
	combout => \add2[1]~2_combout\,
	cout => \add2[1]~3\);

-- Location: FF_X55_Y39_N9
\cpt2[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \add2[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(1));

-- Location: LCCOMB_X54_Y39_N10
\Equal0~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~7_combout\ = (!cpt2(1) & !cpt2(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => cpt2(1),
	datad => cpt2(0),
	combout => \Equal0~7_combout\);

-- Location: LCCOMB_X55_Y39_N10
\add2[2]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[2]~4_combout\ = (cpt2(2) & (\add2[1]~3\ $ (GND))) # (!cpt2(2) & (!\add2[1]~3\ & VCC))
-- \add2[2]~5\ = CARRY((cpt2(2) & !\add2[1]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(2),
	datad => VCC,
	cin => \add2[1]~3\,
	combout => \add2[2]~4_combout\,
	cout => \add2[2]~5\);

-- Location: FF_X55_Y39_N11
\cpt2[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \add2[2]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(2));

-- Location: LCCOMB_X55_Y39_N12
\add2[3]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[3]~6_combout\ = (cpt2(3) & (!\add2[2]~5\)) # (!cpt2(3) & ((\add2[2]~5\) # (GND)))
-- \add2[3]~7\ = CARRY((!\add2[2]~5\) # (!cpt2(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(3),
	datad => VCC,
	cin => \add2[2]~5\,
	combout => \add2[3]~6_combout\,
	cout => \add2[3]~7\);

-- Location: FF_X55_Y39_N13
\cpt2[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \add2[3]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(3));

-- Location: LCCOMB_X55_Y39_N14
\add2[4]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[4]~8_combout\ = (cpt2(4) & (\add2[3]~7\ $ (GND))) # (!cpt2(4) & (!\add2[3]~7\ & VCC))
-- \add2[4]~9\ = CARRY((cpt2(4) & !\add2[3]~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt2(4),
	datad => VCC,
	cin => \add2[3]~7\,
	combout => \add2[4]~8_combout\,
	cout => \add2[4]~9\);

-- Location: FF_X55_Y39_N15
\cpt2[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \add2[4]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(4));

-- Location: LCCOMB_X55_Y39_N16
\add2[5]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[5]~10_combout\ = (cpt2(5) & (!\add2[4]~9\)) # (!cpt2(5) & ((\add2[4]~9\) # (GND)))
-- \add2[5]~11\ = CARRY((!\add2[4]~9\) # (!cpt2(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt2(5),
	datad => VCC,
	cin => \add2[4]~9\,
	combout => \add2[5]~10_combout\,
	cout => \add2[5]~11\);

-- Location: FF_X55_Y39_N17
\cpt2[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \add2[5]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(5));

-- Location: LCCOMB_X55_Y39_N18
\add2[6]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[6]~12_combout\ = (cpt2(6) & (\add2[5]~11\ $ (GND))) # (!cpt2(6) & (!\add2[5]~11\ & VCC))
-- \add2[6]~13\ = CARRY((cpt2(6) & !\add2[5]~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt2(6),
	datad => VCC,
	cin => \add2[5]~11\,
	combout => \add2[6]~12_combout\,
	cout => \add2[6]~13\);

-- Location: FF_X55_Y39_N19
\cpt2[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \add2[6]~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(6));

-- Location: LCCOMB_X55_Y39_N20
\add2[7]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[7]~14_combout\ = (cpt2(7) & (!\add2[6]~13\)) # (!cpt2(7) & ((\add2[6]~13\) # (GND)))
-- \add2[7]~15\ = CARRY((!\add2[6]~13\) # (!cpt2(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt2(7),
	datad => VCC,
	cin => \add2[6]~13\,
	combout => \add2[7]~14_combout\,
	cout => \add2[7]~15\);

-- Location: LCCOMB_X55_Y39_N0
\mux2[7]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux2[7]~11_combout\ = (!\Equal0~8_combout\ & \add2[7]~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Equal0~8_combout\,
	datad => \add2[7]~14_combout\,
	combout => \mux2[7]~11_combout\);

-- Location: FF_X55_Y39_N1
\cpt2[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \mux2[7]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(7));

-- Location: LCCOMB_X55_Y39_N22
\add2[8]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[8]~16_combout\ = (cpt2(8) & (\add2[7]~15\ $ (GND))) # (!cpt2(8) & (!\add2[7]~15\ & VCC))
-- \add2[8]~17\ = CARRY((cpt2(8) & !\add2[7]~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(8),
	datad => VCC,
	cin => \add2[7]~15\,
	combout => \add2[8]~16_combout\,
	cout => \add2[8]~17\);

-- Location: FF_X55_Y39_N23
\cpt2[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \add2[8]~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(8));

-- Location: LCCOMB_X55_Y39_N24
\add2[9]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[9]~18_combout\ = (cpt2(9) & (!\add2[8]~17\)) # (!cpt2(9) & ((\add2[8]~17\) # (GND)))
-- \add2[9]~19\ = CARRY((!\add2[8]~17\) # (!cpt2(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt2(9),
	datad => VCC,
	cin => \add2[8]~17\,
	combout => \add2[9]~18_combout\,
	cout => \add2[9]~19\);

-- Location: FF_X55_Y39_N25
\cpt2[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \add2[9]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(9));

-- Location: LCCOMB_X55_Y39_N2
\Equal0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~5_combout\ = (!cpt2(8) & (!cpt2(6) & (cpt2(7) & !cpt2(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(8),
	datab => cpt2(6),
	datac => cpt2(7),
	datad => cpt2(9),
	combout => \Equal0~5_combout\);

-- Location: LCCOMB_X54_Y39_N4
\Equal0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~6_combout\ = (!cpt2(2) & (!cpt2(3) & (!cpt2(4) & !cpt2(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(2),
	datab => cpt2(3),
	datac => cpt2(4),
	datad => cpt2(5),
	combout => \Equal0~6_combout\);

-- Location: LCCOMB_X55_Y39_N26
\add2[10]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[10]~20_combout\ = (cpt2(10) & (\add2[9]~19\ $ (GND))) # (!cpt2(10) & (!\add2[9]~19\ & VCC))
-- \add2[10]~21\ = CARRY((cpt2(10) & !\add2[9]~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(10),
	datad => VCC,
	cin => \add2[9]~19\,
	combout => \add2[10]~20_combout\,
	cout => \add2[10]~21\);

-- Location: FF_X55_Y39_N27
\cpt2[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \add2[10]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(10));

-- Location: LCCOMB_X55_Y39_N28
\add2[11]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[11]~22_combout\ = (cpt2(11) & (!\add2[10]~21\)) # (!cpt2(11) & ((\add2[10]~21\) # (GND)))
-- \add2[11]~23\ = CARRY((!\add2[10]~21\) # (!cpt2(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt2(11),
	datad => VCC,
	cin => \add2[10]~21\,
	combout => \add2[11]~22_combout\,
	cout => \add2[11]~23\);

-- Location: FF_X55_Y39_N29
\cpt2[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \add2[11]~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(11));

-- Location: LCCOMB_X55_Y39_N30
\add2[12]~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[12]~24_combout\ = (cpt2(12) & (\add2[11]~23\ $ (GND))) # (!cpt2(12) & (!\add2[11]~23\ & VCC))
-- \add2[12]~25\ = CARRY((cpt2(12) & !\add2[11]~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(12),
	datad => VCC,
	cin => \add2[11]~23\,
	combout => \add2[12]~24_combout\,
	cout => \add2[12]~25\);

-- Location: LCCOMB_X54_Y38_N20
\mux2[12]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux2[12]~10_combout\ = (!\Equal0~8_combout\ & \add2[12]~24_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Equal0~8_combout\,
	datad => \add2[12]~24_combout\,
	combout => \mux2[12]~10_combout\);

-- Location: FF_X54_Y38_N21
\cpt2[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \mux2[12]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(12));

-- Location: LCCOMB_X55_Y38_N0
\add2[13]~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[13]~26_combout\ = (cpt2(13) & (!\add2[12]~25\)) # (!cpt2(13) & ((\add2[12]~25\) # (GND)))
-- \add2[13]~27\ = CARRY((!\add2[12]~25\) # (!cpt2(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(13),
	datad => VCC,
	cin => \add2[12]~25\,
	combout => \add2[13]~26_combout\,
	cout => \add2[13]~27\);

-- Location: LCCOMB_X54_Y38_N26
\mux2[13]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux2[13]~9_combout\ = (!\Equal0~8_combout\ & \add2[13]~26_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~8_combout\,
	datac => \add2[13]~26_combout\,
	combout => \mux2[13]~9_combout\);

-- Location: FF_X54_Y38_N27
\cpt2[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \mux2[13]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(13));

-- Location: LCCOMB_X55_Y38_N2
\add2[14]~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[14]~28_combout\ = (cpt2(14) & (\add2[13]~27\ $ (GND))) # (!cpt2(14) & (!\add2[13]~27\ & VCC))
-- \add2[14]~29\ = CARRY((cpt2(14) & !\add2[13]~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt2(14),
	datad => VCC,
	cin => \add2[13]~27\,
	combout => \add2[14]~28_combout\,
	cout => \add2[14]~29\);

-- Location: LCCOMB_X54_Y38_N18
\mux2[14]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux2[14]~8_combout\ = (!\Equal0~8_combout\ & \add2[14]~28_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~8_combout\,
	datac => \add2[14]~28_combout\,
	combout => \mux2[14]~8_combout\);

-- Location: FF_X54_Y38_N19
\cpt2[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \mux2[14]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(14));

-- Location: LCCOMB_X55_Y38_N4
\add2[15]~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[15]~30_combout\ = (cpt2(15) & (!\add2[14]~29\)) # (!cpt2(15) & ((\add2[14]~29\) # (GND)))
-- \add2[15]~31\ = CARRY((!\add2[14]~29\) # (!cpt2(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(15),
	datad => VCC,
	cin => \add2[14]~29\,
	combout => \add2[15]~30_combout\,
	cout => \add2[15]~31\);

-- Location: LCCOMB_X55_Y38_N30
\mux2[15]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux2[15]~7_combout\ = (\add2[15]~30_combout\ & !\Equal0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \add2[15]~30_combout\,
	datad => \Equal0~8_combout\,
	combout => \mux2[15]~7_combout\);

-- Location: FF_X55_Y38_N31
\cpt2[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \mux2[15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(15));

-- Location: LCCOMB_X55_Y38_N6
\add2[16]~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[16]~32_combout\ = (cpt2(16) & (\add2[15]~31\ $ (GND))) # (!cpt2(16) & (!\add2[15]~31\ & VCC))
-- \add2[16]~33\ = CARRY((cpt2(16) & !\add2[15]~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(16),
	datad => VCC,
	cin => \add2[15]~31\,
	combout => \add2[16]~32_combout\,
	cout => \add2[16]~33\);

-- Location: FF_X55_Y38_N7
\cpt2[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \add2[16]~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(16));

-- Location: LCCOMB_X55_Y38_N8
\add2[17]~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[17]~34_combout\ = (cpt2(17) & (!\add2[16]~33\)) # (!cpt2(17) & ((\add2[16]~33\) # (GND)))
-- \add2[17]~35\ = CARRY((!\add2[16]~33\) # (!cpt2(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(17),
	datad => VCC,
	cin => \add2[16]~33\,
	combout => \add2[17]~34_combout\,
	cout => \add2[17]~35\);

-- Location: LCCOMB_X54_Y38_N12
\mux2[17]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux2[17]~6_combout\ = (!\Equal0~8_combout\ & \add2[17]~34_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~8_combout\,
	datac => \add2[17]~34_combout\,
	combout => \mux2[17]~6_combout\);

-- Location: FF_X54_Y38_N13
\cpt2[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \mux2[17]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(17));

-- Location: LCCOMB_X55_Y38_N10
\add2[18]~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[18]~36_combout\ = (cpt2(18) & (\add2[17]~35\ $ (GND))) # (!cpt2(18) & (!\add2[17]~35\ & VCC))
-- \add2[18]~37\ = CARRY((cpt2(18) & !\add2[17]~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(18),
	datad => VCC,
	cin => \add2[17]~35\,
	combout => \add2[18]~36_combout\,
	cout => \add2[18]~37\);

-- Location: FF_X55_Y38_N11
\cpt2[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \add2[18]~36_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(18));

-- Location: LCCOMB_X55_Y38_N12
\add2[19]~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[19]~38_combout\ = (cpt2(19) & (!\add2[18]~37\)) # (!cpt2(19) & ((\add2[18]~37\) # (GND)))
-- \add2[19]~39\ = CARRY((!\add2[18]~37\) # (!cpt2(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt2(19),
	datad => VCC,
	cin => \add2[18]~37\,
	combout => \add2[19]~38_combout\,
	cout => \add2[19]~39\);

-- Location: LCCOMB_X55_Y38_N28
\mux2[19]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux2[19]~5_combout\ = (!\Equal0~8_combout\ & \add2[19]~38_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal0~8_combout\,
	datad => \add2[19]~38_combout\,
	combout => \mux2[19]~5_combout\);

-- Location: FF_X55_Y38_N29
\cpt2[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \mux2[19]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(19));

-- Location: LCCOMB_X55_Y38_N14
\add2[20]~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[20]~40_combout\ = (cpt2(20) & (\add2[19]~39\ $ (GND))) # (!cpt2(20) & (!\add2[19]~39\ & VCC))
-- \add2[20]~41\ = CARRY((cpt2(20) & !\add2[19]~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(20),
	datad => VCC,
	cin => \add2[19]~39\,
	combout => \add2[20]~40_combout\,
	cout => \add2[20]~41\);

-- Location: LCCOMB_X54_Y38_N16
\mux2[20]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux2[20]~4_combout\ = (!\Equal0~8_combout\ & \add2[20]~40_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~8_combout\,
	datac => \add2[20]~40_combout\,
	combout => \mux2[20]~4_combout\);

-- Location: FF_X54_Y38_N17
\cpt2[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \mux2[20]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(20));

-- Location: LCCOMB_X55_Y38_N16
\add2[21]~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[21]~42_combout\ = (cpt2(21) & (!\add2[20]~41\)) # (!cpt2(21) & ((\add2[20]~41\) # (GND)))
-- \add2[21]~43\ = CARRY((!\add2[20]~41\) # (!cpt2(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(21),
	datad => VCC,
	cin => \add2[20]~41\,
	combout => \add2[21]~42_combout\,
	cout => \add2[21]~43\);

-- Location: LCCOMB_X55_Y38_N26
\mux2[21]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux2[21]~3_combout\ = (!\Equal0~8_combout\ & \add2[21]~42_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal0~8_combout\,
	datad => \add2[21]~42_combout\,
	combout => \mux2[21]~3_combout\);

-- Location: FF_X55_Y38_N27
\cpt2[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \mux2[21]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(21));

-- Location: LCCOMB_X55_Y38_N18
\add2[22]~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[22]~44_combout\ = (cpt2(22) & (\add2[21]~43\ $ (GND))) # (!cpt2(22) & (!\add2[21]~43\ & VCC))
-- \add2[22]~45\ = CARRY((cpt2(22) & !\add2[21]~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(22),
	datad => VCC,
	cin => \add2[21]~43\,
	combout => \add2[22]~44_combout\,
	cout => \add2[22]~45\);

-- Location: LCCOMB_X54_Y38_N8
\mux2[22]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux2[22]~2_combout\ = (!\Equal0~8_combout\ & \add2[22]~44_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Equal0~8_combout\,
	datad => \add2[22]~44_combout\,
	combout => \mux2[22]~2_combout\);

-- Location: FF_X54_Y38_N9
\cpt2[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \mux2[22]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(22));

-- Location: LCCOMB_X55_Y38_N20
\add2[23]~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[23]~46_combout\ = (cpt2(23) & (!\add2[22]~45\)) # (!cpt2(23) & ((\add2[22]~45\) # (GND)))
-- \add2[23]~47\ = CARRY((!\add2[22]~45\) # (!cpt2(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt2(23),
	datad => VCC,
	cin => \add2[22]~45\,
	combout => \add2[23]~46_combout\,
	cout => \add2[23]~47\);

-- Location: LCCOMB_X54_Y38_N6
\mux2[23]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux2[23]~1_combout\ = (!\Equal0~8_combout\ & \add2[23]~46_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~8_combout\,
	datac => \add2[23]~46_combout\,
	combout => \mux2[23]~1_combout\);

-- Location: FF_X54_Y38_N7
\cpt2[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \mux2[23]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(23));

-- Location: LCCOMB_X55_Y38_N22
\add2[24]~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[24]~48_combout\ = (cpt2(24) & (\add2[23]~47\ $ (GND))) # (!cpt2(24) & (!\add2[23]~47\ & VCC))
-- \add2[24]~49\ = CARRY((cpt2(24) & !\add2[23]~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(24),
	datad => VCC,
	cin => \add2[23]~47\,
	combout => \add2[24]~48_combout\,
	cout => \add2[24]~49\);

-- Location: FF_X55_Y38_N23
\cpt2[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \add2[24]~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(24));

-- Location: LCCOMB_X55_Y38_N24
\add2[25]~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add2[25]~50_combout\ = cpt2(25) $ (\add2[24]~49\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt2(25),
	cin => \add2[24]~49\,
	combout => \add2[25]~50_combout\);

-- Location: LCCOMB_X54_Y38_N4
\mux2[25]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux2[25]~0_combout\ = (!\Equal0~8_combout\ & \add2[25]~50_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Equal0~8_combout\,
	datad => \add2[25]~50_combout\,
	combout => \mux2[25]~0_combout\);

-- Location: FF_X54_Y38_N5
\cpt2[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \mux2[25]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt2(25));

-- Location: LCCOMB_X54_Y38_N22
\Equal0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = (cpt2(23) & (cpt2(25) & (cpt2(22) & !cpt2(24))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(23),
	datab => cpt2(25),
	datac => cpt2(22),
	datad => cpt2(24),
	combout => \Equal0~0_combout\);

-- Location: LCCOMB_X54_Y38_N28
\Equal0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~2_combout\ = (cpt2(17) & (cpt2(14) & (cpt2(15) & !cpt2(16))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(17),
	datab => cpt2(14),
	datac => cpt2(15),
	datad => cpt2(16),
	combout => \Equal0~2_combout\);

-- Location: LCCOMB_X54_Y38_N14
\Equal0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = (cpt2(20) & (!cpt2(18) & (cpt2(19) & cpt2(21))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(20),
	datab => cpt2(18),
	datac => cpt2(19),
	datad => cpt2(21),
	combout => \Equal0~1_combout\);

-- Location: LCCOMB_X54_Y38_N10
\Equal0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~3_combout\ = (!cpt2(11) & (cpt2(12) & (cpt2(13) & !cpt2(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt2(11),
	datab => cpt2(12),
	datac => cpt2(13),
	datad => cpt2(10),
	combout => \Equal0~3_combout\);

-- Location: LCCOMB_X54_Y38_N0
\Equal0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~4_combout\ = (\Equal0~0_combout\ & (\Equal0~2_combout\ & (\Equal0~1_combout\ & \Equal0~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~0_combout\,
	datab => \Equal0~2_combout\,
	datac => \Equal0~1_combout\,
	datad => \Equal0~3_combout\,
	combout => \Equal0~4_combout\);

-- Location: LCCOMB_X54_Y38_N30
\Equal0~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~8_combout\ = (\Equal0~7_combout\ & (\Equal0~5_combout\ & (\Equal0~6_combout\ & \Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~7_combout\,
	datab => \Equal0~5_combout\,
	datac => \Equal0~6_combout\,
	datad => \Equal0~4_combout\,
	combout => \Equal0~8_combout\);

-- Location: LCCOMB_X50_Y37_N4
\cptpos[0]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cptpos[0]~2_combout\ = cptpos(0) $ (\Equal0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => cptpos(0),
	datad => \Equal0~8_combout\,
	combout => \cptpos[0]~2_combout\);

-- Location: FF_X50_Y37_N5
\cptpos[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \cptpos[0]~2_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cptpos(0));

-- Location: LCCOMB_X51_Y37_N30
\cptpos[1]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cptpos[1]~4_combout\ = cptpos(1) $ (((cptpos(0) & \Equal0~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => cptpos(0),
	datac => cptpos(1),
	datad => \Equal0~8_combout\,
	combout => \cptpos[1]~4_combout\);

-- Location: FF_X51_Y37_N31
\cptpos[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \cptpos[1]~4_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cptpos(1));

-- Location: LCCOMB_X46_Y37_N28
\cptpos[2]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cptpos[2]~3_combout\ = (cptpos(1) & cptpos(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => cptpos(1),
	datad => cptpos(0),
	combout => \cptpos[2]~3_combout\);

-- Location: LCCOMB_X51_Y37_N0
\cptpos[2]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cptpos[2]~6_combout\ = cptpos(2) $ (((cptpos(1) & (cptpos(0) & \Equal0~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(0),
	datac => cptpos(2),
	datad => \Equal0~8_combout\,
	combout => \cptpos[2]~6_combout\);

-- Location: FF_X51_Y37_N1
\cptpos[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \cptpos[2]~6_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cptpos(2));

-- Location: LCCOMB_X52_Y37_N24
\cptpos[3]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cptpos[3]~5_combout\ = cptpos(3) $ (((\cptpos[2]~3_combout\ & (cptpos(2) & \Equal0~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cptpos[2]~3_combout\,
	datab => cptpos(2),
	datac => cptpos(3),
	datad => \Equal0~8_combout\,
	combout => \cptpos[3]~5_combout\);

-- Location: FF_X52_Y37_N25
\cptpos[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \cptpos[3]~5_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cptpos(3));

-- Location: LCCOMB_X50_Y37_N10
\muxposY[8]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[8]~0_combout\ = (cptpos(0) & ((cptpos(3) & ((cptpos(2)))) # (!cptpos(3) & (cptpos(1))))) # (!cptpos(0) & ((cptpos(1) & (cptpos(3))) # (!cptpos(1) & (!cptpos(3) & !cptpos(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100000101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(0),
	datac => cptpos(3),
	datad => cptpos(2),
	combout => \muxposY[8]~0_combout\);

-- Location: LCCOMB_X51_Y37_N24
\muxposY[7]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[7]~1_combout\ = (cptpos(1) & ((cptpos(3)) # ((cptpos(2) & !cptpos(0))))) # (!cptpos(1) & (cptpos(2) & (!cptpos(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(2),
	datac => cptpos(0),
	datad => cptpos(3),
	combout => \muxposY[7]~1_combout\);

-- Location: LCCOMB_X50_Y37_N0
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

-- Location: LCCOMB_X50_Y37_N2
\muxposY[5]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[5]~3_combout\ = (cptpos(1) & ((cptpos(2) & (cptpos(0))) # (!cptpos(2) & ((cptpos(3)))))) # (!cptpos(1) & ((cptpos(3)) # (cptpos(0) $ (cptpos(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(0),
	datac => cptpos(3),
	datad => cptpos(2),
	combout => \muxposY[5]~3_combout\);

-- Location: LCCOMB_X50_Y37_N8
\muxposY[4]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[4]~4_combout\ = (cptpos(1) & (cptpos(3) $ (((!cptpos(2)) # (!cptpos(0)))))) # (!cptpos(1) & ((cptpos(3) & (cptpos(0))) # (!cptpos(3) & ((cptpos(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100011101001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(0),
	datac => cptpos(3),
	datad => cptpos(2),
	combout => \muxposY[4]~4_combout\);

-- Location: LCCOMB_X51_Y37_N4
\muxposY[3]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[3]~5_combout\ = (cptpos(2) & ((cptpos(1) $ (!cptpos(0))) # (!cptpos(3)))) # (!cptpos(2) & (((cptpos(0) & !cptpos(3))) # (!cptpos(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(2),
	datac => cptpos(0),
	datad => cptpos(3),
	combout => \muxposY[3]~5_combout\);

-- Location: LCCOMB_X50_Y37_N30
\muxposY[2]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[2]~6_combout\ = (cptpos(0) & (!cptpos(3) & ((cptpos(1)) # (!cptpos(2))))) # (!cptpos(0) & ((cptpos(1) & ((!cptpos(2)))) # (!cptpos(1) & (cptpos(3) & cptpos(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001100000101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(0),
	datac => cptpos(3),
	datad => cptpos(2),
	combout => \muxposY[2]~6_combout\);

-- Location: LCCOMB_X50_Y37_N6
\muxposY[1]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[1]~7_combout\ = (cptpos(1) & ((cptpos(0) & ((cptpos(2)))) # (!cptpos(0) & ((!cptpos(2)) # (!cptpos(3)))))) # (!cptpos(1) & ((cptpos(0) & (cptpos(3))) # (!cptpos(0) & ((cptpos(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101101100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(0),
	datac => cptpos(3),
	datad => cptpos(2),
	combout => \muxposY[1]~7_combout\);

-- Location: LCCOMB_X50_Y37_N12
\Add7~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add7~1_cout\ = CARRY(\muxposY[1]~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[1]~7_combout\,
	datad => VCC,
	cout => \Add7~1_cout\);

-- Location: LCCOMB_X50_Y37_N14
\Add7~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add7~2_combout\ = (\muxposY[2]~6_combout\ & (\Add7~1_cout\ & VCC)) # (!\muxposY[2]~6_combout\ & (!\Add7~1_cout\))
-- \Add7~3\ = CARRY((!\muxposY[2]~6_combout\ & !\Add7~1_cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[2]~6_combout\,
	datad => VCC,
	cin => \Add7~1_cout\,
	combout => \Add7~2_combout\,
	cout => \Add7~3\);

-- Location: LCCOMB_X50_Y37_N16
\Add7~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add7~4_combout\ = (\muxposY[3]~5_combout\ & ((GND) # (!\Add7~3\))) # (!\muxposY[3]~5_combout\ & (\Add7~3\ $ (GND)))
-- \Add7~5\ = CARRY((\muxposY[3]~5_combout\) # (!\Add7~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[3]~5_combout\,
	datad => VCC,
	cin => \Add7~3\,
	combout => \Add7~4_combout\,
	cout => \Add7~5\);

-- Location: LCCOMB_X50_Y37_N18
\Add7~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add7~6_combout\ = (\muxposY[4]~4_combout\ & (\Add7~5\ & VCC)) # (!\muxposY[4]~4_combout\ & (!\Add7~5\))
-- \Add7~7\ = CARRY((!\muxposY[4]~4_combout\ & !\Add7~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposY[4]~4_combout\,
	datad => VCC,
	cin => \Add7~5\,
	combout => \Add7~6_combout\,
	cout => \Add7~7\);

-- Location: LCCOMB_X50_Y37_N20
\Add7~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add7~8_combout\ = (\muxposY[5]~3_combout\ & (\Add7~7\ $ (GND))) # (!\muxposY[5]~3_combout\ & (!\Add7~7\ & VCC))
-- \Add7~9\ = CARRY((\muxposY[5]~3_combout\ & !\Add7~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposY[5]~3_combout\,
	datad => VCC,
	cin => \Add7~7\,
	combout => \Add7~8_combout\,
	cout => \Add7~9\);

-- Location: LCCOMB_X50_Y37_N22
\Add7~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add7~10_combout\ = (\muxposY[6]~2_combout\ & (!\Add7~9\)) # (!\muxposY[6]~2_combout\ & ((\Add7~9\) # (GND)))
-- \Add7~11\ = CARRY((!\Add7~9\) # (!\muxposY[6]~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposY[6]~2_combout\,
	datad => VCC,
	cin => \Add7~9\,
	combout => \Add7~10_combout\,
	cout => \Add7~11\);

-- Location: LCCOMB_X50_Y37_N24
\Add7~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add7~12_combout\ = (\muxposY[7]~1_combout\ & (\Add7~11\ $ (GND))) # (!\muxposY[7]~1_combout\ & (!\Add7~11\ & VCC))
-- \Add7~13\ = CARRY((\muxposY[7]~1_combout\ & !\Add7~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposY[7]~1_combout\,
	datad => VCC,
	cin => \Add7~11\,
	combout => \Add7~12_combout\,
	cout => \Add7~13\);

-- Location: LCCOMB_X50_Y37_N26
\Add7~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add7~14_combout\ = (\muxposY[8]~0_combout\ & (!\Add7~13\)) # (!\muxposY[8]~0_combout\ & ((\Add7~13\) # (GND)))
-- \Add7~15\ = CARRY((!\Add7~13\) # (!\muxposY[8]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[8]~0_combout\,
	datad => VCC,
	cin => \Add7~13\,
	combout => \Add7~14_combout\,
	cout => \Add7~15\);

-- Location: LCCOMB_X50_Y37_N28
\Add7~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add7~16_combout\ = !\Add7~15\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Add7~15\,
	combout => \Add7~16_combout\);

-- Location: FF_X46_Y38_N19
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

-- Location: FF_X46_Y38_N17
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

-- Location: FF_X46_Y38_N15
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

-- Location: FF_X45_Y38_N1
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

-- Location: FF_X45_Y38_N31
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

-- Location: FF_X45_Y38_N9
\iCtlVga|beamY[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \iCtlVga|beamY[3]~9_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamY\(3));

-- Location: LCCOMB_X45_Y38_N0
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

-- Location: LCCOMB_X44_Y38_N20
\iCtlVga|beamY[2]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamY[2]~feeder_combout\ = \iCtlVga|beamY[2]~23_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \iCtlVga|beamY[2]~23_combout\,
	combout => \iCtlVga|beamY[2]~feeder_combout\);

-- Location: FF_X44_Y38_N21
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

-- Location: FF_X45_Y38_N3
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

-- Location: FF_X45_Y38_N5
\iCtlVga|beamY[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \iCtlVga|cptv\(0),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|beamY\(0));

-- Location: LCCOMB_X46_Y37_N4
\muxposY[0]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposY[0]~8_combout\ = (cptpos(0) & (cptpos(3) $ (((cptpos(2)) # (cptpos(1)))))) # (!cptpos(0) & (((!cptpos(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(2),
	datab => cptpos(3),
	datac => cptpos(1),
	datad => cptpos(0),
	combout => \muxposY[0]~8_combout\);

-- Location: LCCOMB_X49_Y37_N4
\LessThan3~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~1_cout\ = CARRY((\iCtlVga|beamY\(0) & !\muxposY[0]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(0),
	datab => \muxposY[0]~8_combout\,
	datad => VCC,
	cout => \LessThan3~1_cout\);

-- Location: LCCOMB_X49_Y37_N6
\LessThan3~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~3_cout\ = CARRY((\muxposY[1]~7_combout\ & (!\iCtlVga|beamY\(1) & !\LessThan3~1_cout\)) # (!\muxposY[1]~7_combout\ & ((!\LessThan3~1_cout\) # (!\iCtlVga|beamY\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[1]~7_combout\,
	datab => \iCtlVga|beamY\(1),
	datad => VCC,
	cin => \LessThan3~1_cout\,
	cout => \LessThan3~3_cout\);

-- Location: LCCOMB_X49_Y37_N8
\LessThan3~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~5_cout\ = CARRY((\iCtlVga|beamY\(2) & ((!\LessThan3~3_cout\) # (!\Add7~2_combout\))) # (!\iCtlVga|beamY\(2) & (!\Add7~2_combout\ & !\LessThan3~3_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(2),
	datab => \Add7~2_combout\,
	datad => VCC,
	cin => \LessThan3~3_cout\,
	cout => \LessThan3~5_cout\);

-- Location: LCCOMB_X49_Y37_N10
\LessThan3~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~7_cout\ = CARRY((\iCtlVga|beamY\(3) & (\Add7~4_combout\ & !\LessThan3~5_cout\)) # (!\iCtlVga|beamY\(3) & ((\Add7~4_combout\) # (!\LessThan3~5_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(3),
	datab => \Add7~4_combout\,
	datad => VCC,
	cin => \LessThan3~5_cout\,
	cout => \LessThan3~7_cout\);

-- Location: LCCOMB_X49_Y37_N12
\LessThan3~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~9_cout\ = CARRY((\iCtlVga|beamY\(4) & ((!\LessThan3~7_cout\) # (!\Add7~6_combout\))) # (!\iCtlVga|beamY\(4) & (!\Add7~6_combout\ & !\LessThan3~7_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(4),
	datab => \Add7~6_combout\,
	datad => VCC,
	cin => \LessThan3~7_cout\,
	cout => \LessThan3~9_cout\);

-- Location: LCCOMB_X49_Y37_N14
\LessThan3~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~11_cout\ = CARRY((\Add7~8_combout\ & ((!\LessThan3~9_cout\) # (!\iCtlVga|beamY\(5)))) # (!\Add7~8_combout\ & (!\iCtlVga|beamY\(5) & !\LessThan3~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add7~8_combout\,
	datab => \iCtlVga|beamY\(5),
	datad => VCC,
	cin => \LessThan3~9_cout\,
	cout => \LessThan3~11_cout\);

-- Location: LCCOMB_X49_Y37_N16
\LessThan3~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~13_cout\ = CARRY((\iCtlVga|beamY\(6) & ((!\LessThan3~11_cout\) # (!\Add7~10_combout\))) # (!\iCtlVga|beamY\(6) & (!\Add7~10_combout\ & !\LessThan3~11_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(6),
	datab => \Add7~10_combout\,
	datad => VCC,
	cin => \LessThan3~11_cout\,
	cout => \LessThan3~13_cout\);

-- Location: LCCOMB_X49_Y37_N18
\LessThan3~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~15_cout\ = CARRY((\iCtlVga|beamY\(7) & (\Add7~12_combout\ & !\LessThan3~13_cout\)) # (!\iCtlVga|beamY\(7) & ((\Add7~12_combout\) # (!\LessThan3~13_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(7),
	datab => \Add7~12_combout\,
	datad => VCC,
	cin => \LessThan3~13_cout\,
	cout => \LessThan3~15_cout\);

-- Location: LCCOMB_X49_Y37_N20
\LessThan3~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~17_cout\ = CARRY((\Add7~14_combout\ & (\iCtlVga|beamY\(8) & !\LessThan3~15_cout\)) # (!\Add7~14_combout\ & ((\iCtlVga|beamY\(8)) # (!\LessThan3~15_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add7~14_combout\,
	datab => \iCtlVga|beamY\(8),
	datad => VCC,
	cin => \LessThan3~15_cout\,
	cout => \LessThan3~17_cout\);

-- Location: LCCOMB_X49_Y37_N22
\LessThan3~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan3~18_combout\ = (\iCtlVga|beamY\(9) & ((\LessThan3~17_cout\) # (!\Add7~16_combout\))) # (!\iCtlVga|beamY\(9) & (\LessThan3~17_cout\ & !\Add7~16_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011111010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(9),
	datad => \Add7~16_combout\,
	cin => \LessThan3~17_cout\,
	combout => \LessThan3~18_combout\);

-- Location: LCCOMB_X46_Y36_N10
\iCtlVga|beamX[2]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[2]~9_cout\ = CARRY(\iCtlVga|cpth\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(1),
	datad => VCC,
	cout => \iCtlVga|beamX[2]~9_cout\);

-- Location: LCCOMB_X46_Y36_N12
\iCtlVga|beamX[2]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[2]~10_combout\ = (\iCtlVga|cpth\(2) & (\iCtlVga|beamX[2]~9_cout\ & VCC)) # (!\iCtlVga|cpth\(2) & (!\iCtlVga|beamX[2]~9_cout\))
-- \iCtlVga|beamX[2]~11\ = CARRY((!\iCtlVga|cpth\(2) & !\iCtlVga|beamX[2]~9_cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(2),
	datad => VCC,
	cin => \iCtlVga|beamX[2]~9_cout\,
	combout => \iCtlVga|beamX[2]~10_combout\,
	cout => \iCtlVga|beamX[2]~11\);

-- Location: LCCOMB_X46_Y36_N14
\iCtlVga|beamX[3]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[3]~12_combout\ = (\iCtlVga|cpth\(3) & (\iCtlVga|beamX[2]~11\ $ (GND))) # (!\iCtlVga|cpth\(3) & (!\iCtlVga|beamX[2]~11\ & VCC))
-- \iCtlVga|beamX[3]~13\ = CARRY((\iCtlVga|cpth\(3) & !\iCtlVga|beamX[2]~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cpth\(3),
	datad => VCC,
	cin => \iCtlVga|beamX[2]~11\,
	combout => \iCtlVga|beamX[3]~12_combout\,
	cout => \iCtlVga|beamX[3]~13\);

-- Location: LCCOMB_X46_Y36_N16
\iCtlVga|beamX[4]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[4]~14_combout\ = (\iCtlVga|cpth\(4) & (\iCtlVga|beamX[3]~13\ & VCC)) # (!\iCtlVga|cpth\(4) & (!\iCtlVga|beamX[3]~13\))
-- \iCtlVga|beamX[4]~15\ = CARRY((!\iCtlVga|cpth\(4) & !\iCtlVga|beamX[3]~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(4),
	datad => VCC,
	cin => \iCtlVga|beamX[3]~13\,
	combout => \iCtlVga|beamX[4]~14_combout\,
	cout => \iCtlVga|beamX[4]~15\);

-- Location: LCCOMB_X46_Y36_N18
\iCtlVga|beamX[5]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[5]~16_combout\ = (\iCtlVga|cpth\(5) & ((GND) # (!\iCtlVga|beamX[4]~15\))) # (!\iCtlVga|cpth\(5) & (\iCtlVga|beamX[4]~15\ $ (GND)))
-- \iCtlVga|beamX[5]~17\ = CARRY((\iCtlVga|cpth\(5)) # (!\iCtlVga|beamX[4]~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|cpth\(5),
	datad => VCC,
	cin => \iCtlVga|beamX[4]~15\,
	combout => \iCtlVga|beamX[5]~16_combout\,
	cout => \iCtlVga|beamX[5]~17\);

-- Location: LCCOMB_X46_Y36_N20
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

-- Location: LCCOMB_X46_Y36_N22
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

-- Location: LCCOMB_X46_Y36_N24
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

-- Location: LCCOMB_X46_Y36_N26
\iCtlVga|beamX[9]~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[9]~24_combout\ = \iCtlVga|cpth\(9) $ (\iCtlVga|beamX[8]~23\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(9),
	cin => \iCtlVga|beamX[8]~23\,
	combout => \iCtlVga|beamX[9]~24_combout\);

-- Location: FF_X46_Y36_N27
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

-- Location: FF_X46_Y36_N25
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

-- Location: LCCOMB_X52_Y37_N2
\muxposX[8]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[8]~0_combout\ = (cptpos(0) & ((cptpos(2)) # (cptpos(1) $ (cptpos(3))))) # (!cptpos(0) & (cptpos(1) & (cptpos(2) & cptpos(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(0),
	datab => cptpos(1),
	datac => cptpos(2),
	datad => cptpos(3),
	combout => \muxposX[8]~0_combout\);

-- Location: LCCOMB_X51_Y37_N26
\muxposX[7]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[7]~1_combout\ = (cptpos(1) & (cptpos(0) & ((cptpos(2)) # (cptpos(3))))) # (!cptpos(1) & (cptpos(0) $ (((cptpos(2) & cptpos(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011010011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(2),
	datac => cptpos(0),
	datad => cptpos(3),
	combout => \muxposX[7]~1_combout\);

-- Location: FF_X46_Y36_N23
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

-- Location: FF_X46_Y36_N21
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

-- Location: LCCOMB_X52_Y37_N22
\muxposX[6]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[6]~2_combout\ = (cptpos(0) & (cptpos(3) $ ((!cptpos(1))))) # (!cptpos(0) & (cptpos(3) & ((cptpos(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(3),
	datab => cptpos(1),
	datac => cptpos(2),
	datad => cptpos(0),
	combout => \muxposX[6]~2_combout\);

-- Location: FF_X46_Y36_N19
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

-- Location: LCCOMB_X52_Y37_N0
\muxposX[5]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[5]~3_combout\ = (cptpos(0) & (cptpos(1) $ (((cptpos(3)) # (!cptpos(2)))))) # (!cptpos(0) & (((cptpos(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011100111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(2),
	datab => cptpos(1),
	datac => cptpos(3),
	datad => cptpos(0),
	combout => \muxposX[5]~3_combout\);

-- Location: LCCOMB_X46_Y36_N0
\iCtlVga|beamX[4]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[4]~feeder_combout\ = \iCtlVga|beamX[4]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|beamX[4]~14_combout\,
	combout => \iCtlVga|beamX[4]~feeder_combout\);

-- Location: FF_X46_Y36_N1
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

-- Location: LCCOMB_X52_Y37_N26
\muxposX[4]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[4]~4_combout\ = (cptpos(1) & (cptpos(3) $ (((!cptpos(2) & !cptpos(0)))))) # (!cptpos(1) & (((!cptpos(2) & !cptpos(3))) # (!cptpos(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000110110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(2),
	datab => cptpos(1),
	datac => cptpos(3),
	datad => cptpos(0),
	combout => \muxposX[4]~4_combout\);

-- Location: LCCOMB_X51_Y37_N28
\muxposX[3]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[3]~5_combout\ = (cptpos(1) & (!cptpos(0) & ((cptpos(2)) # (!cptpos(3))))) # (!cptpos(1) & ((cptpos(2)) # ((cptpos(0) & cptpos(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110001001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(1),
	datab => cptpos(2),
	datac => cptpos(0),
	datad => cptpos(3),
	combout => \muxposX[3]~5_combout\);

-- Location: LCCOMB_X46_Y36_N30
\iCtlVga|beamX[3]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[3]~feeder_combout\ = \iCtlVga|beamX[3]~12_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \iCtlVga|beamX[3]~12_combout\,
	combout => \iCtlVga|beamX[3]~feeder_combout\);

-- Location: FF_X46_Y36_N31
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

-- Location: LCCOMB_X47_Y34_N24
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

-- Location: FF_X47_Y34_N25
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

-- Location: LCCOMB_X52_Y37_N28
\muxposX[2]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[2]~6_combout\ = (cptpos(1) & (cptpos(2) $ (((cptpos(0)) # (!cptpos(3)))))) # (!cptpos(1) & ((cptpos(3) & (cptpos(2) & cptpos(0))) # (!cptpos(3) & ((!cptpos(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110010010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(3),
	datab => cptpos(1),
	datac => cptpos(2),
	datad => cptpos(0),
	combout => \muxposX[2]~6_combout\);

-- Location: LCCOMB_X52_Y37_N30
\muxposX[1]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[1]~7_combout\ = (cptpos(3) & (((!cptpos(1) & !cptpos(0))) # (!cptpos(2)))) # (!cptpos(3) & ((cptpos(2) & (cptpos(1) & cptpos(0))) # (!cptpos(2) & ((!cptpos(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100101000101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(3),
	datab => cptpos(1),
	datac => cptpos(2),
	datad => cptpos(0),
	combout => \muxposX[1]~7_combout\);

-- Location: LCCOMB_X46_Y34_N26
\iCtlVga|beamX[1]~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|beamX[1]~26_combout\ = !\iCtlVga|cpth\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \iCtlVga|cpth\(1),
	combout => \iCtlVga|beamX[1]~26_combout\);

-- Location: FF_X46_Y34_N31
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

-- Location: FF_X47_Y34_N27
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

-- Location: LCCOMB_X51_Y37_N2
\muxposX[0]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxposX[0]~8_combout\ = (cptpos(3) & (((cptpos(1) & cptpos(0))) # (!cptpos(2)))) # (!cptpos(3) & (cptpos(1) $ (((cptpos(2)) # (cptpos(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010100110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cptpos(2),
	datab => cptpos(1),
	datac => cptpos(0),
	datad => cptpos(3),
	combout => \muxposX[0]~8_combout\);

-- Location: LCCOMB_X51_Y37_N6
\LessThan0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan0~1_cout\ = CARRY((!\iCtlVga|beamX\(0) & \muxposX[0]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(0),
	datab => \muxposX[0]~8_combout\,
	datad => VCC,
	cout => \LessThan0~1_cout\);

-- Location: LCCOMB_X51_Y37_N8
\LessThan0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan0~3_cout\ = CARRY((\muxposX[1]~7_combout\ & (\iCtlVga|beamX\(1) & !\LessThan0~1_cout\)) # (!\muxposX[1]~7_combout\ & ((\iCtlVga|beamX\(1)) # (!\LessThan0~1_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[1]~7_combout\,
	datab => \iCtlVga|beamX\(1),
	datad => VCC,
	cin => \LessThan0~1_cout\,
	cout => \LessThan0~3_cout\);

-- Location: LCCOMB_X51_Y37_N10
\LessThan0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan0~5_cout\ = CARRY((\iCtlVga|beamX\(2) & (\muxposX[2]~6_combout\ & !\LessThan0~3_cout\)) # (!\iCtlVga|beamX\(2) & ((\muxposX[2]~6_combout\) # (!\LessThan0~3_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(2),
	datab => \muxposX[2]~6_combout\,
	datad => VCC,
	cin => \LessThan0~3_cout\,
	cout => \LessThan0~5_cout\);

-- Location: LCCOMB_X51_Y37_N12
\LessThan0~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan0~7_cout\ = CARRY((\muxposX[3]~5_combout\ & (\iCtlVga|beamX\(3) & !\LessThan0~5_cout\)) # (!\muxposX[3]~5_combout\ & ((\iCtlVga|beamX\(3)) # (!\LessThan0~5_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[3]~5_combout\,
	datab => \iCtlVga|beamX\(3),
	datad => VCC,
	cin => \LessThan0~5_cout\,
	cout => \LessThan0~7_cout\);

-- Location: LCCOMB_X51_Y37_N14
\LessThan0~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan0~9_cout\ = CARRY((\iCtlVga|beamX\(4) & (\muxposX[4]~4_combout\ & !\LessThan0~7_cout\)) # (!\iCtlVga|beamX\(4) & ((\muxposX[4]~4_combout\) # (!\LessThan0~7_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(4),
	datab => \muxposX[4]~4_combout\,
	datad => VCC,
	cin => \LessThan0~7_cout\,
	cout => \LessThan0~9_cout\);

-- Location: LCCOMB_X51_Y37_N16
\LessThan0~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan0~11_cout\ = CARRY((\iCtlVga|beamX\(5) & ((!\LessThan0~9_cout\) # (!\muxposX[5]~3_combout\))) # (!\iCtlVga|beamX\(5) & (!\muxposX[5]~3_combout\ & !\LessThan0~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(5),
	datab => \muxposX[5]~3_combout\,
	datad => VCC,
	cin => \LessThan0~9_cout\,
	cout => \LessThan0~11_cout\);

-- Location: LCCOMB_X51_Y37_N18
\LessThan0~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan0~13_cout\ = CARRY((\iCtlVga|beamX\(6) & (!\muxposX[6]~2_combout\ & !\LessThan0~11_cout\)) # (!\iCtlVga|beamX\(6) & ((!\LessThan0~11_cout\) # (!\muxposX[6]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(6),
	datab => \muxposX[6]~2_combout\,
	datad => VCC,
	cin => \LessThan0~11_cout\,
	cout => \LessThan0~13_cout\);

-- Location: LCCOMB_X51_Y37_N20
\LessThan0~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan0~15_cout\ = CARRY((\muxposX[7]~1_combout\ & (\iCtlVga|beamX\(7) & !\LessThan0~13_cout\)) # (!\muxposX[7]~1_combout\ & ((\iCtlVga|beamX\(7)) # (!\LessThan0~13_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[7]~1_combout\,
	datab => \iCtlVga|beamX\(7),
	datad => VCC,
	cin => \LessThan0~13_cout\,
	cout => \LessThan0~15_cout\);

-- Location: LCCOMB_X51_Y37_N22
\LessThan0~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan0~16_combout\ = (\iCtlVga|beamX\(8) & (!\LessThan0~15_cout\ & \muxposX[8]~0_combout\)) # (!\iCtlVga|beamX\(8) & ((\muxposX[8]~0_combout\) # (!\LessThan0~15_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(8),
	datad => \muxposX[8]~0_combout\,
	cin => \LessThan0~15_cout\,
	combout => \LessThan0~16_combout\);

-- Location: LCCOMB_X46_Y37_N8
\LessThan2~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~1_cout\ = CARRY((!\iCtlVga|beamY\(0) & \muxposY[0]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(0),
	datab => \muxposY[0]~8_combout\,
	datad => VCC,
	cout => \LessThan2~1_cout\);

-- Location: LCCOMB_X46_Y37_N10
\LessThan2~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~3_cout\ = CARRY((\muxposY[1]~7_combout\ & (\iCtlVga|beamY\(1) & !\LessThan2~1_cout\)) # (!\muxposY[1]~7_combout\ & ((\iCtlVga|beamY\(1)) # (!\LessThan2~1_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposY[1]~7_combout\,
	datab => \iCtlVga|beamY\(1),
	datad => VCC,
	cin => \LessThan2~1_cout\,
	cout => \LessThan2~3_cout\);

-- Location: LCCOMB_X46_Y37_N12
\LessThan2~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~5_cout\ = CARRY((\iCtlVga|beamY\(2) & (\muxposY[2]~6_combout\ & !\LessThan2~3_cout\)) # (!\iCtlVga|beamY\(2) & ((\muxposY[2]~6_combout\) # (!\LessThan2~3_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(2),
	datab => \muxposY[2]~6_combout\,
	datad => VCC,
	cin => \LessThan2~3_cout\,
	cout => \LessThan2~5_cout\);

-- Location: LCCOMB_X46_Y37_N14
\LessThan2~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~7_cout\ = CARRY((\iCtlVga|beamY\(3) & ((!\LessThan2~5_cout\) # (!\muxposY[3]~5_combout\))) # (!\iCtlVga|beamY\(3) & (!\muxposY[3]~5_combout\ & !\LessThan2~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(3),
	datab => \muxposY[3]~5_combout\,
	datad => VCC,
	cin => \LessThan2~5_cout\,
	cout => \LessThan2~7_cout\);

-- Location: LCCOMB_X46_Y37_N16
\LessThan2~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~9_cout\ = CARRY((\iCtlVga|beamY\(4) & (\muxposY[4]~4_combout\ & !\LessThan2~7_cout\)) # (!\iCtlVga|beamY\(4) & ((\muxposY[4]~4_combout\) # (!\LessThan2~7_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(4),
	datab => \muxposY[4]~4_combout\,
	datad => VCC,
	cin => \LessThan2~7_cout\,
	cout => \LessThan2~9_cout\);

-- Location: LCCOMB_X46_Y37_N18
\LessThan2~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~11_cout\ = CARRY((\iCtlVga|beamY\(5) & ((!\LessThan2~9_cout\) # (!\muxposY[5]~3_combout\))) # (!\iCtlVga|beamY\(5) & (!\muxposY[5]~3_combout\ & !\LessThan2~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(5),
	datab => \muxposY[5]~3_combout\,
	datad => VCC,
	cin => \LessThan2~9_cout\,
	cout => \LessThan2~11_cout\);

-- Location: LCCOMB_X46_Y37_N20
\LessThan2~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~13_cout\ = CARRY((\iCtlVga|beamY\(6) & (\muxposY[6]~2_combout\ & !\LessThan2~11_cout\)) # (!\iCtlVga|beamY\(6) & ((\muxposY[6]~2_combout\) # (!\LessThan2~11_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(6),
	datab => \muxposY[6]~2_combout\,
	datad => VCC,
	cin => \LessThan2~11_cout\,
	cout => \LessThan2~13_cout\);

-- Location: LCCOMB_X46_Y37_N22
\LessThan2~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~15_cout\ = CARRY((\iCtlVga|beamY\(7) & ((!\LessThan2~13_cout\) # (!\muxposY[7]~1_combout\))) # (!\iCtlVga|beamY\(7) & (!\muxposY[7]~1_combout\ & !\LessThan2~13_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(7),
	datab => \muxposY[7]~1_combout\,
	datad => VCC,
	cin => \LessThan2~13_cout\,
	cout => \LessThan2~15_cout\);

-- Location: LCCOMB_X46_Y37_N24
\LessThan2~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan2~16_combout\ = (\muxposY[8]~0_combout\ & ((!\iCtlVga|beamY\(8)) # (!\LessThan2~15_cout\))) # (!\muxposY[8]~0_combout\ & (!\LessThan2~15_cout\ & !\iCtlVga|beamY\(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposY[8]~0_combout\,
	datad => \iCtlVga|beamY\(8),
	cin => \LessThan2~15_cout\,
	combout => \LessThan2~16_combout\);

-- Location: LCCOMB_X47_Y37_N0
\iCtlVga|redComb[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|redComb[0]~0_combout\ = (\iCtlVga|beamX\(9) & ((\iCtlVga|beamY\(9)) # ((!\LessThan2~16_combout\)))) # (!\iCtlVga|beamX\(9) & (!\LessThan0~16_combout\ & ((\iCtlVga|beamY\(9)) # (!\LessThan2~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110010101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(9),
	datab => \iCtlVga|beamY\(9),
	datac => \LessThan0~16_combout\,
	datad => \LessThan2~16_combout\,
	combout => \iCtlVga|redComb[0]~0_combout\);

-- Location: LCCOMB_X52_Y37_N4
\Add6~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~1_cout\ = CARRY(\muxposX[1]~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[1]~7_combout\,
	datad => VCC,
	cout => \Add6~1_cout\);

-- Location: LCCOMB_X52_Y37_N6
\Add6~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~2_combout\ = (\muxposX[2]~6_combout\ & (\Add6~1_cout\ & VCC)) # (!\muxposX[2]~6_combout\ & (!\Add6~1_cout\))
-- \Add6~3\ = CARRY((!\muxposX[2]~6_combout\ & !\Add6~1_cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposX[2]~6_combout\,
	datad => VCC,
	cin => \Add6~1_cout\,
	combout => \Add6~2_combout\,
	cout => \Add6~3\);

-- Location: LCCOMB_X52_Y37_N8
\Add6~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~4_combout\ = (\muxposX[3]~5_combout\ & ((GND) # (!\Add6~3\))) # (!\muxposX[3]~5_combout\ & (\Add6~3\ $ (GND)))
-- \Add6~5\ = CARRY((\muxposX[3]~5_combout\) # (!\Add6~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposX[3]~5_combout\,
	datad => VCC,
	cin => \Add6~3\,
	combout => \Add6~4_combout\,
	cout => \Add6~5\);

-- Location: LCCOMB_X52_Y37_N10
\Add6~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~6_combout\ = (\muxposX[4]~4_combout\ & (\Add6~5\ & VCC)) # (!\muxposX[4]~4_combout\ & (!\Add6~5\))
-- \Add6~7\ = CARRY((!\muxposX[4]~4_combout\ & !\Add6~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[4]~4_combout\,
	datad => VCC,
	cin => \Add6~5\,
	combout => \Add6~6_combout\,
	cout => \Add6~7\);

-- Location: LCCOMB_X52_Y37_N12
\Add6~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~8_combout\ = (\muxposX[5]~3_combout\ & (\Add6~7\ $ (GND))) # (!\muxposX[5]~3_combout\ & (!\Add6~7\ & VCC))
-- \Add6~9\ = CARRY((\muxposX[5]~3_combout\ & !\Add6~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposX[5]~3_combout\,
	datad => VCC,
	cin => \Add6~7\,
	combout => \Add6~8_combout\,
	cout => \Add6~9\);

-- Location: LCCOMB_X52_Y37_N14
\Add6~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~10_combout\ = (\muxposX[6]~2_combout\ & ((\Add6~9\) # (GND))) # (!\muxposX[6]~2_combout\ & (!\Add6~9\))
-- \Add6~11\ = CARRY((\muxposX[6]~2_combout\) # (!\Add6~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[6]~2_combout\,
	datad => VCC,
	cin => \Add6~9\,
	combout => \Add6~10_combout\,
	cout => \Add6~11\);

-- Location: LCCOMB_X52_Y37_N16
\Add6~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~12_combout\ = (\muxposX[7]~1_combout\ & (\Add6~11\ $ (GND))) # (!\muxposX[7]~1_combout\ & (!\Add6~11\ & VCC))
-- \Add6~13\ = CARRY((\muxposX[7]~1_combout\ & !\Add6~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxposX[7]~1_combout\,
	datad => VCC,
	cin => \Add6~11\,
	combout => \Add6~12_combout\,
	cout => \Add6~13\);

-- Location: LCCOMB_X52_Y37_N18
\Add6~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~14_combout\ = (\muxposX[8]~0_combout\ & (!\Add6~13\)) # (!\muxposX[8]~0_combout\ & ((\Add6~13\) # (GND)))
-- \Add6~15\ = CARRY((!\Add6~13\) # (!\muxposX[8]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \muxposX[8]~0_combout\,
	datad => VCC,
	cin => \Add6~13\,
	combout => \Add6~14_combout\,
	cout => \Add6~15\);

-- Location: LCCOMB_X52_Y37_N20
\Add6~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add6~16_combout\ = !\Add6~15\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Add6~15\,
	combout => \Add6~16_combout\);

-- Location: LCCOMB_X47_Y37_N8
\LessThan1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~1_cout\ = CARRY((\iCtlVga|beamX\(0) & !\muxposX[0]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(0),
	datab => \muxposX[0]~8_combout\,
	datad => VCC,
	cout => \LessThan1~1_cout\);

-- Location: LCCOMB_X47_Y37_N10
\LessThan1~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~3_cout\ = CARRY((\iCtlVga|beamX\(1) & (!\muxposX[1]~7_combout\ & !\LessThan1~1_cout\)) # (!\iCtlVga|beamX\(1) & ((!\LessThan1~1_cout\) # (!\muxposX[1]~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(1),
	datab => \muxposX[1]~7_combout\,
	datad => VCC,
	cin => \LessThan1~1_cout\,
	cout => \LessThan1~3_cout\);

-- Location: LCCOMB_X47_Y37_N12
\LessThan1~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~5_cout\ = CARRY((\Add6~2_combout\ & (\iCtlVga|beamX\(2) & !\LessThan1~3_cout\)) # (!\Add6~2_combout\ & ((\iCtlVga|beamX\(2)) # (!\LessThan1~3_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~2_combout\,
	datab => \iCtlVga|beamX\(2),
	datad => VCC,
	cin => \LessThan1~3_cout\,
	cout => \LessThan1~5_cout\);

-- Location: LCCOMB_X47_Y37_N14
\LessThan1~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~7_cout\ = CARRY((\iCtlVga|beamX\(3) & (\Add6~4_combout\ & !\LessThan1~5_cout\)) # (!\iCtlVga|beamX\(3) & ((\Add6~4_combout\) # (!\LessThan1~5_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(3),
	datab => \Add6~4_combout\,
	datad => VCC,
	cin => \LessThan1~5_cout\,
	cout => \LessThan1~7_cout\);

-- Location: LCCOMB_X47_Y37_N16
\LessThan1~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~9_cout\ = CARRY((\Add6~6_combout\ & (\iCtlVga|beamX\(4) & !\LessThan1~7_cout\)) # (!\Add6~6_combout\ & ((\iCtlVga|beamX\(4)) # (!\LessThan1~7_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~6_combout\,
	datab => \iCtlVga|beamX\(4),
	datad => VCC,
	cin => \LessThan1~7_cout\,
	cout => \LessThan1~9_cout\);

-- Location: LCCOMB_X47_Y37_N18
\LessThan1~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~11_cout\ = CARRY((\Add6~8_combout\ & ((!\LessThan1~9_cout\) # (!\iCtlVga|beamX\(5)))) # (!\Add6~8_combout\ & (!\iCtlVga|beamX\(5) & !\LessThan1~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~8_combout\,
	datab => \iCtlVga|beamX\(5),
	datad => VCC,
	cin => \LessThan1~9_cout\,
	cout => \LessThan1~11_cout\);

-- Location: LCCOMB_X47_Y37_N20
\LessThan1~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~13_cout\ = CARRY((\iCtlVga|beamX\(6) & ((!\LessThan1~11_cout\) # (!\Add6~10_combout\))) # (!\iCtlVga|beamX\(6) & (!\Add6~10_combout\ & !\LessThan1~11_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(6),
	datab => \Add6~10_combout\,
	datad => VCC,
	cin => \LessThan1~11_cout\,
	cout => \LessThan1~13_cout\);

-- Location: LCCOMB_X47_Y37_N22
\LessThan1~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~15_cout\ = CARRY((\iCtlVga|beamX\(7) & (\Add6~12_combout\ & !\LessThan1~13_cout\)) # (!\iCtlVga|beamX\(7) & ((\Add6~12_combout\) # (!\LessThan1~13_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(7),
	datab => \Add6~12_combout\,
	datad => VCC,
	cin => \LessThan1~13_cout\,
	cout => \LessThan1~15_cout\);

-- Location: LCCOMB_X47_Y37_N24
\LessThan1~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~17_cout\ = CARRY((\Add6~14_combout\ & (\iCtlVga|beamX\(8) & !\LessThan1~15_cout\)) # (!\Add6~14_combout\ & ((\iCtlVga|beamX\(8)) # (!\LessThan1~15_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add6~14_combout\,
	datab => \iCtlVga|beamX\(8),
	datad => VCC,
	cin => \LessThan1~15_cout\,
	cout => \LessThan1~17_cout\);

-- Location: LCCOMB_X47_Y37_N26
\LessThan1~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan1~18_combout\ = (\iCtlVga|beamX\(9) & ((\LessThan1~17_cout\) # (!\Add6~16_combout\))) # (!\iCtlVga|beamX\(9) & (\LessThan1~17_cout\ & !\Add6~16_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011111010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(9),
	datad => \Add6~16_combout\,
	cin => \LessThan1~17_cout\,
	combout => \LessThan1~18_combout\);

-- Location: LCCOMB_X46_Y38_N0
\iCtlVga|blank~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|blank~2_combout\ = (!\iCtlVga|cptv\(2) & !\iCtlVga|cptv\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \iCtlVga|cptv\(2),
	datad => \iCtlVga|cptv\(3),
	combout => \iCtlVga|blank~2_combout\);

-- Location: LCCOMB_X46_Y38_N30
\iCtlVga|blank~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|blank~5_combout\ = (\iCtlVga|cptv\(5) & (((\iCtlVga|blank~2_combout\ & !\iCtlVga|cptv\(4))))) # (!\iCtlVga|cptv\(5) & (!\iCtlVga|cptv\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(9),
	datab => \iCtlVga|cptv\(5),
	datac => \iCtlVga|blank~2_combout\,
	datad => \iCtlVga|cptv\(4),
	combout => \iCtlVga|blank~5_combout\);

-- Location: LCCOMB_X47_Y38_N18
\iCtlVga|blank~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|blank~4_combout\ = (!\iCtlVga|cptv\(6) & (!\iCtlVga|cptv\(7) & !\iCtlVga|cptv\(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(6),
	datab => \iCtlVga|cptv\(7),
	datac => \iCtlVga|cptv\(8),
	combout => \iCtlVga|blank~4_combout\);

-- Location: LCCOMB_X47_Y38_N12
\iCtlVga|blank~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|blank~7_combout\ = (\iCtlVga|cptv\(9) & ((\iCtlVga|cptv\(3)) # ((\iCtlVga|cptv\(2)) # (!\iCtlVga|LessThan7~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cptv\(9),
	datab => \iCtlVga|cptv\(3),
	datac => \iCtlVga|cptv\(2),
	datad => \iCtlVga|LessThan7~0_combout\,
	combout => \iCtlVga|blank~7_combout\);

-- Location: LCCOMB_X47_Y36_N4
\iCtlVga|LessThan1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|LessThan1~0_combout\ = (!\iCtlVga|cpth\(4) & (((!\iCtlVga|cpth\(2) & !\iCtlVga|cpth\(1))) # (!\iCtlVga|cpth\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(3),
	datab => \iCtlVga|cpth\(2),
	datac => \iCtlVga|cpth\(1),
	datad => \iCtlVga|cpth\(4),
	combout => \iCtlVga|LessThan1~0_combout\);

-- Location: LCCOMB_X46_Y36_N28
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

-- Location: LCCOMB_X46_Y36_N8
\iCtlVga|blank~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|blank~3_combout\ = (\iCtlVga|cpth\(8) & (\iCtlVga|cpth\(9) & ((\iCtlVga|cpth\(7)) # (!\iCtlVga|LessThan1~1_combout\)))) # (!\iCtlVga|cpth\(8) & (!\iCtlVga|cpth\(9) & ((\iCtlVga|LessThan1~1_combout\) # (!\iCtlVga|cpth\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010110100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|cpth\(8),
	datab => \iCtlVga|cpth\(7),
	datac => \iCtlVga|cpth\(9),
	datad => \iCtlVga|LessThan1~1_combout\,
	combout => \iCtlVga|blank~3_combout\);

-- Location: LCCOMB_X46_Y35_N24
\iCtlVga|blank~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|blank~6_combout\ = (\iCtlVga|blank~7_combout\) # ((\iCtlVga|blank~3_combout\) # ((\iCtlVga|blank~5_combout\ & \iCtlVga|blank~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|blank~5_combout\,
	datab => \iCtlVga|blank~4_combout\,
	datac => \iCtlVga|blank~7_combout\,
	datad => \iCtlVga|blank~3_combout\,
	combout => \iCtlVga|blank~6_combout\);

-- Location: LCCOMB_X47_Y37_N2
\iCtlVga|redComb[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|redComb[0]~1_combout\ = (!\LessThan3~18_combout\ & (\iCtlVga|redComb[0]~0_combout\ & (!\LessThan1~18_combout\ & !\iCtlVga|blank~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan3~18_combout\,
	datab => \iCtlVga|redComb[0]~0_combout\,
	datac => \LessThan1~18_combout\,
	datad => \iCtlVga|blank~6_combout\,
	combout => \iCtlVga|redComb[0]~1_combout\);

-- Location: LCCOMB_X47_Y37_N28
\iCtlVga|rOut[0]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|rOut[0]~feeder_combout\ = \iCtlVga|redComb[0]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|redComb[0]~1_combout\,
	combout => \iCtlVga|rOut[0]~feeder_combout\);

-- Location: FF_X47_Y37_N29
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

-- Location: LCCOMB_X47_Y37_N30
\iCtlVga|rOut[1]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|rOut[1]~feeder_combout\ = \iCtlVga|redComb[0]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|redComb[0]~1_combout\,
	combout => \iCtlVga|rOut[1]~feeder_combout\);

-- Location: FF_X47_Y37_N31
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

-- Location: LCCOMB_X47_Y37_N4
\iCtlVga|rOut[2]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|rOut[2]~feeder_combout\ = \iCtlVga|redComb[0]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|redComb[0]~1_combout\,
	combout => \iCtlVga|rOut[2]~feeder_combout\);

-- Location: FF_X47_Y37_N5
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

-- Location: LCCOMB_X47_Y37_N6
\iCtlVga|rOut[3]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|rOut[3]~feeder_combout\ = \iCtlVga|redComb[0]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \iCtlVga|redComb[0]~1_combout\,
	combout => \iCtlVga|rOut[3]~feeder_combout\);

-- Location: FF_X47_Y37_N7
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

-- Location: LCCOMB_X44_Y42_N4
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

-- Location: FF_X44_Y42_N5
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

-- Location: LCCOMB_X44_Y42_N0
\UUT_accel|Selector1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector1~0_combout\ = ((\UUT_accel|iacc|currentState.stIDLE~q\ & \UUT_accel|currentState.WST01~q\)) # (!\UUT_accel|currentState.ST01~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.ST01~q\,
	datab => \UUT_accel|iacc|currentState.stIDLE~q\,
	datad => \UUT_accel|currentState.WST01~q\,
	combout => \UUT_accel|Selector1~0_combout\);

-- Location: FF_X44_Y42_N29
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

-- Location: LCCOMB_X44_Y42_N28
\UUT_accel|Selector2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector2~0_combout\ = (!\UUT_accel|iacc|currentState.stIDLE~q\ & \UUT_accel|currentState.WST01~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|currentState.stIDLE~q\,
	datac => \UUT_accel|currentState.WST01~q\,
	combout => \UUT_accel|Selector2~0_combout\);

-- Location: LCCOMB_X44_Y42_N14
\UUT_accel|currentState.ST02~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|currentState.ST02~feeder_combout\ = \UUT_accel|Selector2~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|Selector2~0_combout\,
	combout => \UUT_accel|currentState.ST02~feeder_combout\);

-- Location: FF_X44_Y42_N15
\UUT_accel|currentState.ST02\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|currentState.ST02~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|currentState.ST02~q\);

-- Location: LCCOMB_X45_Y42_N8
\UUT_accel|Selector9~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector9~0_combout\ = (\UUT_accel|currentState.ST05~q\) # ((\UUT_accel|currentState.WST05~q\ & \UUT_accel|iacc|currentState.stIDLE~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.WST05~q\,
	datac => \UUT_accel|currentState.ST05~q\,
	datad => \UUT_accel|iacc|currentState.stIDLE~q\,
	combout => \UUT_accel|Selector9~0_combout\);

-- Location: FF_X45_Y42_N7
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

-- Location: LCCOMB_X45_Y42_N24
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

-- Location: FF_X44_Y42_N1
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

-- Location: LCCOMB_X45_Y42_N18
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

-- Location: FF_X45_Y42_N19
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

-- Location: LCCOMB_X45_Y42_N28
\UUT_accel|Selector12~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector12~0_combout\ = (!\UUT_accel|iacc|currentState.stIDLE~q\ & \UUT_accel|currentState.WST06~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|currentState.stIDLE~q\,
	datad => \UUT_accel|currentState.WST06~q\,
	combout => \UUT_accel|Selector12~0_combout\);

-- Location: LCCOMB_X44_Y42_N12
\UUT_accel|currentState.ST07~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|currentState.ST07~feeder_combout\ = \UUT_accel|Selector12~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|Selector12~0_combout\,
	combout => \UUT_accel|currentState.ST07~feeder_combout\);

-- Location: FF_X44_Y42_N13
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

-- Location: LCCOMB_X45_Y42_N22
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

-- Location: FF_X45_Y42_N23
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

-- Location: LCCOMB_X45_Y42_N2
\UUT_accel|Selector14~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector14~0_combout\ = (\UUT_accel|currentState.WST07~q\ & !\UUT_accel|iacc|currentState.stIDLE~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|currentState.WST07~q\,
	datad => \UUT_accel|iacc|currentState.stIDLE~q\,
	combout => \UUT_accel|Selector14~0_combout\);

-- Location: LCCOMB_X45_Y42_N10
\UUT_accel|currentState.ST08~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|currentState.ST08~feeder_combout\ = \UUT_accel|Selector14~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|Selector14~0_combout\,
	combout => \UUT_accel|currentState.ST08~feeder_combout\);

-- Location: FF_X45_Y42_N11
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

-- Location: LCCOMB_X45_Y42_N16
\UUT_accel|Selector15~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector15~0_combout\ = (\UUT_accel|currentState.ST08~q\) # ((\UUT_accel|currentState.WST08~q\ & \UUT_accel|iacc|currentState.stIDLE~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.WST08~q\,
	datac => \UUT_accel|iacc|currentState.stIDLE~q\,
	datad => \UUT_accel|currentState.ST08~q\,
	combout => \UUT_accel|Selector15~0_combout\);

-- Location: FF_X45_Y42_N27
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

-- Location: LCCOMB_X44_Y42_N30
\UUT_accel|Selector3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector3~0_combout\ = (\UUT_accel|currentState.ST02~q\) # ((\UUT_accel|iacc|currentState.stIDLE~q\ & \UUT_accel|currentState.WST02~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|currentState.stIDLE~q\,
	datac => \UUT_accel|currentState.ST02~q\,
	datad => \UUT_accel|currentState.WST02~q\,
	combout => \UUT_accel|Selector3~0_combout\);

-- Location: FF_X45_Y42_N25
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

-- Location: LCCOMB_X45_Y42_N26
\UUT_accel|Selector4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector4~0_combout\ = (\UUT_accel|currentState.ST03~q\ & (((\UUT_accel|currentState.WST08~q\) # (\UUT_accel|currentState.WST02~q\)))) # (!\UUT_accel|currentState.ST03~q\ & (!\UUT_accel|iacc|currentState.stIDLE~q\ & 
-- ((\UUT_accel|currentState.WST08~q\) # (\UUT_accel|currentState.WST02~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.ST03~q\,
	datab => \UUT_accel|iacc|currentState.stIDLE~q\,
	datac => \UUT_accel|currentState.WST08~q\,
	datad => \UUT_accel|currentState.WST02~q\,
	combout => \UUT_accel|Selector4~0_combout\);

-- Location: LCCOMB_X44_Y42_N6
\UUT_accel|currentState.ST03~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|currentState.ST03~feeder_combout\ = \UUT_accel|Selector4~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|Selector4~0_combout\,
	combout => \UUT_accel|currentState.ST03~feeder_combout\);

-- Location: FF_X44_Y42_N7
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

-- Location: LCCOMB_X45_Y42_N14
\UUT_accel|Selector5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector5~0_combout\ = (\UUT_accel|currentState.ST03~q\) # ((\UUT_accel|currentState.WST03~q\ & \UUT_accel|iacc|currentState.stIDLE~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.ST03~q\,
	datac => \UUT_accel|currentState.WST03~q\,
	datad => \UUT_accel|iacc|currentState.stIDLE~q\,
	combout => \UUT_accel|Selector5~0_combout\);

-- Location: FF_X45_Y42_N15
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

-- Location: LCCOMB_X45_Y42_N12
\UUT_accel|Selector6~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector6~0_combout\ = (\UUT_accel|currentState.WST03~q\ & !\UUT_accel|iacc|currentState.stIDLE~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|currentState.WST03~q\,
	datad => \UUT_accel|iacc|currentState.stIDLE~q\,
	combout => \UUT_accel|Selector6~0_combout\);

-- Location: LCCOMB_X44_Y42_N22
\UUT_accel|currentState.ST04~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|currentState.ST04~feeder_combout\ = \UUT_accel|Selector6~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|Selector6~0_combout\,
	combout => \UUT_accel|currentState.ST04~feeder_combout\);

-- Location: FF_X44_Y42_N23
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

-- Location: LCCOMB_X45_Y42_N4
\UUT_accel|Selector7~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector7~0_combout\ = (\UUT_accel|currentState.ST04~q\) # ((\UUT_accel|currentState.WST04~q\ & \UUT_accel|iacc|currentState.stIDLE~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|currentState.ST04~q\,
	datac => \UUT_accel|currentState.WST04~q\,
	datad => \UUT_accel|iacc|currentState.stIDLE~q\,
	combout => \UUT_accel|Selector7~0_combout\);

-- Location: FF_X45_Y42_N5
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

-- Location: LCCOMB_X45_Y42_N30
\UUT_accel|Selector8~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|Selector8~0_combout\ = (\UUT_accel|currentState.WST04~q\ & !\UUT_accel|iacc|currentState.stIDLE~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|currentState.WST04~q\,
	datad => \UUT_accel|iacc|currentState.stIDLE~q\,
	combout => \UUT_accel|Selector8~0_combout\);

-- Location: FF_X45_Y42_N9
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

-- Location: LCCOMB_X45_Y42_N6
\UUT_accel|WideOr0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|WideOr0~0_combout\ = (!\UUT_accel|currentState.ST05~q\ & !\UUT_accel|currentState.ST08~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|currentState.ST05~q\,
	datad => \UUT_accel|currentState.ST08~q\,
	combout => \UUT_accel|WideOr0~0_combout\);

-- Location: LCCOMB_X44_Y42_N18
\UUT_accel|address[1]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|address[1]~0_combout\ = (\UUT_accel|currentState.ST04~q\) # (\UUT_accel|currentState.ST03~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|currentState.ST04~q\,
	datad => \UUT_accel|currentState.ST03~q\,
	combout => \UUT_accel|address[1]~0_combout\);

-- Location: LCCOMB_X44_Y42_N10
\UUT_accel|iacc|address_mux~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|address_mux~0_combout\ = (\UUT_accel|currentState.ST07~q\) # ((\UUT_accel|currentState.ST06~q\) # ((\UUT_accel|address[1]~0_combout\) # (!\UUT_accel|currentState.ST01~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.ST07~q\,
	datab => \UUT_accel|currentState.ST06~q\,
	datac => \UUT_accel|currentState.ST01~q\,
	datad => \UUT_accel|address[1]~0_combout\,
	combout => \UUT_accel|iacc|address_mux~0_combout\);

-- Location: LCCOMB_X45_Y42_N0
\UUT_accel|iacc|Selector0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector0~0_combout\ = (!\UUT_accel|currentState.ST02~q\ & (!\UUT_accel|iacc|currentState.stIDLE~q\ & (\UUT_accel|WideOr0~0_combout\ & !\UUT_accel|iacc|address_mux~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.ST02~q\,
	datab => \UUT_accel|iacc|currentState.stIDLE~q\,
	datac => \UUT_accel|WideOr0~0_combout\,
	datad => \UUT_accel|iacc|address_mux~0_combout\,
	combout => \UUT_accel|iacc|Selector0~0_combout\);

-- Location: LCCOMB_X49_Y42_N10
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

-- Location: LCCOMB_X47_Y42_N0
\UUT_accel|iacc|cpt1Mhz_reg[0]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|cpt1Mhz_reg[0]~8_combout\ = \UUT_accel|iacc|cpt1Mhz_reg\(0) $ (VCC)
-- \UUT_accel|iacc|cpt1Mhz_reg[0]~9\ = CARRY(\UUT_accel|iacc|cpt1Mhz_reg\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|cpt1Mhz_reg\(0),
	datad => VCC,
	combout => \UUT_accel|iacc|cpt1Mhz_reg[0]~8_combout\,
	cout => \UUT_accel|iacc|cpt1Mhz_reg[0]~9\);

-- Location: FF_X47_Y42_N1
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

-- Location: LCCOMB_X47_Y42_N2
\UUT_accel|iacc|cpt1Mhz_reg[1]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|cpt1Mhz_reg[1]~10_combout\ = (\UUT_accel|iacc|cpt1Mhz_reg\(1) & (!\UUT_accel|iacc|cpt1Mhz_reg[0]~9\)) # (!\UUT_accel|iacc|cpt1Mhz_reg\(1) & ((\UUT_accel|iacc|cpt1Mhz_reg[0]~9\) # (GND)))
-- \UUT_accel|iacc|cpt1Mhz_reg[1]~11\ = CARRY((!\UUT_accel|iacc|cpt1Mhz_reg[0]~9\) # (!\UUT_accel|iacc|cpt1Mhz_reg\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|cpt1Mhz_reg\(1),
	datad => VCC,
	cin => \UUT_accel|iacc|cpt1Mhz_reg[0]~9\,
	combout => \UUT_accel|iacc|cpt1Mhz_reg[1]~10_combout\,
	cout => \UUT_accel|iacc|cpt1Mhz_reg[1]~11\);

-- Location: FF_X47_Y42_N3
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

-- Location: LCCOMB_X47_Y42_N4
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

-- Location: FF_X47_Y42_N5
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

-- Location: LCCOMB_X47_Y42_N6
\UUT_accel|iacc|cpt1Mhz_reg[3]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|cpt1Mhz_reg[3]~14_combout\ = (\UUT_accel|iacc|cpt1Mhz_reg\(3) & (!\UUT_accel|iacc|cpt1Mhz_reg[2]~13\)) # (!\UUT_accel|iacc|cpt1Mhz_reg\(3) & ((\UUT_accel|iacc|cpt1Mhz_reg[2]~13\) # (GND)))
-- \UUT_accel|iacc|cpt1Mhz_reg[3]~15\ = CARRY((!\UUT_accel|iacc|cpt1Mhz_reg[2]~13\) # (!\UUT_accel|iacc|cpt1Mhz_reg\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|cpt1Mhz_reg\(3),
	datad => VCC,
	cin => \UUT_accel|iacc|cpt1Mhz_reg[2]~13\,
	combout => \UUT_accel|iacc|cpt1Mhz_reg[3]~14_combout\,
	cout => \UUT_accel|iacc|cpt1Mhz_reg[3]~15\);

-- Location: FF_X47_Y42_N7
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

-- Location: LCCOMB_X47_Y42_N8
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

-- Location: FF_X47_Y42_N9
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

-- Location: LCCOMB_X47_Y42_N10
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

-- Location: FF_X47_Y42_N11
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

-- Location: LCCOMB_X47_Y42_N12
\UUT_accel|iacc|cpt1Mhz_reg[6]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|cpt1Mhz_reg[6]~20_combout\ = (\UUT_accel|iacc|cpt1Mhz_reg\(6) & (\UUT_accel|iacc|cpt1Mhz_reg[5]~19\ $ (GND))) # (!\UUT_accel|iacc|cpt1Mhz_reg\(6) & (!\UUT_accel|iacc|cpt1Mhz_reg[5]~19\ & VCC))
-- \UUT_accel|iacc|cpt1Mhz_reg[6]~21\ = CARRY((\UUT_accel|iacc|cpt1Mhz_reg\(6) & !\UUT_accel|iacc|cpt1Mhz_reg[5]~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|cpt1Mhz_reg\(6),
	datad => VCC,
	cin => \UUT_accel|iacc|cpt1Mhz_reg[5]~19\,
	combout => \UUT_accel|iacc|cpt1Mhz_reg[6]~20_combout\,
	cout => \UUT_accel|iacc|cpt1Mhz_reg[6]~21\);

-- Location: FF_X47_Y42_N13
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

-- Location: LCCOMB_X47_Y42_N14
\UUT_accel|iacc|cpt1Mhz_reg[7]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|cpt1Mhz_reg[7]~22_combout\ = \UUT_accel|iacc|cpt1Mhz_reg\(7) $ (\UUT_accel|iacc|cpt1Mhz_reg[6]~21\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|cpt1Mhz_reg\(7),
	cin => \UUT_accel|iacc|cpt1Mhz_reg[6]~21\,
	combout => \UUT_accel|iacc|cpt1Mhz_reg[7]~22_combout\);

-- Location: FF_X47_Y42_N15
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

-- Location: LCCOMB_X47_Y42_N30
\UUT_accel|iacc|LessThan0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|LessThan0~1_combout\ = (\UUT_accel|iacc|cpt1Mhz_reg\(4) & \UUT_accel|iacc|cpt1Mhz_reg\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|iacc|cpt1Mhz_reg\(4),
	datad => \UUT_accel|iacc|cpt1Mhz_reg\(5),
	combout => \UUT_accel|iacc|LessThan0~1_combout\);

-- Location: LCCOMB_X47_Y42_N24
\UUT_accel|iacc|LessThan0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|LessThan0~0_combout\ = (\UUT_accel|iacc|cpt1Mhz_reg\(3)) # ((\UUT_accel|iacc|cpt1Mhz_reg\(2)) # ((\UUT_accel|iacc|cpt1Mhz_reg\(1) & \UUT_accel|iacc|cpt1Mhz_reg\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|cpt1Mhz_reg\(3),
	datab => \UUT_accel|iacc|cpt1Mhz_reg\(1),
	datac => \UUT_accel|iacc|cpt1Mhz_reg\(2),
	datad => \UUT_accel|iacc|cpt1Mhz_reg\(0),
	combout => \UUT_accel|iacc|LessThan0~0_combout\);

-- Location: LCCOMB_X47_Y42_N16
\UUT_accel|iacc|LessThan0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|LessThan0~2_combout\ = (\UUT_accel|iacc|cpt1Mhz_reg\(6)) # ((\UUT_accel|iacc|cpt1Mhz_reg\(7)) # ((\UUT_accel|iacc|LessThan0~1_combout\ & \UUT_accel|iacc|LessThan0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|cpt1Mhz_reg\(6),
	datab => \UUT_accel|iacc|cpt1Mhz_reg\(7),
	datac => \UUT_accel|iacc|LessThan0~1_combout\,
	datad => \UUT_accel|iacc|LessThan0~0_combout\,
	combout => \UUT_accel|iacc|LessThan0~2_combout\);

-- Location: FF_X49_Y42_N11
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

-- Location: LCCOMB_X49_Y42_N8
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

-- Location: FF_X49_Y42_N9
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

-- Location: LCCOMB_X46_Y42_N14
\UUT_accel|iacc|currentState.st26~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st26~feeder_combout\ = \UUT_accel|iacc|currentState.st25~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|iacc|currentState.st25~q\,
	combout => \UUT_accel|iacc|currentState.st26~feeder_combout\);

-- Location: FF_X46_Y42_N15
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

-- Location: LCCOMB_X47_Y42_N28
\UUT_accel|iacc|currentState.st27~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st27~feeder_combout\ = \UUT_accel|iacc|currentState.st26~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st26~q\,
	combout => \UUT_accel|iacc|currentState.st27~feeder_combout\);

-- Location: FF_X47_Y42_N29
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

-- Location: FF_X46_Y39_N9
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

-- Location: LCCOMB_X46_Y42_N10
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

-- Location: FF_X46_Y42_N11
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

-- Location: LCCOMB_X49_Y42_N16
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

-- Location: FF_X49_Y42_N17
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

-- Location: LCCOMB_X47_Y39_N20
\UUT_accel|iacc|currentState.st31~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st31~feeder_combout\ = \UUT_accel|iacc|currentState.st30~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st30~q\,
	combout => \UUT_accel|iacc|currentState.st31~feeder_combout\);

-- Location: FF_X47_Y39_N21
\UUT_accel|iacc|currentState.st31\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st31~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st31~q\);

-- Location: LCCOMB_X47_Y42_N26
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

-- Location: FF_X47_Y42_N27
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

-- Location: LCCOMB_X47_Y39_N8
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

-- Location: FF_X47_Y39_N9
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

-- Location: LCCOMB_X46_Y42_N12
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

-- Location: FF_X46_Y42_N13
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

-- Location: LCCOMB_X46_Y42_N22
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

-- Location: FF_X46_Y42_N23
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

-- Location: LCCOMB_X45_Y42_N20
\UUT_accel|iacc|Selector0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector0~1_combout\ = (!\UUT_accel|iacc|Selector0~0_combout\ & ((!\UUT_accel|iacc|LessThan0~2_combout\) # (!\UUT_accel|iacc|currentState.st35~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|Selector0~0_combout\,
	datac => \UUT_accel|iacc|currentState.st35~q\,
	datad => \UUT_accel|iacc|LessThan0~2_combout\,
	combout => \UUT_accel|iacc|Selector0~1_combout\);

-- Location: FF_X45_Y42_N21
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

-- Location: LCCOMB_X44_Y42_N2
\UUT_accel|iacc|address_reg[7]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|address_reg[7]~0_combout\ = (!\UUT_accel|iacc|currentState.stIDLE~q\ & (((\UUT_accel|currentState.ST02~q\) # (\UUT_accel|iacc|address_mux~0_combout\)) # (!\UUT_accel|WideOr0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|WideOr0~0_combout\,
	datab => \UUT_accel|iacc|currentState.stIDLE~q\,
	datac => \UUT_accel|currentState.ST02~q\,
	datad => \UUT_accel|iacc|address_mux~0_combout\,
	combout => \UUT_accel|iacc|address_reg[7]~0_combout\);

-- Location: LCCOMB_X44_Y42_N8
\UUT_accel|iacc|Selector1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector1~0_combout\ = (\UUT_accel|iacc|address_reg[7]~0_combout\) # ((\UUT_accel|iacc|currentState.stIDLE~q\ & (!\UUT_accel|iacc|LessThan0~2_combout\ & \UUT_accel|iacc|currentState.st00~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.stIDLE~q\,
	datab => \UUT_accel|iacc|LessThan0~2_combout\,
	datac => \UUT_accel|iacc|currentState.st00~q\,
	datad => \UUT_accel|iacc|address_reg[7]~0_combout\,
	combout => \UUT_accel|iacc|Selector1~0_combout\);

-- Location: FF_X44_Y42_N9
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

-- Location: LCCOMB_X49_Y42_N24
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

-- Location: FF_X49_Y42_N25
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

-- Location: LCCOMB_X49_Y42_N18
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

-- Location: FF_X49_Y42_N19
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

-- Location: LCCOMB_X47_Y42_N22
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

-- Location: FF_X47_Y42_N23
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

-- Location: LCCOMB_X47_Y42_N20
\UUT_accel|iacc|currentState.st04~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st04~feeder_combout\ = \UUT_accel|iacc|currentState.st03~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|iacc|currentState.st03~q\,
	combout => \UUT_accel|iacc|currentState.st04~feeder_combout\);

-- Location: FF_X47_Y42_N21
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

-- Location: FF_X46_Y42_N25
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

-- Location: LCCOMB_X46_Y42_N16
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

-- Location: FF_X46_Y42_N17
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

-- Location: LCCOMB_X46_Y42_N26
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

-- Location: FF_X46_Y42_N27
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

-- Location: FF_X46_Y42_N3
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

-- Location: LCCOMB_X46_Y42_N4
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

-- Location: FF_X46_Y42_N5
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

-- Location: FF_X46_Y42_N7
\UUT_accel|iacc|currentState.st10\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|iacc|currentState.st09~q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st10~q\);

-- Location: LCCOMB_X49_Y42_N6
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

-- Location: FF_X49_Y42_N7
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

-- Location: LCCOMB_X49_Y42_N12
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

-- Location: FF_X49_Y42_N13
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

-- Location: LCCOMB_X46_Y42_N8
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

-- Location: FF_X46_Y42_N9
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

-- Location: FF_X46_Y42_N19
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

-- Location: LCCOMB_X46_Y42_N28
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

-- Location: FF_X46_Y42_N29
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

-- Location: LCCOMB_X46_Y42_N0
\UUT_accel|iacc|currentState.st16~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st16~feeder_combout\ = \UUT_accel|iacc|currentState.st15~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st15~q\,
	combout => \UUT_accel|iacc|currentState.st16~feeder_combout\);

-- Location: FF_X46_Y42_N1
\UUT_accel|iacc|currentState.st16\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|currentState.st16~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \UUT_accel|iacc|LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|currentState.st16~q\);

-- Location: LCCOMB_X49_Y42_N14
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

-- Location: FF_X49_Y42_N15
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

-- Location: FF_X49_Y42_N5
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

-- Location: LCCOMB_X46_Y42_N30
\UUT_accel|iacc|currentState.st19~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st19~feeder_combout\ = \UUT_accel|iacc|currentState.st18~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|iacc|currentState.st18~q\,
	combout => \UUT_accel|iacc|currentState.st19~feeder_combout\);

-- Location: FF_X46_Y42_N31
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

-- Location: LCCOMB_X49_Y42_N26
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

-- Location: FF_X49_Y42_N27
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

-- Location: LCCOMB_X47_Y39_N6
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

-- Location: FF_X47_Y39_N7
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

-- Location: LCCOMB_X49_Y42_N20
\UUT_accel|iacc|currentState.st22~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st22~feeder_combout\ = \UUT_accel|iacc|currentState.st21~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st21~q\,
	combout => \UUT_accel|iacc|currentState.st22~feeder_combout\);

-- Location: FF_X49_Y42_N21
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

-- Location: LCCOMB_X47_Y42_N18
\UUT_accel|iacc|currentState.st23~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|currentState.st23~feeder_combout\ = \UUT_accel|iacc|currentState.st22~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|iacc|currentState.st22~q\,
	combout => \UUT_accel|iacc|currentState.st23~feeder_combout\);

-- Location: FF_X47_Y42_N19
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

-- Location: LCCOMB_X44_Y37_N8
\UUT_accel|iacc|result_mux[5]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|result_mux[5]~4_combout\ = (\UUT_accel|iacc|currentState.st23~q\ & (\SPI_DI~input_o\)) # (!\UUT_accel|iacc|currentState.st23~q\ & ((\UUT_accel|iacc|result_reg[5]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SPI_DI~input_o\,
	datac => \UUT_accel|iacc|result_reg[5]~reg0_q\,
	datad => \UUT_accel|iacc|currentState.st23~q\,
	combout => \UUT_accel|iacc|result_mux[5]~4_combout\);

-- Location: FF_X44_Y37_N9
\UUT_accel|iacc|result_reg[5]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|result_mux[5]~4_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|result_reg[5]~reg0_q\);

-- Location: CLKCTRL_G14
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

-- Location: LCCOMB_X45_Y34_N22
\UUT_accel|resX1[5]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX1\(5) = (GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[5]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & (\UUT_accel|resX1\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(5),
	datac => \UUT_accel|iacc|result_reg[5]~reg0_q\,
	datad => \UUT_accel|Selector6~0clkctrl_outclk\,
	combout => \UUT_accel|resX1\(5));

-- Location: LCCOMB_X46_Y37_N6
\UUT_accel|iacc|result_mux[4]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|result_mux[4]~5_combout\ = (\UUT_accel|iacc|currentState.st25~q\ & (\SPI_DI~input_o\)) # (!\UUT_accel|iacc|currentState.st25~q\ & ((\UUT_accel|iacc|result_reg[4]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SPI_DI~input_o\,
	datac => \UUT_accel|iacc|result_reg[4]~reg0_q\,
	datad => \UUT_accel|iacc|currentState.st25~q\,
	combout => \UUT_accel|iacc|result_mux[4]~5_combout\);

-- Location: FF_X46_Y37_N7
\UUT_accel|iacc|result_reg[4]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|result_mux[4]~5_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|result_reg[4]~reg0_q\);

-- Location: LCCOMB_X45_Y34_N28
\UUT_accel|resX1[4]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX1\(4) = (GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[4]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & (\UUT_accel|resX1\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resX1\(4),
	datac => \UUT_accel|iacc|result_reg[4]~reg0_q\,
	datad => \UUT_accel|Selector6~0clkctrl_outclk\,
	combout => \UUT_accel|resX1\(4));

-- Location: LCCOMB_X44_Y34_N26
\UUT_accel|iacc|result_mux[3]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|result_mux[3]~6_combout\ = (\UUT_accel|iacc|currentState.st27~q\ & ((\SPI_DI~input_o\))) # (!\UUT_accel|iacc|currentState.st27~q\ & (\UUT_accel|iacc|result_reg[3]~reg0_q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st27~q\,
	datac => \UUT_accel|iacc|result_reg[3]~reg0_q\,
	datad => \SPI_DI~input_o\,
	combout => \UUT_accel|iacc|result_mux[3]~6_combout\);

-- Location: FF_X44_Y34_N27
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

-- Location: LCCOMB_X45_Y34_N30
\UUT_accel|resX1[3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX1\(3) = (GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[3]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & (\UUT_accel|resX1\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(3),
	datab => \UUT_accel|iacc|result_reg[3]~reg0_q\,
	datad => \UUT_accel|Selector6~0clkctrl_outclk\,
	combout => \UUT_accel|resX1\(3));

-- Location: LCCOMB_X44_Y34_N0
\UUT_accel|iacc|result_mux[2]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|result_mux[2]~7_combout\ = (\UUT_accel|iacc|currentState.st29~q\ & (\SPI_DI~input_o\)) # (!\UUT_accel|iacc|currentState.st29~q\ & ((\UUT_accel|iacc|result_reg[2]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SPI_DI~input_o\,
	datac => \UUT_accel|iacc|result_reg[2]~reg0_q\,
	datad => \UUT_accel|iacc|currentState.st29~q\,
	combout => \UUT_accel|iacc|result_mux[2]~7_combout\);

-- Location: FF_X44_Y34_N1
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

-- Location: LCCOMB_X45_Y34_N24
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

-- Location: LCCOMB_X44_Y34_N28
\UUT_accel|iacc|result_mux[1]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|result_mux[1]~0_combout\ = (\UUT_accel|iacc|currentState.st31~q\ & (\SPI_DI~input_o\)) # (!\UUT_accel|iacc|currentState.st31~q\ & ((\UUT_accel|iacc|result_reg[1]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SPI_DI~input_o\,
	datac => \UUT_accel|iacc|result_reg[1]~reg0_q\,
	datad => \UUT_accel|iacc|currentState.st31~q\,
	combout => \UUT_accel|iacc|result_mux[1]~0_combout\);

-- Location: FF_X44_Y34_N29
\UUT_accel|iacc|result_reg[1]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|result_mux[1]~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|result_reg[1]~reg0_q\);

-- Location: LCCOMB_X44_Y34_N6
\UUT_accel|resX1[1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX1\(1) = (GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[1]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & (\UUT_accel|resX1\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(1),
	datac => \UUT_accel|Selector6~0clkctrl_outclk\,
	datad => \UUT_accel|iacc|result_reg[1]~reg0_q\,
	combout => \UUT_accel|resX1\(1));

-- Location: LCCOMB_X46_Y34_N30
\UUT_accel|iacc|result_mux[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|result_mux[0]~1_combout\ = (\UUT_accel|iacc|currentState.st33~q\ & (\SPI_DI~input_o\)) # (!\UUT_accel|iacc|currentState.st33~q\ & ((\UUT_accel|iacc|result_reg[0]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SPI_DI~input_o\,
	datab => \UUT_accel|iacc|result_reg[0]~reg0_q\,
	datad => \UUT_accel|iacc|currentState.st33~q\,
	combout => \UUT_accel|iacc|result_mux[0]~1_combout\);

-- Location: FF_X45_Y34_N1
\UUT_accel|iacc|result_reg[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	asdata => \UUT_accel|iacc|result_mux[0]~1_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|result_reg[0]~reg0_q\);

-- Location: LCCOMB_X45_Y34_N26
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

-- Location: LCCOMB_X45_Y34_N2
\Add3~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add3~1_cout\ = CARRY(!\UUT_accel|resX1\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(0),
	datad => VCC,
	cout => \Add3~1_cout\);

-- Location: LCCOMB_X45_Y34_N4
\Add3~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add3~2_combout\ = (\UUT_accel|resX1\(1) & ((\Add3~1_cout\) # (GND))) # (!\UUT_accel|resX1\(1) & (!\Add3~1_cout\))
-- \Add3~3\ = CARRY((\UUT_accel|resX1\(1)) # (!\Add3~1_cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resX1\(1),
	datad => VCC,
	cin => \Add3~1_cout\,
	combout => \Add3~2_combout\,
	cout => \Add3~3\);

-- Location: LCCOMB_X45_Y34_N6
\Add3~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add3~4_combout\ = (\UUT_accel|resX1\(2) & (!\Add3~3\ & VCC)) # (!\UUT_accel|resX1\(2) & (\Add3~3\ $ (GND)))
-- \Add3~5\ = CARRY((!\UUT_accel|resX1\(2) & !\Add3~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resX1\(2),
	datad => VCC,
	cin => \Add3~3\,
	combout => \Add3~4_combout\,
	cout => \Add3~5\);

-- Location: LCCOMB_X45_Y34_N8
\Add3~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add3~6_combout\ = (\UUT_accel|resX1\(3) & ((\Add3~5\) # (GND))) # (!\UUT_accel|resX1\(3) & (!\Add3~5\))
-- \Add3~7\ = CARRY((\UUT_accel|resX1\(3)) # (!\Add3~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(3),
	datad => VCC,
	cin => \Add3~5\,
	combout => \Add3~6_combout\,
	cout => \Add3~7\);

-- Location: LCCOMB_X45_Y34_N10
\Add3~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add3~8_combout\ = (\UUT_accel|resX1\(4) & (!\Add3~7\ & VCC)) # (!\UUT_accel|resX1\(4) & (\Add3~7\ $ (GND)))
-- \Add3~9\ = CARRY((!\UUT_accel|resX1\(4) & !\Add3~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resX1\(4),
	datad => VCC,
	cin => \Add3~7\,
	combout => \Add3~8_combout\,
	cout => \Add3~9\);

-- Location: LCCOMB_X45_Y34_N12
\Add3~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add3~10_combout\ = (\UUT_accel|resX1\(5) & ((\Add3~9\) # (GND))) # (!\UUT_accel|resX1\(5) & (!\Add3~9\))
-- \Add3~11\ = CARRY((\UUT_accel|resX1\(5)) # (!\Add3~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(5),
	datad => VCC,
	cin => \Add3~9\,
	combout => \Add3~10_combout\,
	cout => \Add3~11\);

-- Location: LCCOMB_X46_Y35_N8
\Equal36~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal36~0_combout\ = \iCtlVga|beamX\(4) $ (\Add3~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(4),
	datac => \Add3~8_combout\,
	combout => \Equal36~0_combout\);

-- Location: LCCOMB_X46_Y35_N2
\gin~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~10_combout\ = (\iCtlVga|beamX\(3) & (\Add3~6_combout\ & (\iCtlVga|beamX\(2) $ (!\Add3~4_combout\)))) # (!\iCtlVga|beamX\(3) & (!\Add3~6_combout\ & (\iCtlVga|beamX\(2) $ (!\Add3~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(3),
	datab => \iCtlVga|beamX\(2),
	datac => \Add3~4_combout\,
	datad => \Add3~6_combout\,
	combout => \gin~10_combout\);

-- Location: LCCOMB_X46_Y35_N10
\gin~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~11_combout\ = (!\Equal36~0_combout\ & (\gin~10_combout\ & (\iCtlVga|beamX\(5) $ (!\Add3~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(5),
	datab => \Add3~10_combout\,
	datac => \Equal36~0_combout\,
	datad => \gin~10_combout\,
	combout => \gin~11_combout\);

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

-- Location: LCCOMB_X46_Y38_N4
\iCtlVga|greenComb[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|greenComb[0]~0_combout\ = (!\shoot~input_o\ & (\iCtlVga|beamY\(7) & (\iCtlVga|beamY\(6) & !\iCtlVga|beamY\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \shoot~input_o\,
	datab => \iCtlVga|beamY\(7),
	datac => \iCtlVga|beamY\(6),
	datad => \iCtlVga|beamY\(9),
	combout => \iCtlVga|greenComb[0]~0_combout\);

-- Location: LCCOMB_X45_Y38_N30
\iCtlVga|greenComb[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|greenComb[0]~1_combout\ = (\iCtlVga|beamY\(4)) # ((\iCtlVga|beamY\(5) & ((\iCtlVga|beamY\(0)) # (\iCtlVga|beamY\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(0),
	datab => \iCtlVga|beamY\(1),
	datac => \iCtlVga|beamY\(4),
	datad => \iCtlVga|beamY\(5),
	combout => \iCtlVga|greenComb[0]~1_combout\);

-- Location: LCCOMB_X45_Y38_N8
\iCtlVga|greenComb[0]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|greenComb[0]~2_combout\ = (\iCtlVga|greenComb[0]~1_combout\ & (((!\iCtlVga|beamY\(5))))) # (!\iCtlVga|greenComb[0]~1_combout\ & ((\iCtlVga|beamY\(2) & (\iCtlVga|beamY\(3) & !\iCtlVga|beamY\(5))) # (!\iCtlVga|beamY\(2) & (!\iCtlVga|beamY\(3) & 
-- \iCtlVga|beamY\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000111101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|greenComb[0]~1_combout\,
	datab => \iCtlVga|beamY\(2),
	datac => \iCtlVga|beamY\(3),
	datad => \iCtlVga|beamY\(5),
	combout => \iCtlVga|greenComb[0]~2_combout\);

-- Location: LCCOMB_X46_Y35_N28
\iCtlVga|greenComb[0]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|greenComb[0]~3_combout\ = (\iCtlVga|beamY\(8) & (\iCtlVga|greenComb[0]~0_combout\ & \iCtlVga|greenComb[0]~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(8),
	datab => \iCtlVga|greenComb[0]~0_combout\,
	datad => \iCtlVga|greenComb[0]~2_combout\,
	combout => \iCtlVga|greenComb[0]~3_combout\);

-- Location: CLKCTRL_G13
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

-- Location: LCCOMB_X43_Y34_N28
\UUT_accel|resX2[1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX2\(1) = (GLOBAL(\UUT_accel|Selector8~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[1]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector8~0clkctrl_outclk\) & (\UUT_accel|resX2\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resX2\(1),
	datac => \UUT_accel|iacc|result_reg[1]~reg0_q\,
	datad => \UUT_accel|Selector8~0clkctrl_outclk\,
	combout => \UUT_accel|resX2\(1));

-- Location: LCCOMB_X45_Y35_N28
\UUT_accel|resX2[0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX2\(0) = (GLOBAL(\UUT_accel|Selector8~0clkctrl_outclk\) & (\UUT_accel|iacc|result_reg[0]~reg0_q\)) # (!GLOBAL(\UUT_accel|Selector8~0clkctrl_outclk\) & ((\UUT_accel|resX2\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|result_reg[0]~reg0_q\,
	datac => \UUT_accel|resX2\(0),
	datad => \UUT_accel|Selector8~0clkctrl_outclk\,
	combout => \UUT_accel|resX2\(0));

-- Location: LCCOMB_X45_Y37_N22
\UUT_accel|iacc|result_mux[7]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|result_mux[7]~2_combout\ = (\UUT_accel|iacc|currentState.st19~q\ & (\SPI_DI~input_o\)) # (!\UUT_accel|iacc|currentState.st19~q\ & ((\UUT_accel|iacc|result_reg[7]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SPI_DI~input_o\,
	datac => \UUT_accel|iacc|result_reg[7]~reg0_q\,
	datad => \UUT_accel|iacc|currentState.st19~q\,
	combout => \UUT_accel|iacc|result_mux[7]~2_combout\);

-- Location: FF_X45_Y37_N23
\UUT_accel|iacc|result_reg[7]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|result_mux[7]~2_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|result_reg[7]~reg0_q\);

-- Location: LCCOMB_X45_Y37_N20
\UUT_accel|resX1[7]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX1\(7) = (GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & (\UUT_accel|iacc|result_reg[7]~reg0_q\)) # (!GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & ((\UUT_accel|resX1\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|result_reg[7]~reg0_q\,
	datac => \UUT_accel|Selector6~0clkctrl_outclk\,
	datad => \UUT_accel|resX1\(7),
	combout => \UUT_accel|resX1\(7));

-- Location: LCCOMB_X44_Y37_N22
\UUT_accel|iacc|result_mux[6]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|result_mux[6]~3_combout\ = (\UUT_accel|iacc|currentState.st21~q\ & (\SPI_DI~input_o\)) # (!\UUT_accel|iacc|currentState.st21~q\ & ((\UUT_accel|iacc|result_reg[6]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SPI_DI~input_o\,
	datac => \UUT_accel|iacc|result_reg[6]~reg0_q\,
	datad => \UUT_accel|iacc|currentState.st21~q\,
	combout => \UUT_accel|iacc|result_mux[6]~3_combout\);

-- Location: FF_X44_Y37_N23
\UUT_accel|iacc|result_reg[6]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk50~inputclkctrl_outclk\,
	d => \UUT_accel|iacc|result_mux[6]~3_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \UUT_accel|iacc|result_reg[6]~reg0_q\);

-- Location: LCCOMB_X44_Y37_N28
\UUT_accel|resX1[6]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resX1\(6) = (GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & (\UUT_accel|iacc|result_reg[6]~reg0_q\)) # (!GLOBAL(\UUT_accel|Selector6~0clkctrl_outclk\) & ((\UUT_accel|resX1\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|result_reg[6]~reg0_q\,
	datac => \UUT_accel|Selector6~0clkctrl_outclk\,
	datad => \UUT_accel|resX1\(6),
	combout => \UUT_accel|resX1\(6));

-- Location: LCCOMB_X45_Y34_N14
\Add3~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add3~12_combout\ = (\UUT_accel|resX1\(6) & (!\Add3~11\ & VCC)) # (!\UUT_accel|resX1\(6) & (\Add3~11\ $ (GND)))
-- \Add3~13\ = CARRY((!\UUT_accel|resX1\(6) & !\Add3~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resX1\(6),
	datad => VCC,
	cin => \Add3~11\,
	combout => \Add3~12_combout\,
	cout => \Add3~13\);

-- Location: LCCOMB_X45_Y34_N16
\Add3~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add3~14_combout\ = (\UUT_accel|resX1\(7) & ((\Add3~13\) # (GND))) # (!\UUT_accel|resX1\(7) & (!\Add3~13\))
-- \Add3~15\ = CARRY((\UUT_accel|resX1\(7)) # (!\Add3~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resX1\(7),
	datad => VCC,
	cin => \Add3~13\,
	combout => \Add3~14_combout\,
	cout => \Add3~15\);

-- Location: LCCOMB_X45_Y34_N18
\Add3~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add3~16_combout\ = (\UUT_accel|resX2\(0) & (!\Add3~15\ & VCC)) # (!\UUT_accel|resX2\(0) & (\Add3~15\ $ (GND)))
-- \Add3~17\ = CARRY((!\UUT_accel|resX2\(0) & !\Add3~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX2\(0),
	datad => VCC,
	cin => \Add3~15\,
	combout => \Add3~16_combout\,
	cout => \Add3~17\);

-- Location: LCCOMB_X45_Y34_N20
\Add3~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add3~18_combout\ = \Add3~17\ $ (!\UUT_accel|resX2\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \UUT_accel|resX2\(1),
	cin => \Add3~17\,
	combout => \Add3~18_combout\);

-- Location: LCCOMB_X45_Y34_N0
\Add4~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add4~1_combout\ = (\Add3~12_combout\ & \Add3~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Add3~12_combout\,
	datad => \Add3~14_combout\,
	combout => \Add4~1_combout\);

-- Location: LCCOMB_X47_Y34_N28
\gin~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~7_combout\ = (\UUT_accel|resX1\(0) & (\iCtlVga|beamX\(0) & (\iCtlVga|beamX\(1) $ (!\Add3~2_combout\)))) # (!\UUT_accel|resX1\(0) & (!\iCtlVga|beamX\(0) & (\iCtlVga|beamX\(1) $ (!\Add3~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(0),
	datab => \iCtlVga|beamX\(1),
	datac => \iCtlVga|beamX\(0),
	datad => \Add3~2_combout\,
	combout => \gin~7_combout\);

-- Location: LCCOMB_X46_Y34_N22
\gin~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~8_combout\ = (\gin~7_combout\ & (\iCtlVga|beamX\(8) $ (\Add3~16_combout\ $ (\Add4~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(8),
	datab => \Add3~16_combout\,
	datac => \Add4~1_combout\,
	datad => \gin~7_combout\,
	combout => \gin~8_combout\);

-- Location: LCCOMB_X46_Y34_N24
\Add4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add4~0_combout\ = (\Add3~16_combout\) # ((\Add3~12_combout\ & \Add3~14_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add3~12_combout\,
	datac => \Add3~14_combout\,
	datad => \Add3~16_combout\,
	combout => \Add4~0_combout\);

-- Location: LCCOMB_X46_Y34_N28
\gin~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~9_combout\ = (\gin~8_combout\ & (\iCtlVga|beamX\(9) $ (\Add3~18_combout\ $ (!\Add4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000010010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(9),
	datab => \Add3~18_combout\,
	datac => \gin~8_combout\,
	datad => \Add4~0_combout\,
	combout => \gin~9_combout\);

-- Location: LCCOMB_X46_Y35_N30
\iCtlVga|greenComb[0]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|greenComb[0]~4_combout\ = (\iCtlVga|greenComb[0]~3_combout\) # ((\gin~11_combout\ & \gin~9_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gin~11_combout\,
	datab => \iCtlVga|greenComb[0]~3_combout\,
	datad => \gin~9_combout\,
	combout => \iCtlVga|greenComb[0]~4_combout\);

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

-- Location: LCCOMB_X44_Y34_N30
\UUT_accel|resY2[1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY2\(1) = (GLOBAL(\UUT_accel|Selector14~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[1]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector14~0clkctrl_outclk\) & (\UUT_accel|resY2\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY2\(1),
	datac => \UUT_accel|Selector14~0clkctrl_outclk\,
	datad => \UUT_accel|iacc|result_reg[1]~reg0_q\,
	combout => \UUT_accel|resY2\(1));

-- Location: LCCOMB_X46_Y34_N18
\UUT_accel|resY2[0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY2\(0) = (GLOBAL(\UUT_accel|Selector14~0clkctrl_outclk\) & (\UUT_accel|iacc|result_reg[0]~reg0_q\)) # (!GLOBAL(\UUT_accel|Selector14~0clkctrl_outclk\) & ((\UUT_accel|resY2\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|result_reg[0]~reg0_q\,
	datac => \UUT_accel|Selector14~0clkctrl_outclk\,
	datad => \UUT_accel|resY2\(0),
	combout => \UUT_accel|resY2\(0));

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

-- Location: LCCOMB_X44_Y37_N30
\UUT_accel|resY1[6]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY1\(6) = (GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[6]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & (\UUT_accel|resY1\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(6),
	datac => \UUT_accel|iacc|result_reg[6]~reg0_q\,
	datad => \UUT_accel|Selector12~0clkctrl_outclk\,
	combout => \UUT_accel|resY1\(6));

-- Location: LCCOMB_X45_Y37_N18
\UUT_accel|resY1[7]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY1\(7) = (GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[7]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & (\UUT_accel|resY1\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY1\(7),
	datac => \UUT_accel|iacc|result_reg[7]~reg0_q\,
	datad => \UUT_accel|Selector12~0clkctrl_outclk\,
	combout => \UUT_accel|resY1\(7));

-- Location: LCCOMB_X46_Y37_N30
\UUT_accel|resY1[4]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY1\(4) = (GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[4]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & (\UUT_accel|resY1\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(4),
	datac => \UUT_accel|iacc|result_reg[4]~reg0_q\,
	datad => \UUT_accel|Selector12~0clkctrl_outclk\,
	combout => \UUT_accel|resY1\(4));

-- Location: LCCOMB_X44_Y37_N20
\UUT_accel|resY1[5]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY1\(5) = (GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[5]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & (\UUT_accel|resY1\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY1\(5),
	datac => \UUT_accel|Selector12~0clkctrl_outclk\,
	datad => \UUT_accel|iacc|result_reg[5]~reg0_q\,
	combout => \UUT_accel|resY1\(5));

-- Location: LCCOMB_X45_Y37_N24
\Add5~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add5~1_combout\ = (\UUT_accel|resY1\(4)) # (\UUT_accel|resY1\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|resY1\(4),
	datad => \UUT_accel|resY1\(5),
	combout => \Add5~1_combout\);

-- Location: LCCOMB_X45_Y37_N28
\Add5~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add5~3_combout\ = (\UUT_accel|resY2\(0) & ((\UUT_accel|resY1\(6)) # ((\UUT_accel|resY1\(7)) # (\Add5~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY2\(0),
	datab => \UUT_accel|resY1\(6),
	datac => \UUT_accel|resY1\(7),
	datad => \Add5~1_combout\,
	combout => \Add5~3_combout\);

-- Location: LCCOMB_X45_Y37_N30
\Add5~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add5~2_combout\ = (\UUT_accel|resY1\(5)) # ((\UUT_accel|resY1\(6)) # ((\UUT_accel|resY1\(4)) # (\UUT_accel|resY1\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(5),
	datab => \UUT_accel|resY1\(6),
	datac => \UUT_accel|resY1\(4),
	datad => \UUT_accel|resY1\(7),
	combout => \Add5~2_combout\);

-- Location: LCCOMB_X45_Y37_N26
\Add5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add5~0_combout\ = (\UUT_accel|resY1\(6)) # ((\UUT_accel|resY1\(4)) # (\UUT_accel|resY1\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY1\(6),
	datac => \UUT_accel|resY1\(4),
	datad => \UUT_accel|resY1\(5),
	combout => \Add5~0_combout\);

-- Location: LCCOMB_X44_Y34_N2
\UUT_accel|resY1[3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY1\(3) = (GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[3]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & (\UUT_accel|resY1\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY1\(3),
	datac => \UUT_accel|iacc|result_reg[3]~reg0_q\,
	datad => \UUT_accel|Selector12~0clkctrl_outclk\,
	combout => \UUT_accel|resY1\(3));

-- Location: LCCOMB_X44_Y34_N24
\UUT_accel|resY1[2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY1\(2) = (GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[2]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & (\UUT_accel|resY1\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY1\(2),
	datac => \UUT_accel|iacc|result_reg[2]~reg0_q\,
	datad => \UUT_accel|Selector12~0clkctrl_outclk\,
	combout => \UUT_accel|resY1\(2));

-- Location: LCCOMB_X44_Y34_N4
\UUT_accel|resY1[1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY1\(1) = (GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[1]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & (\UUT_accel|resY1\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY1\(1),
	datac => \UUT_accel|iacc|result_reg[1]~reg0_q\,
	datad => \UUT_accel|Selector12~0clkctrl_outclk\,
	combout => \UUT_accel|resY1\(1));

-- Location: LCCOMB_X45_Y37_N0
\Add14~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add14~1_cout\ = CARRY(\UUT_accel|resY1\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(1),
	datad => VCC,
	cout => \Add14~1_cout\);

-- Location: LCCOMB_X45_Y37_N2
\Add14~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add14~2_combout\ = (\UUT_accel|resY1\(2) & (\Add14~1_cout\ & VCC)) # (!\UUT_accel|resY1\(2) & (!\Add14~1_cout\))
-- \Add14~3\ = CARRY((!\UUT_accel|resY1\(2) & !\Add14~1_cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(2),
	datad => VCC,
	cin => \Add14~1_cout\,
	combout => \Add14~2_combout\,
	cout => \Add14~3\);

-- Location: LCCOMB_X45_Y37_N4
\Add14~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add14~4_combout\ = (\UUT_accel|resY1\(3) & (\Add14~3\ $ (GND))) # (!\UUT_accel|resY1\(3) & (!\Add14~3\ & VCC))
-- \Add14~5\ = CARRY((\UUT_accel|resY1\(3) & !\Add14~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(3),
	datad => VCC,
	cin => \Add14~3\,
	combout => \Add14~4_combout\,
	cout => \Add14~5\);

-- Location: LCCOMB_X45_Y37_N6
\Add14~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add14~6_combout\ = (\UUT_accel|resY1\(4) & (!\Add14~5\)) # (!\UUT_accel|resY1\(4) & (\Add14~5\ & VCC))
-- \Add14~7\ = CARRY((\UUT_accel|resY1\(4) & !\Add14~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(4),
	datad => VCC,
	cin => \Add14~5\,
	combout => \Add14~6_combout\,
	cout => \Add14~7\);

-- Location: LCCOMB_X45_Y37_N8
\Add14~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add14~8_combout\ = (\Add14~7\ & (\UUT_accel|resY1\(4) $ (\UUT_accel|resY1\(5) $ (GND)))) # (!\Add14~7\ & ((\UUT_accel|resY1\(4) $ (!\UUT_accel|resY1\(5))) # (GND)))
-- \Add14~9\ = CARRY((\UUT_accel|resY1\(4) $ (!\UUT_accel|resY1\(5))) # (!\Add14~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(4),
	datab => \UUT_accel|resY1\(5),
	datad => VCC,
	cin => \Add14~7\,
	combout => \Add14~8_combout\,
	cout => \Add14~9\);

-- Location: LCCOMB_X45_Y37_N10
\Add14~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add14~10_combout\ = (\Add14~9\ & ((\Add5~1_combout\ $ (!\UUT_accel|resY1\(6))))) # (!\Add14~9\ & (\Add5~1_combout\ $ ((\UUT_accel|resY1\(6)))))
-- \Add14~11\ = CARRY((!\Add14~9\ & (\Add5~1_combout\ $ (\UUT_accel|resY1\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000000110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add5~1_combout\,
	datab => \UUT_accel|resY1\(6),
	datad => VCC,
	cin => \Add14~9\,
	combout => \Add14~10_combout\,
	cout => \Add14~11\);

-- Location: LCCOMB_X45_Y37_N12
\Add14~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add14~12_combout\ = (\Add14~11\ & (\Add5~0_combout\ $ (\UUT_accel|resY1\(7) $ (GND)))) # (!\Add14~11\ & ((\Add5~0_combout\ $ (!\UUT_accel|resY1\(7))) # (GND)))
-- \Add14~13\ = CARRY((\Add5~0_combout\ $ (!\UUT_accel|resY1\(7))) # (!\Add14~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add5~0_combout\,
	datab => \UUT_accel|resY1\(7),
	datad => VCC,
	cin => \Add14~11\,
	combout => \Add14~12_combout\,
	cout => \Add14~13\);

-- Location: LCCOMB_X45_Y37_N14
\Add14~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add14~14_combout\ = (\Add14~13\ & ((\UUT_accel|resY2\(0) $ (\Add5~2_combout\)))) # (!\Add14~13\ & (\UUT_accel|resY2\(0) $ ((!\Add5~2_combout\))))
-- \Add14~15\ = CARRY((!\Add14~13\ & (\UUT_accel|resY2\(0) $ (!\Add5~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100001001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY2\(0),
	datab => \Add5~2_combout\,
	datad => VCC,
	cin => \Add14~13\,
	combout => \Add14~14_combout\,
	cout => \Add14~15\);

-- Location: LCCOMB_X45_Y37_N16
\Add14~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add14~16_combout\ = \UUT_accel|resY2\(1) $ (\Add14~15\ $ (\Add5~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY2\(1),
	datad => \Add5~3_combout\,
	cin => \Add14~15\,
	combout => \Add14~16_combout\);

-- Location: LCCOMB_X46_Y34_N20
\UUT_accel|resY1[0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|resY1\(0) = (GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & ((\UUT_accel|iacc|result_reg[0]~reg0_q\))) # (!GLOBAL(\UUT_accel|Selector12~0clkctrl_outclk\) & (\UUT_accel|resY1\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY1\(0),
	datac => \UUT_accel|iacc|result_reg[0]~reg0_q\,
	datad => \UUT_accel|Selector12~0clkctrl_outclk\,
	combout => \UUT_accel|resY1\(0));

-- Location: LCCOMB_X44_Y38_N0
\LessThan12~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan12~1_cout\ = CARRY((!\iCtlVga|beamY\(0) & \UUT_accel|resY1\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(0),
	datab => \UUT_accel|resY1\(0),
	datad => VCC,
	cout => \LessThan12~1_cout\);

-- Location: LCCOMB_X44_Y38_N2
\LessThan12~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan12~3_cout\ = CARRY((\iCtlVga|beamY\(1) & ((\UUT_accel|resY1\(1)) # (!\LessThan12~1_cout\))) # (!\iCtlVga|beamY\(1) & (\UUT_accel|resY1\(1) & !\LessThan12~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(1),
	datab => \UUT_accel|resY1\(1),
	datad => VCC,
	cin => \LessThan12~1_cout\,
	cout => \LessThan12~3_cout\);

-- Location: LCCOMB_X44_Y38_N4
\LessThan12~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan12~5_cout\ = CARRY((\Add14~2_combout\ & ((!\LessThan12~3_cout\) # (!\iCtlVga|beamY\(2)))) # (!\Add14~2_combout\ & (!\iCtlVga|beamY\(2) & !\LessThan12~3_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add14~2_combout\,
	datab => \iCtlVga|beamY\(2),
	datad => VCC,
	cin => \LessThan12~3_cout\,
	cout => \LessThan12~5_cout\);

-- Location: LCCOMB_X44_Y38_N6
\LessThan12~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan12~7_cout\ = CARRY((\iCtlVga|beamY\(3) & ((!\LessThan12~5_cout\) # (!\Add14~4_combout\))) # (!\iCtlVga|beamY\(3) & (!\Add14~4_combout\ & !\LessThan12~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(3),
	datab => \Add14~4_combout\,
	datad => VCC,
	cin => \LessThan12~5_cout\,
	cout => \LessThan12~7_cout\);

-- Location: LCCOMB_X44_Y38_N8
\LessThan12~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan12~9_cout\ = CARRY((\Add14~6_combout\ & ((!\LessThan12~7_cout\) # (!\iCtlVga|beamY\(4)))) # (!\Add14~6_combout\ & (!\iCtlVga|beamY\(4) & !\LessThan12~7_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add14~6_combout\,
	datab => \iCtlVga|beamY\(4),
	datad => VCC,
	cin => \LessThan12~7_cout\,
	cout => \LessThan12~9_cout\);

-- Location: LCCOMB_X44_Y38_N10
\LessThan12~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan12~11_cout\ = CARRY((\iCtlVga|beamY\(5) & ((!\LessThan12~9_cout\) # (!\Add14~8_combout\))) # (!\iCtlVga|beamY\(5) & (!\Add14~8_combout\ & !\LessThan12~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(5),
	datab => \Add14~8_combout\,
	datad => VCC,
	cin => \LessThan12~9_cout\,
	cout => \LessThan12~11_cout\);

-- Location: LCCOMB_X44_Y38_N12
\LessThan12~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan12~13_cout\ = CARRY((\Add14~10_combout\ & ((!\LessThan12~11_cout\) # (!\iCtlVga|beamY\(6)))) # (!\Add14~10_combout\ & (!\iCtlVga|beamY\(6) & !\LessThan12~11_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add14~10_combout\,
	datab => \iCtlVga|beamY\(6),
	datad => VCC,
	cin => \LessThan12~11_cout\,
	cout => \LessThan12~13_cout\);

-- Location: LCCOMB_X44_Y38_N14
\LessThan12~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan12~15_cout\ = CARRY((\iCtlVga|beamY\(7) & ((!\LessThan12~13_cout\) # (!\Add14~12_combout\))) # (!\iCtlVga|beamY\(7) & (!\Add14~12_combout\ & !\LessThan12~13_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(7),
	datab => \Add14~12_combout\,
	datad => VCC,
	cin => \LessThan12~13_cout\,
	cout => \LessThan12~15_cout\);

-- Location: LCCOMB_X44_Y38_N16
\LessThan12~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan12~17_cout\ = CARRY((\iCtlVga|beamY\(8) & (\Add14~14_combout\ & !\LessThan12~15_cout\)) # (!\iCtlVga|beamY\(8) & ((\Add14~14_combout\) # (!\LessThan12~15_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(8),
	datab => \Add14~14_combout\,
	datad => VCC,
	cin => \LessThan12~15_cout\,
	cout => \LessThan12~17_cout\);

-- Location: LCCOMB_X44_Y38_N18
\LessThan12~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan12~18_combout\ = (\iCtlVga|beamY\(9) & (\LessThan12~17_cout\ & \Add14~16_combout\)) # (!\iCtlVga|beamY\(9) & ((\LessThan12~17_cout\) # (\Add14~16_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001100110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|beamY\(9),
	datad => \Add14~16_combout\,
	cin => \LessThan12~17_cout\,
	combout => \LessThan12~18_combout\);

-- Location: LCCOMB_X45_Y35_N2
\gin~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~12_combout\ = (\Add3~12_combout\ & (!\iCtlVga|beamX\(6) & (\Add3~14_combout\ $ (\iCtlVga|beamX\(7))))) # (!\Add3~12_combout\ & (\iCtlVga|beamX\(6) & (\Add3~14_combout\ $ (!\iCtlVga|beamX\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100001000011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add3~12_combout\,
	datab => \Add3~14_combout\,
	datac => \iCtlVga|beamX\(6),
	datad => \iCtlVga|beamX\(7),
	combout => \gin~12_combout\);

-- Location: LCCOMB_X44_Y34_N8
\Add15~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~0_combout\ = (\UUT_accel|resY1\(1) & (\UUT_accel|resY1\(2) $ (VCC))) # (!\UUT_accel|resY1\(1) & (\UUT_accel|resY1\(2) & VCC))
-- \Add15~1\ = CARRY((\UUT_accel|resY1\(1) & \UUT_accel|resY1\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(1),
	datab => \UUT_accel|resY1\(2),
	datad => VCC,
	combout => \Add15~0_combout\,
	cout => \Add15~1\);

-- Location: LCCOMB_X44_Y34_N10
\Add15~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~2_combout\ = (\UUT_accel|resY1\(3) & (\Add15~1\ & VCC)) # (!\UUT_accel|resY1\(3) & (!\Add15~1\))
-- \Add15~3\ = CARRY((!\UUT_accel|resY1\(3) & !\Add15~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|resY1\(3),
	datad => VCC,
	cin => \Add15~1\,
	combout => \Add15~2_combout\,
	cout => \Add15~3\);

-- Location: LCCOMB_X44_Y34_N12
\Add15~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~4_combout\ = (\UUT_accel|resY1\(4) & (!\Add15~3\ & VCC)) # (!\UUT_accel|resY1\(4) & (\Add15~3\ $ (GND)))
-- \Add15~5\ = CARRY((!\UUT_accel|resY1\(4) & !\Add15~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(4),
	datad => VCC,
	cin => \Add15~3\,
	combout => \Add15~4_combout\,
	cout => \Add15~5\);

-- Location: LCCOMB_X44_Y34_N14
\Add15~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~6_combout\ = (\Add15~5\ & (\UUT_accel|resY1\(4) $ ((\UUT_accel|resY1\(5))))) # (!\Add15~5\ & ((\UUT_accel|resY1\(4) $ (!\UUT_accel|resY1\(5))) # (GND)))
-- \Add15~7\ = CARRY((\UUT_accel|resY1\(4) $ (\UUT_accel|resY1\(5))) # (!\Add15~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(4),
	datab => \UUT_accel|resY1\(5),
	datad => VCC,
	cin => \Add15~5\,
	combout => \Add15~6_combout\,
	cout => \Add15~7\);

-- Location: LCCOMB_X44_Y34_N16
\Add15~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~8_combout\ = (\Add15~7\ & ((\UUT_accel|resY1\(6) $ (!\Add5~1_combout\)))) # (!\Add15~7\ & (\UUT_accel|resY1\(6) $ (\Add5~1_combout\ $ (GND))))
-- \Add15~9\ = CARRY((!\Add15~7\ & (\UUT_accel|resY1\(6) $ (!\Add5~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000001001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(6),
	datab => \Add5~1_combout\,
	datad => VCC,
	cin => \Add15~7\,
	combout => \Add15~8_combout\,
	cout => \Add15~9\);

-- Location: LCCOMB_X44_Y34_N18
\Add15~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~10_combout\ = (\Add15~9\ & (\UUT_accel|resY1\(7) $ ((\Add5~0_combout\)))) # (!\Add15~9\ & ((\UUT_accel|resY1\(7) $ (!\Add5~0_combout\)) # (GND)))
-- \Add15~11\ = CARRY((\UUT_accel|resY1\(7) $ (\Add5~0_combout\)) # (!\Add15~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(7),
	datab => \Add5~0_combout\,
	datad => VCC,
	cin => \Add15~9\,
	combout => \Add15~10_combout\,
	cout => \Add15~11\);

-- Location: LCCOMB_X44_Y34_N20
\Add15~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~12_combout\ = (\Add15~11\ & ((\UUT_accel|resY2\(0) $ (\Add5~2_combout\)))) # (!\Add15~11\ & (\UUT_accel|resY2\(0) $ (\Add5~2_combout\ $ (VCC))))
-- \Add15~13\ = CARRY((!\Add15~11\ & (\UUT_accel|resY2\(0) $ (\Add5~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100000110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY2\(0),
	datab => \Add5~2_combout\,
	datad => VCC,
	cin => \Add15~11\,
	combout => \Add15~12_combout\,
	cout => \Add15~13\);

-- Location: LCCOMB_X44_Y34_N22
\Add15~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add15~14_combout\ = \UUT_accel|resY2\(1) $ (\Add15~13\ $ (\Add5~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY2\(1),
	datad => \Add5~3_combout\,
	cin => \Add15~13\,
	combout => \Add15~14_combout\);

-- Location: LCCOMB_X45_Y38_N10
\LessThan13~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan13~1_cout\ = CARRY((\iCtlVga|beamY\(0) & !\UUT_accel|resY1\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(0),
	datab => \UUT_accel|resY1\(0),
	datad => VCC,
	cout => \LessThan13~1_cout\);

-- Location: LCCOMB_X45_Y38_N12
\LessThan13~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan13~3_cout\ = CARRY((\UUT_accel|resY1\(1) & (!\iCtlVga|beamY\(1) & !\LessThan13~1_cout\)) # (!\UUT_accel|resY1\(1) & ((!\LessThan13~1_cout\) # (!\iCtlVga|beamY\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(1),
	datab => \iCtlVga|beamY\(1),
	datad => VCC,
	cin => \LessThan13~1_cout\,
	cout => \LessThan13~3_cout\);

-- Location: LCCOMB_X45_Y38_N14
\LessThan13~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan13~5_cout\ = CARRY((\Add15~0_combout\ & (\iCtlVga|beamY\(2) & !\LessThan13~3_cout\)) # (!\Add15~0_combout\ & ((\iCtlVga|beamY\(2)) # (!\LessThan13~3_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add15~0_combout\,
	datab => \iCtlVga|beamY\(2),
	datad => VCC,
	cin => \LessThan13~3_cout\,
	cout => \LessThan13~5_cout\);

-- Location: LCCOMB_X45_Y38_N16
\LessThan13~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan13~7_cout\ = CARRY((\iCtlVga|beamY\(3) & (\Add15~2_combout\ & !\LessThan13~5_cout\)) # (!\iCtlVga|beamY\(3) & ((\Add15~2_combout\) # (!\LessThan13~5_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(3),
	datab => \Add15~2_combout\,
	datad => VCC,
	cin => \LessThan13~5_cout\,
	cout => \LessThan13~7_cout\);

-- Location: LCCOMB_X45_Y38_N18
\LessThan13~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan13~9_cout\ = CARRY((\iCtlVga|beamY\(4) & ((!\LessThan13~7_cout\) # (!\Add15~4_combout\))) # (!\iCtlVga|beamY\(4) & (!\Add15~4_combout\ & !\LessThan13~7_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(4),
	datab => \Add15~4_combout\,
	datad => VCC,
	cin => \LessThan13~7_cout\,
	cout => \LessThan13~9_cout\);

-- Location: LCCOMB_X45_Y38_N20
\LessThan13~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan13~11_cout\ = CARRY((\Add15~6_combout\ & ((!\LessThan13~9_cout\) # (!\iCtlVga|beamY\(5)))) # (!\Add15~6_combout\ & (!\iCtlVga|beamY\(5) & !\LessThan13~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add15~6_combout\,
	datab => \iCtlVga|beamY\(5),
	datad => VCC,
	cin => \LessThan13~9_cout\,
	cout => \LessThan13~11_cout\);

-- Location: LCCOMB_X45_Y38_N22
\LessThan13~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan13~13_cout\ = CARRY((\iCtlVga|beamY\(6) & ((!\LessThan13~11_cout\) # (!\Add15~8_combout\))) # (!\iCtlVga|beamY\(6) & (!\Add15~8_combout\ & !\LessThan13~11_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(6),
	datab => \Add15~8_combout\,
	datad => VCC,
	cin => \LessThan13~11_cout\,
	cout => \LessThan13~13_cout\);

-- Location: LCCOMB_X45_Y38_N24
\LessThan13~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan13~15_cout\ = CARRY((\iCtlVga|beamY\(7) & (\Add15~10_combout\ & !\LessThan13~13_cout\)) # (!\iCtlVga|beamY\(7) & ((\Add15~10_combout\) # (!\LessThan13~13_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(7),
	datab => \Add15~10_combout\,
	datad => VCC,
	cin => \LessThan13~13_cout\,
	cout => \LessThan13~15_cout\);

-- Location: LCCOMB_X45_Y38_N26
\LessThan13~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan13~17_cout\ = CARRY((\Add15~12_combout\ & (\iCtlVga|beamY\(8) & !\LessThan13~15_cout\)) # (!\Add15~12_combout\ & ((\iCtlVga|beamY\(8)) # (!\LessThan13~15_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add15~12_combout\,
	datab => \iCtlVga|beamY\(8),
	datad => VCC,
	cin => \LessThan13~15_cout\,
	cout => \LessThan13~17_cout\);

-- Location: LCCOMB_X45_Y38_N28
\LessThan13~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan13~18_combout\ = (\iCtlVga|beamY\(9) & ((\LessThan13~17_cout\) # (!\Add15~14_combout\))) # (!\iCtlVga|beamY\(9) & (\LessThan13~17_cout\ & !\Add15~14_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011111010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(9),
	datad => \Add15~14_combout\,
	cin => \LessThan13~17_cout\,
	combout => \LessThan13~18_combout\);

-- Location: LCCOMB_X46_Y35_N12
\gin~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~13_combout\ = (!\LessThan12~18_combout\ & (\gin~12_combout\ & !\LessThan13~18_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan12~18_combout\,
	datab => \gin~12_combout\,
	datad => \LessThan13~18_combout\,
	combout => \gin~13_combout\);

-- Location: LCCOMB_X46_Y35_N4
\iCtlVga|greenComb[0]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|greenComb[0]~5_combout\ = (\gin~13_combout\) # ((\iCtlVga|greenComb[0]~2_combout\ & (\iCtlVga|greenComb[0]~0_combout\ & \iCtlVga|beamY\(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|greenComb[0]~2_combout\,
	datab => \iCtlVga|greenComb[0]~0_combout\,
	datac => \iCtlVga|beamY\(8),
	datad => \gin~13_combout\,
	combout => \iCtlVga|greenComb[0]~5_combout\);

-- Location: LCCOMB_X45_Y38_N4
\Equal35~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal35~0_combout\ = \iCtlVga|beamY\(9) $ (\UUT_accel|resY2\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(9),
	datad => \UUT_accel|resY2\(1),
	combout => \Equal35~0_combout\);

-- Location: LCCOMB_X45_Y38_N6
\gin~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~5_combout\ = (\Add5~2_combout\ & ((\UUT_accel|resY2\(0) & (\Equal35~0_combout\ & !\iCtlVga|beamY\(8))) # (!\UUT_accel|resY2\(0) & (!\Equal35~0_combout\ & \iCtlVga|beamY\(8))))) # (!\Add5~2_combout\ & (!\Equal35~0_combout\ & (\UUT_accel|resY2\(0) $ 
-- (!\iCtlVga|beamY\(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011010000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add5~2_combout\,
	datab => \UUT_accel|resY2\(0),
	datac => \Equal35~0_combout\,
	datad => \iCtlVga|beamY\(8),
	combout => \gin~5_combout\);

-- Location: LCCOMB_X45_Y35_N24
\gin~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~6_combout\ = (\iCtlVga|beamY\(3) & (\UUT_accel|resY1\(3) & (\iCtlVga|beamY\(2) $ (!\UUT_accel|resY1\(2))))) # (!\iCtlVga|beamY\(3) & (!\UUT_accel|resY1\(3) & (\iCtlVga|beamY\(2) $ (!\UUT_accel|resY1\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamY\(3),
	datab => \UUT_accel|resY1\(3),
	datac => \iCtlVga|beamY\(2),
	datad => \UUT_accel|resY1\(2),
	combout => \gin~6_combout\);

-- Location: LCCOMB_X44_Y37_N16
\gin~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~4_combout\ = (\UUT_accel|resY1\(4) & (!\iCtlVga|beamY\(4) & (\UUT_accel|resY1\(5) $ (!\iCtlVga|beamY\(5))))) # (!\UUT_accel|resY1\(4) & (\iCtlVga|beamY\(4) & (\UUT_accel|resY1\(5) $ (\iCtlVga|beamY\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001100000100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(5),
	datab => \UUT_accel|resY1\(4),
	datac => \iCtlVga|beamY\(4),
	datad => \iCtlVga|beamY\(5),
	combout => \gin~4_combout\);

-- Location: LCCOMB_X46_Y34_N0
\Add12~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add12~0_combout\ = \Add3~2_combout\ $ (VCC)
-- \Add12~1\ = CARRY(\Add3~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Add3~2_combout\,
	datad => VCC,
	combout => \Add12~0_combout\,
	cout => \Add12~1\);

-- Location: LCCOMB_X46_Y34_N2
\Add12~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add12~2_combout\ = (\Add3~4_combout\ & (\Add12~1\ & VCC)) # (!\Add3~4_combout\ & (!\Add12~1\))
-- \Add12~3\ = CARRY((!\Add3~4_combout\ & !\Add12~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \Add3~4_combout\,
	datad => VCC,
	cin => \Add12~1\,
	combout => \Add12~2_combout\,
	cout => \Add12~3\);

-- Location: LCCOMB_X46_Y34_N4
\Add12~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add12~4_combout\ = (\Add3~6_combout\ & (\Add12~3\ $ (GND))) # (!\Add3~6_combout\ & (!\Add12~3\ & VCC))
-- \Add12~5\ = CARRY((\Add3~6_combout\ & !\Add12~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add3~6_combout\,
	datad => VCC,
	cin => \Add12~3\,
	combout => \Add12~4_combout\,
	cout => \Add12~5\);

-- Location: LCCOMB_X46_Y34_N6
\Add12~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add12~6_combout\ = (\Add3~8_combout\ & (\Add12~5\ & VCC)) # (!\Add3~8_combout\ & (!\Add12~5\))
-- \Add12~7\ = CARRY((!\Add3~8_combout\ & !\Add12~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add3~8_combout\,
	datad => VCC,
	cin => \Add12~5\,
	combout => \Add12~6_combout\,
	cout => \Add12~7\);

-- Location: LCCOMB_X46_Y34_N8
\Add12~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add12~8_combout\ = (\Add3~10_combout\ & ((GND) # (!\Add12~7\))) # (!\Add3~10_combout\ & (\Add12~7\ $ (GND)))
-- \Add12~9\ = CARRY((\Add3~10_combout\) # (!\Add12~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add3~10_combout\,
	datad => VCC,
	cin => \Add12~7\,
	combout => \Add12~8_combout\,
	cout => \Add12~9\);

-- Location: LCCOMB_X46_Y34_N10
\Add12~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add12~10_combout\ = (\Add3~12_combout\ & (!\Add12~9\)) # (!\Add3~12_combout\ & (\Add12~9\ & VCC))
-- \Add12~11\ = CARRY((\Add3~12_combout\ & !\Add12~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add3~12_combout\,
	datad => VCC,
	cin => \Add12~9\,
	combout => \Add12~10_combout\,
	cout => \Add12~11\);

-- Location: LCCOMB_X46_Y34_N12
\Add12~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add12~12_combout\ = (\Add12~11\ & (\Add3~14_combout\ $ (\Add3~12_combout\ $ (VCC)))) # (!\Add12~11\ & ((\Add3~14_combout\ $ (\Add3~12_combout\)) # (GND)))
-- \Add12~13\ = CARRY((\Add3~14_combout\ $ (\Add3~12_combout\)) # (!\Add12~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add3~14_combout\,
	datab => \Add3~12_combout\,
	datad => VCC,
	cin => \Add12~11\,
	combout => \Add12~12_combout\,
	cout => \Add12~13\);

-- Location: LCCOMB_X46_Y34_N14
\Add12~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add12~14_combout\ = (\Add12~13\ & ((\Add4~1_combout\ $ (!\Add3~16_combout\)))) # (!\Add12~13\ & (\Add4~1_combout\ $ ((\Add3~16_combout\))))
-- \Add12~15\ = CARRY((!\Add12~13\ & (\Add4~1_combout\ $ (\Add3~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000000110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add4~1_combout\,
	datab => \Add3~16_combout\,
	datad => VCC,
	cin => \Add12~13\,
	combout => \Add12~14_combout\,
	cout => \Add12~15\);

-- Location: LCCOMB_X46_Y34_N16
\Add12~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add12~16_combout\ = \Add3~18_combout\ $ (\Add12~15\ $ (\Add4~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \Add3~18_combout\,
	datad => \Add4~0_combout\,
	cin => \Add12~15\,
	combout => \Add12~16_combout\);

-- Location: LCCOMB_X47_Y34_N0
\LessThan10~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan10~1_cout\ = CARRY((!\iCtlVga|beamX\(0) & \UUT_accel|resX1\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(0),
	datab => \UUT_accel|resX1\(0),
	datad => VCC,
	cout => \LessThan10~1_cout\);

-- Location: LCCOMB_X47_Y34_N2
\LessThan10~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan10~3_cout\ = CARRY((\Add12~0_combout\ & (\iCtlVga|beamX\(1) & !\LessThan10~1_cout\)) # (!\Add12~0_combout\ & ((\iCtlVga|beamX\(1)) # (!\LessThan10~1_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add12~0_combout\,
	datab => \iCtlVga|beamX\(1),
	datad => VCC,
	cin => \LessThan10~1_cout\,
	cout => \LessThan10~3_cout\);

-- Location: LCCOMB_X47_Y34_N4
\LessThan10~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan10~5_cout\ = CARRY((\Add12~2_combout\ & ((!\LessThan10~3_cout\) # (!\iCtlVga|beamX\(2)))) # (!\Add12~2_combout\ & (!\iCtlVga|beamX\(2) & !\LessThan10~3_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add12~2_combout\,
	datab => \iCtlVga|beamX\(2),
	datad => VCC,
	cin => \LessThan10~3_cout\,
	cout => \LessThan10~5_cout\);

-- Location: LCCOMB_X47_Y34_N6
\LessThan10~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan10~7_cout\ = CARRY((\iCtlVga|beamX\(3) & ((!\LessThan10~5_cout\) # (!\Add12~4_combout\))) # (!\iCtlVga|beamX\(3) & (!\Add12~4_combout\ & !\LessThan10~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(3),
	datab => \Add12~4_combout\,
	datad => VCC,
	cin => \LessThan10~5_cout\,
	cout => \LessThan10~7_cout\);

-- Location: LCCOMB_X47_Y34_N8
\LessThan10~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan10~9_cout\ = CARRY((\iCtlVga|beamX\(4) & (\Add12~6_combout\ & !\LessThan10~7_cout\)) # (!\iCtlVga|beamX\(4) & ((\Add12~6_combout\) # (!\LessThan10~7_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(4),
	datab => \Add12~6_combout\,
	datad => VCC,
	cin => \LessThan10~7_cout\,
	cout => \LessThan10~9_cout\);

-- Location: LCCOMB_X47_Y34_N10
\LessThan10~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan10~11_cout\ = CARRY((\Add12~8_combout\ & (\iCtlVga|beamX\(5) & !\LessThan10~9_cout\)) # (!\Add12~8_combout\ & ((\iCtlVga|beamX\(5)) # (!\LessThan10~9_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add12~8_combout\,
	datab => \iCtlVga|beamX\(5),
	datad => VCC,
	cin => \LessThan10~9_cout\,
	cout => \LessThan10~11_cout\);

-- Location: LCCOMB_X47_Y34_N12
\LessThan10~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan10~13_cout\ = CARRY((\Add12~10_combout\ & ((!\LessThan10~11_cout\) # (!\iCtlVga|beamX\(6)))) # (!\Add12~10_combout\ & (!\iCtlVga|beamX\(6) & !\LessThan10~11_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add12~10_combout\,
	datab => \iCtlVga|beamX\(6),
	datad => VCC,
	cin => \LessThan10~11_cout\,
	cout => \LessThan10~13_cout\);

-- Location: LCCOMB_X47_Y34_N14
\LessThan10~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan10~15_cout\ = CARRY((\Add12~12_combout\ & (\iCtlVga|beamX\(7) & !\LessThan10~13_cout\)) # (!\Add12~12_combout\ & ((\iCtlVga|beamX\(7)) # (!\LessThan10~13_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add12~12_combout\,
	datab => \iCtlVga|beamX\(7),
	datad => VCC,
	cin => \LessThan10~13_cout\,
	cout => \LessThan10~15_cout\);

-- Location: LCCOMB_X47_Y34_N16
\LessThan10~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan10~17_cout\ = CARRY((\Add12~14_combout\ & ((!\LessThan10~15_cout\) # (!\iCtlVga|beamX\(8)))) # (!\Add12~14_combout\ & (!\iCtlVga|beamX\(8) & !\LessThan10~15_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add12~14_combout\,
	datab => \iCtlVga|beamX\(8),
	datad => VCC,
	cin => \LessThan10~15_cout\,
	cout => \LessThan10~17_cout\);

-- Location: LCCOMB_X47_Y34_N18
\LessThan10~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan10~18_combout\ = (\Add12~16_combout\ & ((\LessThan10~17_cout\) # (!\iCtlVga|beamX\(9)))) # (!\Add12~16_combout\ & (\LessThan10~17_cout\ & !\iCtlVga|beamX\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011111010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add12~16_combout\,
	datad => \iCtlVga|beamX\(9),
	cin => \LessThan10~17_cout\,
	combout => \LessThan10~18_combout\);

-- Location: LCCOMB_X44_Y37_N26
\gin~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~14_combout\ = \UUT_accel|resY1\(6) $ (\iCtlVga|beamY\(6) $ (((\UUT_accel|resY1\(4)) # (\UUT_accel|resY1\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(6),
	datab => \UUT_accel|resY1\(4),
	datac => \iCtlVga|beamY\(6),
	datad => \UUT_accel|resY1\(5),
	combout => \gin~14_combout\);

-- Location: LCCOMB_X46_Y37_N26
\gin~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~3_combout\ = (\gin~14_combout\ & (\Add5~0_combout\ $ (\UUT_accel|resY1\(7) $ (\iCtlVga|beamY\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add5~0_combout\,
	datab => \UUT_accel|resY1\(7),
	datac => \iCtlVga|beamY\(7),
	datad => \gin~14_combout\,
	combout => \gin~3_combout\);

-- Location: LCCOMB_X45_Y38_N2
\gin~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~2_combout\ = (\UUT_accel|resY1\(1) & (\iCtlVga|beamY\(1) & (\iCtlVga|beamY\(0) $ (!\UUT_accel|resY1\(0))))) # (!\UUT_accel|resY1\(1) & (!\iCtlVga|beamY\(1) & (\iCtlVga|beamY\(0) $ (!\UUT_accel|resY1\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resY1\(1),
	datab => \iCtlVga|beamY\(0),
	datac => \iCtlVga|beamY\(1),
	datad => \UUT_accel|resY1\(0),
	combout => \gin~2_combout\);

-- Location: LCCOMB_X44_Y35_N14
\Add13~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add13~0_combout\ = \Add3~2_combout\ $ (VCC)
-- \Add13~1\ = CARRY(\Add3~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Add3~2_combout\,
	datad => VCC,
	combout => \Add13~0_combout\,
	cout => \Add13~1\);

-- Location: LCCOMB_X44_Y35_N16
\Add13~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add13~2_combout\ = (\Add3~4_combout\ & (!\Add13~1\)) # (!\Add3~4_combout\ & ((\Add13~1\) # (GND)))
-- \Add13~3\ = CARRY((!\Add13~1\) # (!\Add3~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \Add3~4_combout\,
	datad => VCC,
	cin => \Add13~1\,
	combout => \Add13~2_combout\,
	cout => \Add13~3\);

-- Location: LCCOMB_X44_Y35_N18
\Add13~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add13~4_combout\ = (\Add3~6_combout\ & ((GND) # (!\Add13~3\))) # (!\Add3~6_combout\ & (\Add13~3\ $ (GND)))
-- \Add13~5\ = CARRY((\Add3~6_combout\) # (!\Add13~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \Add3~6_combout\,
	datad => VCC,
	cin => \Add13~3\,
	combout => \Add13~4_combout\,
	cout => \Add13~5\);

-- Location: LCCOMB_X44_Y35_N20
\Add13~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add13~6_combout\ = (\Add3~8_combout\ & (!\Add13~5\)) # (!\Add3~8_combout\ & ((\Add13~5\) # (GND)))
-- \Add13~7\ = CARRY((!\Add13~5\) # (!\Add3~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add3~8_combout\,
	datad => VCC,
	cin => \Add13~5\,
	combout => \Add13~6_combout\,
	cout => \Add13~7\);

-- Location: LCCOMB_X44_Y35_N22
\Add13~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add13~8_combout\ = (\Add3~10_combout\ & (\Add13~7\ $ (GND))) # (!\Add3~10_combout\ & (!\Add13~7\ & VCC))
-- \Add13~9\ = CARRY((\Add3~10_combout\ & !\Add13~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \Add3~10_combout\,
	datad => VCC,
	cin => \Add13~7\,
	combout => \Add13~8_combout\,
	cout => \Add13~9\);

-- Location: LCCOMB_X44_Y35_N24
\Add13~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add13~10_combout\ = (\Add3~12_combout\ & ((\Add13~9\) # (GND))) # (!\Add3~12_combout\ & (!\Add13~9\))
-- \Add13~11\ = CARRY((\Add3~12_combout\) # (!\Add13~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \Add3~12_combout\,
	datad => VCC,
	cin => \Add13~9\,
	combout => \Add13~10_combout\,
	cout => \Add13~11\);

-- Location: LCCOMB_X44_Y35_N26
\Add13~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add13~12_combout\ = (\Add13~11\ & ((\Add3~12_combout\ $ (\Add3~14_combout\)))) # (!\Add13~11\ & (\Add3~12_combout\ $ (\Add3~14_combout\ $ (VCC))))
-- \Add13~13\ = CARRY((!\Add13~11\ & (\Add3~12_combout\ $ (\Add3~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100000110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add3~12_combout\,
	datab => \Add3~14_combout\,
	datad => VCC,
	cin => \Add13~11\,
	combout => \Add13~12_combout\,
	cout => \Add13~13\);

-- Location: LCCOMB_X44_Y35_N28
\Add13~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add13~14_combout\ = (\Add13~13\ & (\Add4~1_combout\ $ ((\Add3~16_combout\)))) # (!\Add13~13\ & ((\Add4~1_combout\ $ (!\Add3~16_combout\)) # (GND)))
-- \Add13~15\ = CARRY((\Add4~1_combout\ $ (\Add3~16_combout\)) # (!\Add13~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add4~1_combout\,
	datab => \Add3~16_combout\,
	datad => VCC,
	cin => \Add13~13\,
	combout => \Add13~14_combout\,
	cout => \Add13~15\);

-- Location: LCCOMB_X44_Y35_N30
\Add13~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add13~16_combout\ = \Add3~18_combout\ $ (\Add13~15\ $ (!\Add4~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add3~18_combout\,
	datad => \Add4~0_combout\,
	cin => \Add13~15\,
	combout => \Add13~16_combout\);

-- Location: LCCOMB_X45_Y35_N4
\LessThan11~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan11~1_cout\ = CARRY((!\UUT_accel|resX1\(0) & \iCtlVga|beamX\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|resX1\(0),
	datab => \iCtlVga|beamX\(0),
	datad => VCC,
	cout => \LessThan11~1_cout\);

-- Location: LCCOMB_X45_Y35_N6
\LessThan11~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan11~3_cout\ = CARRY((\Add13~0_combout\ & ((!\LessThan11~1_cout\) # (!\iCtlVga|beamX\(1)))) # (!\Add13~0_combout\ & (!\iCtlVga|beamX\(1) & !\LessThan11~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add13~0_combout\,
	datab => \iCtlVga|beamX\(1),
	datad => VCC,
	cin => \LessThan11~1_cout\,
	cout => \LessThan11~3_cout\);

-- Location: LCCOMB_X45_Y35_N8
\LessThan11~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan11~5_cout\ = CARRY((\Add13~2_combout\ & (\iCtlVga|beamX\(2) & !\LessThan11~3_cout\)) # (!\Add13~2_combout\ & ((\iCtlVga|beamX\(2)) # (!\LessThan11~3_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add13~2_combout\,
	datab => \iCtlVga|beamX\(2),
	datad => VCC,
	cin => \LessThan11~3_cout\,
	cout => \LessThan11~5_cout\);

-- Location: LCCOMB_X45_Y35_N10
\LessThan11~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan11~7_cout\ = CARRY((\iCtlVga|beamX\(3) & (\Add13~4_combout\ & !\LessThan11~5_cout\)) # (!\iCtlVga|beamX\(3) & ((\Add13~4_combout\) # (!\LessThan11~5_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(3),
	datab => \Add13~4_combout\,
	datad => VCC,
	cin => \LessThan11~5_cout\,
	cout => \LessThan11~7_cout\);

-- Location: LCCOMB_X45_Y35_N12
\LessThan11~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan11~9_cout\ = CARRY((\iCtlVga|beamX\(4) & ((!\LessThan11~7_cout\) # (!\Add13~6_combout\))) # (!\iCtlVga|beamX\(4) & (!\Add13~6_combout\ & !\LessThan11~7_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(4),
	datab => \Add13~6_combout\,
	datad => VCC,
	cin => \LessThan11~7_cout\,
	cout => \LessThan11~9_cout\);

-- Location: LCCOMB_X45_Y35_N14
\LessThan11~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan11~11_cout\ = CARRY((\iCtlVga|beamX\(5) & (\Add13~8_combout\ & !\LessThan11~9_cout\)) # (!\iCtlVga|beamX\(5) & ((\Add13~8_combout\) # (!\LessThan11~9_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(5),
	datab => \Add13~8_combout\,
	datad => VCC,
	cin => \LessThan11~9_cout\,
	cout => \LessThan11~11_cout\);

-- Location: LCCOMB_X45_Y35_N16
\LessThan11~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan11~13_cout\ = CARRY((\iCtlVga|beamX\(6) & ((!\LessThan11~11_cout\) # (!\Add13~10_combout\))) # (!\iCtlVga|beamX\(6) & (!\Add13~10_combout\ & !\LessThan11~11_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(6),
	datab => \Add13~10_combout\,
	datad => VCC,
	cin => \LessThan11~11_cout\,
	cout => \LessThan11~13_cout\);

-- Location: LCCOMB_X45_Y35_N18
\LessThan11~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan11~15_cout\ = CARRY((\Add13~12_combout\ & ((!\LessThan11~13_cout\) # (!\iCtlVga|beamX\(7)))) # (!\Add13~12_combout\ & (!\iCtlVga|beamX\(7) & !\LessThan11~13_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add13~12_combout\,
	datab => \iCtlVga|beamX\(7),
	datad => VCC,
	cin => \LessThan11~13_cout\,
	cout => \LessThan11~15_cout\);

-- Location: LCCOMB_X45_Y35_N20
\LessThan11~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan11~17_cout\ = CARRY((\iCtlVga|beamX\(8) & ((!\LessThan11~15_cout\) # (!\Add13~14_combout\))) # (!\iCtlVga|beamX\(8) & (!\Add13~14_combout\ & !\LessThan11~15_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|beamX\(8),
	datab => \Add13~14_combout\,
	datad => VCC,
	cin => \LessThan11~15_cout\,
	cout => \LessThan11~17_cout\);

-- Location: LCCOMB_X45_Y35_N22
\LessThan11~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan11~18_combout\ = (\iCtlVga|beamX\(9) & ((\LessThan11~17_cout\) # (!\Add13~16_combout\))) # (!\iCtlVga|beamX\(9) & (\LessThan11~17_cout\ & !\Add13~16_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \iCtlVga|beamX\(9),
	datad => \Add13~16_combout\,
	cin => \LessThan11~17_cout\,
	combout => \LessThan11~18_combout\);

-- Location: LCCOMB_X46_Y35_N20
\gin~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~15_combout\ = (!\LessThan10~18_combout\ & (\gin~3_combout\ & (\gin~2_combout\ & !\LessThan11~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan10~18_combout\,
	datab => \gin~3_combout\,
	datac => \gin~2_combout\,
	datad => \LessThan11~18_combout\,
	combout => \gin~15_combout\);

-- Location: LCCOMB_X46_Y35_N18
\gin~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gin~16_combout\ = (\gin~5_combout\ & (\gin~6_combout\ & (\gin~4_combout\ & \gin~15_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gin~5_combout\,
	datab => \gin~6_combout\,
	datac => \gin~4_combout\,
	datad => \gin~15_combout\,
	combout => \gin~16_combout\);

-- Location: LCCOMB_X46_Y35_N14
\iCtlVga|greenComb[0]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|greenComb[0]~6_combout\ = (!\iCtlVga|blank~6_combout\ & ((\gin~16_combout\) # ((\iCtlVga|greenComb[0]~4_combout\ & \iCtlVga|greenComb[0]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \iCtlVga|greenComb[0]~4_combout\,
	datab => \iCtlVga|blank~6_combout\,
	datac => \iCtlVga|greenComb[0]~5_combout\,
	datad => \gin~16_combout\,
	combout => \iCtlVga|greenComb[0]~6_combout\);

-- Location: FF_X46_Y35_N13
\iCtlVga|gOut[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	asdata => \iCtlVga|greenComb[0]~6_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|gOut\(0));

-- Location: FF_X46_Y35_N27
\iCtlVga|gOut[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	asdata => \iCtlVga|greenComb[0]~6_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|gOut\(1));

-- Location: LCCOMB_X46_Y35_N0
\iCtlVga|gOut[2]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|gOut[2]~feeder_combout\ = \iCtlVga|greenComb[0]~6_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \iCtlVga|greenComb[0]~6_combout\,
	combout => \iCtlVga|gOut[2]~feeder_combout\);

-- Location: FF_X46_Y35_N1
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

-- Location: LCCOMB_X46_Y35_N6
\iCtlVga|gOut[3]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|gOut[3]~feeder_combout\ = \iCtlVga|greenComb[0]~6_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \iCtlVga|greenComb[0]~6_combout\,
	combout => \iCtlVga|gOut[3]~feeder_combout\);

-- Location: FF_X46_Y35_N7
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

-- Location: LCCOMB_X46_Y35_N26
\iCtlVga|blueComb[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|blueComb[0]~0_combout\ = (\gin~11_combout\ & \gin~9_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gin~11_combout\,
	datad => \gin~9_combout\,
	combout => \iCtlVga|blueComb[0]~0_combout\);

-- Location: LCCOMB_X46_Y35_N22
\iCtlVga|blueComb[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|blueComb[0]~1_combout\ = (!\iCtlVga|blank~6_combout\ & ((\gin~16_combout\) # ((\gin~13_combout\ & \iCtlVga|blueComb[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gin~13_combout\,
	datab => \iCtlVga|blank~6_combout\,
	datac => \iCtlVga|blueComb[0]~0_combout\,
	datad => \gin~16_combout\,
	combout => \iCtlVga|blueComb[0]~1_combout\);

-- Location: LCCOMB_X46_Y35_N16
\iCtlVga|bOut[0]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \iCtlVga|bOut[0]~feeder_combout\ = \iCtlVga|blueComb[0]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \iCtlVga|blueComb[0]~1_combout\,
	combout => \iCtlVga|bOut[0]~feeder_combout\);

-- Location: FF_X46_Y35_N17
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

-- Location: FF_X46_Y35_N31
\iCtlVga|bOut[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	asdata => \iCtlVga|blueComb[0]~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|bOut\(1));

-- Location: FF_X46_Y35_N29
\iCtlVga|bOut[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	asdata => \iCtlVga|blueComb[0]~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|bOut\(2));

-- Location: FF_X46_Y35_N23
\iCtlVga|bOut[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \iCtlVga|ckdiv2~clkctrl_outclk\,
	d => \iCtlVga|blueComb[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \iCtlVga|bOut\(3));

-- Location: FF_X44_Y42_N11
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

-- Location: LCCOMB_X44_Y42_N20
\UUT_accel|WideOr3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|WideOr3~combout\ = (\UUT_accel|currentState.ST07~q\) # ((\UUT_accel|currentState.ST06~q\) # (\UUT_accel|currentState.ST02~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.ST07~q\,
	datab => \UUT_accel|currentState.ST06~q\,
	datac => \UUT_accel|currentState.ST02~q\,
	combout => \UUT_accel|WideOr3~combout\);

-- Location: FF_X44_Y42_N21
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

-- Location: LCCOMB_X46_Y42_N18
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

-- Location: LCCOMB_X46_Y42_N6
\UUT_accel|iacc|Selector37~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~5_combout\ = (\UUT_accel|iacc|Selector37~4_combout\) # ((\UUT_accel|iacc|address_reg\(4) & ((\UUT_accel|iacc|currentState.st09~q\) # (\UUT_accel|iacc|currentState.st10~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|address_reg\(4),
	datab => \UUT_accel|iacc|currentState.st09~q\,
	datac => \UUT_accel|iacc|currentState.st10~q\,
	datad => \UUT_accel|iacc|Selector37~4_combout\,
	combout => \UUT_accel|iacc|Selector37~5_combout\);

-- Location: FF_X44_Y42_N19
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

-- Location: LCCOMB_X49_Y42_N28
\UUT_accel|iacc|Selector37~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~1_combout\ = (\UUT_accel|iacc|currentState.st02~q\) # ((\UUT_accel|iacc|address_reg\(1) & ((\UUT_accel|iacc|currentState.st16~q\) # (\UUT_accel|iacc|currentState.st15~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st16~q\,
	datab => \UUT_accel|iacc|address_reg\(1),
	datac => \UUT_accel|iacc|currentState.st15~q\,
	datad => \UUT_accel|iacc|currentState.st02~q\,
	combout => \UUT_accel|iacc|Selector37~1_combout\);

-- Location: LCCOMB_X46_Y42_N20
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

-- Location: FF_X46_Y42_N21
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

-- Location: LCCOMB_X46_Y39_N8
\UUT_accel|iacc|Selector37~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~2_combout\ = (\UUT_accel|iacc|currentState.st12~q\) # ((\UUT_accel|iacc|currentState.st27~q\) # ((\UUT_accel|iacc|currentState.st28~q\) # (\UUT_accel|iacc|currentState.st11~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st12~q\,
	datab => \UUT_accel|iacc|currentState.st27~q\,
	datac => \UUT_accel|iacc|currentState.st28~q\,
	datad => \UUT_accel|iacc|currentState.st11~q\,
	combout => \UUT_accel|iacc|Selector37~2_combout\);

-- Location: LCCOMB_X44_Y42_N16
\UUT_accel|WideOr4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|WideOr4~0_combout\ = (\UUT_accel|currentState.ST07~q\) # ((\UUT_accel|currentState.ST02~q\) # ((\UUT_accel|currentState.ST04~q\) # (!\UUT_accel|currentState.ST01~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.ST07~q\,
	datab => \UUT_accel|currentState.ST02~q\,
	datac => \UUT_accel|currentState.ST01~q\,
	datad => \UUT_accel|currentState.ST04~q\,
	combout => \UUT_accel|WideOr4~0_combout\);

-- Location: FF_X44_Y42_N17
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

-- Location: LCCOMB_X49_Y42_N4
\UUT_accel|iacc|Selector37~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~0_combout\ = (\UUT_accel|iacc|currentState.st01~q\) # ((\UUT_accel|iacc|address_reg\(0) & ((\UUT_accel|iacc|currentState.st17~q\) # (\UUT_accel|iacc|currentState.st18~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|address_reg\(0),
	datab => \UUT_accel|iacc|currentState.st17~q\,
	datac => \UUT_accel|iacc|currentState.st18~q\,
	datad => \UUT_accel|iacc|currentState.st01~q\,
	combout => \UUT_accel|iacc|Selector37~0_combout\);

-- Location: LCCOMB_X46_Y39_N18
\UUT_accel|iacc|Selector37~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~3_combout\ = (\UUT_accel|iacc|Selector37~1_combout\) # ((\UUT_accel|iacc|Selector37~0_combout\) # ((\UUT_accel|iacc|address_reg\(3) & \UUT_accel|iacc|Selector37~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|Selector37~1_combout\,
	datab => \UUT_accel|iacc|address_reg\(3),
	datac => \UUT_accel|iacc|Selector37~2_combout\,
	datad => \UUT_accel|iacc|Selector37~0_combout\,
	combout => \UUT_accel|iacc|Selector37~3_combout\);

-- Location: LCCOMB_X44_Y42_N26
\UUT_accel|WideOr0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|WideOr0~combout\ = (\UUT_accel|currentState.ST07~q\) # ((\UUT_accel|currentState.ST06~q\) # ((\UUT_accel|address[1]~0_combout\) # (!\UUT_accel|WideOr0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|currentState.ST07~q\,
	datab => \UUT_accel|currentState.ST06~q\,
	datac => \UUT_accel|WideOr0~0_combout\,
	datad => \UUT_accel|address[1]~0_combout\,
	combout => \UUT_accel|WideOr0~combout\);

-- Location: FF_X44_Y42_N27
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

-- Location: LCCOMB_X44_Y42_N24
\UUT_accel|WideOr1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|WideOr1~combout\ = (\UUT_accel|currentState.ST02~q\) # (\UUT_accel|iacc|address_mux~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \UUT_accel|currentState.ST02~q\,
	datad => \UUT_accel|iacc|address_mux~0_combout\,
	combout => \UUT_accel|WideOr1~combout\);

-- Location: FF_X44_Y42_N25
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

-- Location: LCCOMB_X46_Y42_N2
\UUT_accel|iacc|Selector37~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~6_combout\ = (\UUT_accel|iacc|address_reg\(5) & ((\UUT_accel|iacc|currentState.st07~q\) # (\UUT_accel|iacc|currentState.st08~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st07~q\,
	datac => \UUT_accel|iacc|currentState.st08~q\,
	datad => \UUT_accel|iacc|address_reg\(5),
	combout => \UUT_accel|iacc|Selector37~6_combout\);

-- Location: LCCOMB_X46_Y39_N0
\UUT_accel|iacc|Selector37~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~7_combout\ = (\UUT_accel|iacc|Selector37~6_combout\) # ((\UUT_accel|iacc|address_reg\(7) & ((\UUT_accel|iacc|currentState.st04~q\) # (\UUT_accel|iacc|currentState.st03~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|address_reg\(7),
	datab => \UUT_accel|iacc|Selector37~6_combout\,
	datac => \UUT_accel|iacc|currentState.st04~q\,
	datad => \UUT_accel|iacc|currentState.st03~q\,
	combout => \UUT_accel|iacc|Selector37~7_combout\);

-- Location: LCCOMB_X49_Y42_N30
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

-- Location: LCCOMB_X45_Y39_N24
\UUT_accel|iacc|Selector37~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|Selector37~8_combout\ = (\UUT_accel|iacc|Selector37~5_combout\) # ((\UUT_accel|iacc|Selector37~3_combout\) # ((\UUT_accel|iacc|Selector37~7_combout\) # (!\UUT_accel|iacc|WideOr1~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|Selector37~5_combout\,
	datab => \UUT_accel|iacc|Selector37~3_combout\,
	datac => \UUT_accel|iacc|Selector37~7_combout\,
	datad => \UUT_accel|iacc|WideOr1~0_combout\,
	combout => \UUT_accel|iacc|Selector37~8_combout\);

-- Location: LCCOMB_X46_Y40_N28
\UUT_accel|iacc|WideOr0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|WideOr0~0_combout\ = (\UUT_accel|iacc|currentState.st03~q\) # ((\UUT_accel|iacc|currentState.st11~q\) # ((\UUT_accel|iacc|currentState.st27~q\) # (\UUT_accel|iacc|currentState.st02~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st03~q\,
	datab => \UUT_accel|iacc|currentState.st11~q\,
	datac => \UUT_accel|iacc|currentState.st27~q\,
	datad => \UUT_accel|iacc|currentState.st02~q\,
	combout => \UUT_accel|iacc|WideOr0~0_combout\);

-- Location: LCCOMB_X46_Y42_N24
\UUT_accel|iacc|WideOr0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|WideOr0~1_combout\ = (\UUT_accel|iacc|currentState.st09~q\) # ((\UUT_accel|iacc|currentState.st13~q\) # ((\UUT_accel|iacc|currentState.st05~q\) # (\UUT_accel|iacc|currentState.st07~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st09~q\,
	datab => \UUT_accel|iacc|currentState.st13~q\,
	datac => \UUT_accel|iacc|currentState.st05~q\,
	datad => \UUT_accel|iacc|currentState.st07~q\,
	combout => \UUT_accel|iacc|WideOr0~1_combout\);

-- Location: LCCOMB_X46_Y40_N18
\UUT_accel|iacc|WideOr0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|WideOr0~2_combout\ = (\UUT_accel|iacc|WideOr0~0_combout\) # (\UUT_accel|iacc|WideOr0~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \UUT_accel|iacc|WideOr0~0_combout\,
	datac => \UUT_accel|iacc|WideOr0~1_combout\,
	combout => \UUT_accel|iacc|WideOr0~2_combout\);

-- Location: LCCOMB_X46_Y39_N6
\UUT_accel|iacc|WideOr0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|WideOr0~4_combout\ = (\UUT_accel|iacc|currentState.st25~q\) # ((\UUT_accel|iacc|currentState.st29~q\) # ((\UUT_accel|iacc|currentState.st23~q\) # (\UUT_accel|iacc|currentState.st31~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st25~q\,
	datab => \UUT_accel|iacc|currentState.st29~q\,
	datac => \UUT_accel|iacc|currentState.st23~q\,
	datad => \UUT_accel|iacc|currentState.st31~q\,
	combout => \UUT_accel|iacc|WideOr0~4_combout\);

-- Location: LCCOMB_X47_Y40_N8
\UUT_accel|iacc|WideOr0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|WideOr0~3_combout\ = (\UUT_accel|iacc|currentState.st17~q\) # ((\UUT_accel|iacc|currentState.st21~q\) # ((\UUT_accel|iacc|currentState.st19~q\) # (\UUT_accel|iacc|currentState.st15~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st17~q\,
	datab => \UUT_accel|iacc|currentState.st21~q\,
	datac => \UUT_accel|iacc|currentState.st19~q\,
	datad => \UUT_accel|iacc|currentState.st15~q\,
	combout => \UUT_accel|iacc|WideOr0~3_combout\);

-- Location: LCCOMB_X47_Y36_N8
\UUT_accel|iacc|WideOr0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \UUT_accel|iacc|WideOr0~combout\ = (\UUT_accel|iacc|currentState.st33~q\) # ((\UUT_accel|iacc|WideOr0~2_combout\) # ((\UUT_accel|iacc|WideOr0~4_combout\) # (\UUT_accel|iacc|WideOr0~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UUT_accel|iacc|currentState.st33~q\,
	datab => \UUT_accel|iacc|WideOr0~2_combout\,
	datac => \UUT_accel|iacc|WideOr0~4_combout\,
	datad => \UUT_accel|iacc|WideOr0~3_combout\,
	combout => \UUT_accel|iacc|WideOr0~combout\);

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


