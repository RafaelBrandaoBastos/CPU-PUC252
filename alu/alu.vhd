LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;

ENTITY alu IS
  PORT (
    a_in   : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
    b_in   : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
    c_in   : IN  STD_LOGIC;
    op_sel : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);

    r_out  : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    c_out  : OUT STD_LOGIC;
    z_out  : OUT STD_LOGIC;
    v_out  : OUT STD_LOGIC
  );
END ENTITY;

ARCHITECTURE arch OF alu IS
  SIGNAL aux9 : STD_LOGIC_VECTOR(8 DOWNTO 0);
  SIGNAL r    : STD_LOGIC_VECTOR(7 DOWNTO 0);
  SIGNAL c    : STD_LOGIC;
  SIGNAL v    : STD_LOGIC;
BEGIN

  PROCESS(a_in, b_in, c_in, op_sel)
    VARIABLE a9 : STD_LOGIC_VECTOR(8 DOWNTO 0);
    VARIABLE b9 : STD_LOGIC_VECTOR(8 DOWNTO 0);
  BEGIN
    a9 := '0' & a_in;
    b9 := '0' & b_in;

    aux9 <= (others => '0');
    r    <= (others => '0');
    c    <= '0';
    v    <= '0';

    IF op_sel(3) = '0' THEN
      -- ===== Grupo imediato / lógico / aritmético =====
      CASE op_sel(2 DOWNTO 0) IS
        WHEN "000" =>  -- MOVI
          aux9 <= '0' & b_in;

        WHEN "001" =>  -- ORI
          aux9 <= '0' & (a_in OR b_in);

        WHEN "010" =>  -- ANDI
          aux9 <= '0' & (a_in AND b_in);

        WHEN "011" =>  -- XORI
          aux9 <= '0' & (a_in XOR b_in);

        WHEN "100" =>  -- ADDCI
          IF c_in = '1' THEN
            aux9 <= a9 + b9 + 1;
          ELSE
            aux9 <= a9 + b9;
          END IF;

        WHEN "101" =>  -- ADDI
          aux9 <= a9 + b9;

        WHEN "110" =>  -- SUBCI
          aux9 <= a9 - b9;

        WHEN OTHERS => -- "111" SUBI
          IF c_in = '1' THEN
            aux9 <= a9 - b9 - 1;
          ELSE
            aux9 <= a9 - b9;
          END IF;
      END CASE;

      r <= aux9(7 DOWNTO 0);
      c <= aux9(8);

      -- Overflow V (só para ADD/SUB)
      -- ADD (100/101): se A7=B7 e R7!=A7 => V=1
      IF (op_sel(2 DOWNTO 1) = "10") THEN
        IF (a_in(7) = b_in(7)) AND (r(7) /= a_in(7)) THEN
          v <= '1';
        ELSE
          v <= '0';
        END IF;

      -- SUB (110/111): se A7!=B7 e R7!=A7 => V=1
      ELSIF (op_sel(2 DOWNTO 1) = "11") THEN
        IF (a_in(7) /= b_in(7)) AND (r(7) /= a_in(7)) THEN
          v <= '1';
        ELSE
          v <= '0';
        END IF;
      ELSE
        v <= '0';
      END IF;

    ELSE
      -- ===== Grupo NOT / shift / rotate =====
      CASE op_sel(2 DOWNTO 0) IS
        WHEN "000" =>  -- NOT (C inalterado)
          r <= NOT a_in;
          c <= c_in;
          v <= '0';

        WHEN "001" =>  -- SLL
          r <= a_in(6 DOWNTO 0) & '0';
          c <= a_in(7);

        WHEN "010" =>  -- SRL
          r <= '0' & a_in(7 DOWNTO 1);
          c <= a_in(0);

        WHEN "011" =>  -- SRA
          r <= a_in(7) & a_in(7 DOWNTO 1);
          c <= a_in(0);

        WHEN "100" =>  -- RLC (through carry)
          r <= a_in(6 DOWNTO 0) & c_in;
          c <= a_in(7);

        WHEN "101" =>  -- RRC (through carry)
          r <= c_in & a_in(7 DOWNTO 1);
          c <= a_in(0);

        WHEN "110" =>  -- RL
          r <= a_in(6 DOWNTO 0) & a_in(7);
          c <= a_in(7);

        WHEN OTHERS => -- "111" RR
          r <= a_in(0) & a_in(7 DOWNTO 1);
          c <= a_in(0);
      END CASE;
    END IF;

    -- Z flag
    IF r = "00000000" THEN
      z_out <= '1';
    ELSE
      z_out <= '0';
    END IF;

  END PROCESS;

  r_out <= r;
  c_out <= c;
  v_out <= v;

END ARCHITECTURE;