--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : 9                                                            ==
--== Component : GPR                                                          ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY GPR IS
   PORT ( Read1SELECT : IN  std_logic_vector( 3 DOWNTO 0 );
          Read2SELECT : IN  std_logic_vector( 3 DOWNTO 0 );
          WriteEN     : IN  std_logic;
          WriteSELECT : IN  std_logic_vector( 3 DOWNTO 0 );
          clk         : IN  std_logic;
          wdata       : IN  std_logic_vector( 31 DOWNTO 0 );
          ReadDATA1   : OUT std_logic_vector( 31 DOWNTO 0 );
          ReadDATA2   : OUT std_logic_vector( 31 DOWNTO 0 ) );
END ENTITY GPR;
