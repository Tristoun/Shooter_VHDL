-- Copyright (C) 2020  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details, at
-- https://fpgasoftware.intel.com/eula.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 20.1.0 Build 711 06/05/2020 SJ Lite Edition"

-- DATE "10/13/2025 18:19:00"

-- 
-- Device: Altera 10M50DAF484C7G Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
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
	ck : IN std_logic;
	rst : IN std_logic;
	pause : IN std_logic;
	hex0 : OUT std_logic_vector(0 TO 7);
	hex1 : OUT std_logic_vector(0 TO 7);
	hex2 : OUT std_logic_vector(0 TO 7);
	hex3 : OUT std_logic_vector(0 TO 7);
	hex4 : OUT std_logic_vector(0 TO 7);
	hex5 : OUT std_logic_vector(0 TO 7)
	);
END top;

-- Design Ports Information
-- hex0[7]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex0[6]	=>  Location: PIN_C17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex0[5]	=>  Location: PIN_D17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex0[4]	=>  Location: PIN_E16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex0[3]	=>  Location: PIN_C16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex0[2]	=>  Location: PIN_C15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex0[1]	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex0[0]	=>  Location: PIN_C14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex1[7]	=>  Location: PIN_A16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex1[6]	=>  Location: PIN_B17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex1[5]	=>  Location: PIN_A18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex1[4]	=>  Location: PIN_A17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex1[3]	=>  Location: PIN_B16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex1[2]	=>  Location: PIN_E18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex1[1]	=>  Location: PIN_D18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex1[0]	=>  Location: PIN_C18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex2[7]	=>  Location: PIN_A19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex2[6]	=>  Location: PIN_B22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex2[5]	=>  Location: PIN_C22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex2[4]	=>  Location: PIN_B21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex2[3]	=>  Location: PIN_A21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex2[2]	=>  Location: PIN_B19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex2[1]	=>  Location: PIN_A20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex2[0]	=>  Location: PIN_B20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex3[7]	=>  Location: PIN_D22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex3[6]	=>  Location: PIN_E17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex3[5]	=>  Location: PIN_D19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex3[4]	=>  Location: PIN_C20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex3[3]	=>  Location: PIN_C19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex3[2]	=>  Location: PIN_E21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex3[1]	=>  Location: PIN_E22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex3[0]	=>  Location: PIN_F21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex4[7]	=>  Location: PIN_F17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex4[6]	=>  Location: PIN_F20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex4[5]	=>  Location: PIN_F19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex4[4]	=>  Location: PIN_H19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex4[3]	=>  Location: PIN_J18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex4[2]	=>  Location: PIN_E19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex4[1]	=>  Location: PIN_E20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex4[0]	=>  Location: PIN_F18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex5[7]	=>  Location: PIN_L19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex5[6]	=>  Location: PIN_N20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex5[5]	=>  Location: PIN_N19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex5[4]	=>  Location: PIN_M20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex5[3]	=>  Location: PIN_N18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex5[2]	=>  Location: PIN_L18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex5[1]	=>  Location: PIN_K20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex5[0]	=>  Location: PIN_J20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- pause	=>  Location: PIN_K14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ck	=>  Location: PIN_N15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rst	=>  Location: PIN_N14,	 I/O Standard: 2.5 V,	 Current Strength: Default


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
SIGNAL ww_ck : std_logic;
SIGNAL ww_rst : std_logic;
SIGNAL ww_pause : std_logic;
SIGNAL ww_hex0 : std_logic_vector(0 TO 7);
SIGNAL ww_hex1 : std_logic_vector(0 TO 7);
SIGNAL ww_hex2 : std_logic_vector(0 TO 7);
SIGNAL ww_hex3 : std_logic_vector(0 TO 7);
SIGNAL ww_hex4 : std_logic_vector(0 TO 7);
SIGNAL ww_hex5 : std_logic_vector(0 TO 7);
SIGNAL \~QUARTUS_CREATED_ADC1~_CHSEL_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_ADC2~_CHSEL_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \rst~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \ck~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \~QUARTUS_CREATED_UNVM~~busy\ : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC1~~eoc\ : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC2~~eoc\ : std_logic;
SIGNAL \hex0[7]~output_o\ : std_logic;
SIGNAL \hex0[6]~output_o\ : std_logic;
SIGNAL \hex0[5]~output_o\ : std_logic;
SIGNAL \hex0[4]~output_o\ : std_logic;
SIGNAL \hex0[3]~output_o\ : std_logic;
SIGNAL \hex0[2]~output_o\ : std_logic;
SIGNAL \hex0[1]~output_o\ : std_logic;
SIGNAL \hex0[0]~output_o\ : std_logic;
SIGNAL \hex1[7]~output_o\ : std_logic;
SIGNAL \hex1[6]~output_o\ : std_logic;
SIGNAL \hex1[5]~output_o\ : std_logic;
SIGNAL \hex1[4]~output_o\ : std_logic;
SIGNAL \hex1[3]~output_o\ : std_logic;
SIGNAL \hex1[2]~output_o\ : std_logic;
SIGNAL \hex1[1]~output_o\ : std_logic;
SIGNAL \hex1[0]~output_o\ : std_logic;
SIGNAL \hex2[7]~output_o\ : std_logic;
SIGNAL \hex2[6]~output_o\ : std_logic;
SIGNAL \hex2[5]~output_o\ : std_logic;
SIGNAL \hex2[4]~output_o\ : std_logic;
SIGNAL \hex2[3]~output_o\ : std_logic;
SIGNAL \hex2[2]~output_o\ : std_logic;
SIGNAL \hex2[1]~output_o\ : std_logic;
SIGNAL \hex2[0]~output_o\ : std_logic;
SIGNAL \hex3[7]~output_o\ : std_logic;
SIGNAL \hex3[6]~output_o\ : std_logic;
SIGNAL \hex3[5]~output_o\ : std_logic;
SIGNAL \hex3[4]~output_o\ : std_logic;
SIGNAL \hex3[3]~output_o\ : std_logic;
SIGNAL \hex3[2]~output_o\ : std_logic;
SIGNAL \hex3[1]~output_o\ : std_logic;
SIGNAL \hex3[0]~output_o\ : std_logic;
SIGNAL \hex4[7]~output_o\ : std_logic;
SIGNAL \hex4[6]~output_o\ : std_logic;
SIGNAL \hex4[5]~output_o\ : std_logic;
SIGNAL \hex4[4]~output_o\ : std_logic;
SIGNAL \hex4[3]~output_o\ : std_logic;
SIGNAL \hex4[2]~output_o\ : std_logic;
SIGNAL \hex4[1]~output_o\ : std_logic;
SIGNAL \hex4[0]~output_o\ : std_logic;
SIGNAL \hex5[7]~output_o\ : std_logic;
SIGNAL \hex5[6]~output_o\ : std_logic;
SIGNAL \hex5[5]~output_o\ : std_logic;
SIGNAL \hex5[4]~output_o\ : std_logic;
SIGNAL \hex5[3]~output_o\ : std_logic;
SIGNAL \hex5[2]~output_o\ : std_logic;
SIGNAL \hex5[1]~output_o\ : std_logic;
SIGNAL \hex5[0]~output_o\ : std_logic;
SIGNAL \ck~input_o\ : std_logic;
SIGNAL \ck~inputclkctrl_outclk\ : std_logic;
SIGNAL \pause~input_o\ : std_logic;
SIGNAL \add_period[0]~26_combout\ : std_logic;
SIGNAL \Add1~2_combout\ : std_logic;
SIGNAL \add_period[1]~25_combout\ : std_logic;
SIGNAL \Add1~3\ : std_logic;
SIGNAL \Add1~4_combout\ : std_logic;
SIGNAL \Add1~5\ : std_logic;
SIGNAL \Add1~6_combout\ : std_logic;
SIGNAL \Add1~7\ : std_logic;
SIGNAL \Add1~8_combout\ : std_logic;
SIGNAL \Add1~9\ : std_logic;
SIGNAL \Add1~10_combout\ : std_logic;
SIGNAL \Add1~11\ : std_logic;
SIGNAL \Add1~12_combout\ : std_logic;
SIGNAL \Add1~13\ : std_logic;
SIGNAL \Add1~14_combout\ : std_logic;
SIGNAL \Add1~15\ : std_logic;
SIGNAL \Add1~16_combout\ : std_logic;
SIGNAL \Add1~17\ : std_logic;
SIGNAL \Add1~18_combout\ : std_logic;
SIGNAL \Add1~19\ : std_logic;
SIGNAL \Add1~20_combout\ : std_logic;
SIGNAL \Add1~21\ : std_logic;
SIGNAL \Add1~22_combout\ : std_logic;
SIGNAL \Add1~23\ : std_logic;
SIGNAL \Add1~24_combout\ : std_logic;
SIGNAL \Add1~25\ : std_logic;
SIGNAL \Add1~26_combout\ : std_logic;
SIGNAL \Add1~27\ : std_logic;
SIGNAL \Add1~28_combout\ : std_logic;
SIGNAL \Equal1~8_combout\ : std_logic;
SIGNAL \Add1~29\ : std_logic;
SIGNAL \Add1~30_combout\ : std_logic;
SIGNAL \Add1~31\ : std_logic;
SIGNAL \Add1~32_combout\ : std_logic;
SIGNAL \Add1~33\ : std_logic;
SIGNAL \Add1~34_combout\ : std_logic;
SIGNAL \Add1~35\ : std_logic;
SIGNAL \Add1~36_combout\ : std_logic;
SIGNAL \Add1~37\ : std_logic;
SIGNAL \Add1~38_combout\ : std_logic;
SIGNAL \Add1~39\ : std_logic;
SIGNAL \Add1~40_combout\ : std_logic;
SIGNAL \Add1~41\ : std_logic;
SIGNAL \Add1~42_combout\ : std_logic;
SIGNAL \Add1~43\ : std_logic;
SIGNAL \Add1~44_combout\ : std_logic;
SIGNAL \Add1~45\ : std_logic;
SIGNAL \Add1~46_combout\ : std_logic;
SIGNAL \Add1~47\ : std_logic;
SIGNAL \Add1~48_combout\ : std_logic;
SIGNAL \add_period[24]~28_combout\ : std_logic;
SIGNAL \Add1~49\ : std_logic;
SIGNAL \Add1~50_combout\ : std_logic;
SIGNAL \add_period[25]~27_combout\ : std_logic;
SIGNAL \Equal1~5_combout\ : std_logic;
SIGNAL \Equal1~6_combout\ : std_logic;
SIGNAL \Equal1~3_combout\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \Equal1~2_combout\ : std_logic;
SIGNAL \Equal1~1_combout\ : std_logic;
SIGNAL \Equal1~4_combout\ : std_logic;
SIGNAL \Equal1~7_combout\ : std_logic;
SIGNAL \Equal1~9_combout\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
SIGNAL \cpt[13]~0_combout\ : std_logic;
SIGNAL \cpt[0]~3_combout\ : std_logic;
SIGNAL \rst~input_o\ : std_logic;
SIGNAL \rst~inputclkctrl_outclk\ : std_logic;
SIGNAL \Add0~1\ : std_logic;
SIGNAL \Add0~3\ : std_logic;
SIGNAL \Add0~4_combout\ : std_logic;
SIGNAL \cpt[2]~2_combout\ : std_logic;
SIGNAL \Add0~5\ : std_logic;
SIGNAL \Add0~6_combout\ : std_logic;
SIGNAL \cpt[3]~5_combout\ : std_logic;
SIGNAL \Add0~7\ : std_logic;
SIGNAL \Add0~8_combout\ : std_logic;
SIGNAL \cpt[4]~7_combout\ : std_logic;
SIGNAL \Add0~9\ : std_logic;
SIGNAL \Add0~10_combout\ : std_logic;
SIGNAL \cpt[5]~8_combout\ : std_logic;
SIGNAL \Add0~11\ : std_logic;
SIGNAL \Add0~12_combout\ : std_logic;
SIGNAL \cpt[6]~6_combout\ : std_logic;
SIGNAL \Add0~13\ : std_logic;
SIGNAL \Add0~14_combout\ : std_logic;
SIGNAL \cpt[7]~9_combout\ : std_logic;
SIGNAL \Equal2~5_combout\ : std_logic;
SIGNAL \Add0~15\ : std_logic;
SIGNAL \Add0~16_combout\ : std_logic;
SIGNAL \cpt[8]~11_combout\ : std_logic;
SIGNAL \Add0~17\ : std_logic;
SIGNAL \Add0~18_combout\ : std_logic;
SIGNAL \cpt[9]~12_combout\ : std_logic;
SIGNAL \Add0~19\ : std_logic;
SIGNAL \Add0~20_combout\ : std_logic;
SIGNAL \cpt[10]~10_combout\ : std_logic;
SIGNAL \Equal2~6_combout\ : std_logic;
SIGNAL \Add0~21\ : std_logic;
SIGNAL \Add0~22_combout\ : std_logic;
SIGNAL \cpt[11]~13_combout\ : std_logic;
SIGNAL \Add0~23\ : std_logic;
SIGNAL \Add0~24_combout\ : std_logic;
SIGNAL \cpt[12]~15_combout\ : std_logic;
SIGNAL \Add0~25\ : std_logic;
SIGNAL \Add0~26_combout\ : std_logic;
SIGNAL \cpt[13]~16_combout\ : std_logic;
SIGNAL \Add0~27\ : std_logic;
SIGNAL \Add0~28_combout\ : std_logic;
SIGNAL \cpt[14]~14_combout\ : std_logic;
SIGNAL \Add0~29\ : std_logic;
SIGNAL \Add0~30_combout\ : std_logic;
SIGNAL \cpt[15]~17_combout\ : std_logic;
SIGNAL \Add0~31\ : std_logic;
SIGNAL \Add0~32_combout\ : std_logic;
SIGNAL \cpt[16]~19_combout\ : std_logic;
SIGNAL \Add0~33\ : std_logic;
SIGNAL \Add0~34_combout\ : std_logic;
SIGNAL \cpt[17]~20_combout\ : std_logic;
SIGNAL \Add0~35\ : std_logic;
SIGNAL \Add0~36_combout\ : std_logic;
SIGNAL \cpt[18]~18_combout\ : std_logic;
SIGNAL \Equal2~3_combout\ : std_logic;
SIGNAL \Add0~37\ : std_logic;
SIGNAL \Add0~38_combout\ : std_logic;
SIGNAL \cpt[19]~21_combout\ : std_logic;
SIGNAL \Equal2~1_combout\ : std_logic;
SIGNAL \Equal2~0_combout\ : std_logic;
SIGNAL \Add0~39\ : std_logic;
SIGNAL \Add0~40_combout\ : std_logic;
SIGNAL \cpt[20]~23_combout\ : std_logic;
SIGNAL \Add0~41\ : std_logic;
SIGNAL \Add0~42_combout\ : std_logic;
SIGNAL \cpt[21]~24_combout\ : std_logic;
SIGNAL \Add0~43\ : std_logic;
SIGNAL \Add0~44_combout\ : std_logic;
SIGNAL \cpt[22]~22_combout\ : std_logic;
SIGNAL \Add0~45\ : std_logic;
SIGNAL \Add0~46_combout\ : std_logic;
SIGNAL \cpt[23]~25_combout\ : std_logic;
SIGNAL \Equal2~2_combout\ : std_logic;
SIGNAL \Equal2~4_combout\ : std_logic;
SIGNAL \Equal2~7_combout\ : std_logic;
SIGNAL \cpt[3]~1_combout\ : std_logic;
SIGNAL \Add0~2_combout\ : std_logic;
SIGNAL \cpt[1]~4_combout\ : std_logic;
SIGNAL \hex0~0_combout\ : std_logic;
SIGNAL \hex0~1_combout\ : std_logic;
SIGNAL \hex0~2_combout\ : std_logic;
SIGNAL \hex0~3_combout\ : std_logic;
SIGNAL \hex0~4_combout\ : std_logic;
SIGNAL \hex0~5_combout\ : std_logic;
SIGNAL \hex0~6_combout\ : std_logic;
SIGNAL \hex1~0_combout\ : std_logic;
SIGNAL \hex1~1_combout\ : std_logic;
SIGNAL \hex1~2_combout\ : std_logic;
SIGNAL \hex1~3_combout\ : std_logic;
SIGNAL \hex1~4_combout\ : std_logic;
SIGNAL \hex1~5_combout\ : std_logic;
SIGNAL \hex1~6_combout\ : std_logic;
SIGNAL \hex2~0_combout\ : std_logic;
SIGNAL \hex2~1_combout\ : std_logic;
SIGNAL \hex2~2_combout\ : std_logic;
SIGNAL \hex2~3_combout\ : std_logic;
SIGNAL \hex2~4_combout\ : std_logic;
SIGNAL \hex2~5_combout\ : std_logic;
SIGNAL \hex2~6_combout\ : std_logic;
SIGNAL \hex3~0_combout\ : std_logic;
SIGNAL \hex3~1_combout\ : std_logic;
SIGNAL \hex3~2_combout\ : std_logic;
SIGNAL \hex3~3_combout\ : std_logic;
SIGNAL \hex3~4_combout\ : std_logic;
SIGNAL \hex3~5_combout\ : std_logic;
SIGNAL \hex3~6_combout\ : std_logic;
SIGNAL \hex4~0_combout\ : std_logic;
SIGNAL \hex4~1_combout\ : std_logic;
SIGNAL \hex4~2_combout\ : std_logic;
SIGNAL \hex4~3_combout\ : std_logic;
SIGNAL \hex4~4_combout\ : std_logic;
SIGNAL \hex4~5_combout\ : std_logic;
SIGNAL \hex4~6_combout\ : std_logic;
SIGNAL \hex5~0_combout\ : std_logic;
SIGNAL \hex5~1_combout\ : std_logic;
SIGNAL \hex5~2_combout\ : std_logic;
SIGNAL \hex5~3_combout\ : std_logic;
SIGNAL \hex5~4_combout\ : std_logic;
SIGNAL \hex5~5_combout\ : std_logic;
SIGNAL \hex5~6_combout\ : std_logic;
SIGNAL cpt : std_logic_vector(23 DOWNTO 0);
SIGNAL \ALT_INV_rst~inputclkctrl_outclk\ : std_logic;

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_ck <= ck;
ww_rst <= rst;
ww_pause <= pause;
hex0 <= ww_hex0;
hex1 <= ww_hex1;
hex2 <= ww_hex2;
hex3 <= ww_hex3;
hex4 <= ww_hex4;
hex5 <= ww_hex5;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\~QUARTUS_CREATED_ADC1~_CHSEL_bus\ <= (\~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\);

\~QUARTUS_CREATED_ADC2~_CHSEL_bus\ <= (\~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\);

\rst~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \rst~input_o\);

\ck~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \ck~input_o\);
\ALT_INV_rst~inputclkctrl_outclk\ <= NOT \rst~inputclkctrl_outclk\;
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

-- Location: IOOBUF_X66_Y54_N16
\hex0[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex0[7]~output_o\);

-- Location: IOOBUF_X74_Y54_N23
\hex0[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex0~0_combout\,
	devoe => ww_devoe,
	o => \hex0[6]~output_o\);

-- Location: IOOBUF_X74_Y54_N16
\hex0[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex0~1_combout\,
	devoe => ww_devoe,
	o => \hex0[5]~output_o\);

-- Location: IOOBUF_X74_Y54_N2
\hex0[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex0~2_combout\,
	devoe => ww_devoe,
	o => \hex0[4]~output_o\);

-- Location: IOOBUF_X62_Y54_N30
\hex0[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex0~3_combout\,
	devoe => ww_devoe,
	o => \hex0[3]~output_o\);

-- Location: IOOBUF_X60_Y54_N2
\hex0[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex0~4_combout\,
	devoe => ww_devoe,
	o => \hex0[2]~output_o\);

-- Location: IOOBUF_X74_Y54_N9
\hex0[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex0~5_combout\,
	devoe => ww_devoe,
	o => \hex0[1]~output_o\);

-- Location: IOOBUF_X58_Y54_N16
\hex0[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex0~6_combout\,
	devoe => ww_devoe,
	o => \hex0[0]~output_o\);

-- Location: IOOBUF_X60_Y54_N16
\hex1[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex1[7]~output_o\);

-- Location: IOOBUF_X69_Y54_N30
\hex1[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex1~0_combout\,
	devoe => ww_devoe,
	o => \hex1[6]~output_o\);

-- Location: IOOBUF_X66_Y54_N30
\hex1[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex1~1_combout\,
	devoe => ww_devoe,
	o => \hex1[5]~output_o\);

-- Location: IOOBUF_X64_Y54_N2
\hex1[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex1~2_combout\,
	devoe => ww_devoe,
	o => \hex1[4]~output_o\);

-- Location: IOOBUF_X60_Y54_N9
\hex1[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex1~3_combout\,
	devoe => ww_devoe,
	o => \hex1[3]~output_o\);

-- Location: IOOBUF_X78_Y49_N2
\hex1[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex1~4_combout\,
	devoe => ww_devoe,
	o => \hex1[2]~output_o\);

-- Location: IOOBUF_X78_Y49_N9
\hex1[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex1~5_combout\,
	devoe => ww_devoe,
	o => \hex1[1]~output_o\);

-- Location: IOOBUF_X69_Y54_N23
\hex1[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex1~6_combout\,
	devoe => ww_devoe,
	o => \hex1[0]~output_o\);

-- Location: IOOBUF_X66_Y54_N9
\hex2[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex2[7]~output_o\);

-- Location: IOOBUF_X78_Y43_N9
\hex2[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex2~0_combout\,
	devoe => ww_devoe,
	o => \hex2[6]~output_o\);

-- Location: IOOBUF_X78_Y35_N2
\hex2[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex2~1_combout\,
	devoe => ww_devoe,
	o => \hex2[5]~output_o\);

-- Location: IOOBUF_X78_Y43_N2
\hex2[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex2~2_combout\,
	devoe => ww_devoe,
	o => \hex2[4]~output_o\);

-- Location: IOOBUF_X78_Y44_N2
\hex2[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex2~3_combout\,
	devoe => ww_devoe,
	o => \hex2[3]~output_o\);

-- Location: IOOBUF_X69_Y54_N16
\hex2[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex2~4_combout\,
	devoe => ww_devoe,
	o => \hex2[2]~output_o\);

-- Location: IOOBUF_X66_Y54_N2
\hex2[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex2~5_combout\,
	devoe => ww_devoe,
	o => \hex2[1]~output_o\);

-- Location: IOOBUF_X78_Y44_N9
\hex2[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex2~6_combout\,
	devoe => ww_devoe,
	o => \hex2[0]~output_o\);

-- Location: IOOBUF_X78_Y35_N9
\hex3[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex3[7]~output_o\);

-- Location: IOOBUF_X78_Y43_N16
\hex3[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex3~0_combout\,
	devoe => ww_devoe,
	o => \hex3[6]~output_o\);

-- Location: IOOBUF_X78_Y41_N2
\hex3[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex3~1_combout\,
	devoe => ww_devoe,
	o => \hex3[5]~output_o\);

-- Location: IOOBUF_X78_Y41_N9
\hex3[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex3~2_combout\,
	devoe => ww_devoe,
	o => \hex3[4]~output_o\);

-- Location: IOOBUF_X69_Y54_N9
\hex3[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex3~3_combout\,
	devoe => ww_devoe,
	o => \hex3[3]~output_o\);

-- Location: IOOBUF_X78_Y33_N2
\hex3[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex3~4_combout\,
	devoe => ww_devoe,
	o => \hex3[2]~output_o\);

-- Location: IOOBUF_X78_Y33_N9
\hex3[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex3~5_combout\,
	devoe => ww_devoe,
	o => \hex3[1]~output_o\);

-- Location: IOOBUF_X78_Y35_N23
\hex3[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex3~6_combout\,
	devoe => ww_devoe,
	o => \hex3[0]~output_o\);

-- Location: IOOBUF_X78_Y43_N23
\hex4[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex4[7]~output_o\);

-- Location: IOOBUF_X78_Y35_N16
\hex4[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex4~0_combout\,
	devoe => ww_devoe,
	o => \hex4[6]~output_o\);

-- Location: IOOBUF_X78_Y40_N9
\hex4[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex4~1_combout\,
	devoe => ww_devoe,
	o => \hex4[5]~output_o\);

-- Location: IOOBUF_X78_Y45_N23
\hex4[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex4~2_combout\,
	devoe => ww_devoe,
	o => \hex4[4]~output_o\);

-- Location: IOOBUF_X78_Y42_N16
\hex4[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex4~3_combout\,
	devoe => ww_devoe,
	o => \hex4[3]~output_o\);

-- Location: IOOBUF_X78_Y40_N23
\hex4[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex4~4_combout\,
	devoe => ww_devoe,
	o => \hex4[2]~output_o\);

-- Location: IOOBUF_X78_Y40_N2
\hex4[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex4~5_combout\,
	devoe => ww_devoe,
	o => \hex4[1]~output_o\);

-- Location: IOOBUF_X78_Y40_N16
\hex4[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex4~6_combout\,
	devoe => ww_devoe,
	o => \hex4[0]~output_o\);

-- Location: IOOBUF_X78_Y37_N9
\hex5[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex5[7]~output_o\);

-- Location: IOOBUF_X78_Y34_N2
\hex5[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex5~0_combout\,
	devoe => ww_devoe,
	o => \hex5[6]~output_o\);

-- Location: IOOBUF_X78_Y34_N16
\hex5[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex5~1_combout\,
	devoe => ww_devoe,
	o => \hex5[5]~output_o\);

-- Location: IOOBUF_X78_Y34_N9
\hex5[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex5~2_combout\,
	devoe => ww_devoe,
	o => \hex5[4]~output_o\);

-- Location: IOOBUF_X78_Y34_N24
\hex5[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex5~3_combout\,
	devoe => ww_devoe,
	o => \hex5[3]~output_o\);

-- Location: IOOBUF_X78_Y37_N16
\hex5[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex5~4_combout\,
	devoe => ww_devoe,
	o => \hex5[2]~output_o\);

-- Location: IOOBUF_X78_Y42_N2
\hex5[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex5~5_combout\,
	devoe => ww_devoe,
	o => \hex5[1]~output_o\);

-- Location: IOOBUF_X78_Y45_N9
\hex5[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \hex5~6_combout\,
	devoe => ww_devoe,
	o => \hex5[0]~output_o\);

-- Location: IOIBUF_X78_Y29_N15
\ck~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ck,
	o => \ck~input_o\);

-- Location: CLKCTRL_G7
\ck~inputclkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \ck~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \ck~inputclkctrl_outclk\);

-- Location: IOIBUF_X78_Y41_N23
\pause~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_pause,
	o => \pause~input_o\);

-- Location: LCCOMB_X72_Y40_N26
\add_period[0]~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add_period[0]~26_combout\ = (!\add_period[0]~26_combout\ & !\Equal1~9_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \add_period[0]~26_combout\,
	datad => \Equal1~9_combout\,
	combout => \add_period[0]~26_combout\);

-- Location: LCCOMB_X71_Y41_N8
\Add1~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~2_combout\ = (\add_period[0]~26_combout\ & (\add_period[1]~25_combout\ $ (VCC))) # (!\add_period[0]~26_combout\ & (\add_period[1]~25_combout\ & VCC))
-- \Add1~3\ = CARRY((\add_period[0]~26_combout\ & \add_period[1]~25_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \add_period[0]~26_combout\,
	datab => \add_period[1]~25_combout\,
	datad => VCC,
	combout => \Add1~2_combout\,
	cout => \Add1~3\);

-- Location: LCCOMB_X72_Y41_N24
\add_period[1]~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add_period[1]~25_combout\ = (\Add1~2_combout\ & !\Equal1~9_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~2_combout\,
	datad => \Equal1~9_combout\,
	combout => \add_period[1]~25_combout\);

-- Location: LCCOMB_X71_Y41_N10
\Add1~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~4_combout\ = (\Add1~3\ & (((\Equal1~9_combout\)) # (!\Add1~4_combout\))) # (!\Add1~3\ & (((\Add1~4_combout\ & !\Equal1~9_combout\)) # (GND)))
-- \Add1~5\ = CARRY(((\Equal1~9_combout\) # (!\Add1~3\)) # (!\Add1~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~4_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~3\,
	combout => \Add1~4_combout\,
	cout => \Add1~5\);

-- Location: LCCOMB_X71_Y41_N12
\Add1~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~6_combout\ = (\Add1~5\ & (\Add1~6_combout\ & (!\Equal1~9_combout\ & VCC))) # (!\Add1~5\ & ((((\Add1~6_combout\ & !\Equal1~9_combout\)))))
-- \Add1~7\ = CARRY((\Add1~6_combout\ & (!\Equal1~9_combout\ & !\Add1~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110100000010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~6_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~5\,
	combout => \Add1~6_combout\,
	cout => \Add1~7\);

-- Location: LCCOMB_X71_Y41_N14
\Add1~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~8_combout\ = (\Add1~7\ & (((\Equal1~9_combout\)) # (!\Add1~8_combout\))) # (!\Add1~7\ & (((\Add1~8_combout\ & !\Equal1~9_combout\)) # (GND)))
-- \Add1~9\ = CARRY(((\Equal1~9_combout\) # (!\Add1~7\)) # (!\Add1~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~8_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~7\,
	combout => \Add1~8_combout\,
	cout => \Add1~9\);

-- Location: LCCOMB_X71_Y41_N16
\Add1~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~10_combout\ = (\Add1~9\ & (\Add1~10_combout\ & (!\Equal1~9_combout\ & VCC))) # (!\Add1~9\ & ((((\Add1~10_combout\ & !\Equal1~9_combout\)))))
-- \Add1~11\ = CARRY((\Add1~10_combout\ & (!\Equal1~9_combout\ & !\Add1~9\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110100000010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~10_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~9\,
	combout => \Add1~10_combout\,
	cout => \Add1~11\);

-- Location: LCCOMB_X71_Y41_N18
\Add1~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~12_combout\ = (\Add1~11\ & (((\Equal1~9_combout\)) # (!\Add1~12_combout\))) # (!\Add1~11\ & (((\Add1~12_combout\ & !\Equal1~9_combout\)) # (GND)))
-- \Add1~13\ = CARRY(((\Equal1~9_combout\) # (!\Add1~11\)) # (!\Add1~12_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~12_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~11\,
	combout => \Add1~12_combout\,
	cout => \Add1~13\);

-- Location: LCCOMB_X71_Y41_N20
\Add1~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~14_combout\ = (\Add1~13\ & (\Add1~14_combout\ & (!\Equal1~9_combout\ & VCC))) # (!\Add1~13\ & ((((\Add1~14_combout\ & !\Equal1~9_combout\)))))
-- \Add1~15\ = CARRY((\Add1~14_combout\ & (!\Equal1~9_combout\ & !\Add1~13\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110100000010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~14_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~13\,
	combout => \Add1~14_combout\,
	cout => \Add1~15\);

-- Location: LCCOMB_X71_Y41_N22
\Add1~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~16_combout\ = (\Add1~15\ & (((\Equal1~9_combout\)) # (!\Add1~16_combout\))) # (!\Add1~15\ & (((\Add1~16_combout\ & !\Equal1~9_combout\)) # (GND)))
-- \Add1~17\ = CARRY(((\Equal1~9_combout\) # (!\Add1~15\)) # (!\Add1~16_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~16_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~15\,
	combout => \Add1~16_combout\,
	cout => \Add1~17\);

-- Location: LCCOMB_X71_Y41_N24
\Add1~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~18_combout\ = (\Add1~17\ & (\Add1~18_combout\ & (!\Equal1~9_combout\ & VCC))) # (!\Add1~17\ & ((((\Add1~18_combout\ & !\Equal1~9_combout\)))))
-- \Add1~19\ = CARRY((\Add1~18_combout\ & (!\Equal1~9_combout\ & !\Add1~17\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110100000010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~18_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~17\,
	combout => \Add1~18_combout\,
	cout => \Add1~19\);

-- Location: LCCOMB_X71_Y41_N26
\Add1~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~20_combout\ = (\Add1~19\ & (((\Equal1~9_combout\)) # (!\Add1~20_combout\))) # (!\Add1~19\ & (((\Add1~20_combout\ & !\Equal1~9_combout\)) # (GND)))
-- \Add1~21\ = CARRY(((\Equal1~9_combout\) # (!\Add1~19\)) # (!\Add1~20_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~20_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~19\,
	combout => \Add1~20_combout\,
	cout => \Add1~21\);

-- Location: LCCOMB_X71_Y41_N28
\Add1~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~22_combout\ = (\Add1~21\ & (!\Equal1~9_combout\ & (\Add1~22_combout\ & VCC))) # (!\Add1~21\ & ((((!\Equal1~9_combout\ & \Add1~22_combout\)))))
-- \Add1~23\ = CARRY((!\Equal1~9_combout\ & (\Add1~22_combout\ & !\Add1~21\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100101100000100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Equal1~9_combout\,
	datab => \Add1~22_combout\,
	datad => VCC,
	cin => \Add1~21\,
	combout => \Add1~22_combout\,
	cout => \Add1~23\);

-- Location: LCCOMB_X71_Y41_N30
\Add1~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~24_combout\ = (\Add1~23\ & (((\Equal1~9_combout\)) # (!\Add1~24_combout\))) # (!\Add1~23\ & (((\Add1~24_combout\ & !\Equal1~9_combout\)) # (GND)))
-- \Add1~25\ = CARRY(((\Equal1~9_combout\) # (!\Add1~23\)) # (!\Add1~24_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~24_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~23\,
	combout => \Add1~24_combout\,
	cout => \Add1~25\);

-- Location: LCCOMB_X71_Y40_N0
\Add1~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~26_combout\ = (\Add1~25\ & (!\Equal1~9_combout\ & (\Add1~26_combout\ & VCC))) # (!\Add1~25\ & ((((!\Equal1~9_combout\ & \Add1~26_combout\)))))
-- \Add1~27\ = CARRY((!\Equal1~9_combout\ & (\Add1~26_combout\ & !\Add1~25\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100101100000100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Equal1~9_combout\,
	datab => \Add1~26_combout\,
	datad => VCC,
	cin => \Add1~25\,
	combout => \Add1~26_combout\,
	cout => \Add1~27\);

-- Location: LCCOMB_X71_Y40_N2
\Add1~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~28_combout\ = (\Add1~27\ & ((\Equal1~9_combout\) # ((!\Add1~28_combout\)))) # (!\Add1~27\ & (((!\Equal1~9_combout\ & \Add1~28_combout\)) # (GND)))
-- \Add1~29\ = CARRY((\Equal1~9_combout\) # ((!\Add1~27\) # (!\Add1~28_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011010010111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Equal1~9_combout\,
	datab => \Add1~28_combout\,
	datad => VCC,
	cin => \Add1~27\,
	combout => \Add1~28_combout\,
	cout => \Add1~29\);

-- Location: LCCOMB_X71_Y40_N26
\Equal1~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal1~8_combout\ = (\Add1~24_combout\ & (\Add1~26_combout\ & (\Add1~14_combout\ & \Add1~28_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~24_combout\,
	datab => \Add1~26_combout\,
	datac => \Add1~14_combout\,
	datad => \Add1~28_combout\,
	combout => \Equal1~8_combout\);

-- Location: LCCOMB_X71_Y40_N4
\Add1~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~30_combout\ = (\Add1~29\ & (\Add1~30_combout\ & (!\Equal1~9_combout\ & VCC))) # (!\Add1~29\ & ((((\Add1~30_combout\ & !\Equal1~9_combout\)))))
-- \Add1~31\ = CARRY((\Add1~30_combout\ & (!\Equal1~9_combout\ & !\Add1~29\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110100000010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~30_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~29\,
	combout => \Add1~30_combout\,
	cout => \Add1~31\);

-- Location: LCCOMB_X71_Y40_N6
\Add1~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~32_combout\ = (\Add1~31\ & (((\Equal1~9_combout\)) # (!\Add1~32_combout\))) # (!\Add1~31\ & (((\Add1~32_combout\ & !\Equal1~9_combout\)) # (GND)))
-- \Add1~33\ = CARRY(((\Equal1~9_combout\) # (!\Add1~31\)) # (!\Add1~32_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~32_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~31\,
	combout => \Add1~32_combout\,
	cout => \Add1~33\);

-- Location: LCCOMB_X71_Y40_N8
\Add1~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~34_combout\ = (\Add1~33\ & (\Add1~34_combout\ & (!\Equal1~9_combout\ & VCC))) # (!\Add1~33\ & ((((\Add1~34_combout\ & !\Equal1~9_combout\)))))
-- \Add1~35\ = CARRY((\Add1~34_combout\ & (!\Equal1~9_combout\ & !\Add1~33\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110100000010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~34_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~33\,
	combout => \Add1~34_combout\,
	cout => \Add1~35\);

-- Location: LCCOMB_X71_Y40_N10
\Add1~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~36_combout\ = (\Add1~35\ & (((\Equal1~9_combout\)) # (!\Add1~36_combout\))) # (!\Add1~35\ & (((\Add1~36_combout\ & !\Equal1~9_combout\)) # (GND)))
-- \Add1~37\ = CARRY(((\Equal1~9_combout\) # (!\Add1~35\)) # (!\Add1~36_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~36_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~35\,
	combout => \Add1~36_combout\,
	cout => \Add1~37\);

-- Location: LCCOMB_X71_Y40_N12
\Add1~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~38_combout\ = (\Add1~37\ & (\Add1~38_combout\ & (!\Equal1~9_combout\ & VCC))) # (!\Add1~37\ & ((((\Add1~38_combout\ & !\Equal1~9_combout\)))))
-- \Add1~39\ = CARRY((\Add1~38_combout\ & (!\Equal1~9_combout\ & !\Add1~37\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110100000010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~38_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~37\,
	combout => \Add1~38_combout\,
	cout => \Add1~39\);

-- Location: LCCOMB_X71_Y40_N14
\Add1~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~40_combout\ = (\Add1~39\ & (((\Equal1~9_combout\)) # (!\Add1~40_combout\))) # (!\Add1~39\ & (((\Add1~40_combout\ & !\Equal1~9_combout\)) # (GND)))
-- \Add1~41\ = CARRY(((\Equal1~9_combout\) # (!\Add1~39\)) # (!\Add1~40_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~40_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~39\,
	combout => \Add1~40_combout\,
	cout => \Add1~41\);

-- Location: LCCOMB_X71_Y40_N16
\Add1~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~42_combout\ = (\Add1~41\ & (!\Equal1~9_combout\ & (\Add1~42_combout\ & VCC))) # (!\Add1~41\ & ((((!\Equal1~9_combout\ & \Add1~42_combout\)))))
-- \Add1~43\ = CARRY((!\Equal1~9_combout\ & (\Add1~42_combout\ & !\Add1~41\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100101100000100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Equal1~9_combout\,
	datab => \Add1~42_combout\,
	datad => VCC,
	cin => \Add1~41\,
	combout => \Add1~42_combout\,
	cout => \Add1~43\);

-- Location: LCCOMB_X71_Y40_N18
\Add1~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~44_combout\ = (\Add1~43\ & (((\Equal1~9_combout\)) # (!\Add1~44_combout\))) # (!\Add1~43\ & (((\Add1~44_combout\ & !\Equal1~9_combout\)) # (GND)))
-- \Add1~45\ = CARRY(((\Equal1~9_combout\) # (!\Add1~43\)) # (!\Add1~44_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~44_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~43\,
	combout => \Add1~44_combout\,
	cout => \Add1~45\);

-- Location: LCCOMB_X71_Y40_N20
\Add1~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~46_combout\ = (\Add1~45\ & (\Add1~46_combout\ & (!\Equal1~9_combout\ & VCC))) # (!\Add1~45\ & ((((\Add1~46_combout\ & !\Equal1~9_combout\)))))
-- \Add1~47\ = CARRY((\Add1~46_combout\ & (!\Equal1~9_combout\ & !\Add1~45\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110100000010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~46_combout\,
	datab => \Equal1~9_combout\,
	datad => VCC,
	cin => \Add1~45\,
	combout => \Add1~46_combout\,
	cout => \Add1~47\);

-- Location: LCCOMB_X71_Y40_N22
\Add1~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~48_combout\ = (\add_period[24]~28_combout\ & (!\Add1~47\)) # (!\add_period[24]~28_combout\ & ((\Add1~47\) # (GND)))
-- \Add1~49\ = CARRY((!\Add1~47\) # (!\add_period[24]~28_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \add_period[24]~28_combout\,
	datad => VCC,
	cin => \Add1~47\,
	combout => \Add1~48_combout\,
	cout => \Add1~49\);

-- Location: LCCOMB_X72_Y40_N6
\add_period[24]~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add_period[24]~28_combout\ = (!\Equal1~9_combout\ & \Add1~48_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Equal1~9_combout\,
	datad => \Add1~48_combout\,
	combout => \add_period[24]~28_combout\);

-- Location: LCCOMB_X71_Y40_N24
\Add1~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~50_combout\ = \Add1~49\ $ (!\add_period[25]~27_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \add_period[25]~27_combout\,
	cin => \Add1~49\,
	combout => \Add1~50_combout\);

-- Location: LCCOMB_X72_Y40_N24
\add_period[25]~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \add_period[25]~27_combout\ = (!\Equal1~9_combout\ & \Add1~50_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Equal1~9_combout\,
	datad => \Add1~50_combout\,
	combout => \add_period[25]~27_combout\);

-- Location: LCCOMB_X71_Y40_N30
\Equal1~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal1~5_combout\ = (\Add1~46_combout\ & (\Add1~42_combout\ & (!\Equal1~9_combout\ & \Add1~44_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~46_combout\,
	datab => \Add1~42_combout\,
	datac => \Equal1~9_combout\,
	datad => \Add1~44_combout\,
	combout => \Equal1~5_combout\);

-- Location: LCCOMB_X72_Y40_N18
\Equal1~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal1~6_combout\ = (!\add_period[24]~28_combout\ & (\add_period[25]~27_combout\ & (!\add_period[1]~25_combout\ & \Equal1~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \add_period[24]~28_combout\,
	datab => \add_period[25]~27_combout\,
	datac => \add_period[1]~25_combout\,
	datad => \Equal1~5_combout\,
	combout => \Equal1~6_combout\);

-- Location: LCCOMB_X72_Y40_N0
\Equal1~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal1~3_combout\ = (\Equal1~9_combout\) # ((!\Add1~36_combout\ & (!\Add1~32_combout\ & \add_period[0]~26_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~36_combout\,
	datab => \Add1~32_combout\,
	datac => \add_period[0]~26_combout\,
	datad => \Equal1~9_combout\,
	combout => \Equal1~3_combout\);

-- Location: LCCOMB_X71_Y41_N0
\Equal1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = (\Equal1~9_combout\) # ((!\Add1~20_combout\ & (!\Add1~22_combout\ & !\Add1~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~20_combout\,
	datab => \Add1~22_combout\,
	datac => \Equal1~9_combout\,
	datad => \Add1~18_combout\,
	combout => \Equal1~0_combout\);

-- Location: LCCOMB_X71_Y41_N4
\Equal1~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal1~2_combout\ = (\Equal1~9_combout\) # ((!\Add1~6_combout\ & (!\Add1~8_combout\ & !\Add1~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~6_combout\,
	datab => \Add1~8_combout\,
	datac => \Equal1~9_combout\,
	datad => \Add1~4_combout\,
	combout => \Equal1~2_combout\);

-- Location: LCCOMB_X71_Y41_N2
\Equal1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal1~1_combout\ = (\Equal1~9_combout\) # ((!\Add1~16_combout\ & (!\Add1~12_combout\ & !\Add1~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~16_combout\,
	datab => \Add1~12_combout\,
	datac => \Equal1~9_combout\,
	datad => \Add1~10_combout\,
	combout => \Equal1~1_combout\);

-- Location: LCCOMB_X71_Y41_N6
\Equal1~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal1~4_combout\ = (\Equal1~3_combout\ & (\Equal1~0_combout\ & (\Equal1~2_combout\ & \Equal1~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal1~3_combout\,
	datab => \Equal1~0_combout\,
	datac => \Equal1~2_combout\,
	datad => \Equal1~1_combout\,
	combout => \Equal1~4_combout\);

-- Location: LCCOMB_X71_Y40_N28
\Equal1~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal1~7_combout\ = (\Add1~38_combout\ & (\Add1~30_combout\ & (\Add1~34_combout\ & \Add1~40_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~38_combout\,
	datab => \Add1~30_combout\,
	datac => \Add1~34_combout\,
	datad => \Add1~40_combout\,
	combout => \Equal1~7_combout\);

-- Location: LCCOMB_X72_Y40_N8
\Equal1~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal1~9_combout\ = (\Equal1~8_combout\ & (\Equal1~6_combout\ & (\Equal1~4_combout\ & \Equal1~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal1~8_combout\,
	datab => \Equal1~6_combout\,
	datac => \Equal1~4_combout\,
	datad => \Equal1~7_combout\,
	combout => \Equal1~9_combout\);

-- Location: LCCOMB_X76_Y42_N8
\Add0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = cpt(0) $ (VCC)
-- \Add0~1\ = CARRY(cpt(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => cpt(0),
	datad => VCC,
	combout => \Add0~0_combout\,
	cout => \Add0~1\);

-- Location: LCCOMB_X75_Y41_N28
\cpt[13]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[13]~0_combout\ = (!\Equal2~7_combout\ & ((\pause~input_o\) # (!\Equal1~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pause~input_o\,
	datac => \Equal1~9_combout\,
	datad => \Equal2~7_combout\,
	combout => \cpt[13]~0_combout\);

-- Location: LCCOMB_X76_Y42_N2
\cpt[0]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[0]~3_combout\ = (\cpt[3]~1_combout\ & (((cpt(0) & \cpt[13]~0_combout\)))) # (!\cpt[3]~1_combout\ & ((\Add0~0_combout\) # ((cpt(0) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \Add0~0_combout\,
	datac => cpt(0),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[0]~3_combout\);

-- Location: IOIBUF_X78_Y29_N22
\rst~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst,
	o => \rst~input_o\);

-- Location: CLKCTRL_G9
\rst~inputclkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \rst~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \rst~inputclkctrl_outclk\);

-- Location: FF_X76_Y42_N3
\cpt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[0]~3_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(0));

-- Location: LCCOMB_X76_Y42_N10
\Add0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~2_combout\ = (cpt(1) & (!\Add0~1\)) # (!cpt(1) & ((\Add0~1\) # (GND)))
-- \Add0~3\ = CARRY((!\Add0~1\) # (!cpt(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt(1),
	datad => VCC,
	cin => \Add0~1\,
	combout => \Add0~2_combout\,
	cout => \Add0~3\);

-- Location: LCCOMB_X76_Y42_N12
\Add0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~4_combout\ = (cpt(2) & (\Add0~3\ $ (GND))) # (!cpt(2) & (!\Add0~3\ & VCC))
-- \Add0~5\ = CARRY((cpt(2) & !\Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt(2),
	datad => VCC,
	cin => \Add0~3\,
	combout => \Add0~4_combout\,
	cout => \Add0~5\);

-- Location: LCCOMB_X76_Y42_N4
\cpt[2]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[2]~2_combout\ = (\cpt[3]~1_combout\ & (((cpt(2) & \cpt[13]~0_combout\)))) # (!\cpt[3]~1_combout\ & ((\Add0~4_combout\) # ((cpt(2) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \Add0~4_combout\,
	datac => cpt(2),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[2]~2_combout\);

-- Location: FF_X76_Y42_N5
\cpt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[2]~2_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(2));

-- Location: LCCOMB_X76_Y42_N14
\Add0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~6_combout\ = (cpt(3) & (!\Add0~5\)) # (!cpt(3) & ((\Add0~5\) # (GND)))
-- \Add0~7\ = CARRY((!\Add0~5\) # (!cpt(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt(3),
	datad => VCC,
	cin => \Add0~5\,
	combout => \Add0~6_combout\,
	cout => \Add0~7\);

-- Location: LCCOMB_X75_Y42_N8
\cpt[3]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[3]~5_combout\ = (\Add0~6_combout\ & (((cpt(3) & \cpt[13]~0_combout\)) # (!\cpt[3]~1_combout\))) # (!\Add0~6_combout\ & (((cpt(3) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~6_combout\,
	datab => \cpt[3]~1_combout\,
	datac => cpt(3),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[3]~5_combout\);

-- Location: FF_X75_Y42_N9
\cpt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[3]~5_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(3));

-- Location: LCCOMB_X76_Y42_N16
\Add0~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~8_combout\ = (cpt(4) & (\Add0~7\ $ (GND))) # (!cpt(4) & (!\Add0~7\ & VCC))
-- \Add0~9\ = CARRY((cpt(4) & !\Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt(4),
	datad => VCC,
	cin => \Add0~7\,
	combout => \Add0~8_combout\,
	cout => \Add0~9\);

-- Location: LCCOMB_X76_Y42_N6
\cpt[4]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[4]~7_combout\ = (\cpt[3]~1_combout\ & (((cpt(4) & \cpt[13]~0_combout\)))) # (!\cpt[3]~1_combout\ & ((\Add0~8_combout\) # ((cpt(4) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \Add0~8_combout\,
	datac => cpt(4),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[4]~7_combout\);

-- Location: FF_X76_Y42_N7
\cpt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[4]~7_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(4));

-- Location: LCCOMB_X76_Y42_N18
\Add0~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~10_combout\ = (cpt(5) & (!\Add0~9\)) # (!cpt(5) & ((\Add0~9\) # (GND)))
-- \Add0~11\ = CARRY((!\Add0~9\) # (!cpt(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt(5),
	datad => VCC,
	cin => \Add0~9\,
	combout => \Add0~10_combout\,
	cout => \Add0~11\);

-- Location: LCCOMB_X75_Y42_N12
\cpt[5]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[5]~8_combout\ = (\Add0~10_combout\ & (((cpt(5) & \cpt[13]~0_combout\)) # (!\cpt[3]~1_combout\))) # (!\Add0~10_combout\ & (((cpt(5) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~10_combout\,
	datab => \cpt[3]~1_combout\,
	datac => cpt(5),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[5]~8_combout\);

-- Location: FF_X75_Y42_N13
\cpt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[5]~8_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(5));

-- Location: LCCOMB_X76_Y42_N20
\Add0~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~12_combout\ = (cpt(6) & (\Add0~11\ $ (GND))) # (!cpt(6) & (!\Add0~11\ & VCC))
-- \Add0~13\ = CARRY((cpt(6) & !\Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt(6),
	datad => VCC,
	cin => \Add0~11\,
	combout => \Add0~12_combout\,
	cout => \Add0~13\);

-- Location: LCCOMB_X76_Y42_N0
\cpt[6]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[6]~6_combout\ = (\cpt[3]~1_combout\ & (((cpt(6) & \cpt[13]~0_combout\)))) # (!\cpt[3]~1_combout\ & ((\Add0~12_combout\) # ((cpt(6) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \Add0~12_combout\,
	datac => cpt(6),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[6]~6_combout\);

-- Location: FF_X76_Y42_N1
\cpt[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[6]~6_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(6));

-- Location: LCCOMB_X76_Y42_N22
\Add0~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~14_combout\ = (cpt(7) & (!\Add0~13\)) # (!cpt(7) & ((\Add0~13\) # (GND)))
-- \Add0~15\ = CARRY((!\Add0~13\) # (!cpt(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt(7),
	datad => VCC,
	cin => \Add0~13\,
	combout => \Add0~14_combout\,
	cout => \Add0~15\);

-- Location: LCCOMB_X75_Y42_N10
\cpt[7]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[7]~9_combout\ = (\Add0~14_combout\ & (((cpt(7) & \cpt[13]~0_combout\)) # (!\cpt[3]~1_combout\))) # (!\Add0~14_combout\ & (((cpt(7) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~14_combout\,
	datab => \cpt[3]~1_combout\,
	datac => cpt(7),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[7]~9_combout\);

-- Location: FF_X75_Y42_N11
\cpt[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[7]~9_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(7));

-- Location: LCCOMB_X75_Y42_N20
\Equal2~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal2~5_combout\ = (!cpt(4) & (!cpt(7) & (cpt(6) & cpt(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(4),
	datab => cpt(7),
	datac => cpt(6),
	datad => cpt(5),
	combout => \Equal2~5_combout\);

-- Location: LCCOMB_X76_Y42_N24
\Add0~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~16_combout\ = (cpt(8) & (\Add0~15\ $ (GND))) # (!cpt(8) & (!\Add0~15\ & VCC))
-- \Add0~17\ = CARRY((cpt(8) & !\Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt(8),
	datad => VCC,
	cin => \Add0~15\,
	combout => \Add0~16_combout\,
	cout => \Add0~17\);

-- Location: LCCOMB_X75_Y42_N26
\cpt[8]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[8]~11_combout\ = (\cpt[3]~1_combout\ & (((cpt(8) & \cpt[13]~0_combout\)))) # (!\cpt[3]~1_combout\ & ((\Add0~16_combout\) # ((cpt(8) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \Add0~16_combout\,
	datac => cpt(8),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[8]~11_combout\);

-- Location: FF_X75_Y42_N27
\cpt[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[8]~11_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(8));

-- Location: LCCOMB_X76_Y42_N26
\Add0~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~18_combout\ = (cpt(9) & (!\Add0~17\)) # (!cpt(9) & ((\Add0~17\) # (GND)))
-- \Add0~19\ = CARRY((!\Add0~17\) # (!cpt(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt(9),
	datad => VCC,
	cin => \Add0~17\,
	combout => \Add0~18_combout\,
	cout => \Add0~19\);

-- Location: LCCOMB_X75_Y42_N0
\cpt[9]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[9]~12_combout\ = (\Add0~18_combout\ & (((cpt(9) & \cpt[13]~0_combout\)) # (!\cpt[3]~1_combout\))) # (!\Add0~18_combout\ & (((cpt(9) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~18_combout\,
	datab => \cpt[3]~1_combout\,
	datac => cpt(9),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[9]~12_combout\);

-- Location: FF_X75_Y42_N1
\cpt[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[9]~12_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(9));

-- Location: LCCOMB_X76_Y42_N28
\Add0~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~20_combout\ = (cpt(10) & (\Add0~19\ $ (GND))) # (!cpt(10) & (!\Add0~19\ & VCC))
-- \Add0~21\ = CARRY((cpt(10) & !\Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt(10),
	datad => VCC,
	cin => \Add0~19\,
	combout => \Add0~20_combout\,
	cout => \Add0~21\);

-- Location: LCCOMB_X75_Y42_N28
\cpt[10]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[10]~10_combout\ = (\Add0~20_combout\ & (((cpt(10) & \cpt[13]~0_combout\)) # (!\cpt[3]~1_combout\))) # (!\Add0~20_combout\ & (((cpt(10) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~20_combout\,
	datab => \cpt[3]~1_combout\,
	datac => cpt(10),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[10]~10_combout\);

-- Location: FF_X75_Y42_N29
\cpt[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[10]~10_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(10));

-- Location: LCCOMB_X75_Y42_N14
\Equal2~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal2~6_combout\ = (cpt(2) & (!cpt(10) & (!cpt(8) & !cpt(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(2),
	datab => cpt(10),
	datac => cpt(8),
	datad => cpt(0),
	combout => \Equal2~6_combout\);

-- Location: LCCOMB_X76_Y42_N30
\Add0~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~22_combout\ = (cpt(11) & (!\Add0~21\)) # (!cpt(11) & ((\Add0~21\) # (GND)))
-- \Add0~23\ = CARRY((!\Add0~21\) # (!cpt(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt(11),
	datad => VCC,
	cin => \Add0~21\,
	combout => \Add0~22_combout\,
	cout => \Add0~23\);

-- Location: LCCOMB_X75_Y42_N6
\cpt[11]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[11]~13_combout\ = (\Add0~22_combout\ & (((cpt(11) & \cpt[13]~0_combout\)) # (!\cpt[3]~1_combout\))) # (!\Add0~22_combout\ & (((cpt(11) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~22_combout\,
	datab => \cpt[3]~1_combout\,
	datac => cpt(11),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[11]~13_combout\);

-- Location: FF_X75_Y42_N7
\cpt[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[11]~13_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(11));

-- Location: LCCOMB_X76_Y41_N0
\Add0~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~24_combout\ = (cpt(12) & (\Add0~23\ $ (GND))) # (!cpt(12) & (!\Add0~23\ & VCC))
-- \Add0~25\ = CARRY((cpt(12) & !\Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt(12),
	datad => VCC,
	cin => \Add0~23\,
	combout => \Add0~24_combout\,
	cout => \Add0~25\);

-- Location: LCCOMB_X75_Y41_N16
\cpt[12]~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[12]~15_combout\ = (\cpt[3]~1_combout\ & (((cpt(12) & \cpt[13]~0_combout\)))) # (!\cpt[3]~1_combout\ & ((\Add0~24_combout\) # ((cpt(12) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \Add0~24_combout\,
	datac => cpt(12),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[12]~15_combout\);

-- Location: FF_X75_Y41_N17
\cpt[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[12]~15_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(12));

-- Location: LCCOMB_X76_Y41_N2
\Add0~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~26_combout\ = (cpt(13) & (!\Add0~25\)) # (!cpt(13) & ((\Add0~25\) # (GND)))
-- \Add0~27\ = CARRY((!\Add0~25\) # (!cpt(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt(13),
	datad => VCC,
	cin => \Add0~25\,
	combout => \Add0~26_combout\,
	cout => \Add0~27\);

-- Location: LCCOMB_X75_Y41_N2
\cpt[13]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[13]~16_combout\ = (\cpt[3]~1_combout\ & (\cpt[13]~0_combout\ & (cpt(13)))) # (!\cpt[3]~1_combout\ & ((\Add0~26_combout\) # ((\cpt[13]~0_combout\ & cpt(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \cpt[13]~0_combout\,
	datac => cpt(13),
	datad => \Add0~26_combout\,
	combout => \cpt[13]~16_combout\);

-- Location: FF_X75_Y41_N3
\cpt[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[13]~16_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(13));

-- Location: LCCOMB_X76_Y41_N4
\Add0~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~28_combout\ = (cpt(14) & (\Add0~27\ $ (GND))) # (!cpt(14) & (!\Add0~27\ & VCC))
-- \Add0~29\ = CARRY((cpt(14) & !\Add0~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt(14),
	datad => VCC,
	cin => \Add0~27\,
	combout => \Add0~28_combout\,
	cout => \Add0~29\);

-- Location: LCCOMB_X75_Y41_N6
\cpt[14]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[14]~14_combout\ = (\cpt[3]~1_combout\ & (\cpt[13]~0_combout\ & (cpt(14)))) # (!\cpt[3]~1_combout\ & ((\Add0~28_combout\) # ((\cpt[13]~0_combout\ & cpt(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \cpt[13]~0_combout\,
	datac => cpt(14),
	datad => \Add0~28_combout\,
	combout => \cpt[14]~14_combout\);

-- Location: FF_X75_Y41_N7
\cpt[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[14]~14_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(14));

-- Location: LCCOMB_X76_Y41_N6
\Add0~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~30_combout\ = (cpt(15) & (!\Add0~29\)) # (!cpt(15) & ((\Add0~29\) # (GND)))
-- \Add0~31\ = CARRY((!\Add0~29\) # (!cpt(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt(15),
	datad => VCC,
	cin => \Add0~29\,
	combout => \Add0~30_combout\,
	cout => \Add0~31\);

-- Location: LCCOMB_X75_Y41_N4
\cpt[15]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[15]~17_combout\ = (\cpt[3]~1_combout\ & (\cpt[13]~0_combout\ & (cpt(15)))) # (!\cpt[3]~1_combout\ & ((\Add0~30_combout\) # ((\cpt[13]~0_combout\ & cpt(15)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \cpt[13]~0_combout\,
	datac => cpt(15),
	datad => \Add0~30_combout\,
	combout => \cpt[15]~17_combout\);

-- Location: FF_X75_Y41_N5
\cpt[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[15]~17_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(15));

-- Location: LCCOMB_X76_Y41_N8
\Add0~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~32_combout\ = (cpt(16) & (\Add0~31\ $ (GND))) # (!cpt(16) & (!\Add0~31\ & VCC))
-- \Add0~33\ = CARRY((cpt(16) & !\Add0~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt(16),
	datad => VCC,
	cin => \Add0~31\,
	combout => \Add0~32_combout\,
	cout => \Add0~33\);

-- Location: LCCOMB_X75_Y41_N12
\cpt[16]~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[16]~19_combout\ = (\cpt[3]~1_combout\ & (((cpt(16) & \cpt[13]~0_combout\)))) # (!\cpt[3]~1_combout\ & ((\Add0~32_combout\) # ((cpt(16) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \Add0~32_combout\,
	datac => cpt(16),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[16]~19_combout\);

-- Location: FF_X75_Y41_N13
\cpt[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[16]~19_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(16));

-- Location: LCCOMB_X76_Y41_N10
\Add0~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~34_combout\ = (cpt(17) & (!\Add0~33\)) # (!cpt(17) & ((\Add0~33\) # (GND)))
-- \Add0~35\ = CARRY((!\Add0~33\) # (!cpt(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt(17),
	datad => VCC,
	cin => \Add0~33\,
	combout => \Add0~34_combout\,
	cout => \Add0~35\);

-- Location: LCCOMB_X75_Y41_N30
\cpt[17]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[17]~20_combout\ = (\cpt[3]~1_combout\ & (((cpt(17) & \cpt[13]~0_combout\)))) # (!\cpt[3]~1_combout\ & ((\Add0~34_combout\) # ((cpt(17) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \Add0~34_combout\,
	datac => cpt(17),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[17]~20_combout\);

-- Location: FF_X75_Y41_N31
\cpt[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[17]~20_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(17));

-- Location: LCCOMB_X76_Y41_N12
\Add0~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~36_combout\ = (cpt(18) & (\Add0~35\ $ (GND))) # (!cpt(18) & (!\Add0~35\ & VCC))
-- \Add0~37\ = CARRY((cpt(18) & !\Add0~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt(18),
	datad => VCC,
	cin => \Add0~35\,
	combout => \Add0~36_combout\,
	cout => \Add0~37\);

-- Location: LCCOMB_X75_Y41_N26
\cpt[18]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[18]~18_combout\ = (\cpt[3]~1_combout\ & (((cpt(18) & \cpt[13]~0_combout\)))) # (!\cpt[3]~1_combout\ & ((\Add0~36_combout\) # ((cpt(18) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \Add0~36_combout\,
	datac => cpt(18),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[18]~18_combout\);

-- Location: FF_X75_Y41_N27
\cpt[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[18]~18_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(18));

-- Location: LCCOMB_X75_Y41_N22
\Equal2~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal2~3_combout\ = (!cpt(16) & (!cpt(12) & (!cpt(18) & !cpt(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(16),
	datab => cpt(12),
	datac => cpt(18),
	datad => cpt(14),
	combout => \Equal2~3_combout\);

-- Location: LCCOMB_X76_Y41_N14
\Add0~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~38_combout\ = (cpt(19) & (!\Add0~37\)) # (!cpt(19) & ((\Add0~37\) # (GND)))
-- \Add0~39\ = CARRY((!\Add0~37\) # (!cpt(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt(19),
	datad => VCC,
	cin => \Add0~37\,
	combout => \Add0~38_combout\,
	cout => \Add0~39\);

-- Location: LCCOMB_X75_Y41_N8
\cpt[19]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[19]~21_combout\ = (\cpt[3]~1_combout\ & (((cpt(19) & \cpt[13]~0_combout\)))) # (!\cpt[3]~1_combout\ & ((\Add0~38_combout\) # ((cpt(19) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \Add0~38_combout\,
	datac => cpt(19),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[19]~21_combout\);

-- Location: FF_X75_Y41_N9
\cpt[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[19]~21_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(19));

-- Location: LCCOMB_X75_Y41_N20
\Equal2~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal2~1_combout\ = (!cpt(17) & (!cpt(15) & (!cpt(19) & !cpt(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(17),
	datab => cpt(15),
	datac => cpt(19),
	datad => cpt(13),
	combout => \Equal2~1_combout\);

-- Location: LCCOMB_X75_Y42_N30
\Equal2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal2~0_combout\ = (!cpt(11) & (!cpt(9) & (!cpt(3) & !cpt(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(11),
	datab => cpt(9),
	datac => cpt(3),
	datad => cpt(1),
	combout => \Equal2~0_combout\);

-- Location: LCCOMB_X76_Y41_N16
\Add0~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~40_combout\ = (cpt(20) & (\Add0~39\ $ (GND))) # (!cpt(20) & (!\Add0~39\ & VCC))
-- \Add0~41\ = CARRY((cpt(20) & !\Add0~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cpt(20),
	datad => VCC,
	cin => \Add0~39\,
	combout => \Add0~40_combout\,
	cout => \Add0~41\);

-- Location: LCCOMB_X76_Y41_N24
\cpt[20]~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[20]~23_combout\ = (\cpt[3]~1_combout\ & (\cpt[13]~0_combout\ & (cpt(20)))) # (!\cpt[3]~1_combout\ & ((\Add0~40_combout\) # ((\cpt[13]~0_combout\ & cpt(20)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \cpt[13]~0_combout\,
	datac => cpt(20),
	datad => \Add0~40_combout\,
	combout => \cpt[20]~23_combout\);

-- Location: FF_X76_Y41_N25
\cpt[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[20]~23_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(20));

-- Location: LCCOMB_X76_Y41_N18
\Add0~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~42_combout\ = (cpt(21) & (!\Add0~41\)) # (!cpt(21) & ((\Add0~41\) # (GND)))
-- \Add0~43\ = CARRY((!\Add0~41\) # (!cpt(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt(21),
	datad => VCC,
	cin => \Add0~41\,
	combout => \Add0~42_combout\,
	cout => \Add0~43\);

-- Location: LCCOMB_X76_Y41_N30
\cpt[21]~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[21]~24_combout\ = (\cpt[3]~1_combout\ & (\cpt[13]~0_combout\ & (cpt(21)))) # (!\cpt[3]~1_combout\ & ((\Add0~42_combout\) # ((\cpt[13]~0_combout\ & cpt(21)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \cpt[13]~0_combout\,
	datac => cpt(21),
	datad => \Add0~42_combout\,
	combout => \cpt[21]~24_combout\);

-- Location: FF_X76_Y41_N31
\cpt[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[21]~24_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(21));

-- Location: LCCOMB_X76_Y41_N20
\Add0~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~44_combout\ = (cpt(22) & (\Add0~43\ $ (GND))) # (!cpt(22) & (!\Add0~43\ & VCC))
-- \Add0~45\ = CARRY((cpt(22) & !\Add0~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cpt(22),
	datad => VCC,
	cin => \Add0~43\,
	combout => \Add0~44_combout\,
	cout => \Add0~45\);

-- Location: LCCOMB_X75_Y41_N14
\cpt[22]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[22]~22_combout\ = (\Add0~44_combout\ & (((\cpt[13]~0_combout\ & cpt(22))) # (!\cpt[3]~1_combout\))) # (!\Add0~44_combout\ & (\cpt[13]~0_combout\ & (cpt(22))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~44_combout\,
	datab => \cpt[13]~0_combout\,
	datac => cpt(22),
	datad => \cpt[3]~1_combout\,
	combout => \cpt[22]~22_combout\);

-- Location: FF_X75_Y41_N15
\cpt[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[22]~22_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(22));

-- Location: LCCOMB_X76_Y41_N22
\Add0~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add0~46_combout\ = \Add0~45\ $ (cpt(23))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => cpt(23),
	cin => \Add0~45\,
	combout => \Add0~46_combout\);

-- Location: LCCOMB_X76_Y41_N28
\cpt[23]~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[23]~25_combout\ = (\cpt[3]~1_combout\ & (\cpt[13]~0_combout\ & (cpt(23)))) # (!\cpt[3]~1_combout\ & ((\Add0~46_combout\) # ((\cpt[13]~0_combout\ & cpt(23)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \cpt[13]~0_combout\,
	datac => cpt(23),
	datad => \Add0~46_combout\,
	combout => \cpt[23]~25_combout\);

-- Location: FF_X76_Y41_N29
\cpt[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[23]~25_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(23));

-- Location: LCCOMB_X76_Y41_N26
\Equal2~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal2~2_combout\ = (!cpt(22) & (!cpt(20) & (!cpt(21) & !cpt(23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(22),
	datab => cpt(20),
	datac => cpt(21),
	datad => cpt(23),
	combout => \Equal2~2_combout\);

-- Location: LCCOMB_X75_Y41_N24
\Equal2~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal2~4_combout\ = (\Equal2~3_combout\ & (\Equal2~1_combout\ & (\Equal2~0_combout\ & \Equal2~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal2~3_combout\,
	datab => \Equal2~1_combout\,
	datac => \Equal2~0_combout\,
	datad => \Equal2~2_combout\,
	combout => \Equal2~4_combout\);

-- Location: LCCOMB_X75_Y41_N18
\Equal2~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal2~7_combout\ = (\Equal2~5_combout\ & (\Equal2~6_combout\ & \Equal2~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal2~5_combout\,
	datac => \Equal2~6_combout\,
	datad => \Equal2~4_combout\,
	combout => \Equal2~7_combout\);

-- Location: LCCOMB_X75_Y41_N10
\cpt[3]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[3]~1_combout\ = (\pause~input_o\) # ((\Equal2~7_combout\) # (!\Equal1~9_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pause~input_o\,
	datac => \Equal1~9_combout\,
	datad => \Equal2~7_combout\,
	combout => \cpt[3]~1_combout\);

-- Location: LCCOMB_X75_Y41_N0
\cpt[1]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cpt[1]~4_combout\ = (\cpt[3]~1_combout\ & (((cpt(1) & \cpt[13]~0_combout\)))) # (!\cpt[3]~1_combout\ & ((\Add0~2_combout\) # ((cpt(1) & \cpt[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cpt[3]~1_combout\,
	datab => \Add0~2_combout\,
	datac => cpt(1),
	datad => \cpt[13]~0_combout\,
	combout => \cpt[1]~4_combout\);

-- Location: FF_X75_Y41_N1
\cpt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ck~inputclkctrl_outclk\,
	d => \cpt[1]~4_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cpt(1));

-- Location: LCCOMB_X74_Y42_N24
\hex0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex0~0_combout\ = (cpt(1) & (cpt(0) & (cpt(2) & !cpt(3)))) # (!cpt(1) & ((cpt(2) & (!cpt(0))) # (!cpt(2) & ((!cpt(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000010010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(1),
	datab => cpt(0),
	datac => cpt(2),
	datad => cpt(3),
	combout => \hex0~0_combout\);

-- Location: LCCOMB_X75_Y42_N18
\hex0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex0~1_combout\ = (cpt(2) & (cpt(0) & (cpt(3) $ (cpt(1))))) # (!cpt(2) & (!cpt(3) & ((cpt(0)) # (cpt(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(2),
	datab => cpt(3),
	datac => cpt(0),
	datad => cpt(1),
	combout => \hex0~1_combout\);

-- Location: LCCOMB_X75_Y42_N16
\hex0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex0~2_combout\ = (cpt(0) & (((!cpt(2) & !cpt(1))) # (!cpt(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000001110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(2),
	datab => cpt(3),
	datac => cpt(0),
	datad => cpt(1),
	combout => \hex0~2_combout\);

-- Location: LCCOMB_X74_Y42_N26
\hex0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex0~3_combout\ = (cpt(3) & (cpt(1) & (cpt(0) $ (!cpt(2))))) # (!cpt(3) & (cpt(0) & (cpt(1) $ (!cpt(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001010000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(1),
	datab => cpt(0),
	datac => cpt(2),
	datad => cpt(3),
	combout => \hex0~3_combout\);

-- Location: LCCOMB_X74_Y42_N20
\hex0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex0~4_combout\ = (cpt(2) & (cpt(3) & ((cpt(1)) # (!cpt(0))))) # (!cpt(2) & (cpt(1) & (!cpt(0) & !cpt(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(1),
	datab => cpt(0),
	datac => cpt(2),
	datad => cpt(3),
	combout => \hex0~4_combout\);

-- Location: LCCOMB_X75_Y42_N22
\hex0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex0~5_combout\ = (cpt(3) & ((cpt(0) & ((cpt(1)))) # (!cpt(0) & (cpt(2))))) # (!cpt(3) & (cpt(2) & (cpt(0) $ (cpt(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(2),
	datab => cpt(3),
	datac => cpt(0),
	datad => cpt(1),
	combout => \hex0~5_combout\);

-- Location: LCCOMB_X74_Y42_N10
\hex0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex0~6_combout\ = (cpt(0) & ((cpt(1) & (!cpt(2) & cpt(3))) # (!cpt(1) & (cpt(2) $ (!cpt(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(1),
	datab => cpt(0),
	datac => cpt(2),
	datad => cpt(3),
	combout => \hex0~6_combout\);

-- Location: LCCOMB_X72_Y50_N4
\hex1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex1~0_combout\ = (cpt(4) & (!cpt(7) & (cpt(5) $ (!cpt(6))))) # (!cpt(4) & (!cpt(5) & (cpt(7) $ (!cpt(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100001000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(7),
	datab => cpt(4),
	datac => cpt(5),
	datad => cpt(6),
	combout => \hex1~0_combout\);

-- Location: LCCOMB_X72_Y50_N22
\hex1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex1~1_combout\ = (cpt(4) & (cpt(7) $ (((cpt(5)) # (!cpt(6)))))) # (!cpt(4) & (!cpt(7) & (cpt(5) & !cpt(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100001010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(7),
	datab => cpt(4),
	datac => cpt(5),
	datad => cpt(6),
	combout => \hex1~1_combout\);

-- Location: LCCOMB_X72_Y50_N16
\hex1~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex1~2_combout\ = (cpt(5) & (!cpt(7) & (cpt(4)))) # (!cpt(5) & ((cpt(6) & (!cpt(7))) # (!cpt(6) & ((cpt(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010101001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(7),
	datab => cpt(4),
	datac => cpt(5),
	datad => cpt(6),
	combout => \hex1~2_combout\);

-- Location: LCCOMB_X72_Y50_N10
\hex1~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex1~3_combout\ = (cpt(5) & ((cpt(4) & ((cpt(6)))) # (!cpt(4) & (cpt(7) & !cpt(6))))) # (!cpt(5) & (!cpt(7) & (cpt(4) $ (cpt(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000100100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(7),
	datab => cpt(4),
	datac => cpt(5),
	datad => cpt(6),
	combout => \hex1~3_combout\);

-- Location: LCCOMB_X72_Y50_N24
\hex1~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex1~4_combout\ = (cpt(7) & (cpt(6) & ((cpt(5)) # (!cpt(4))))) # (!cpt(7) & (!cpt(4) & (cpt(5) & !cpt(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(7),
	datab => cpt(4),
	datac => cpt(5),
	datad => cpt(6),
	combout => \hex1~4_combout\);

-- Location: LCCOMB_X72_Y50_N30
\hex1~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex1~5_combout\ = (cpt(7) & ((cpt(4) & (cpt(5))) # (!cpt(4) & ((cpt(6)))))) # (!cpt(7) & (cpt(6) & (cpt(4) $ (cpt(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011011010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(7),
	datab => cpt(4),
	datac => cpt(5),
	datad => cpt(6),
	combout => \hex1~5_combout\);

-- Location: LCCOMB_X72_Y50_N12
\hex1~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex1~6_combout\ = (cpt(7) & (cpt(4) & (cpt(5) $ (cpt(6))))) # (!cpt(7) & (!cpt(5) & (cpt(4) $ (cpt(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(7),
	datab => cpt(4),
	datac => cpt(5),
	datad => cpt(6),
	combout => \hex1~6_combout\);

-- Location: LCCOMB_X75_Y43_N8
\hex2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex2~0_combout\ = (cpt(8) & (!cpt(11) & (cpt(10) $ (!cpt(9))))) # (!cpt(8) & (!cpt(9) & (cpt(10) $ (!cpt(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001010010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(10),
	datab => cpt(9),
	datac => cpt(8),
	datad => cpt(11),
	combout => \hex2~0_combout\);

-- Location: LCCOMB_X75_Y42_N4
\hex2~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex2~1_combout\ = (cpt(10) & (cpt(8) & (cpt(11) $ (cpt(9))))) # (!cpt(10) & (!cpt(11) & ((cpt(8)) # (cpt(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(11),
	datab => cpt(10),
	datac => cpt(8),
	datad => cpt(9),
	combout => \hex2~1_combout\);

-- Location: LCCOMB_X75_Y43_N22
\hex2~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex2~2_combout\ = (cpt(9) & (((cpt(8) & !cpt(11))))) # (!cpt(9) & ((cpt(10) & ((!cpt(11)))) # (!cpt(10) & (cpt(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(10),
	datab => cpt(9),
	datac => cpt(8),
	datad => cpt(11),
	combout => \hex2~2_combout\);

-- Location: LCCOMB_X75_Y43_N0
\hex2~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex2~3_combout\ = (cpt(9) & ((cpt(10) & (cpt(8))) # (!cpt(10) & (!cpt(8) & cpt(11))))) # (!cpt(9) & (!cpt(11) & (cpt(10) $ (cpt(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010010010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(10),
	datab => cpt(9),
	datac => cpt(8),
	datad => cpt(11),
	combout => \hex2~3_combout\);

-- Location: LCCOMB_X75_Y43_N26
\hex2~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex2~4_combout\ = (cpt(10) & (cpt(11) & ((cpt(9)) # (!cpt(8))))) # (!cpt(10) & (cpt(9) & (!cpt(8) & !cpt(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(10),
	datab => cpt(9),
	datac => cpt(8),
	datad => cpt(11),
	combout => \hex2~4_combout\);

-- Location: LCCOMB_X75_Y43_N16
\hex2~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex2~5_combout\ = (cpt(9) & ((cpt(8) & ((cpt(11)))) # (!cpt(8) & (cpt(10))))) # (!cpt(9) & (cpt(10) & (cpt(8) $ (cpt(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(10),
	datab => cpt(9),
	datac => cpt(8),
	datad => cpt(11),
	combout => \hex2~5_combout\);

-- Location: LCCOMB_X75_Y43_N2
\hex2~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex2~6_combout\ = (cpt(10) & (!cpt(9) & (cpt(8) $ (!cpt(11))))) # (!cpt(10) & (cpt(8) & (cpt(9) $ (!cpt(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(10),
	datab => cpt(9),
	datac => cpt(8),
	datad => cpt(11),
	combout => \hex2~6_combout\);

-- Location: LCCOMB_X77_Y41_N4
\hex3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex3~0_combout\ = (cpt(12) & (!cpt(15) & (cpt(13) $ (!cpt(14))))) # (!cpt(12) & (!cpt(13) & (cpt(15) $ (!cpt(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001100000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(13),
	datab => cpt(12),
	datac => cpt(15),
	datad => cpt(14),
	combout => \hex3~0_combout\);

-- Location: LCCOMB_X77_Y41_N14
\hex3~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex3~1_combout\ = (cpt(13) & (!cpt(15) & ((cpt(12)) # (!cpt(14))))) # (!cpt(13) & (cpt(12) & (cpt(15) $ (!cpt(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100000001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(13),
	datab => cpt(12),
	datac => cpt(15),
	datad => cpt(14),
	combout => \hex3~1_combout\);

-- Location: LCCOMB_X77_Y41_N16
\hex3~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex3~2_combout\ = (cpt(13) & (cpt(12) & (!cpt(15)))) # (!cpt(13) & ((cpt(14) & ((!cpt(15)))) # (!cpt(14) & (cpt(12)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110101001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(13),
	datab => cpt(12),
	datac => cpt(15),
	datad => cpt(14),
	combout => \hex3~2_combout\);

-- Location: LCCOMB_X77_Y41_N18
\hex3~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex3~3_combout\ = (cpt(13) & ((cpt(12) & ((cpt(14)))) # (!cpt(12) & (cpt(15) & !cpt(14))))) # (!cpt(13) & (!cpt(15) & (cpt(12) $ (cpt(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100100100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(13),
	datab => cpt(12),
	datac => cpt(15),
	datad => cpt(14),
	combout => \hex3~3_combout\);

-- Location: LCCOMB_X77_Y41_N8
\hex3~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex3~4_combout\ = (cpt(15) & (cpt(14) & ((cpt(13)) # (!cpt(12))))) # (!cpt(15) & (cpt(13) & (!cpt(12) & !cpt(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(13),
	datab => cpt(12),
	datac => cpt(15),
	datad => cpt(14),
	combout => \hex3~4_combout\);

-- Location: LCCOMB_X77_Y41_N6
\hex3~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex3~5_combout\ = (cpt(13) & ((cpt(12) & (cpt(15))) # (!cpt(12) & ((cpt(14)))))) # (!cpt(13) & (cpt(14) & (cpt(12) $ (cpt(15)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011011010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(13),
	datab => cpt(12),
	datac => cpt(15),
	datad => cpt(14),
	combout => \hex3~5_combout\);

-- Location: LCCOMB_X77_Y41_N12
\hex3~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex3~6_combout\ = (cpt(15) & (cpt(12) & (cpt(13) $ (cpt(14))))) # (!cpt(15) & (!cpt(13) & (cpt(12) $ (cpt(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(13),
	datab => cpt(12),
	datac => cpt(15),
	datad => cpt(14),
	combout => \hex3~6_combout\);

-- Location: LCCOMB_X77_Y41_N22
\hex4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex4~0_combout\ = (cpt(16) & (!cpt(19) & (cpt(18) $ (!cpt(17))))) # (!cpt(16) & (!cpt(17) & (cpt(18) $ (!cpt(19)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100001000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(16),
	datab => cpt(18),
	datac => cpt(19),
	datad => cpt(17),
	combout => \hex4~0_combout\);

-- Location: LCCOMB_X77_Y41_N24
\hex4~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex4~1_combout\ = (cpt(16) & (cpt(19) $ (((cpt(17)) # (!cpt(18)))))) # (!cpt(16) & (!cpt(18) & (!cpt(19) & cpt(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101110000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(16),
	datab => cpt(18),
	datac => cpt(19),
	datad => cpt(17),
	combout => \hex4~1_combout\);

-- Location: LCCOMB_X77_Y41_N2
\hex4~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex4~2_combout\ = (cpt(17) & (cpt(16) & ((!cpt(19))))) # (!cpt(17) & ((cpt(18) & ((!cpt(19)))) # (!cpt(18) & (cpt(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(16),
	datab => cpt(18),
	datac => cpt(19),
	datad => cpt(17),
	combout => \hex4~2_combout\);

-- Location: LCCOMB_X77_Y41_N0
\hex4~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex4~3_combout\ = (cpt(17) & ((cpt(16) & (cpt(18))) # (!cpt(16) & (!cpt(18) & cpt(19))))) # (!cpt(17) & (!cpt(19) & (cpt(16) $ (cpt(18)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(16),
	datab => cpt(18),
	datac => cpt(19),
	datad => cpt(17),
	combout => \hex4~3_combout\);

-- Location: LCCOMB_X77_Y41_N30
\hex4~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex4~4_combout\ = (cpt(18) & (cpt(19) & ((cpt(17)) # (!cpt(16))))) # (!cpt(18) & (!cpt(16) & (!cpt(19) & cpt(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(16),
	datab => cpt(18),
	datac => cpt(19),
	datad => cpt(17),
	combout => \hex4~4_combout\);

-- Location: LCCOMB_X77_Y41_N28
\hex4~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex4~5_combout\ = (cpt(19) & ((cpt(16) & ((cpt(17)))) # (!cpt(16) & (cpt(18))))) # (!cpt(19) & (cpt(18) & (cpt(16) $ (cpt(17)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(16),
	datab => cpt(18),
	datac => cpt(19),
	datad => cpt(17),
	combout => \hex4~5_combout\);

-- Location: LCCOMB_X77_Y41_N26
\hex4~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex4~6_combout\ = (cpt(18) & (!cpt(17) & (cpt(16) $ (!cpt(19))))) # (!cpt(18) & (cpt(16) & (cpt(19) $ (!cpt(17)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000010000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(16),
	datab => cpt(18),
	datac => cpt(19),
	datad => cpt(17),
	combout => \hex4~6_combout\);

-- Location: LCCOMB_X76_Y40_N28
\hex5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex5~0_combout\ = (cpt(20) & (!cpt(23) & (cpt(21) $ (!cpt(22))))) # (!cpt(20) & (!cpt(21) & (cpt(22) $ (!cpt(23)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010010010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(21),
	datab => cpt(22),
	datac => cpt(20),
	datad => cpt(23),
	combout => \hex5~0_combout\);

-- Location: LCCOMB_X76_Y40_N30
\hex5~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex5~1_combout\ = (cpt(21) & (!cpt(23) & ((cpt(20)) # (!cpt(22))))) # (!cpt(21) & (cpt(20) & (cpt(22) $ (!cpt(23)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000010110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(21),
	datab => cpt(22),
	datac => cpt(20),
	datad => cpt(23),
	combout => \hex5~1_combout\);

-- Location: LCCOMB_X76_Y40_N4
\hex5~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex5~2_combout\ = (cpt(21) & (((cpt(20) & !cpt(23))))) # (!cpt(21) & ((cpt(22) & ((!cpt(23)))) # (!cpt(22) & (cpt(20)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000011110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(21),
	datab => cpt(22),
	datac => cpt(20),
	datad => cpt(23),
	combout => \hex5~2_combout\);

-- Location: LCCOMB_X76_Y40_N10
\hex5~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex5~3_combout\ = (cpt(21) & ((cpt(22) & (cpt(20))) # (!cpt(22) & (!cpt(20) & cpt(23))))) # (!cpt(21) & (!cpt(23) & (cpt(22) $ (cpt(20)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001010010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(21),
	datab => cpt(22),
	datac => cpt(20),
	datad => cpt(23),
	combout => \hex5~3_combout\);

-- Location: LCCOMB_X76_Y40_N12
\hex5~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex5~4_combout\ = (cpt(22) & (cpt(23) & ((cpt(21)) # (!cpt(20))))) # (!cpt(22) & (cpt(21) & (!cpt(20) & !cpt(23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(21),
	datab => cpt(22),
	datac => cpt(20),
	datad => cpt(23),
	combout => \hex5~4_combout\);

-- Location: LCCOMB_X75_Y42_N2
\hex5~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex5~5_combout\ = (cpt(21) & ((cpt(20) & (cpt(23))) # (!cpt(20) & ((cpt(22)))))) # (!cpt(21) & (cpt(22) & (cpt(23) $ (cpt(20)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001111010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(21),
	datab => cpt(23),
	datac => cpt(20),
	datad => cpt(22),
	combout => \hex5~5_combout\);

-- Location: LCCOMB_X75_Y42_N24
\hex5~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \hex5~6_combout\ = (cpt(23) & (cpt(20) & (cpt(21) $ (cpt(22))))) # (!cpt(23) & (!cpt(21) & (cpt(20) $ (cpt(22)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cpt(21),
	datab => cpt(23),
	datac => cpt(20),
	datad => cpt(22),
	combout => \hex5~6_combout\);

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

ww_hex0(7) <= \hex0[7]~output_o\;

ww_hex0(6) <= \hex0[6]~output_o\;

ww_hex0(5) <= \hex0[5]~output_o\;

ww_hex0(4) <= \hex0[4]~output_o\;

ww_hex0(3) <= \hex0[3]~output_o\;

ww_hex0(2) <= \hex0[2]~output_o\;

ww_hex0(1) <= \hex0[1]~output_o\;

ww_hex0(0) <= \hex0[0]~output_o\;

ww_hex1(7) <= \hex1[7]~output_o\;

ww_hex1(6) <= \hex1[6]~output_o\;

ww_hex1(5) <= \hex1[5]~output_o\;

ww_hex1(4) <= \hex1[4]~output_o\;

ww_hex1(3) <= \hex1[3]~output_o\;

ww_hex1(2) <= \hex1[2]~output_o\;

ww_hex1(1) <= \hex1[1]~output_o\;

ww_hex1(0) <= \hex1[0]~output_o\;

ww_hex2(7) <= \hex2[7]~output_o\;

ww_hex2(6) <= \hex2[6]~output_o\;

ww_hex2(5) <= \hex2[5]~output_o\;

ww_hex2(4) <= \hex2[4]~output_o\;

ww_hex2(3) <= \hex2[3]~output_o\;

ww_hex2(2) <= \hex2[2]~output_o\;

ww_hex2(1) <= \hex2[1]~output_o\;

ww_hex2(0) <= \hex2[0]~output_o\;

ww_hex3(7) <= \hex3[7]~output_o\;

ww_hex3(6) <= \hex3[6]~output_o\;

ww_hex3(5) <= \hex3[5]~output_o\;

ww_hex3(4) <= \hex3[4]~output_o\;

ww_hex3(3) <= \hex3[3]~output_o\;

ww_hex3(2) <= \hex3[2]~output_o\;

ww_hex3(1) <= \hex3[1]~output_o\;

ww_hex3(0) <= \hex3[0]~output_o\;

ww_hex4(7) <= \hex4[7]~output_o\;

ww_hex4(6) <= \hex4[6]~output_o\;

ww_hex4(5) <= \hex4[5]~output_o\;

ww_hex4(4) <= \hex4[4]~output_o\;

ww_hex4(3) <= \hex4[3]~output_o\;

ww_hex4(2) <= \hex4[2]~output_o\;

ww_hex4(1) <= \hex4[1]~output_o\;

ww_hex4(0) <= \hex4[0]~output_o\;

ww_hex5(7) <= \hex5[7]~output_o\;

ww_hex5(6) <= \hex5[6]~output_o\;

ww_hex5(5) <= \hex5[5]~output_o\;

ww_hex5(4) <= \hex5[4]~output_o\;

ww_hex5(3) <= \hex5[3]~output_o\;

ww_hex5(2) <= \hex5[2]~output_o\;

ww_hex5(1) <= \hex5[1]~output_o\;

ww_hex5(0) <= \hex5[0]~output_o\;
END structure;


