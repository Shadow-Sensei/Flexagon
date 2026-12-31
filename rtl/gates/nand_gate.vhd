library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity nand_gate is
    port (
        A, B : in std_logic;
        Y : out std_logic 
    );
end entity nand_gate;

architecture dataflow of nand_gate is
    -- declarative region

begin

    Y <= not (A and B);

end architecture dataflow;


