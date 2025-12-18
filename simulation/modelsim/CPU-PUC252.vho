-- Copyright (C) 1991-2010 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II"
-- VERSION "Version 9.1 Build 350 03/24/2010 Service Pack 2 SJ Web Edition"

-- DATE "12/17/2025 22:08:42"

-- 
-- Device: Altera EP2C35F672C6 Package FBGA672
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY CYCLONEII;
LIBRARY IEEE;
USE CYCLONEII.CYCLONEII_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	alu IS
    PORT (
	a_in : IN std_logic_vector(7 DOWNTO 0);
	b_in : IN std_logic_vector(7 DOWNTO 0);
	c_in : IN std_logic;
	op_sel : IN std_logic_vector(3 DOWNTO 0);
	r_out : OUT std_logic_vector(7 DOWNTO 0);
	c_out : OUT std_logic;
	z_out : OUT std_logic;
	v_out : OUT std_logic
	);
END alu;

-- Design Ports Information
-- r_out[0]	=>  Location: PIN_D15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- r_out[1]	=>  Location: PIN_AA17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- r_out[2]	=>  Location: PIN_AD17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- r_out[3]	=>  Location: PIN_G22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- r_out[4]	=>  Location: PIN_B15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- r_out[5]	=>  Location: PIN_G11,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- r_out[6]	=>  Location: PIN_D18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- r_out[7]	=>  Location: PIN_K17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- c_out	=>  Location: PIN_D16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- z_out	=>  Location: PIN_G18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- v_out	=>  Location: PIN_Y15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- a_in[1]	=>  Location: PIN_C13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- a_in[7]	=>  Location: PIN_D13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- c_in	=>  Location: PIN_E15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- op_sel[1]	=>  Location: PIN_A18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- op_sel[2]	=>  Location: PIN_U7,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- a_in[0]	=>  Location: PIN_J17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- op_sel[0]	=>  Location: PIN_C15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- b_in[0]	=>  Location: PIN_G13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- op_sel[3]	=>  Location: PIN_V25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- b_in[1]	=>  Location: PIN_G16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- a_in[2]	=>  Location: PIN_F17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- b_in[2]	=>  Location: PIN_B17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- a_in[3]	=>  Location: PIN_AF18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- b_in[3]	=>  Location: PIN_H15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- a_in[4]	=>  Location: PIN_H16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- b_in[4]	=>  Location: PIN_A17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- a_in[5]	=>  Location: PIN_F18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- b_in[5]	=>  Location: PIN_G15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- a_in[6]	=>  Location: PIN_D17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- b_in[6]	=>  Location: PIN_H17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- b_in[7]	=>  Location: PIN_G14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default

ARCHITECTURE structure OF alu IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_a_in : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_b_in : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_c_in : std_logic;
SIGNAL ww_op_sel : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_r_out : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_c_out : std_logic;
SIGNAL ww_z_out : std_logic;
SIGNAL ww_v_out : std_logic;
SIGNAL \Add0~4_combout\ : std_logic;
SIGNAL \Add3~2_combout\ : std_logic;
SIGNAL \Add0~8_combout\ : std_logic;
SIGNAL \Add3~4_combout\ : std_logic;
SIGNAL \Add0~12_combout\ : std_logic;
SIGNAL \Add3~6_combout\ : std_logic;
SIGNAL \Add0~16_combout\ : std_logic;
SIGNAL \Add1~8_combout\ : std_logic;
SIGNAL \Add0~24_combout\ : std_logic;
SIGNAL \Add3~12_combout\ : std_logic;
SIGNAL \Add0~28_combout\ : std_logic;
SIGNAL \Add0~32_combout\ : std_logic;
SIGNAL \Add0~1_combout\ : std_logic;
SIGNAL \Add0~2_combout\ : std_logic;
SIGNAL \r~1_combout\ : std_logic;
SIGNAL \Add0~6_combout\ : std_logic;
SIGNAL \Add0~10_combout\ : std_logic;
SIGNAL \r~10_combout\ : std_logic;
SIGNAL \aux9~1_combout\ : std_logic;
SIGNAL \r~11_combout\ : std_logic;
SIGNAL \Add0~14_combout\ : std_logic;
SIGNAL \Add0~19_combout\ : std_logic;
SIGNAL \Add0~22_combout\ : std_logic;
SIGNAL \Add0~26_combout\ : std_logic;
SIGNAL \r~26_combout\ : std_logic;
SIGNAL \aux9~5_combout\ : std_logic;
SIGNAL \r~27_combout\ : std_logic;
SIGNAL \Mux9~0_combout\ : std_logic;
SIGNAL \Mux16~5_combout\ : std_logic;
SIGNAL \Add0~30_combout\ : std_logic;
SIGNAL \Add0~35_combout\ : std_logic;
SIGNAL \Mux0~0_combout\ : std_logic;
SIGNAL \r~32_combout\ : std_logic;
SIGNAL \r~33_combout\ : std_logic;
SIGNAL \r~36_combout\ : std_logic;
SIGNAL \r~37_combout\ : std_logic;
SIGNAL \r~40_combout\ : std_logic;
SIGNAL \r~41_combout\ : std_logic;
SIGNAL \Add3~0_combout\ : std_logic;
SIGNAL \Mux16~0_combout\ : std_logic;
SIGNAL \Add1~0_combout\ : std_logic;
SIGNAL \Mux16~3_combout\ : std_logic;
SIGNAL \c_in~combout\ : std_logic;
SIGNAL \Mux16~4_combout\ : std_logic;
SIGNAL \Mux16~2_combout\ : std_logic;
SIGNAL \Mux16~1_combout\ : std_logic;
SIGNAL \Mux8~3_combout\ : std_logic;
SIGNAL \Mux8~4_combout\ : std_logic;
SIGNAL \Mux8~0_combout\ : std_logic;
SIGNAL \Mux8~1_combout\ : std_logic;
SIGNAL \Mux8~2_combout\ : std_logic;
SIGNAL \Mux8~5_combout\ : std_logic;
SIGNAL \r~6_combout\ : std_logic;
SIGNAL \aux9~0_combout\ : std_logic;
SIGNAL \r~0_combout\ : std_logic;
SIGNAL \r~2_combout\ : std_logic;
SIGNAL \Add1~1\ : std_logic;
SIGNAL \Add1~2_combout\ : std_logic;
SIGNAL \r~42_combout\ : std_logic;
SIGNAL \r~43_combout\ : std_logic;
SIGNAL \r~3_combout\ : std_logic;
SIGNAL \r~4_combout\ : std_logic;
SIGNAL \r~5_combout\ : std_logic;
SIGNAL \r~7_combout\ : std_logic;
SIGNAL \r~8_combout\ : std_logic;
SIGNAL \r~9_combout\ : std_logic;
SIGNAL \r~12_combout\ : std_logic;
SIGNAL \r~13_combout\ : std_logic;
SIGNAL \r~16_combout\ : std_logic;
SIGNAL \aux9~2_combout\ : std_logic;
SIGNAL \Add1~3\ : std_logic;
SIGNAL \Add1~5\ : std_logic;
SIGNAL \Add1~6_combout\ : std_logic;
SIGNAL \r~38_combout\ : std_logic;
SIGNAL \r~39_combout\ : std_logic;
SIGNAL \r~14_combout\ : std_logic;
SIGNAL \r~15_combout\ : std_logic;
SIGNAL \r~17_combout\ : std_logic;
SIGNAL \Add3~1\ : std_logic;
SIGNAL \Add3~3\ : std_logic;
SIGNAL \Add3~5\ : std_logic;
SIGNAL \Add3~7\ : std_logic;
SIGNAL \Add3~8_combout\ : std_logic;
SIGNAL \Add0~18_combout\ : std_logic;
SIGNAL \Add0~15_combout\ : std_logic;
SIGNAL \Add1~4_combout\ : std_logic;
SIGNAL \Add0~11_combout\ : std_logic;
SIGNAL \Add0~7_combout\ : std_logic;
SIGNAL \Add0~3_combout\ : std_logic;
SIGNAL \Add0~5\ : std_logic;
SIGNAL \Add0~9\ : std_logic;
SIGNAL \Add0~13\ : std_logic;
SIGNAL \Add0~17\ : std_logic;
SIGNAL \Add0~20_combout\ : std_logic;
SIGNAL \r~18_combout\ : std_logic;
SIGNAL \aux9~3_combout\ : std_logic;
SIGNAL \r~19_combout\ : std_logic;
SIGNAL \r~20_combout\ : std_logic;
SIGNAL \r~21_combout\ : std_logic;
SIGNAL \r~24_combout\ : std_logic;
SIGNAL \aux9~4_combout\ : std_logic;
SIGNAL \Add1~7\ : std_logic;
SIGNAL \Add1~9\ : std_logic;
SIGNAL \Add1~10_combout\ : std_logic;
SIGNAL \r~34_combout\ : std_logic;
SIGNAL \r~35_combout\ : std_logic;
SIGNAL \r~22_combout\ : std_logic;
SIGNAL \Add3~9\ : std_logic;
SIGNAL \Add3~10_combout\ : std_logic;
SIGNAL \r~23_combout\ : std_logic;
SIGNAL \r~25_combout\ : std_logic;
SIGNAL \r~28_combout\ : std_logic;
SIGNAL \r~29_combout\ : std_logic;
SIGNAL \Mux1~0_combout\ : std_logic;
SIGNAL \Add3~11\ : std_logic;
SIGNAL \Add3~13\ : std_logic;
SIGNAL \Add3~14_combout\ : std_logic;
SIGNAL \Add1~11\ : std_logic;
SIGNAL \Add1~13\ : std_logic;
SIGNAL \Add1~14_combout\ : std_logic;
SIGNAL \Mux1~1_combout\ : std_logic;
SIGNAL \Mux1~2_combout\ : std_logic;
SIGNAL \Mux9~1_combout\ : std_logic;
SIGNAL \Mux9~2_combout\ : std_logic;
SIGNAL \r~30_combout\ : std_logic;
SIGNAL \Mux1~3_combout\ : std_logic;
SIGNAL \r~31_combout\ : std_logic;
SIGNAL \Mux16~6_combout\ : std_logic;
SIGNAL \Mux17~0_combout\ : std_logic;
SIGNAL \Mux17~1_combout\ : std_logic;
SIGNAL \Add3~15\ : std_logic;
SIGNAL \Add3~16_combout\ : std_logic;
SIGNAL \Add1~15\ : std_logic;
SIGNAL \Add1~16_combout\ : std_logic;
SIGNAL \c~0_combout\ : std_logic;
SIGNAL \Add0~34_combout\ : std_logic;
SIGNAL \Add0~31_combout\ : std_logic;
SIGNAL \Add1~12_combout\ : std_logic;
SIGNAL \Add0~27_combout\ : std_logic;
SIGNAL \Add0~23_combout\ : std_logic;
SIGNAL \Add0~21\ : std_logic;
SIGNAL \Add0~25\ : std_logic;
SIGNAL \Add0~29\ : std_logic;
SIGNAL \Add0~33\ : std_logic;
SIGNAL \Add0~36_combout\ : std_logic;
SIGNAL \c~1_combout\ : std_logic;
SIGNAL \c~2_combout\ : std_logic;
SIGNAL \Equal2~1_combout\ : std_logic;
SIGNAL \Equal2~0_combout\ : std_logic;
SIGNAL \Equal2~2_combout\ : std_logic;
SIGNAL \v~0_combout\ : std_logic;
SIGNAL \v~1_combout\ : std_logic;
SIGNAL \a_in~combout\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \b_in~combout\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \op_sel~combout\ : std_logic_vector(3 DOWNTO 0);

BEGIN

ww_a_in <= a_in;
ww_b_in <= b_in;
ww_c_in <= c_in;
ww_op_sel <= op_sel;
r_out <= ww_r_out;
c_out <= ww_c_out;
z_out <= ww_z_out;
v_out <= ww_v_out;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

-- Location: LCCOMB_X42_Y28_N12
\Add0~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~4_combout\ = (\Add0~2_combout\ & (\Add0~3_combout\ $ (VCC))) # (!\Add0~2_combout\ & (\Add0~3_combout\ & VCC))
-- \Add0~5\ = CARRY((\Add0~2_combout\ & \Add0~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~2_combout\,
	datab => \Add0~3_combout\,
	datad => VCC,
	combout => \Add0~4_combout\,
	cout => \Add0~5\);

-- Location: LCCOMB_X43_Y17_N14
\Add3~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add3~2_combout\ = (\b_in~combout\(1) & ((\a_in~combout\(1) & (!\Add3~1\)) # (!\a_in~combout\(1) & ((\Add3~1\) # (GND))))) # (!\b_in~combout\(1) & ((\a_in~combout\(1) & (\Add3~1\ & VCC)) # (!\a_in~combout\(1) & (!\Add3~1\))))
-- \Add3~3\ = CARRY((\b_in~combout\(1) & ((!\Add3~1\) # (!\a_in~combout\(1)))) # (!\b_in~combout\(1) & (!\a_in~combout\(1) & !\Add3~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \b_in~combout\(1),
	datab => \a_in~combout\(1),
	datad => VCC,
	cin => \Add3~1\,
	combout => \Add3~2_combout\,
	cout => \Add3~3\);

-- Location: LCCOMB_X42_Y28_N14
\Add0~8\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~8_combout\ = (\Add0~6_combout\ & ((\Add0~7_combout\ & (\Add0~5\ & VCC)) # (!\Add0~7_combout\ & (!\Add0~5\)))) # (!\Add0~6_combout\ & ((\Add0~7_combout\ & (!\Add0~5\)) # (!\Add0~7_combout\ & ((\Add0~5\) # (GND)))))
-- \Add0~9\ = CARRY((\Add0~6_combout\ & (!\Add0~7_combout\ & !\Add0~5\)) # (!\Add0~6_combout\ & ((!\Add0~5\) # (!\Add0~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~6_combout\,
	datab => \Add0~7_combout\,
	datad => VCC,
	cin => \Add0~5\,
	combout => \Add0~8_combout\,
	cout => \Add0~9\);

-- Location: LCCOMB_X43_Y17_N16
\Add3~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add3~4_combout\ = ((\a_in~combout\(2) $ (\b_in~combout\(2) $ (\Add3~3\)))) # (GND)
-- \Add3~5\ = CARRY((\a_in~combout\(2) & ((!\Add3~3\) # (!\b_in~combout\(2)))) # (!\a_in~combout\(2) & (!\b_in~combout\(2) & !\Add3~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(2),
	datab => \b_in~combout\(2),
	datad => VCC,
	cin => \Add3~3\,
	combout => \Add3~4_combout\,
	cout => \Add3~5\);

-- Location: LCCOMB_X42_Y28_N16
\Add0~12\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~12_combout\ = ((\Add0~10_combout\ $ (\Add0~11_combout\ $ (!\Add0~9\)))) # (GND)
-- \Add0~13\ = CARRY((\Add0~10_combout\ & ((\Add0~11_combout\) # (!\Add0~9\))) # (!\Add0~10_combout\ & (\Add0~11_combout\ & !\Add0~9\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~10_combout\,
	datab => \Add0~11_combout\,
	datad => VCC,
	cin => \Add0~9\,
	combout => \Add0~12_combout\,
	cout => \Add0~13\);

-- Location: LCCOMB_X43_Y17_N18
\Add3~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add3~6_combout\ = (\a_in~combout\(3) & ((\b_in~combout\(3) & (!\Add3~5\)) # (!\b_in~combout\(3) & (\Add3~5\ & VCC)))) # (!\a_in~combout\(3) & ((\b_in~combout\(3) & ((\Add3~5\) # (GND))) # (!\b_in~combout\(3) & (!\Add3~5\))))
-- \Add3~7\ = CARRY((\a_in~combout\(3) & (\b_in~combout\(3) & !\Add3~5\)) # (!\a_in~combout\(3) & ((\b_in~combout\(3)) # (!\Add3~5\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(3),
	datab => \b_in~combout\(3),
	datad => VCC,
	cin => \Add3~5\,
	combout => \Add3~6_combout\,
	cout => \Add3~7\);

-- Location: LCCOMB_X42_Y28_N18
\Add0~16\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~16_combout\ = (\Add0~14_combout\ & ((\Add0~15_combout\ & (\Add0~13\ & VCC)) # (!\Add0~15_combout\ & (!\Add0~13\)))) # (!\Add0~14_combout\ & ((\Add0~15_combout\ & (!\Add0~13\)) # (!\Add0~15_combout\ & ((\Add0~13\) # (GND)))))
-- \Add0~17\ = CARRY((\Add0~14_combout\ & (!\Add0~15_combout\ & !\Add0~13\)) # (!\Add0~14_combout\ & ((!\Add0~13\) # (!\Add0~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~14_combout\,
	datab => \Add0~15_combout\,
	datad => VCC,
	cin => \Add0~13\,
	combout => \Add0~16_combout\,
	cout => \Add0~17\);

-- Location: LCCOMB_X41_Y27_N20
\Add1~8\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add1~8_combout\ = ((\b_in~combout\(4) $ (\a_in~combout\(4) $ (!\Add1~7\)))) # (GND)
-- \Add1~9\ = CARRY((\b_in~combout\(4) & ((\a_in~combout\(4)) # (!\Add1~7\))) # (!\b_in~combout\(4) & (\a_in~combout\(4) & !\Add1~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \b_in~combout\(4),
	datab => \a_in~combout\(4),
	datad => VCC,
	cin => \Add1~7\,
	combout => \Add1~8_combout\,
	cout => \Add1~9\);

-- Location: LCCOMB_X42_Y28_N22
\Add0~24\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~24_combout\ = (\Add0~22_combout\ & ((\Add0~23_combout\ & (\Add0~21\ & VCC)) # (!\Add0~23_combout\ & (!\Add0~21\)))) # (!\Add0~22_combout\ & ((\Add0~23_combout\ & (!\Add0~21\)) # (!\Add0~23_combout\ & ((\Add0~21\) # (GND)))))
-- \Add0~25\ = CARRY((\Add0~22_combout\ & (!\Add0~23_combout\ & !\Add0~21\)) # (!\Add0~22_combout\ & ((!\Add0~21\) # (!\Add0~23_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~22_combout\,
	datab => \Add0~23_combout\,
	datad => VCC,
	cin => \Add0~21\,
	combout => \Add0~24_combout\,
	cout => \Add0~25\);

-- Location: LCCOMB_X43_Y17_N24
\Add3~12\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add3~12_combout\ = ((\b_in~combout\(6) $ (\a_in~combout\(6) $ (\Add3~11\)))) # (GND)
-- \Add3~13\ = CARRY((\b_in~combout\(6) & (\a_in~combout\(6) & !\Add3~11\)) # (!\b_in~combout\(6) & ((\a_in~combout\(6)) # (!\Add3~11\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \b_in~combout\(6),
	datab => \a_in~combout\(6),
	datad => VCC,
	cin => \Add3~11\,
	combout => \Add3~12_combout\,
	cout => \Add3~13\);

-- Location: LCCOMB_X42_Y28_N24
\Add0~28\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~28_combout\ = ((\Add0~26_combout\ $ (\Add0~27_combout\ $ (!\Add0~25\)))) # (GND)
-- \Add0~29\ = CARRY((\Add0~26_combout\ & ((\Add0~27_combout\) # (!\Add0~25\))) # (!\Add0~26_combout\ & (\Add0~27_combout\ & !\Add0~25\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~26_combout\,
	datab => \Add0~27_combout\,
	datad => VCC,
	cin => \Add0~25\,
	combout => \Add0~28_combout\,
	cout => \Add0~29\);

-- Location: LCCOMB_X42_Y28_N26
\Add0~32\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~32_combout\ = (\Add0~30_combout\ & ((\Add0~31_combout\ & (\Add0~29\ & VCC)) # (!\Add0~31_combout\ & (!\Add0~29\)))) # (!\Add0~30_combout\ & ((\Add0~31_combout\ & (!\Add0~29\)) # (!\Add0~31_combout\ & ((\Add0~29\) # (GND)))))
-- \Add0~33\ = CARRY((\Add0~30_combout\ & (!\Add0~31_combout\ & !\Add0~29\)) # (!\Add0~30_combout\ & ((!\Add0~29\) # (!\Add0~31_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~30_combout\,
	datab => \Add0~31_combout\,
	datad => VCC,
	cin => \Add0~29\,
	combout => \Add0~32_combout\,
	cout => \Add0~33\);

-- Location: LCCOMB_X49_Y25_N0
\Add0~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~1_combout\ = (\op_sel~combout\(2) & (\op_sel~combout\(0) $ (!\op_sel~combout\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(0),
	datac => \op_sel~combout\(2),
	datad => \op_sel~combout\(1),
	combout => \Add0~1_combout\);

-- Location: LCCOMB_X42_Y28_N8
\Add0~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~2_combout\ = (\Add0~1_combout\ & ((\op_sel~combout\(0) & ((\Add3~0_combout\))) # (!\op_sel~combout\(0) & (\c_in~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c_in~combout\,
	datab => \op_sel~combout\(0),
	datac => \Add3~0_combout\,
	datad => \Add0~1_combout\,
	combout => \Add0~2_combout\);

-- Location: LCCOMB_X49_Y25_N16
\r~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~1_combout\ = (\op_sel~combout\(0) & ((\op_sel~combout\(2)) # (\op_sel~combout\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(0),
	datac => \op_sel~combout\(2),
	datad => \op_sel~combout\(1),
	combout => \r~1_combout\);

-- Location: LCCOMB_X37_Y25_N16
\Add0~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~6_combout\ = (\op_sel~combout\(0) & \Add3~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(0),
	datac => \Add3~2_combout\,
	combout => \Add0~6_combout\);

-- Location: LCCOMB_X37_Y25_N18
\Add0~10\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~10_combout\ = (\op_sel~combout\(0) & \Add3~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(0),
	datac => \Add3~4_combout\,
	combout => \Add0~10_combout\);

-- Location: LCCOMB_X46_Y26_N6
\r~10\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~10_combout\ = (\r~0_combout\ & ((\Add3~4_combout\) # ((\r~3_combout\)))) # (!\r~0_combout\ & (((\Add0~12_combout\ & !\r~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~0_combout\,
	datab => \Add3~4_combout\,
	datac => \Add0~12_combout\,
	datad => \r~3_combout\,
	combout => \r~10_combout\);

-- Location: LCCOMB_X46_Y26_N16
\aux9~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \aux9~1_combout\ = (\b_in~combout\(2) & \a_in~combout\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \b_in~combout\(2),
	datad => \a_in~combout\(2),
	combout => \aux9~1_combout\);

-- Location: LCCOMB_X46_Y26_N2
\r~11\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~11_combout\ = (\r~10_combout\ & (((\aux9~1_combout\) # (!\r~3_combout\)))) # (!\r~10_combout\ & (\r~41_combout\ & ((\r~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~10_combout\,
	datab => \r~41_combout\,
	datac => \aux9~1_combout\,
	datad => \r~3_combout\,
	combout => \r~11_combout\);

-- Location: LCCOMB_X46_Y26_N12
\Add0~14\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~14_combout\ = (\op_sel~combout\(0) & \Add3~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \op_sel~combout\(0),
	datad => \Add3~6_combout\,
	combout => \Add0~14_combout\);

-- Location: LCCOMB_X46_Y28_N22
\Add0~19\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~19_combout\ = (\op_sel~combout\(0)) # (\Add1~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \op_sel~combout\(0),
	datac => \Add1~8_combout\,
	combout => \Add0~19_combout\);

-- Location: LCCOMB_X37_Y25_N14
\Add0~22\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~22_combout\ = (\op_sel~combout\(0) & \Add3~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(0),
	datad => \Add3~10_combout\,
	combout => \Add0~22_combout\);

-- Location: LCCOMB_X37_Y25_N0
\Add0~26\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~26_combout\ = (\op_sel~combout\(0) & \Add3~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(0),
	datad => \Add3~12_combout\,
	combout => \Add0~26_combout\);

-- Location: LCCOMB_X46_Y26_N14
\r~26\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~26_combout\ = (\r~0_combout\ & ((\Add3~12_combout\) # ((\r~3_combout\)))) # (!\r~0_combout\ & (((\Add0~28_combout\ & !\r~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add3~12_combout\,
	datab => \Add0~28_combout\,
	datac => \r~0_combout\,
	datad => \r~3_combout\,
	combout => \r~26_combout\);

-- Location: LCCOMB_X41_Y27_N10
\aux9~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \aux9~5_combout\ = (\b_in~combout\(6) & \a_in~combout\(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \b_in~combout\(6),
	datac => \a_in~combout\(6),
	combout => \aux9~5_combout\);

-- Location: LCCOMB_X46_Y26_N8
\r~27\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~27_combout\ = (\r~26_combout\ & ((\aux9~5_combout\) # ((!\r~3_combout\)))) # (!\r~26_combout\ & (((\r~33_combout\ & \r~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \aux9~5_combout\,
	datab => \r~26_combout\,
	datac => \r~33_combout\,
	datad => \r~3_combout\,
	combout => \r~27_combout\);

-- Location: LCCOMB_X46_Y28_N24
\Mux9~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux9~0_combout\ = (\op_sel~combout\(1) & (((\a_in~combout\(7)) # (!\op_sel~combout\(0))))) # (!\op_sel~combout\(1) & ((\op_sel~combout\(0) & (\a_in~combout\(6))) # (!\op_sel~combout\(0) & ((\a_in~combout\(7))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(1),
	datab => \a_in~combout\(6),
	datac => \a_in~combout\(7),
	datad => \op_sel~combout\(0),
	combout => \Mux9~0_combout\);

-- Location: LCCOMB_X46_Y28_N12
\Mux16~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux16~5_combout\ = (\op_sel~combout\(1) & ((\a_in~combout\(0)))) # (!\op_sel~combout\(1) & (\c_in~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c_in~combout\,
	datab => \op_sel~combout\(1),
	datad => \a_in~combout\(0),
	combout => \Mux16~5_combout\);

-- Location: LCCOMB_X37_Y25_N20
\Add0~30\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~30_combout\ = (\op_sel~combout\(0) & \Add3~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(0),
	datac => \Add3~14_combout\,
	combout => \Add0~30_combout\);

-- Location: LCCOMB_X37_Y25_N12
\Add0~35\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~35_combout\ = (\op_sel~combout\(0) & (\op_sel~combout\(1) & (\Add3~16_combout\ & \op_sel~combout\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(0),
	datab => \op_sel~combout\(1),
	datac => \Add3~16_combout\,
	datad => \op_sel~combout\(2),
	combout => \Add0~35_combout\);

-- Location: LCCOMB_X37_Y25_N6
\Mux0~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux0~0_combout\ = (\op_sel~combout\(0) & ((!\op_sel~combout\(1)) # (!\c_in~combout\))) # (!\op_sel~combout\(0) & ((\op_sel~combout\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(0),
	datac => \c_in~combout\,
	datad => \op_sel~combout\(1),
	combout => \Mux0~0_combout\);

-- Location: LCCOMB_X41_Y27_N4
\r~32\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~32_combout\ = (\a_in~combout\(6) & ((\b_in~combout\(6) $ (\r~1_combout\)) # (!\r~2_combout\))) # (!\a_in~combout\(6) & ((\b_in~combout\(6)) # ((\r~1_combout\ & !\r~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \b_in~combout\(6),
	datab => \a_in~combout\(6),
	datac => \r~1_combout\,
	datad => \r~2_combout\,
	combout => \r~32_combout\);

-- Location: LCCOMB_X41_Y27_N6
\r~33\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~33_combout\ = (\r~32_combout\ & ((\r~2_combout\) # ((\Add1~12_combout\) # (!\r~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~2_combout\,
	datab => \r~32_combout\,
	datac => \r~1_combout\,
	datad => \Add1~12_combout\,
	combout => \r~33_combout\);

-- Location: LCCOMB_X41_Y27_N0
\r~36\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~36_combout\ = (\r~2_combout\ & (\b_in~combout\(4) $ (((\a_in~combout\(4) & \r~1_combout\))))) # (!\r~2_combout\ & ((\a_in~combout\(4)) # ((\r~1_combout\) # (\b_in~combout\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~2_combout\,
	datab => \a_in~combout\(4),
	datac => \r~1_combout\,
	datad => \b_in~combout\(4),
	combout => \r~36_combout\);

-- Location: LCCOMB_X41_Y27_N2
\r~37\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~37_combout\ = (\r~36_combout\ & ((\Add1~8_combout\) # ((\r~2_combout\) # (!\r~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~8_combout\,
	datab => \r~36_combout\,
	datac => \r~1_combout\,
	datad => \r~2_combout\,
	combout => \r~37_combout\);

-- Location: LCCOMB_X41_Y27_N30
\r~40\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~40_combout\ = (\a_in~combout\(2) & ((\b_in~combout\(2) $ (\r~1_combout\)) # (!\r~2_combout\))) # (!\a_in~combout\(2) & ((\b_in~combout\(2)) # ((\r~1_combout\ & !\r~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110110011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(2),
	datab => \b_in~combout\(2),
	datac => \r~1_combout\,
	datad => \r~2_combout\,
	combout => \r~40_combout\);

-- Location: LCCOMB_X46_Y26_N4
\r~41\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~41_combout\ = (\r~40_combout\ & (((\Add1~4_combout\) # (\r~2_combout\)) # (!\r~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~1_combout\,
	datab => \Add1~4_combout\,
	datac => \r~40_combout\,
	datad => \r~2_combout\,
	combout => \r~41_combout\);

-- Location: PIN_H17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\b_in[6]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_b_in(6),
	combout => \b_in~combout\(6));

-- Location: PIN_J17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\a_in[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_a_in(0),
	combout => \a_in~combout\(0));

-- Location: LCCOMB_X43_Y17_N12
\Add3~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add3~0_combout\ = (\b_in~combout\(0) & (\a_in~combout\(0) $ (VCC))) # (!\b_in~combout\(0) & ((\a_in~combout\(0)) # (GND)))
-- \Add3~1\ = CARRY((\a_in~combout\(0)) # (!\b_in~combout\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011011011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \b_in~combout\(0),
	datab => \a_in~combout\(0),
	datad => VCC,
	combout => \Add3~0_combout\,
	cout => \Add3~1\);

-- Location: PIN_A18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\op_sel[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_op_sel(1),
	combout => \op_sel~combout\(1));

-- Location: LCCOMB_X42_Y28_N4
\Mux16~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux16~0_combout\ = (\op_sel~combout\(1) & ((\Add3~0_combout\))) # (!\op_sel~combout\(1) & (\Add0~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~4_combout\,
	datac => \Add3~0_combout\,
	datad => \op_sel~combout\(1),
	combout => \Mux16~0_combout\);

-- Location: LCCOMB_X41_Y27_N12
\Add1~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add1~0_combout\ = (\b_in~combout\(0) & (\a_in~combout\(0) $ (VCC))) # (!\b_in~combout\(0) & (\a_in~combout\(0) & VCC))
-- \Add1~1\ = CARRY((\b_in~combout\(0) & \a_in~combout\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \b_in~combout\(0),
	datab => \a_in~combout\(0),
	datad => VCC,
	combout => \Add1~0_combout\,
	cout => \Add1~1\);

-- Location: LCCOMB_X42_Y28_N30
\Mux16~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux16~3_combout\ = (\op_sel~combout\(1) & (!\c_in~combout\ & (\Add3~0_combout\))) # (!\op_sel~combout\(1) & (((\Add1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c_in~combout\,
	datab => \op_sel~combout\(1),
	datac => \Add3~0_combout\,
	datad => \Add1~0_combout\,
	combout => \Mux16~3_combout\);

-- Location: PIN_E15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\c_in~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_c_in,
	combout => \c_in~combout\);

-- Location: LCCOMB_X42_Y28_N0
\Mux16~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux16~4_combout\ = (\Mux16~3_combout\) # ((\Add0~4_combout\ & (\c_in~combout\ & \op_sel~combout\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~4_combout\,
	datab => \Mux16~3_combout\,
	datac => \c_in~combout\,
	datad => \op_sel~combout\(1),
	combout => \Mux16~4_combout\);

-- Location: PIN_G13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\b_in[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_b_in(0),
	combout => \b_in~combout\(0));

-- Location: LCCOMB_X49_Y25_N28
\Mux16~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux16~2_combout\ = (\b_in~combout\(0) & ((\a_in~combout\(0)) # (!\op_sel~combout\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(1),
	datab => \a_in~combout\(0),
	datac => \b_in~combout\(0),
	combout => \Mux16~2_combout\);

-- Location: PIN_U7,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\op_sel[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_op_sel(2),
	combout => \op_sel~combout\(2));

-- Location: LCCOMB_X49_Y25_N10
\Mux16~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux16~1_combout\ = (\op_sel~combout\(1) & (((\Add1~0_combout\)))) # (!\op_sel~combout\(1) & ((\b_in~combout\(0)) # ((\a_in~combout\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \b_in~combout\(0),
	datab => \Add1~0_combout\,
	datac => \a_in~combout\(0),
	datad => \op_sel~combout\(1),
	combout => \Mux16~1_combout\);

-- Location: LCCOMB_X49_Y25_N14
\Mux8~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux8~3_combout\ = (\op_sel~combout\(0) & (((\op_sel~combout\(2)) # (\Mux16~1_combout\)))) # (!\op_sel~combout\(0) & (\Mux16~2_combout\ & (!\op_sel~combout\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(0),
	datab => \Mux16~2_combout\,
	datac => \op_sel~combout\(2),
	datad => \Mux16~1_combout\,
	combout => \Mux8~3_combout\);

-- Location: LCCOMB_X51_Y33_N2
\Mux8~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux8~4_combout\ = (\op_sel~combout\(2) & ((\Mux8~3_combout\ & ((\Mux16~4_combout\))) # (!\Mux8~3_combout\ & (\Mux16~0_combout\)))) # (!\op_sel~combout\(2) & (((\Mux8~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(2),
	datab => \Mux16~0_combout\,
	datac => \Mux16~4_combout\,
	datad => \Mux8~3_combout\,
	combout => \Mux8~4_combout\);

-- Location: PIN_D13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\a_in[7]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_a_in(7),
	combout => \a_in~combout\(7));

-- Location: LCCOMB_X46_Y28_N0
\Mux8~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux8~0_combout\ = (\op_sel~combout\(2) & ((\op_sel~combout\(1) & ((\a_in~combout\(7)))) # (!\op_sel~combout\(1) & (\c_in~combout\)))) # (!\op_sel~combout\(2) & (((\op_sel~combout\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c_in~combout\,
	datab => \op_sel~combout\(2),
	datac => \a_in~combout\(7),
	datad => \op_sel~combout\(1),
	combout => \Mux8~0_combout\);

-- Location: PIN_C15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\op_sel[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_op_sel(0),
	combout => \op_sel~combout\(0));

-- Location: LCCOMB_X46_Y28_N2
\Mux8~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux8~1_combout\ = (\op_sel~combout\(0)) # ((!\op_sel~combout\(2) & \a_in~combout\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \op_sel~combout\(0),
	datac => \op_sel~combout\(2),
	datad => \a_in~combout\(0),
	combout => \Mux8~1_combout\);

-- Location: LCCOMB_X51_Y33_N24
\Mux8~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux8~2_combout\ = (\a_in~combout\(1) & ((\Mux8~0_combout\) # (\op_sel~combout\(2) $ (!\Mux8~1_combout\)))) # (!\a_in~combout\(1) & (!\Mux8~1_combout\ & (\Mux8~0_combout\ $ (!\op_sel~combout\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100011001011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(1),
	datab => \Mux8~0_combout\,
	datac => \op_sel~combout\(2),
	datad => \Mux8~1_combout\,
	combout => \Mux8~2_combout\);

-- Location: PIN_V25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\op_sel[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_op_sel(3),
	combout => \op_sel~combout\(3));

-- Location: LCCOMB_X51_Y33_N20
\Mux8~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux8~5_combout\ = (\op_sel~combout\(3) & ((\Mux8~2_combout\))) # (!\op_sel~combout\(3) & (\Mux8~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Mux8~4_combout\,
	datac => \Mux8~2_combout\,
	datad => \op_sel~combout\(3),
	combout => \Mux8~5_combout\);

-- Location: LCCOMB_X49_Y25_N6
\r~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~6_combout\ = ((\op_sel~combout\(0) & (!\op_sel~combout\(1) & !\op_sel~combout\(2))) # (!\op_sel~combout\(0) & ((\op_sel~combout\(2))))) # (!\op_sel~combout\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011010011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(1),
	datab => \op_sel~combout\(0),
	datac => \op_sel~combout\(2),
	datad => \op_sel~combout\(3),
	combout => \r~6_combout\);

-- Location: PIN_C13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\a_in[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_a_in(1),
	combout => \a_in~combout\(1));

-- Location: PIN_G16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\b_in[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_b_in(1),
	combout => \b_in~combout\(1));

-- Location: LCCOMB_X43_Y17_N0
\aux9~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \aux9~0_combout\ = (\a_in~combout\(1) & \b_in~combout\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \a_in~combout\(1),
	datad => \b_in~combout\(1),
	combout => \aux9~0_combout\);

-- Location: LCCOMB_X42_Y28_N10
\r~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~0_combout\ = (\op_sel~combout\(1) & (((!\c_in~combout\ & \op_sel~combout\(2))) # (!\op_sel~combout\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c_in~combout\,
	datab => \op_sel~combout\(0),
	datac => \op_sel~combout\(2),
	datad => \op_sel~combout\(1),
	combout => \r~0_combout\);

-- Location: LCCOMB_X49_Y25_N26
\r~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~2_combout\ = (\op_sel~combout\(1)) # (!\op_sel~combout\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \op_sel~combout\(0),
	datad => \op_sel~combout\(1),
	combout => \r~2_combout\);

-- Location: LCCOMB_X41_Y27_N14
\Add1~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add1~2_combout\ = (\a_in~combout\(1) & ((\b_in~combout\(1) & (\Add1~1\ & VCC)) # (!\b_in~combout\(1) & (!\Add1~1\)))) # (!\a_in~combout\(1) & ((\b_in~combout\(1) & (!\Add1~1\)) # (!\b_in~combout\(1) & ((\Add1~1\) # (GND)))))
-- \Add1~3\ = CARRY((\a_in~combout\(1) & (!\b_in~combout\(1) & !\Add1~1\)) # (!\a_in~combout\(1) & ((!\Add1~1\) # (!\b_in~combout\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(1),
	datab => \b_in~combout\(1),
	datad => VCC,
	cin => \Add1~1\,
	combout => \Add1~2_combout\,
	cout => \Add1~3\);

-- Location: LCCOMB_X49_Y25_N22
\r~42\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~42_combout\ = (\r~1_combout\ & ((\r~2_combout\ & (\a_in~combout\(1))) # (!\r~2_combout\ & ((\Add1~2_combout\))))) # (!\r~1_combout\ & ((\a_in~combout\(1)) # ((\r~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110111100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~1_combout\,
	datab => \a_in~combout\(1),
	datac => \Add1~2_combout\,
	datad => \r~2_combout\,
	combout => \r~42_combout\);

-- Location: LCCOMB_X46_Y26_N22
\r~43\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~43_combout\ = (\r~42_combout\ & ((\r~1_combout\ $ (\b_in~combout\(1))) # (!\r~2_combout\))) # (!\r~42_combout\ & (\b_in~combout\(1) & (\r~1_combout\ $ (!\r~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111101110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~1_combout\,
	datab => \r~2_combout\,
	datac => \b_in~combout\(1),
	datad => \r~42_combout\,
	combout => \r~43_combout\);

-- Location: LCCOMB_X46_Y26_N0
\r~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~3_combout\ = ((\op_sel~combout\(0) & !\op_sel~combout\(1))) # (!\op_sel~combout\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \op_sel~combout\(2),
	datac => \op_sel~combout\(0),
	datad => \op_sel~combout\(1),
	combout => \r~3_combout\);

-- Location: LCCOMB_X46_Y26_N10
\r~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~4_combout\ = (\r~0_combout\ & (((\r~3_combout\)))) # (!\r~0_combout\ & ((\r~3_combout\ & ((\r~43_combout\))) # (!\r~3_combout\ & (\Add0~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~8_combout\,
	datab => \r~43_combout\,
	datac => \r~0_combout\,
	datad => \r~3_combout\,
	combout => \r~4_combout\);

-- Location: LCCOMB_X46_Y26_N20
\r~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~5_combout\ = (\r~0_combout\ & ((\r~4_combout\ & ((\aux9~0_combout\))) # (!\r~4_combout\ & (\Add3~2_combout\)))) # (!\r~0_combout\ & (((\r~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add3~2_combout\,
	datab => \aux9~0_combout\,
	datac => \r~0_combout\,
	datad => \r~4_combout\,
	combout => \r~5_combout\);

-- Location: LCCOMB_X49_Y25_N8
\r~7\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~7_combout\ = (\op_sel~combout\(3) & ((\op_sel~combout\(2) & ((!\op_sel~combout\(0)))) # (!\op_sel~combout\(2) & (!\op_sel~combout\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(1),
	datab => \op_sel~combout\(0),
	datac => \op_sel~combout\(2),
	datad => \op_sel~combout\(3),
	combout => \r~7_combout\);

-- Location: LCCOMB_X51_Y33_N14
\r~8\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~8_combout\ = (\r~7_combout\ & (((\r~6_combout\) # (!\a_in~combout\(1))))) # (!\r~7_combout\ & (\a_in~combout\(2) & ((!\r~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(2),
	datab => \r~7_combout\,
	datac => \a_in~combout\(1),
	datad => \r~6_combout\,
	combout => \r~8_combout\);

-- Location: LCCOMB_X51_Y33_N16
\r~9\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~9_combout\ = (\r~6_combout\ & ((\r~8_combout\ & ((\a_in~combout\(0)))) # (!\r~8_combout\ & (\r~5_combout\)))) # (!\r~6_combout\ & (((\r~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100001011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~6_combout\,
	datab => \r~5_combout\,
	datac => \r~8_combout\,
	datad => \a_in~combout\(0),
	combout => \r~9_combout\);

-- Location: PIN_F17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\a_in[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_a_in(2),
	combout => \a_in~combout\(2));

-- Location: PIN_AF18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\a_in[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_a_in(3),
	combout => \a_in~combout\(3));

-- Location: LCCOMB_X51_Y33_N26
\r~12\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~12_combout\ = (\r~7_combout\ & (((\r~6_combout\)))) # (!\r~7_combout\ & ((\r~6_combout\ & (\r~11_combout\)) # (!\r~6_combout\ & ((\a_in~combout\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~11_combout\,
	datab => \a_in~combout\(3),
	datac => \r~7_combout\,
	datad => \r~6_combout\,
	combout => \r~12_combout\);

-- Location: LCCOMB_X51_Y33_N4
\r~13\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~13_combout\ = (\r~7_combout\ & ((\r~12_combout\ & ((\a_in~combout\(1)))) # (!\r~12_combout\ & (!\a_in~combout\(2))))) # (!\r~7_combout\ & (((\r~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(2),
	datab => \r~7_combout\,
	datac => \a_in~combout\(1),
	datad => \r~12_combout\,
	combout => \r~13_combout\);

-- Location: LCCOMB_X51_Y33_N22
\r~16\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~16_combout\ = (\r~7_combout\ & (((\r~6_combout\) # (!\a_in~combout\(3))))) # (!\r~7_combout\ & (\a_in~combout\(4) & ((!\r~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(4),
	datab => \a_in~combout\(3),
	datac => \r~7_combout\,
	datad => \r~6_combout\,
	combout => \r~16_combout\);

-- Location: PIN_H15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\b_in[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_b_in(3),
	combout => \b_in~combout\(3));

-- Location: LCCOMB_X43_Y17_N2
\aux9~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \aux9~2_combout\ = (\a_in~combout\(3) & \b_in~combout\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(3),
	datac => \b_in~combout\(3),
	combout => \aux9~2_combout\);

-- Location: PIN_B17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\b_in[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_b_in(2),
	combout => \b_in~combout\(2));

-- Location: LCCOMB_X41_Y27_N16
\Add1~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add1~4_combout\ = ((\a_in~combout\(2) $ (\b_in~combout\(2) $ (!\Add1~3\)))) # (GND)
-- \Add1~5\ = CARRY((\a_in~combout\(2) & ((\b_in~combout\(2)) # (!\Add1~3\))) # (!\a_in~combout\(2) & (\b_in~combout\(2) & !\Add1~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(2),
	datab => \b_in~combout\(2),
	datad => VCC,
	cin => \Add1~3\,
	combout => \Add1~4_combout\,
	cout => \Add1~5\);

-- Location: LCCOMB_X41_Y27_N18
\Add1~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add1~6_combout\ = (\b_in~combout\(3) & ((\a_in~combout\(3) & (\Add1~5\ & VCC)) # (!\a_in~combout\(3) & (!\Add1~5\)))) # (!\b_in~combout\(3) & ((\a_in~combout\(3) & (!\Add1~5\)) # (!\a_in~combout\(3) & ((\Add1~5\) # (GND)))))
-- \Add1~7\ = CARRY((\b_in~combout\(3) & (!\a_in~combout\(3) & !\Add1~5\)) # (!\b_in~combout\(3) & ((!\Add1~5\) # (!\a_in~combout\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \b_in~combout\(3),
	datab => \a_in~combout\(3),
	datad => VCC,
	cin => \Add1~5\,
	combout => \Add1~6_combout\,
	cout => \Add1~7\);

-- Location: LCCOMB_X49_Y25_N4
\r~38\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~38_combout\ = (\r~1_combout\ & ((\r~2_combout\ & (\a_in~combout\(3))) # (!\r~2_combout\ & ((\Add1~6_combout\))))) # (!\r~1_combout\ & ((\a_in~combout\(3)) # ((\r~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110111100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~1_combout\,
	datab => \a_in~combout\(3),
	datac => \Add1~6_combout\,
	datad => \r~2_combout\,
	combout => \r~38_combout\);

-- Location: LCCOMB_X46_Y26_N26
\r~39\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~39_combout\ = (\r~38_combout\ & ((\r~1_combout\ $ (\b_in~combout\(3))) # (!\r~2_combout\))) # (!\r~38_combout\ & (\b_in~combout\(3) & (\r~1_combout\ $ (!\r~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111101110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~1_combout\,
	datab => \r~2_combout\,
	datac => \b_in~combout\(3),
	datad => \r~38_combout\,
	combout => \r~39_combout\);

-- Location: LCCOMB_X46_Y26_N30
\r~14\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~14_combout\ = (\r~0_combout\ & (((\r~3_combout\)))) # (!\r~0_combout\ & ((\r~3_combout\ & ((\r~39_combout\))) # (!\r~3_combout\ & (\Add0~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~16_combout\,
	datab => \r~39_combout\,
	datac => \r~0_combout\,
	datad => \r~3_combout\,
	combout => \r~14_combout\);

-- Location: LCCOMB_X46_Y26_N24
\r~15\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~15_combout\ = (\r~0_combout\ & ((\r~14_combout\ & ((\aux9~2_combout\))) # (!\r~14_combout\ & (\Add3~6_combout\)))) # (!\r~0_combout\ & (((\r~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add3~6_combout\,
	datab => \aux9~2_combout\,
	datac => \r~0_combout\,
	datad => \r~14_combout\,
	combout => \r~15_combout\);

-- Location: LCCOMB_X51_Y33_N0
\r~17\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~17_combout\ = (\r~16_combout\ & ((\a_in~combout\(2)) # ((!\r~6_combout\)))) # (!\r~16_combout\ & (((\r~15_combout\ & \r~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(2),
	datab => \r~16_combout\,
	datac => \r~15_combout\,
	datad => \r~6_combout\,
	combout => \r~17_combout\);

-- Location: PIN_H16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\a_in[4]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_a_in(4),
	combout => \a_in~combout\(4));

-- Location: LCCOMB_X43_Y17_N20
\Add3~8\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add3~8_combout\ = ((\b_in~combout\(4) $ (\a_in~combout\(4) $ (\Add3~7\)))) # (GND)
-- \Add3~9\ = CARRY((\b_in~combout\(4) & (\a_in~combout\(4) & !\Add3~7\)) # (!\b_in~combout\(4) & ((\a_in~combout\(4)) # (!\Add3~7\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \b_in~combout\(4),
	datab => \a_in~combout\(4),
	datad => VCC,
	cin => \Add3~7\,
	combout => \Add3~8_combout\,
	cout => \Add3~9\);

-- Location: LCCOMB_X46_Y28_N28
\Add0~18\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~18_combout\ = (\op_sel~combout\(0) & \Add3~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \op_sel~combout\(0),
	datad => \Add3~8_combout\,
	combout => \Add0~18_combout\);

-- Location: LCCOMB_X49_Y25_N18
\Add0~15\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~15_combout\ = (\Add1~6_combout\) # (\op_sel~combout\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Add1~6_combout\,
	datac => \op_sel~combout\(0),
	combout => \Add0~15_combout\);

-- Location: LCCOMB_X37_Y25_N4
\Add0~11\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~11_combout\ = (\op_sel~combout\(0)) # (\Add1~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(0),
	datac => \Add1~4_combout\,
	combout => \Add0~11_combout\);

-- Location: LCCOMB_X49_Y25_N20
\Add0~7\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~7_combout\ = (\Add1~2_combout\) # (\op_sel~combout\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Add1~2_combout\,
	datac => \op_sel~combout\(0),
	combout => \Add0~7_combout\);

-- Location: LCCOMB_X42_Y28_N2
\Add0~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~3_combout\ = (\op_sel~combout\(2) & ((\op_sel~combout\(0) & ((\op_sel~combout\(1)))) # (!\op_sel~combout\(0) & (\Add1~0_combout\ & !\op_sel~combout\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~0_combout\,
	datab => \op_sel~combout\(0),
	datac => \op_sel~combout\(2),
	datad => \op_sel~combout\(1),
	combout => \Add0~3_combout\);

-- Location: LCCOMB_X42_Y28_N20
\Add0~20\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~20_combout\ = ((\Add0~19_combout\ $ (\Add0~18_combout\ $ (!\Add0~17\)))) # (GND)
-- \Add0~21\ = CARRY((\Add0~19_combout\ & ((\Add0~18_combout\) # (!\Add0~17\))) # (!\Add0~19_combout\ & (\Add0~18_combout\ & !\Add0~17\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~19_combout\,
	datab => \Add0~18_combout\,
	datad => VCC,
	cin => \Add0~17\,
	combout => \Add0~20_combout\,
	cout => \Add0~21\);

-- Location: LCCOMB_X46_Y26_N18
\r~18\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~18_combout\ = (\r~0_combout\ & ((\Add3~8_combout\) # ((\r~3_combout\)))) # (!\r~0_combout\ & (((\Add0~20_combout\ & !\r~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~0_combout\,
	datab => \Add3~8_combout\,
	datac => \Add0~20_combout\,
	datad => \r~3_combout\,
	combout => \r~18_combout\);

-- Location: PIN_A17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\b_in[4]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_b_in(4),
	combout => \b_in~combout\(4));

-- Location: LCCOMB_X41_Y27_N8
\aux9~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \aux9~3_combout\ = (\b_in~combout\(4) & \a_in~combout\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \b_in~combout\(4),
	datad => \a_in~combout\(4),
	combout => \aux9~3_combout\);

-- Location: LCCOMB_X46_Y26_N28
\r~19\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~19_combout\ = (\r~18_combout\ & (((\aux9~3_combout\) # (!\r~3_combout\)))) # (!\r~18_combout\ & (\r~37_combout\ & ((\r~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~37_combout\,
	datab => \r~18_combout\,
	datac => \aux9~3_combout\,
	datad => \r~3_combout\,
	combout => \r~19_combout\);

-- Location: PIN_F18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\a_in[5]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_a_in(5),
	combout => \a_in~combout\(5));

-- Location: LCCOMB_X51_Y33_N10
\r~20\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~20_combout\ = (\r~6_combout\ & ((\r~19_combout\) # ((\r~7_combout\)))) # (!\r~6_combout\ & (((!\r~7_combout\ & \a_in~combout\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~6_combout\,
	datab => \r~19_combout\,
	datac => \r~7_combout\,
	datad => \a_in~combout\(5),
	combout => \r~20_combout\);

-- Location: LCCOMB_X51_Y33_N12
\r~21\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~21_combout\ = (\r~7_combout\ & ((\r~20_combout\ & ((\a_in~combout\(3)))) # (!\r~20_combout\ & (!\a_in~combout\(4))))) # (!\r~7_combout\ & (((\r~20_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(4),
	datab => \a_in~combout\(3),
	datac => \r~7_combout\,
	datad => \r~20_combout\,
	combout => \r~21_combout\);

-- Location: PIN_D17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\a_in[6]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_a_in(6),
	combout => \a_in~combout\(6));

-- Location: LCCOMB_X43_Y17_N10
\r~24\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~24_combout\ = (\r~7_combout\ & (((\r~6_combout\)) # (!\a_in~combout\(5)))) # (!\r~7_combout\ & (((\a_in~combout\(6) & !\r~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101001110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~7_combout\,
	datab => \a_in~combout\(5),
	datac => \a_in~combout\(6),
	datad => \r~6_combout\,
	combout => \r~24_combout\);

-- Location: LCCOMB_X43_Y17_N30
\aux9~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \aux9~4_combout\ = (\b_in~combout\(5) & \a_in~combout\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \b_in~combout\(5),
	datad => \a_in~combout\(5),
	combout => \aux9~4_combout\);

-- Location: PIN_G15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\b_in[5]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_b_in(5),
	combout => \b_in~combout\(5));

-- Location: LCCOMB_X41_Y27_N22
\Add1~10\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add1~10_combout\ = (\b_in~combout\(5) & ((\a_in~combout\(5) & (\Add1~9\ & VCC)) # (!\a_in~combout\(5) & (!\Add1~9\)))) # (!\b_in~combout\(5) & ((\a_in~combout\(5) & (!\Add1~9\)) # (!\a_in~combout\(5) & ((\Add1~9\) # (GND)))))
-- \Add1~11\ = CARRY((\b_in~combout\(5) & (!\a_in~combout\(5) & !\Add1~9\)) # (!\b_in~combout\(5) & ((!\Add1~9\) # (!\a_in~combout\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \b_in~combout\(5),
	datab => \a_in~combout\(5),
	datad => VCC,
	cin => \Add1~9\,
	combout => \Add1~10_combout\,
	cout => \Add1~11\);

-- Location: LCCOMB_X49_Y25_N24
\r~34\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~34_combout\ = (\r~1_combout\ & ((\r~2_combout\ & (\a_in~combout\(5))) # (!\r~2_combout\ & ((\Add1~10_combout\))))) # (!\r~1_combout\ & ((\r~2_combout\) # ((\a_in~combout\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011011010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~1_combout\,
	datab => \r~2_combout\,
	datac => \a_in~combout\(5),
	datad => \Add1~10_combout\,
	combout => \r~34_combout\);

-- Location: LCCOMB_X49_Y25_N2
\r~35\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~35_combout\ = (\r~34_combout\ & ((\r~1_combout\ $ (\b_in~combout\(5))) # (!\r~2_combout\))) # (!\r~34_combout\ & (\b_in~combout\(5) & (\r~1_combout\ $ (!\r~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100011110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~1_combout\,
	datab => \b_in~combout\(5),
	datac => \r~34_combout\,
	datad => \r~2_combout\,
	combout => \r~35_combout\);

-- Location: LCCOMB_X43_Y17_N4
\r~22\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~22_combout\ = (\r~3_combout\ & (((\r~35_combout\) # (\r~0_combout\)))) # (!\r~3_combout\ & (\Add0~24_combout\ & ((!\r~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~24_combout\,
	datab => \r~3_combout\,
	datac => \r~35_combout\,
	datad => \r~0_combout\,
	combout => \r~22_combout\);

-- Location: LCCOMB_X43_Y17_N22
\Add3~10\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add3~10_combout\ = (\b_in~combout\(5) & ((\a_in~combout\(5) & (!\Add3~9\)) # (!\a_in~combout\(5) & ((\Add3~9\) # (GND))))) # (!\b_in~combout\(5) & ((\a_in~combout\(5) & (\Add3~9\ & VCC)) # (!\a_in~combout\(5) & (!\Add3~9\))))
-- \Add3~11\ = CARRY((\b_in~combout\(5) & ((!\Add3~9\) # (!\a_in~combout\(5)))) # (!\b_in~combout\(5) & (!\a_in~combout\(5) & !\Add3~9\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \b_in~combout\(5),
	datab => \a_in~combout\(5),
	datad => VCC,
	cin => \Add3~9\,
	combout => \Add3~10_combout\,
	cout => \Add3~11\);

-- Location: LCCOMB_X43_Y17_N8
\r~23\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~23_combout\ = (\r~0_combout\ & ((\r~22_combout\ & (\aux9~4_combout\)) # (!\r~22_combout\ & ((\Add3~10_combout\))))) # (!\r~0_combout\ & (((\r~22_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~0_combout\,
	datab => \aux9~4_combout\,
	datac => \r~22_combout\,
	datad => \Add3~10_combout\,
	combout => \r~23_combout\);

-- Location: LCCOMB_X43_Y17_N6
\r~25\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~25_combout\ = (\r~24_combout\ & ((\a_in~combout\(4)) # ((!\r~6_combout\)))) # (!\r~24_combout\ & (((\r~23_combout\ & \r~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~24_combout\,
	datab => \a_in~combout\(4),
	datac => \r~23_combout\,
	datad => \r~6_combout\,
	combout => \r~25_combout\);

-- Location: LCCOMB_X51_Y33_N30
\r~28\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~28_combout\ = (\r~7_combout\ & (((\r~6_combout\)))) # (!\r~7_combout\ & ((\r~6_combout\ & (\r~27_combout\)) # (!\r~6_combout\ & ((\a_in~combout\(7))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~27_combout\,
	datab => \a_in~combout\(7),
	datac => \r~7_combout\,
	datad => \r~6_combout\,
	combout => \r~28_combout\);

-- Location: LCCOMB_X51_Y33_N8
\r~29\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~29_combout\ = (\r~7_combout\ & ((\r~28_combout\ & ((\a_in~combout\(5)))) # (!\r~28_combout\ & (!\a_in~combout\(6))))) # (!\r~7_combout\ & (((\r~28_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(6),
	datab => \a_in~combout\(5),
	datac => \r~7_combout\,
	datad => \r~28_combout\,
	combout => \r~29_combout\);

-- Location: LCCOMB_X42_Y28_N6
\Mux1~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux1~0_combout\ = (\op_sel~combout\(0) & ((\c_in~combout\) # (!\op_sel~combout\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c_in~combout\,
	datab => \op_sel~combout\(0),
	datad => \op_sel~combout\(1),
	combout => \Mux1~0_combout\);

-- Location: PIN_G14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\b_in[7]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_b_in(7),
	combout => \b_in~combout\(7));

-- Location: LCCOMB_X43_Y17_N26
\Add3~14\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add3~14_combout\ = (\a_in~combout\(7) & ((\b_in~combout\(7) & (!\Add3~13\)) # (!\b_in~combout\(7) & (\Add3~13\ & VCC)))) # (!\a_in~combout\(7) & ((\b_in~combout\(7) & ((\Add3~13\) # (GND))) # (!\b_in~combout\(7) & (!\Add3~13\))))
-- \Add3~15\ = CARRY((\a_in~combout\(7) & (\b_in~combout\(7) & !\Add3~13\)) # (!\a_in~combout\(7) & ((\b_in~combout\(7)) # (!\Add3~13\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(7),
	datab => \b_in~combout\(7),
	datad => VCC,
	cin => \Add3~13\,
	combout => \Add3~14_combout\,
	cout => \Add3~15\);

-- Location: LCCOMB_X41_Y27_N24
\Add1~12\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add1~12_combout\ = ((\b_in~combout\(6) $ (\a_in~combout\(6) $ (!\Add1~11\)))) # (GND)
-- \Add1~13\ = CARRY((\b_in~combout\(6) & ((\a_in~combout\(6)) # (!\Add1~11\))) # (!\b_in~combout\(6) & (\a_in~combout\(6) & !\Add1~11\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \b_in~combout\(6),
	datab => \a_in~combout\(6),
	datad => VCC,
	cin => \Add1~11\,
	combout => \Add1~12_combout\,
	cout => \Add1~13\);

-- Location: LCCOMB_X41_Y27_N26
\Add1~14\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add1~14_combout\ = (\a_in~combout\(7) & ((\b_in~combout\(7) & (\Add1~13\ & VCC)) # (!\b_in~combout\(7) & (!\Add1~13\)))) # (!\a_in~combout\(7) & ((\b_in~combout\(7) & (!\Add1~13\)) # (!\b_in~combout\(7) & ((\Add1~13\) # (GND)))))
-- \Add1~15\ = CARRY((\a_in~combout\(7) & (!\b_in~combout\(7) & !\Add1~13\)) # (!\a_in~combout\(7) & ((!\Add1~13\) # (!\b_in~combout\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(7),
	datab => \b_in~combout\(7),
	datad => VCC,
	cin => \Add1~13\,
	combout => \Add1~14_combout\,
	cout => \Add1~15\);

-- Location: LCCOMB_X37_Y25_N24
\Mux1~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux1~1_combout\ = (\op_sel~combout\(1) & (\Add3~14_combout\)) # (!\op_sel~combout\(1) & ((\Add1~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Add3~14_combout\,
	datac => \Add1~14_combout\,
	datad => \op_sel~combout\(1),
	combout => \Mux1~1_combout\);

-- Location: LCCOMB_X46_Y28_N8
\Mux1~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux1~2_combout\ = (\Add0~32_combout\ & ((\Mux1~1_combout\) # (\Mux1~0_combout\ $ (!\op_sel~combout\(1))))) # (!\Add0~32_combout\ & (\Mux1~1_combout\ & (\Mux1~0_combout\ $ (\op_sel~combout\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~32_combout\,
	datab => \Mux1~0_combout\,
	datac => \Mux1~1_combout\,
	datad => \op_sel~combout\(1),
	combout => \Mux1~2_combout\);

-- Location: LCCOMB_X46_Y28_N26
\Mux9~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux9~1_combout\ = \op_sel~combout\(0) $ (((!\Mux9~0_combout\ & !\op_sel~combout\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100111001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux9~0_combout\,
	datab => \op_sel~combout\(0),
	datac => \op_sel~combout\(2),
	combout => \Mux9~1_combout\);

-- Location: LCCOMB_X46_Y28_N30
\Mux9~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux9~2_combout\ = (\Mux9~1_combout\ & ((\Mux16~5_combout\) # ((!\op_sel~combout\(2))))) # (!\Mux9~1_combout\ & (((\op_sel~combout\(2) & \a_in~combout\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux16~5_combout\,
	datab => \Mux9~1_combout\,
	datac => \op_sel~combout\(2),
	datad => \a_in~combout\(6),
	combout => \Mux9~2_combout\);

-- Location: LCCOMB_X46_Y28_N10
\r~30\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~30_combout\ = (\op_sel~combout\(3) & (((\Mux9~2_combout\)))) # (!\op_sel~combout\(3) & (\Mux1~2_combout\ & (\op_sel~combout\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(3),
	datab => \Mux1~2_combout\,
	datac => \op_sel~combout\(2),
	datad => \Mux9~2_combout\,
	combout => \r~30_combout\);

-- Location: LCCOMB_X46_Y28_N4
\Mux1~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux1~3_combout\ = (\b_in~combout\(7) & ((\a_in~combout\(7) $ (\op_sel~combout\(0))) # (!\op_sel~combout\(1)))) # (!\b_in~combout\(7) & (\a_in~combout\(7) & (\op_sel~combout\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(7),
	datab => \op_sel~combout\(0),
	datac => \b_in~combout\(7),
	datad => \op_sel~combout\(1),
	combout => \Mux1~3_combout\);

-- Location: LCCOMB_X46_Y28_N6
\r~31\ : cycloneii_lcell_comb
-- Equation(s):
-- \r~31_combout\ = (\r~30_combout\) # ((\Mux1~3_combout\ & (!\op_sel~combout\(2) & !\op_sel~combout\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~30_combout\,
	datab => \Mux1~3_combout\,
	datac => \op_sel~combout\(2),
	datad => \op_sel~combout\(3),
	combout => \r~31_combout\);

-- Location: LCCOMB_X46_Y28_N16
\Mux16~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux16~6_combout\ = (\op_sel~combout\(1) & ((\a_in~combout\(0)))) # (!\op_sel~combout\(1) & (\a_in~combout\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \op_sel~combout\(1),
	datac => \a_in~combout\(7),
	datad => \a_in~combout\(0),
	combout => \Mux16~6_combout\);

-- Location: LCCOMB_X46_Y28_N18
\Mux17~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux17~0_combout\ = (\op_sel~combout\(2) & (((\op_sel~combout\(0))))) # (!\op_sel~combout\(2) & ((\op_sel~combout\(0) & ((\Mux16~6_combout\))) # (!\op_sel~combout\(0) & (\Mux16~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux16~5_combout\,
	datab => \op_sel~combout\(2),
	datac => \Mux16~6_combout\,
	datad => \op_sel~combout\(0),
	combout => \Mux17~0_combout\);

-- Location: LCCOMB_X46_Y28_N20
\Mux17~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \Mux17~1_combout\ = (\op_sel~combout\(2) & ((\Mux17~0_combout\ & (\a_in~combout\(0))) # (!\Mux17~0_combout\ & ((\a_in~combout\(7)))))) # (!\op_sel~combout\(2) & (((\Mux17~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(0),
	datab => \op_sel~combout\(2),
	datac => \a_in~combout\(7),
	datad => \Mux17~0_combout\,
	combout => \Mux17~1_combout\);

-- Location: LCCOMB_X43_Y17_N28
\Add3~16\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add3~16_combout\ = \Add3~15\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Add3~15\,
	combout => \Add3~16_combout\);

-- Location: LCCOMB_X41_Y27_N28
\Add1~16\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add1~16_combout\ = !\Add1~15\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Add1~15\,
	combout => \Add1~16_combout\);

-- Location: LCCOMB_X37_Y25_N26
\c~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \c~0_combout\ = (\op_sel~combout\(1) & (\Add3~16_combout\)) # (!\op_sel~combout\(1) & ((\Add1~16_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Add3~16_combout\,
	datac => \Add1~16_combout\,
	datad => \op_sel~combout\(1),
	combout => \c~0_combout\);

-- Location: LCCOMB_X49_Y25_N30
\Add0~34\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~34_combout\ = (\op_sel~combout\(2) & ((\op_sel~combout\(0) & ((\op_sel~combout\(1)))) # (!\op_sel~combout\(0) & (\Add1~16_combout\ & !\op_sel~combout\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(0),
	datab => \Add1~16_combout\,
	datac => \op_sel~combout\(2),
	datad => \op_sel~combout\(1),
	combout => \Add0~34_combout\);

-- Location: LCCOMB_X37_Y25_N22
\Add0~31\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~31_combout\ = (\op_sel~combout\(0)) # (\Add1~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(0),
	datac => \Add1~14_combout\,
	combout => \Add0~31_combout\);

-- Location: LCCOMB_X37_Y25_N2
\Add0~27\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~27_combout\ = (\op_sel~combout\(0)) # (\Add1~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(0),
	datac => \Add1~12_combout\,
	combout => \Add0~27_combout\);

-- Location: LCCOMB_X49_Y25_N12
\Add0~23\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~23_combout\ = (\op_sel~combout\(0)) # (\Add1~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \op_sel~combout\(0),
	datad => \Add1~10_combout\,
	combout => \Add0~23_combout\);

-- Location: LCCOMB_X42_Y28_N28
\Add0~36\ : cycloneii_lcell_comb
-- Equation(s):
-- \Add0~36_combout\ = \Add0~35_combout\ $ (\Add0~33\ $ (!\Add0~34_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~35_combout\,
	datad => \Add0~34_combout\,
	cin => \Add0~33\,
	combout => \Add0~36_combout\);

-- Location: LCCOMB_X37_Y25_N8
\c~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \c~1_combout\ = (\Mux0~0_combout\ & (\c~0_combout\)) # (!\Mux0~0_combout\ & ((\Add0~36_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux0~0_combout\,
	datab => \c~0_combout\,
	datac => \Add0~36_combout\,
	combout => \c~1_combout\);

-- Location: LCCOMB_X37_Y25_N10
\c~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \c~2_combout\ = (\op_sel~combout\(3) & (((\Mux17~1_combout\)))) # (!\op_sel~combout\(3) & (\op_sel~combout\(2) & ((\c~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(2),
	datab => \Mux17~1_combout\,
	datac => \c~1_combout\,
	datad => \op_sel~combout\(3),
	combout => \c~2_combout\);

-- Location: LCCOMB_X51_Y33_N28
\Equal2~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \Equal2~1_combout\ = (!\r~21_combout\ & (!\r~13_combout\ & (!\r~25_combout\ & !\r~17_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~21_combout\,
	datab => \r~13_combout\,
	datac => \r~25_combout\,
	datad => \r~17_combout\,
	combout => \Equal2~1_combout\);

-- Location: LCCOMB_X51_Y33_N18
\Equal2~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \Equal2~0_combout\ = (!\r~9_combout\ & ((\op_sel~combout\(3) & ((!\Mux8~2_combout\))) # (!\op_sel~combout\(3) & (!\Mux8~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~9_combout\,
	datab => \Mux8~4_combout\,
	datac => \Mux8~2_combout\,
	datad => \op_sel~combout\(3),
	combout => \Equal2~0_combout\);

-- Location: LCCOMB_X51_Y33_N6
\Equal2~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \Equal2~2_combout\ = (!\r~31_combout\ & (\Equal2~1_combout\ & (!\r~29_combout\ & \Equal2~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \r~31_combout\,
	datab => \Equal2~1_combout\,
	datac => \r~29_combout\,
	datad => \Equal2~0_combout\,
	combout => \Equal2~2_combout\);

-- Location: LCCOMB_X46_Y28_N14
\v~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \v~0_combout\ = (\a_in~combout\(7) & (!\r~31_combout\ & (\op_sel~combout\(1) $ (\b_in~combout\(7))))) # (!\a_in~combout\(7) & (\r~31_combout\ & (\op_sel~combout\(1) $ (!\b_in~combout\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000100101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a_in~combout\(7),
	datab => \op_sel~combout\(1),
	datac => \b_in~combout\(7),
	datad => \r~31_combout\,
	combout => \v~0_combout\);

-- Location: LCCOMB_X37_Y25_N28
\v~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \v~1_combout\ = (\op_sel~combout\(2) & (\v~0_combout\ & !\op_sel~combout\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \op_sel~combout\(2),
	datab => \v~0_combout\,
	datad => \op_sel~combout\(3),
	combout => \v~1_combout\);

-- Location: PIN_D15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\r_out[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \Mux8~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_r_out(0));

-- Location: PIN_AA17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\r_out[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \r~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_r_out(1));

-- Location: PIN_AD17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\r_out[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \r~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_r_out(2));

-- Location: PIN_G22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\r_out[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \r~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_r_out(3));

-- Location: PIN_B15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\r_out[4]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \r~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_r_out(4));

-- Location: PIN_G11,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\r_out[5]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \r~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_r_out(5));

-- Location: PIN_D18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\r_out[6]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \r~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_r_out(6));

-- Location: PIN_K17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\r_out[7]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \r~31_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_r_out(7));

-- Location: PIN_D16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\c_out~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \c~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_c_out);

-- Location: PIN_G18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\z_out~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \Equal2~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_z_out);

-- Location: PIN_Y15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\v_out~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \v~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_v_out);
END structure;


