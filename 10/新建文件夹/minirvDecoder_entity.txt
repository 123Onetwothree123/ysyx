--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : 9                                                            ==
--== Component : minirvDecoder                                                ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY minirvDecoder IS
   PORT ( Instruction : IN  std_logic_vector( 31 DOWNTO 0 );
          is_add      : OUT std_logic;
          is_addi     : OUT std_logic;
          is_jalr     : OUT std_logic;
          is_lbu      : OUT std_logic;
          is_lui      : OUT std_logic;
          is_lw       : OUT std_logic;
          is_sb       : OUT std_logic;
          is_sw       : OUT std_logic );
END ENTITY minirvDecoder;
