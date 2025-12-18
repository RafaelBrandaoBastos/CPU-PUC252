LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY status_reg IS
  PORT (
    nrst          : IN  STD_LOGIC;  -- reset assíncrono ativo em '0'
    clk_in        : IN  STD_LOGIC;  -- clock (borda de subida)

    c_flag_in     : IN  STD_LOGIC;
    z_flag_in     : IN  STD_LOGIC;
    v_flag_in     : IN  STD_LOGIC;

    c_flag_wr_ena : IN  STD_LOGIC;  -- habilita escrita do C
    z_flag_wr_ena : IN  STD_LOGIC;  -- habilita escrita do Z
    v_flag_wr_ena : IN  STD_LOGIC;  -- habilita escrita do V

    c_flag_out    : OUT STD_LOGIC;
    z_flag_out    : OUT STD_LOGIC;
    v_flag_out    : OUT STD_LOGIC
  );
END ENTITY;

ARCHITECTURE arch1 OF status_reg IS
BEGIN

  PROCESS(clk_in, nrst)
    VARIABLE c_reg : STD_LOGIC;
    VARIABLE z_reg : STD_LOGIC;
    VARIABLE v_reg : STD_LOGIC;
  BEGIN
    IF nrst = '0' THEN
      c_reg := '0';
      z_reg := '0';
      v_reg := '0';

    ELSIF RISING_EDGE(clk_in) THEN

      -- cada flag só muda se o enable daquela flag estiver ativo
      IF c_flag_wr_ena = '1' THEN
        c_reg := c_flag_in;
      END IF;

      IF z_flag_wr_ena = '1' THEN
        z_reg := z_flag_in;
      END IF;

      IF v_flag_wr_ena = '1' THEN
        v_reg := v_flag_in;
      END IF;

    END IF;

    -- saídas refletindo o conteúdo armazenado
    c_flag_out <= c_reg;
    z_flag_out <= z_reg;
    v_flag_out <= v_reg;

  END PROCESS;

END arch1;
