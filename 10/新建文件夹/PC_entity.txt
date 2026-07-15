--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : 9                                                            ==
--== Component : PC                                                           ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY PC IS
   PORT ( DATAIn : IN  std_logic_vector( 31 DOWNTO 0 );
          WE     : IN  std_logic;
          clk    : IN  std_logic;
          reset  : IN  std_logic;
          QOut   : OUT std_logic_vector( 31 DOWNTO 0 ) );
END ENTITY PC;
