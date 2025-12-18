library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ram is
  port (
    nrst   : in    std_logic;                      -- reset ativo em '0'
    clk    : in    std_logic;
    abus   : in    std_logic_vector(8 downto 0);   -- 9 bits: 0..511
    mem_en : in    std_logic;                      -- habilita acesso à RAM
    r_nwr  : in    std_logic;                      -- 1=read, 0=write
    dio    : inout std_logic_vector(7 downto 0)    -- barramento de dados
  );
end entity;

architecture rtl of ram is
  type ram_t is array (0 to 511) of std_logic_vector(7 downto 0);
  signal ram      : ram_t;
  signal addr_int : integer range 0 to 511;
begin
  addr_int <= to_integer(unsigned(abus));

  -- Escrita síncrona (no clock), quando mem_en=1 e r_nwr=0
  process(nrst, clk)
  begin
    if nrst = '0' then
      -- limpa a RAM (útil para simulação e para garantir estado conhecido)
      for i in 0 to 511 loop
        ram(i) <= (others => '0');
      end loop;
    elsif rising_edge(clk) then
      if (mem_en = '1') and (r_nwr = '0') then
        ram(addr_int) <= dio;
      end if;
    end if;
  end process;

  -- Leitura combinacional com tri-state no barramento dio
  -- Quando mem_en=1 e r_nwr=1, a RAM dirige dio; caso contrário, alta impedância.
  dio <= ram(addr_int) when (mem_en = '1' and r_nwr = '1') else (others => 'Z');

end architecture;
