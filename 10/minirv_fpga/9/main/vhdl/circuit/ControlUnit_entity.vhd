--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : 9                                                            ==
--== Component : ControlUnit                                                  ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY ControlUnit IS
   PORT ( Instruction : IN  std_logic_vector( 31 DOWNTO 0 );
          ALUOp       : OUT std_logic_vector( 2 DOWNTO 0 );
          ALUSrc      : OUT std_logic;
          ImmSel      : OUT std_logic_vector( 1 DOWNTO 0 );
          MemWrite    : OUT std_logic;
          MemtoReg    : OUT std_logic;
          RegWrite    : OUT std_logic;
          WidthSel    : OUT std_logic;
          is_jalr     : OUT std_logic );
END ENTITY ControlUnit;
