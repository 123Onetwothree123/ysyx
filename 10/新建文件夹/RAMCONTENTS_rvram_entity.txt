--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : 9                                                            ==
--== Component : RAMCONTENTS_rvram                                            ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY RAMCONTENTS_rvram IS
   PORT ( address     : IN  std_logic_vector( 23 DOWNTO 0 );
          byteEnable0 : IN  std_logic;
          byteEnable1 : IN  std_logic;
          byteEnable2 : IN  std_logic;
          byteEnable3 : IN  std_logic;
          clock       : IN  std_logic;
          dataIn      : IN  std_logic_vector( 31 DOWNTO 0 );
          oe          : IN  std_logic;
          tick        : IN  std_logic;
          we          : IN  std_logic;
          dataOut     : OUT std_logic_vector( 31 DOWNTO 0 ) );
END ENTITY RAMCONTENTS_rvram;
