--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : 9                                                            ==
--== Component : minirvRAM                                                    ==
--==                                                                          ==
--==============================================================================

ARCHITECTURE platformIndependent OF minirvRAM IS 

   -----------------------------------------------------------------------------
   -- Here all used components are defined                                    --
   -----------------------------------------------------------------------------

      COMPONENT RAMCONTENTS_rvram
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
      END COMPONENT;

--------------------------------------------------------------------------------
-- All used signals are defined here                                          --
--------------------------------------------------------------------------------
   SIGNAL s_logisimBus10 : std_logic_vector( 23 DOWNTO 0 );
   SIGNAL s_logisimBus6  : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus7  : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus8  : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimNet0  : std_logic;
   SIGNAL s_logisimNet1  : std_logic;
   SIGNAL s_logisimNet2  : std_logic;
   SIGNAL s_logisimNet3  : std_logic;
   SIGNAL s_logisimNet4  : std_logic;
   SIGNAL s_logisimNet5  : std_logic;
   SIGNAL s_logisimNet9  : std_logic;

BEGIN

   --------------------------------------------------------------------------------
   -- Here all input connections are defined                                     --
   --------------------------------------------------------------------------------
   s_logisimBus7(31 DOWNTO 0) <= InputD;
   s_logisimBus8(31 DOWNTO 0) <= A;
   s_logisimNet0              <= OE;
   s_logisimNet1              <= BE2;
   s_logisimNet2              <= BE1;
   s_logisimNet3              <= BE0;
   s_logisimNet4              <= clk;
   s_logisimNet5              <= WE;
   s_logisimNet9              <= BE3;

   --------------------------------------------------------------------------------
   -- Here all output connections are defined                                    --
   --------------------------------------------------------------------------------
   OutputD <= s_logisimBus6(31 DOWNTO 0);

   --------------------------------------------------------------------------------
   -- Here all in-lined components are defined                                   --
   --------------------------------------------------------------------------------

   -- 位扩展器
    s_logisimBus10(0)  <=  s_logisimBus8(0);
    s_logisimBus10(1)  <=  s_logisimBus8(1);
    s_logisimBus10(2)  <=  s_logisimBus8(2);
    s_logisimBus10(3)  <=  s_logisimBus8(3);
    s_logisimBus10(4)  <=  s_logisimBus8(4);
    s_logisimBus10(5)  <=  s_logisimBus8(5);
    s_logisimBus10(6)  <=  s_logisimBus8(6);
    s_logisimBus10(7)  <=  s_logisimBus8(7);
    s_logisimBus10(8)  <=  s_logisimBus8(8);
    s_logisimBus10(9)  <=  s_logisimBus8(9);
    s_logisimBus10(10)  <=  s_logisimBus8(10);
    s_logisimBus10(11)  <=  s_logisimBus8(11);
    s_logisimBus10(12)  <=  s_logisimBus8(12);
    s_logisimBus10(13)  <=  s_logisimBus8(13);
    s_logisimBus10(14)  <=  s_logisimBus8(14);
    s_logisimBus10(15)  <=  s_logisimBus8(15);
    s_logisimBus10(16)  <=  s_logisimBus8(16);
    s_logisimBus10(17)  <=  s_logisimBus8(17);
    s_logisimBus10(18)  <=  s_logisimBus8(18);
    s_logisimBus10(19)  <=  s_logisimBus8(19);
    s_logisimBus10(20)  <=  s_logisimBus8(20);
    s_logisimBus10(21)  <=  s_logisimBus8(21);
    s_logisimBus10(22)  <=  s_logisimBus8(22);
    s_logisimBus10(23)  <=  s_logisimBus8(23);


   --------------------------------------------------------------------------------
   -- Here all normal components are defined                                     --
   --------------------------------------------------------------------------------
   rvram : RAMCONTENTS_rvram
      PORT MAP ( address     => s_logisimBus10(23 DOWNTO 0),
                 byteEnable0 => s_logisimNet9,
                 byteEnable1 => s_logisimNet1,
                 byteEnable2 => s_logisimNet2,
                 byteEnable3 => s_logisimNet3,
                 clock       => s_logisimNet4,
                 dataIn      => s_logisimBus7(31 DOWNTO 0),
                 dataOut     => s_logisimBus6(31 DOWNTO 0),
                 oe          => s_logisimNet0,
                 tick        => '1',
                 we          => s_logisimNet5 );


END platformIndependent;
