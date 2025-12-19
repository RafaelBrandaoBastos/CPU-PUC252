LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY addr_mux IS
  PORT (
    -- endereço direto (campo de 9 bits vindo da instrução / ROM)
    dir_addr_in    : IN  STD_LOGIC_VECTOR(8 DOWNTO 0);

    -- endereço indireto = R3(0) & R2
    ind_addr_lo_in : IN  STD_LOGIC_VECTOR(7 DOWNTO 0); -- R2
    ind_addr_hi_in : IN  STD_LOGIC;                    -- R3(0)

    -- saída para o barramento de endereços (ABUS)
    addr_out       : OUT STD_LOGIC_VECTOR(8 DOWNTO 0)
  );
END ENTITY;

ARCHITECTURE arch OF addr_mux IS
BEGIN

  -- Se o campo de endereço da instrução for 111111111, usa endereçamento indireto:
  -- addr_out = R3(0) & R2
  -- Caso contrário, usa o endereço direto da instrução.
  addr_out <= (ind_addr_hi_in & ind_addr_lo_in) WHEN (dir_addr_in = "111111111") ELSE
              dir_addr_in;

END ARCHITECTURE;
