library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity port_io is
  generic (
    base_addr : std_logic_vector(7 downto 0) := x"00"  -- endereço base (DATA)
  );
  port (
    nrst   : in  std_logic;  -- reset ativo em '0' (como no diagrama)
    clk_in : in  std_logic;

    abus   : in  std_logic_vector(7 downto 0);  -- endereço (baixo) da porta
    io_en  : in  std_logic;                     -- habilita ciclo de I/O
    r_nwr  : in  std_logic;                     -- 1=read, 0=write

    dbus   : inout std_logic_vector(7 downto 0); -- barramento de dados compartilhado
    port_io: inout std_logic_vector(7 downto 0)  -- pinos externos da porta
  );
end entity;

architecture rtl of port_io is
  signal data_reg : std_logic_vector(7 downto 0) := (others => '0'); -- latch de saída
  signal dir_reg  : std_logic_vector(7 downto 0) := (others => '0'); -- 1=out, 0=in

  signal sel_data : std_logic;
  signal sel_dir  : std_logic;

  signal readback : std_logic_vector(7 downto 0);
begin
  -- seleção de endereço (DATA = base_addr, DIR = base_addr+1)
  sel_data <= '1' when (io_en = '1' and abus = base_addr) else '0';
  sel_dir  <= '1' when (io_en = '1' and abus = std_logic_vector(unsigned(base_addr) + 1)) else '0';

  -- drive dos pinos: só dirige quando DIR=1, senão fica em alta impedância
  gen_pins : for i in 0 to 7 generate
    port_io(i) <= data_reg(i) when dir_reg(i) = '1' else 'Z';
  end generate;

  -- leitura “mista”: se o bit é saída, retorna o latch; se é entrada, retorna o pino
  readback <= (port_io and (not dir_reg)) or (data_reg and dir_reg);

  -- escrita em DATA/DIR no ciclo de I/O (OUT)
  process(clk_in, nrst)
  begin
    if nrst = '0' then
      data_reg <= (others => '0');
      dir_reg  <= (others => '0'); -- default: tudo entrada
    elsif rising_edge(clk_in) then
      if io_en = '1' and r_nwr = '0' then
        if abus = base_addr then
          data_reg <= dbus;
        elsif abus = std_logic_vector(unsigned(base_addr) + 1) then
          dir_reg <= dbus;
        end if;
      end if;
    end if;
  end process;

  -- leitura no barramento (INP): coloca dado no dbus somente quando selecionado e read
  dbus <= readback when (io_en = '1' and r_nwr = '1' and sel_data = '1') else
          dir_reg  when (io_en = '1' and r_nwr = '1' and sel_dir  = '1') else
          (others => 'Z');

end architecture;
