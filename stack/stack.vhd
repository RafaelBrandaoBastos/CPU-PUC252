LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

-------------------------------------------------------
-- stack_252: pilha para endereços de retorno (CALL/RET)
-------------------------------------------------------
ENTITY stack IS
  GENERIC (
    ADDR_W : NATURAL := 11;  -- largura do dado (endereço)
    DEPTH  : NATURAL := 16   -- profundidade da pilha (ajuste se quiser)
  );
  PORT (
    nrst       : IN  STD_LOGIC;  -- reset assíncrono ativo baixo
    clk_in     : IN  STD_LOGIC;

    stack_push : IN  STD_LOGIC;
    stack_pop  : IN  STD_LOGIC;

    stack_in   : IN  STD_LOGIC_VECTOR(ADDR_W-1 DOWNTO 0);
    stack_out  : OUT STD_LOGIC_VECTOR(ADDR_W-1 DOWNTO 0)
  );
END ENTITY;

-------------------------------------------------------
ARCHITECTURE rtl OF stack IS

  -- memória da pilha
  TYPE mem_type IS ARRAY(0 TO DEPTH-1) OF STD_LOGIC_VECTOR(ADDR_W-1 DOWNTO 0);
  SIGNAL mem_stack : mem_type;

  -- ponteiro do topo (0..DEPTH). TOP=0 => vazia
  SIGNAL top : INTEGER RANGE 0 TO DEPTH;

  -- registrador de saída (para não depender de leitura assíncrona do array)
  SIGNAL dout : STD_LOGIC_VECTOR(ADDR_W-1 DOWNTO 0);

BEGIN

  stack_out <= dout;

  PROCESS(nrst, clk_in)
  BEGIN
    IF nrst = '0' THEN
      mem_stack <= (OTHERS => (OTHERS => '0'));
      top       <= 0;
      dout      <= (OTHERS => '0');

    ELSIF RISING_EDGE(clk_in) THEN

      -- regra simples: se push e pop vierem juntos, não altera a pilha
      -- (ajuste se seu controle garantir que nunca ocorre)
      IF (stack_push = '1') AND (stack_pop = '0') THEN

        -- PUSH: grava em mem_stack(top) e incrementa top
        IF top < DEPTH THEN
          mem_stack(top) <= stack_in;
          top            <= top + 1;
          -- dout pode ficar como estava (ou você pode colocar stack_in aqui)
        END IF;

      ELSIF (stack_pop = '1') AND (stack_push = '0') THEN

        -- POP: decrementa top e atualiza dout com o elemento removido
        IF top > 0 THEN
          top  <= top - 1;
          dout <= mem_stack(top - 1);
        ELSE
          -- pilha vazia: mantém dout (ou zera, se preferir)
          dout <= dout;
        END IF;

      ELSE
        -- nenhum dos dois (ou ambos): não faz nada
        dout <= dout;
        top  <= top;
      END IF;

    END IF;
  END PROCESS;

END ARCHITECTURE;
