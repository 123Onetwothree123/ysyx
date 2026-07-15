--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : 9                                                            ==
--== Component : minirvRAM                                                    ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY minirvRAM IS
   PORT ( A       : IN  std_logic_vector( 31 DOWNTO 0 );
          BE0     : IN  std_logic;
          BE1     : IN  std_logic;
          BE2     : IN  std_logic;
          BE3     : IN  std_logic;
          InputD  : IN  std_logic_vector( 31 DOWNTO 0 );
          OE      : IN  std_logic;
          WE      : IN  std_logic;
          clk     : IN  std_logic;
          OutputD : OUT std_logic_vector( 31 DOWNTO 0 ) );
END ENTITY minirvRAM;
