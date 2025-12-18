library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


entity program_cnt is
  port (
    nrst        : in  std_logic;                       -- reset assíncrono ativo em '0'
    clk_in      : in  std_logic;
    pc_ctrl     : in  std_logic_vector(1 downto 0);
    new_pc_in   : in  std_logic_vector(10 downto 0);
    from_stack  : in  std_logic_vector(10 downto 0);

    next_pc_out : out std_logic_vector(10 downto 0);
    pc_out      : out std_logic_vector(10 downto 0)
  );
end entity;

architecture rtl of program_cnt is
  signal pc_reg : unsigned(10 downto 0);
begin

  pc_out      <= std_logic_vector(pc_reg);
  next_pc_out <= std_logic_vector(pc_reg + 1); -- útil p/ salvar retorno no CALL

  -- estilo do professor: reset assíncrono prioritário (nrst na sensibilidade)
  process(clk_in, nrst)
  begin
    if nrst = '0' then
      pc_reg <= (others => '0');
    elsif rising_edge(clk_in) then
      case pc_ctrl is
        when "00" =>                 -- sequência normal
          pc_reg <= pc_reg + 1;

        when "01" =>                 -- desvio / CALL
          pc_reg <= unsigned(new_pc_in);

        when "10" =>                 -- RET
          pc_reg <= unsigned(from_stack);

        when others =>               -- reservado: mantém
          null;
      end case;
    end if;
  end process;

end architecture;
