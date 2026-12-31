library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity nand_gate_tb is
end entity nand_gate_tb;

architecture simulation of nand_gate_tb is 

signal tb_A, tb_B, tb_Y : std_logic;

begin
    dut : entity work.nand_gate(dataflow)
    port map (
        A => tb_A,
        B => tb_B,
        Y => tb_Y
    );

    stimulus : process
    begin

        tb_A <= '0';
        tb_B <= '0';

        wait for 10 ns;

        assert tb_Y = '1'
            report  "Incorrect output for combination 00 "
            severity error;

        tb_A <= '0';
        tb_B <= '1';

        wait for 10 ns;

        assert tb_Y = '1'
            report  "Incorrect output for combination 01 "
            severity error;

        tb_A <= '1';
        tb_B <= '0';

        wait for 10 ns;

        assert tb_Y = '1'
            report  "Incorrect output for combination 10 "
            severity error;

        tb_A <= '1';
        tb_B <= '1';

        wait for 10 ns;

        assert tb_Y = '0'
            report  "Incorrect output for combination 11 "
            severity error;

        
        report "All NAND gate test cases are passed!!!" severity note; 

        tb_A <= '0';
        tb_B <= '0';
        
    wait;

    end process;

    
    end architecture simulation;


        
