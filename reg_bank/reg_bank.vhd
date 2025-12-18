LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY reg_bank IS
PORT (
  nrst   : IN  STD_LOGIC;                     -- reset assíncrono ativo baixo
  clk_in : IN  STD_LOGIC;                     -- clock (borda de subida)
  d      : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);  -- dado de escrita

  a_sel  : IN  STD_LOGIC_VECTOR(1 DOWNTO 0);  -- seletor porta A (e destino da escrita)
  b_sel  : IN  STD_LOGIC_VECTOR(1 DOWNTO 0);  -- seletor porta B

  wr_ena : IN  STD_LOGIC;                     -- habilita escrita (ativo alto)

  a_do   : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);  -- saída porta A
  b_do   : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);  -- saída porta B
  r2_out : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);  -- R2 inteiro
  r3_out : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)   -- R3(2..0)
);
END ENTITY;

ARCHITECTURE arch1 OF reg_bank IS
  TYPE reg_array_t IS ARRAY (0 TO 3) OF STD_LOGIC_VECTOR(7 DOWNTO 0);
  SIGNAL regf : reg_array_t;

  SIGNAL a_idx : INTEGER RANGE 0 TO 3;
  SIGNAL b_idx : INTEGER RANGE 0 TO 3;
BEGIN
  -- Conversão (igual ao método da Aula 10)
  a_idx <= TO_INTEGER(UNSIGNED(a_sel));
  b_idx <= TO_INTEGER(UNSIGNED(b_sel));

  -- Escrita (reset assíncrono ativo baixo + borda de subida)
  PROCESS(nrst, clk_in)
  BEGIN
    IF nrst = '0' THEN
      regf <= (OTHERS => (OTHERS => '0'));
    ELSIF RISING_EDGE(clk_in) THEN
      IF wr_ena = '1' THEN
        regf(a_idx) <= d;   -- escreve no registrador selecionado por a_sel (RA)
      END IF;
    END IF;
  END PROCESS;

  -- Leitura (combinacional, 2 portas)
  a_do <= regf(a_idx);
  b_do <= regf(b_idx);

  -- Saídas “extras” para o restante do processador (como no diagrama)
  r2_out <= regf(2);
  r3_out <= regf(3)(2 DOWNTO 0);

END arch1;
