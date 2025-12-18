library ieee;
use ieee.std_logic_1164.all;

entity control is
  port (
    nrst           : in  std_logic;
    clk            : in  std_logic;

    opcode         : in  std_logic_vector(15 downto 8);

    c_flag         : in  std_logic;
    z_flag         : in  std_logic;
    v_flag         : in  std_logic;

    reg_a_on_dbus  : out std_logic;
    alu_on_dbus    : out std_logic;
    alu_bin_sel    : out std_logic;

    reg_wr_ena     : out std_logic;

    c_flag_wr_ena  : out std_logic;
    z_flag_wr_ena  : out std_logic;
    v_flag_wr_ena  : out std_logic;

    alu_op         : out std_logic_vector(3 downto 0);

    stack_push     : out std_logic;
    stack_pop      : out std_logic;

    pc_ctrl        : out std_logic_vector(1 downto 0);

    mem_en         : out std_logic;
    io_en          : out std_logic;
    r_nwr          : out std_logic
  );
end entity;

architecture rtl of control is

  -- FSM (inspirada na Aula 13 - Harvard/pipeline simples):
  -- rst -> fetch_only -> exec
  -- Em exec, instruções de desvio/CALL/RET "quebram" o pipeline e forçam um fetch_only extra.
  type state_t is (st_rst, st_fetch_only, st_exec);
  signal pres_state, next_state : state_t;

  -- Campos úteis para decodificação (conforme TP4):
  -- opcode(15..14) define o formato
  -- opcode(13..11) define "op" para ULA e para desvios
  -- opcode(13..12) define op para mem/E/S
  -- opcode(8) diferencia (ULA+imediato) vs (ULA+1 registrador) quando opcode(15..14)="01"
  signal fmt     : std_logic_vector(1 downto 0);
  signal op3     : std_logic_vector(2 downto 0);
  signal op2     : std_logic_vector(1 downto 0);
  signal bit8    : std_logic;

  -- auxiliares
  signal is_alu_rr   : std_logic;
  signal is_alu_imm  : std_logic;
  signal is_alu_1r   : std_logic;
  signal is_memio    : std_logic;
  signal is_branch   : std_logic;
  signal take_branch : std_logic;

begin
  fmt  <= opcode(15 downto 14);
  op3  <= opcode(13 downto 11);
  op2  <= opcode(13 downto 12);
  bit8 <= opcode(8);

  -- Classificação por formato (TP4):
  is_alu_rr  <= '1' when fmt = "00" else '0';
  is_memio   <= '1' when fmt = "10" else '0';
  is_branch  <= '1' when fmt = "11" else '0';

  -- fmt="01": ULA + imediato (bit8=0) ou ULA + 1 registrador (bit8=1)
  is_alu_imm <= '1' when (fmt = "01" and bit8 = '0') else '0';
  is_alu_1r  <= '1' when (fmt = "01" and bit8 = '1') else '0';

  -----------------------------------------------------------------------------
  -- Parte sequencial da FSM (reset assíncrono ativo em '0', como na Aula 13)
  -----------------------------------------------------------------------------
  process(nrst, clk)
  begin
    if nrst = '0' then
      pres_state <= st_rst;
    elsif rising_edge(clk) then
      pres_state <= next_state;
    end if;
  end process;

  -----------------------------------------------------------------------------
  -- Lógica de decisão de desvio (JC/JZ/JV) e instruções de 2 ciclos
  -- (JMP, JC, JZ, JV, CALL, RET) conforme TP4.
  -----------------------------------------------------------------------------
  process(op3, c_flag, z_flag, v_flag, is_branch)
  begin
    take_branch <= '0';

    if is_branch = '1' then
      case op3 is
        when "000" => take_branch <= '1';                    -- JMP
        when "001" => take_branch <= c_flag;                 -- JC
        when "010" => take_branch <= z_flag;                 -- JZ
        when "011" => take_branch <= v_flag;                 -- JV
        when "100" => take_branch <= '1';                    -- CALL
        when "101" => take_branch <= '1';                    -- RET
        when others => take_branch <= '0';                   -- NOP e demais
      end case;
    end if;
  end process;

  -----------------------------------------------------------------------------
  -- Parte combinacional: saídas + next_state
  -----------------------------------------------------------------------------
  process(pres_state, fmt, op3, op2, bit8,
          is_alu_rr, is_alu_imm, is_alu_1r, is_memio, is_branch, take_branch)
    -- helpers
    variable is_alu_instr   : boolean;
    variable is_arith       : boolean;
    variable is_not         : boolean;
    variable is_shift_rot   : boolean;
  begin
    ---------------------------------------------------------------------------
    -- defaults (evita latches / estilo Aula 13)
    ---------------------------------------------------------------------------
    reg_a_on_dbus <= '0';
    alu_on_dbus   <= '0';
    alu_bin_sel   <= '0';
    reg_wr_ena    <= '0';

    c_flag_wr_ena <= '0';
    z_flag_wr_ena <= '0';
    v_flag_wr_ena <= '0';

    alu_op        <= (others => '0');

    stack_push    <= '0';
    stack_pop     <= '0';

    pc_ctrl       <= "00";   -- 00 = hold (assumido)
    mem_en        <= '0';
    io_en         <= '0';
    r_nwr         <= '1';    -- default leitura (evita escrita acidental)

    next_state    <= pres_state;

    -- classificação local
    is_alu_instr := (is_alu_rr = '1') or (is_alu_imm = '1') or (is_alu_1r = '1');

    -- aritméticas (para V): ADDC/ADD/SUBC/SUB = op3 = 100..111 nas de ULA reg-reg e imediato
    is_arith := (op3 = "100") or (op3 = "101") or (op3 = "110") or (op3 = "111");

    -- NOT é op3=000 quando fmt="01" e bit8=1 (1 registrador)
    is_not := (is_alu_1r = '1') and (op3 = "000");

    -- shifts/rots: fmt="01", bit8=1, op3=001..111 (exceto NOT)
    is_shift_rot := (is_alu_1r = '1') and (op3 /= "000");

    ---------------------------------------------------------------------------
    -- FSM
    ---------------------------------------------------------------------------
    case pres_state is

      when st_rst =>
        -- Após reset, faz um ciclo só para "buscar" a 1ª instrução.
        -- (modelo semelhante ao fetch_only da Aula 13 p/ Harvard)
        next_state <= st_fetch_only;

      when st_fetch_only =>
        -- Ciclo de busca (prefetch): apenas avança PC para preencher pipeline
        -- (instruções de desvio/CALL/RET precisam desse ciclo extra no TP4).
        pc_ctrl    <= "01";   -- 01 = inc_pc (assumido)
        next_state <= st_exec;

      when st_exec =>
        -- No modo normal, mantém pipeline: executa e já avança PC para próxima.
        pc_ctrl    <= "01";   -- inc_pc por padrão

        ---------------------------------------------------------------------
        -- 1) Instruções ULA
        ---------------------------------------------------------------------
        if is_alu_instr then
          alu_on_dbus <= '1';
          reg_wr_ena  <= '1';

          -- seleção do operando B:
          -- reg-reg: B = RB (alu_bin_sel=0)
          -- imediato: B = imediato (alu_bin_sel=1)
          -- 1 registrador: B não usado (deixa 0)
          if is_alu_imm = '1' then
            alu_bin_sel <= '1';
          else
            alu_bin_sel <= '0';
          end if;

          -- Mapeamento 4 bits (sugestão direta: 16 operações = 4 bits):
          -- 0000 MOV / MOVI (passa B)
          -- 0001 OR/ORI
          -- 0010 AND/ANDI
          -- 0011 XOR/XORI
          -- 0100 ADDC/ADDCI
          -- 0101 ADD/ADDI
          -- 0110 SUBC/SUBCI
          -- 0111 SUB/SUBI
          -- 1000 NOT
          -- 1001 SLL
          -- 1010 SRL
          -- 1011 SRA
          -- 1100 RLC
          -- 1101 RRC
          -- 1110 RL
          -- 1111 RR
          if (is_alu_rr = '1') or (is_alu_imm = '1') then
            case op3 is
              when "000" => alu_op <= "0000"; -- MOV / MOVI
              when "001" => alu_op <= "0001"; -- OR
              when "010" => alu_op <= "0010"; -- AND
              when "011" => alu_op <= "0011"; -- XOR
              when "100" => alu_op <= "0100"; -- ADDC
              when "101" => alu_op <= "0101"; -- ADD
              when "110" => alu_op <= "0110"; -- SUBC
              when "111" => alu_op <= "0111"; -- SUB
              when others => alu_op <= "0000";
            end case;
          else
            -- is_alu_1r = '1'
            case op3 is
              when "000" => alu_op <= "1000"; -- NOT
              when "001" => alu_op <= "1001"; -- SLL
              when "010" => alu_op <= "1010"; -- SRL
              when "011" => alu_op <= "1011"; -- SRA
              when "100" => alu_op <= "1100"; -- RLC
              when "101" => alu_op <= "1101"; -- RRC
              when "110" => alu_op <= "1110"; -- RL
              when "111" => alu_op <= "1111"; -- RR
              when others => alu_op <= "1000";
            end case;
          end if;

          -- Flags (TP4):
          -- Z atualiza em todas as operações de ULA.
          z_flag_wr_ena <= '1';

          -- V só em aritméticas (ADD/ADDC/SUB/SUBC e versões imediatas).
          if is_arith then
            v_flag_wr_ena <= '1';
          else
            v_flag_wr_ena <= '0';
          end if;

          -- C:
          -- - NOT: C permanece inalterado (TP4) => wr_ena = 0
          -- - shifts/rots ajustam C => wr_ena = 1
          -- - lógicas e MOV ajustam C para 0 => wr_ena = 1 (ULA deve gerar C=0)
          -- - aritméticas ajustam C normalmente => wr_ena = 1
          if is_not then
            c_flag_wr_ena <= '0';
          else
            c_flag_wr_ena <= '1';
          end if;

        ---------------------------------------------------------------------
        -- 2) Memória / E/S (TP4: LDM/STM/INP/OUT)
        ---------------------------------------------------------------------
        elsif is_memio = '1' then
          case op2 is
            when "00" =>  -- LDM: RAM -> registrador
              mem_en     <= '1';
              r_nwr      <= '1';
              reg_wr_ena <= '1';

            when "01" =>  -- STM: registrador -> RAM
              mem_en        <= '1';
              r_nwr         <= '0';
              reg_a_on_dbus <= '1';

            when "10" =>  -- INP: porta -> registrador
              io_en      <= '1';
              r_nwr      <= '1';
              reg_wr_ena <= '1';

            when "11" =>  -- OUT: registrador -> porta
              io_en         <= '1';
              r_nwr         <= '0';
              reg_a_on_dbus <= '1';

            when others =>
              null;
          end case;

        ---------------------------------------------------------------------
        -- 3) Desvios / CALL / RET / NOP (TP4: 2 ciclos para desvios)
        ---------------------------------------------------------------------
        elsif is_branch = '1' then
          -- Se for tomado (ou for CALL/RET/JMP), quebra pipeline:
          if take_branch = '1' then

            case op3 is
              when "100" =>  -- CALL
                stack_push <= '1';
                pc_ctrl    <= "10";  -- load PC com endereço da ROM (assumido)

              when "101" =>  -- RET
                stack_pop  <= '1';
                pc_ctrl    <= "11";  -- load PC da pilha (assumido)

              when "000" | "001" | "010" | "011" => -- JMP/JC/JZ/JV (tomado)
                pc_ctrl    <= "10";  -- load PC com endereço da ROM (assumido)

              when others =>
                -- NOP (111) e demais: não tomado, segue normal
                pc_ctrl    <= "01";
            end case;

            next_state <= st_fetch_only; -- ciclo extra de busca após alterar PC

          else
            -- desvio condicional não tomado ou NOP:
            -- segue pipeline normal
            pc_ctrl    <= "01";
            next_state <= st_exec;
          end if;

        else
          -- códigos não definidos: tratar como NOP (TP4)
          null;
        end if;

        -- Mantém exec rodando continuamente no pipeline
        if next_state = st_exec then
          next_state <= st_exec;
        end if;

    end case;
  end process;

end architecture;
