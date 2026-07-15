--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : 9                                                            ==
--== Component : minirvDecoder                                                ==
--==                                                                          ==
--==============================================================================

ARCHITECTURE platformIndependent OF minirvDecoder IS 

   -----------------------------------------------------------------------------
   -- Here all used components are defined                                    --
   -----------------------------------------------------------------------------

      COMPONENT AND_GATE
         GENERIC ( BubblesMask : std_logic_vector );
         PORT ( input1 : IN  std_logic;
                input2 : IN  std_logic;
                result : OUT std_logic );
      END COMPONENT;

      COMPONENT Comparator
         GENERIC ( nrOfBits       : INTEGER;
                   twosComplement : INTEGER );
         PORT ( dataA         : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                dataB         : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                aEqualsB      : OUT std_logic;
                aGreaterThanB : OUT std_logic;
                aLessThanB    : OUT std_logic );
      END COMPONENT;

--------------------------------------------------------------------------------
-- All used signals are defined here                                          --
--------------------------------------------------------------------------------
   SIGNAL s_logisimBus10 : std_logic_vector( 2 DOWNTO 0 );
   SIGNAL s_logisimBus11 : std_logic_vector( 2 DOWNTO 0 );
   SIGNAL s_logisimBus12 : std_logic_vector( 6 DOWNTO 0 );
   SIGNAL s_logisimBus13 : std_logic_vector( 6 DOWNTO 0 );
   SIGNAL s_logisimBus14 : std_logic_vector( 6 DOWNTO 0 );
   SIGNAL s_logisimBus15 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus22 : std_logic_vector( 2 DOWNTO 0 );
   SIGNAL s_logisimBus23 : std_logic_vector( 2 DOWNTO 0 );
   SIGNAL s_logisimBus24 : std_logic_vector( 6 DOWNTO 0 );
   SIGNAL s_logisimBus25 : std_logic_vector( 6 DOWNTO 0 );
   SIGNAL s_logisimBus26 : std_logic_vector( 6 DOWNTO 0 );
   SIGNAL s_logisimNet0  : std_logic;
   SIGNAL s_logisimNet1  : std_logic;
   SIGNAL s_logisimNet16 : std_logic;
   SIGNAL s_logisimNet17 : std_logic;
   SIGNAL s_logisimNet18 : std_logic;
   SIGNAL s_logisimNet19 : std_logic;
   SIGNAL s_logisimNet20 : std_logic;
   SIGNAL s_logisimNet21 : std_logic;
   SIGNAL s_logisimNet3  : std_logic;
   SIGNAL s_logisimNet4  : std_logic;
   SIGNAL s_logisimNet5  : std_logic;
   SIGNAL s_logisimNet6  : std_logic;
   SIGNAL s_logisimNet7  : std_logic;
   SIGNAL s_logisimNet9  : std_logic;

BEGIN

   --------------------------------------------------------------------------------
   -- Here all input connections are defined                                     --
   --------------------------------------------------------------------------------
   s_logisimBus15(31 DOWNTO 0) <= Instruction;

   --------------------------------------------------------------------------------
   -- Here all output connections are defined                                    --
   --------------------------------------------------------------------------------
   is_add  <= s_logisimNet16;
   is_addi <= s_logisimNet5;
   is_jalr <= s_logisimNet17;
   is_lbu  <= s_logisimNet3;
   is_lui  <= s_logisimNet6;
   is_lw   <= s_logisimNet4;
   is_sb   <= s_logisimNet9;
   is_sw   <= s_logisimNet7;

   --------------------------------------------------------------------------------
   -- Here all in-lined components are defined                                   --
   --------------------------------------------------------------------------------

   -- 常量
    s_logisimBus22(2 DOWNTO 0)  <=  "100";


   -- 常量
    s_logisimBus23(2 DOWNTO 0)  <=  "010";


   -- 常量
    s_logisimBus10(2 DOWNTO 0)  <=  "010";


   -- 常量
    s_logisimBus11(2 DOWNTO 0)  <=  "000";


   -- 常量
    s_logisimBus24(6 DOWNTO 0)  <=  "000"&X"3";


   -- 常量
    s_logisimBus12(6 DOWNTO 0)  <=  "010"&X"3";


   -- 常量
    s_logisimBus25(6 DOWNTO 0)  <=  "001"&X"3";


   -- 常量
    s_logisimBus13(6 DOWNTO 0)  <=  "011"&X"3";


   -- 常量
    s_logisimBus26(6 DOWNTO 0)  <=  "011"&X"7";


   -- 常量
    s_logisimBus14(6 DOWNTO 0)  <=  "110"&X"7";


   --------------------------------------------------------------------------------
   -- Here all normal components are defined                                     --
   --------------------------------------------------------------------------------
   GATES_1 : AND_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet20,
                 input2 => s_logisimNet1,
                 result => s_logisimNet3 );

   GATES_2 : AND_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet21,
                 input2 => s_logisimNet1,
                 result => s_logisimNet4 );

   GATES_3 : AND_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet18,
                 input2 => s_logisimNet0,
                 result => s_logisimNet7 );

   GATES_4 : AND_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet19,
                 input2 => s_logisimNet0,
                 result => s_logisimNet9 );

   ARITH_5 : Comparator
      GENERIC MAP ( nrOfBits       => 7,
                    twosComplement => 1 )
      PORT MAP ( aEqualsB      => s_logisimNet1,
                 aGreaterThanB => OPEN,
                 aLessThanB    => OPEN,
                 dataA         => s_logisimBus15(6 DOWNTO 0),
                 dataB         => s_logisimBus24(6 DOWNTO 0) );

   ARITH_6 : Comparator
      GENERIC MAP ( nrOfBits       => 7,
                    twosComplement => 1 )
      PORT MAP ( aEqualsB      => s_logisimNet0,
                 aGreaterThanB => OPEN,
                 aLessThanB    => OPEN,
                 dataA         => s_logisimBus15(6 DOWNTO 0),
                 dataB         => s_logisimBus12(6 DOWNTO 0) );

   ARITH_7 : Comparator
      GENERIC MAP ( nrOfBits       => 7,
                    twosComplement => 1 )
      PORT MAP ( aEqualsB      => s_logisimNet5,
                 aGreaterThanB => OPEN,
                 aLessThanB    => OPEN,
                 dataA         => s_logisimBus15(6 DOWNTO 0),
                 dataB         => s_logisimBus25(6 DOWNTO 0) );

   ARITH_8 : Comparator
      GENERIC MAP ( nrOfBits       => 7,
                    twosComplement => 1 )
      PORT MAP ( aEqualsB      => s_logisimNet16,
                 aGreaterThanB => OPEN,
                 aLessThanB    => OPEN,
                 dataA         => s_logisimBus15(6 DOWNTO 0),
                 dataB         => s_logisimBus13(6 DOWNTO 0) );

   ARITH_9 : Comparator
      GENERIC MAP ( nrOfBits       => 7,
                    twosComplement => 1 )
      PORT MAP ( aEqualsB      => s_logisimNet6,
                 aGreaterThanB => OPEN,
                 aLessThanB    => OPEN,
                 dataA         => s_logisimBus15(6 DOWNTO 0),
                 dataB         => s_logisimBus26(6 DOWNTO 0) );

   ARITH_10 : Comparator
      GENERIC MAP ( nrOfBits       => 7,
                    twosComplement => 1 )
      PORT MAP ( aEqualsB      => s_logisimNet17,
                 aGreaterThanB => OPEN,
                 aLessThanB    => OPEN,
                 dataA         => s_logisimBus15(6 DOWNTO 0),
                 dataB         => s_logisimBus14(6 DOWNTO 0) );

   ARITH_11 : Comparator
      GENERIC MAP ( nrOfBits       => 3,
                    twosComplement => 1 )
      PORT MAP ( aEqualsB      => s_logisimNet20,
                 aGreaterThanB => OPEN,
                 aLessThanB    => OPEN,
                 dataA         => s_logisimBus15(14 DOWNTO 12),
                 dataB         => s_logisimBus22(2 DOWNTO 0) );

   ARITH_12 : Comparator
      GENERIC MAP ( nrOfBits       => 3,
                    twosComplement => 1 )
      PORT MAP ( aEqualsB      => s_logisimNet21,
                 aGreaterThanB => OPEN,
                 aLessThanB    => OPEN,
                 dataA         => s_logisimBus15(14 DOWNTO 12),
                 dataB         => s_logisimBus23(2 DOWNTO 0) );

   ARITH_13 : Comparator
      GENERIC MAP ( nrOfBits       => 3,
                    twosComplement => 1 )
      PORT MAP ( aEqualsB      => s_logisimNet18,
                 aGreaterThanB => OPEN,
                 aLessThanB    => OPEN,
                 dataA         => s_logisimBus15(14 DOWNTO 12),
                 dataB         => s_logisimBus10(2 DOWNTO 0) );

   ARITH_14 : Comparator
      GENERIC MAP ( nrOfBits       => 3,
                    twosComplement => 1 )
      PORT MAP ( aEqualsB      => s_logisimNet19,
                 aGreaterThanB => OPEN,
                 aLessThanB    => OPEN,
                 dataA         => s_logisimBus15(14 DOWNTO 12),
                 dataB         => s_logisimBus11(2 DOWNTO 0) );


END platformIndependent;
