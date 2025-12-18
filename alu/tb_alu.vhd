LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY tb_alu IS
END ENTITY;

ARCHITECTURE sim OF tb_alu IS
  SIGNAL a_in   : STD_LOGIC_VECTOR(7 DOWNTO 0);
  SIGNAL b_in   : STD_LOGIC_VECTOR(7 DOWNTO 0);
  SIGNAL c_in   : STD_LOGIC;
  SIGNAL op_sel : STD_LOGIC_VECTOR(3 DOWNTO 0);

  SIGNAL r_out  : STD_LOGIC_VECTOR(7 DOWNTO 0);
  SIGNAL c_out  : STD_LOGIC;
  SIGNAL z_out  : STD_LOGIC;
  SIGNAL v_out  : STD_LOGIC;
BEGIN
  -- instancia a ULA
  UUT: ENTITY work.alu
    PORT MAP (
      a_in   => a_in,
      b_in   => b_in,
      c_in   => c_in,
      op_sel => op_sel,
      r_out  => r_out,
      c_out  => c_out,
      z_out  => z_out,
      v_out  => v_out
    );

  PROCESS
  BEGIN
    -- MOVI: op_sel(3)=0, op=000
    a_in <= x"12"; b_in <= x"AA"; c_in <= '0'; op_sel <= "0000";
    WAIT FOR 10 ns;

    -- ORI: op=001
    a_in <= x"0F"; b_in <= x"F0"; c_in <= '0'; op_sel <= "0001";
    WAIT FOR 10 ns;

    -- ANDI: op=010
    a_in <= x"3C"; b_in <= x"0F"; c_in <= '0'; op_sel <= "0010";
    WAIT FOR 10 ns;

    -- XORI: op=011
    a_in <= x"FF"; b_in <= x"0F"; c_in <= '0'; op_sel <= "0011";
    WAIT FOR 10 ns;

    -- ADDI: op=101 (A+B)
    a_in <= x"10"; b_in <= x"05"; c_in <= '0'; op_sel <= "0101";
    WAIT FOR 10 ns;

    -- ADDCI: op=100 (A+B+C)
    a_in <= x"10"; b_in <= x"05"; c_in <= '1'; op_sel <= "0100";
    WAIT FOR 10 ns;

    -- SUBCI: op=110 (A-B)
    a_in <= x"10"; b_in <= x"01"; c_in <= '0'; op_sel <= "0110";
    WAIT FOR 10 ns;

    -- SUBI: op=111 (A-B-C)
    a_in <= x"10"; b_in <= x"01"; c_in <= '1'; op_sel <= "0111";
    WAIT FOR 10 ns;

    -- NOT: op_sel(3)=1, op=000
    a_in <= x"0F"; b_in <= x"00"; c_in <= '1'; op_sel <= "1000";
    WAIT FOR 10 ns;

    -- SLL: op=001
    a_in <= x"81"; b_in <= x"00"; c_in <= '0'; op_sel <= "1001";
    WAIT FOR 10 ns;

    -- SRL: op=010
    a_in <= x"03"; b_in <= x"00"; c_in <= '0'; op_sel <= "1010";
    WAIT FOR 10 ns;

    -- SRA: op=011 (mantém bit 7)
    a_in <= x"81"; b_in <= x"00"; c_in <= '0'; op_sel <= "1011";
    WAIT FOR 10 ns;

    -- RLC: op=100 (usa c_in)
    a_in <= x"80"; b_in <= x"00"; c_in <= '1'; op_sel <= "1100";
    WAIT FOR 10 ns;

    -- RRC: op=101 (usa c_in)
    a_in <= x"01"; b_in <= x"00"; c_in <= '0'; op_sel <= "1101";
    WAIT FOR 10 ns;

    -- RL: op=110
    a_in <= x"81"; b_in <= x"00"; c_in <= '0'; op_sel <= "1110";
    WAIT FOR 10 ns;

    -- RR: op=111
    a_in <= x"81"; b_in <= x"00"; c_in <= '0'; op_sel <= "1111";
    WAIT FOR 10 ns;

    WAIT; -- para simulação parar aqui
  END PROCESS;
END ARCHITECTURE;
