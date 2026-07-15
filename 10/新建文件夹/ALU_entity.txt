--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : 9                                                            ==
--== Component : ALU                                                          ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY ALU IS
   PORT ( ALUOp  : IN  std_logic_vector( 2 DOWNTO 0 );
          InputA : IN  std_logic_vector( 31 DOWNTO 0 );
          InputB : IN  std_logic_vector( 31 DOWNTO 0 );
          Result : OUT std_logic_vector( 31 DOWNTO 0 ) );
END ENTITY ALU;
