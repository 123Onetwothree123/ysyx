--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : 9                                                            ==
--== Component : minirvROM                                                    ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY minirvROM IS
   PORT ( ROMInput  : IN  std_logic_vector( 31 DOWNTO 0 );
          ROMOutput : OUT std_logic_vector( 31 DOWNTO 0 ) );
END ENTITY minirvROM;
