--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : 9                                                            ==
--== Component : GPR                                                          ==
--==                                                                          ==
--==============================================================================

ARCHITECTURE platformIndependent OF GPR IS 

   -----------------------------------------------------------------------------
   -- Here all used components are defined                                    --
   -----------------------------------------------------------------------------

      COMPONENT Multiplexer_bus_16
         GENERIC ( nrOfBits : INTEGER );
         PORT ( enable   : IN  std_logic;
                muxIn_0  : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_1  : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_10 : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_11 : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_12 : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_13 : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_14 : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_15 : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_2  : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_3  : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_4  : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_5  : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_6  : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_7  : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_8  : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_9  : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                sel      : IN  std_logic_vector( 3 DOWNTO 0 );
                muxOut   : OUT std_logic_vector( (nrOfBits - 1) DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT Decoder_16
         PORT ( enable        : IN  std_logic;
                sel           : IN  std_logic_vector( 3 DOWNTO 0 );
                decoderOut_0  : OUT std_logic;
                decoderOut_1  : OUT std_logic;
                decoderOut_10 : OUT std_logic;
                decoderOut_11 : OUT std_logic;
                decoderOut_12 : OUT std_logic;
                decoderOut_13 : OUT std_logic;
                decoderOut_14 : OUT std_logic;
                decoderOut_15 : OUT std_logic;
                decoderOut_2  : OUT std_logic;
                decoderOut_3  : OUT std_logic;
                decoderOut_4  : OUT std_logic;
                decoderOut_5  : OUT std_logic;
                decoderOut_6  : OUT std_logic;
                decoderOut_7  : OUT std_logic;
                decoderOut_8  : OUT std_logic;
                decoderOut_9  : OUT std_logic );
      END COMPONENT;

      COMPONENT REGISTER_FLIP_FLOP
         GENERIC ( invertClock : INTEGER;
                   nrOfBits    : INTEGER );
         PORT ( clock       : IN  std_logic;
                clockEnable : IN  std_logic;
                d           : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                reset       : IN  std_logic;
                tick        : IN  std_logic;
                q           : OUT std_logic_vector( (nrOfBits - 1) DOWNTO 0 ) );
      END COMPONENT;

--------------------------------------------------------------------------------
-- All used signals are defined here                                          --
--------------------------------------------------------------------------------
   SIGNAL s_logisimBus0  : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus1  : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus11 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus13 : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_logisimBus14 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus15 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus16 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus17 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus19 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus21 : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_logisimBus23 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus25 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus26 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus28 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus29 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus3  : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus30 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus32 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus35 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus36 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus37 : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_logisimBus39 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimNet10 : std_logic;
   SIGNAL s_logisimNet12 : std_logic;
   SIGNAL s_logisimNet18 : std_logic;
   SIGNAL s_logisimNet2  : std_logic;
   SIGNAL s_logisimNet20 : std_logic;
   SIGNAL s_logisimNet22 : std_logic;
   SIGNAL s_logisimNet24 : std_logic;
   SIGNAL s_logisimNet27 : std_logic;
   SIGNAL s_logisimNet31 : std_logic;
   SIGNAL s_logisimNet33 : std_logic;
   SIGNAL s_logisimNet34 : std_logic;
   SIGNAL s_logisimNet38 : std_logic;
   SIGNAL s_logisimNet4  : std_logic;
   SIGNAL s_logisimNet5  : std_logic;
   SIGNAL s_logisimNet6  : std_logic;
   SIGNAL s_logisimNet7  : std_logic;
   SIGNAL s_logisimNet8  : std_logic;
   SIGNAL s_logisimNet9  : std_logic;

BEGIN

   --------------------------------------------------------------------------------
   -- Here all input connections are defined                                     --
   --------------------------------------------------------------------------------
   s_logisimBus13(3 DOWNTO 0) <= Read1SELECT;
   s_logisimBus21(3 DOWNTO 0) <= Read2SELECT;
   s_logisimBus3(31 DOWNTO 0) <= wdata;
   s_logisimBus37(3 DOWNTO 0) <= WriteSELECT;
   s_logisimNet12             <= clk;
   s_logisimNet31             <= WriteEN;

   --------------------------------------------------------------------------------
   -- Here all output connections are defined                                    --
   --------------------------------------------------------------------------------
   ReadDATA1 <= s_logisimBus29(31 DOWNTO 0);
   ReadDATA2 <= s_logisimBus39(31 DOWNTO 0);

   --------------------------------------------------------------------------------
   -- Here all in-lined components are defined                                   --
   --------------------------------------------------------------------------------

   -- 常量
    s_logisimNet22  <=  '0';


   --------------------------------------------------------------------------------
   -- Here all normal components are defined                                     --
   --------------------------------------------------------------------------------
   PLEXERS_1 : Multiplexer_bus_16
      GENERIC MAP ( nrOfBits => 32 )
      PORT MAP ( enable   => '1',
                 muxIn_0  => s_logisimBus32(31 DOWNTO 0),
                 muxIn_1  => s_logisimBus19(31 DOWNTO 0),
                 muxIn_10 => s_logisimBus23(31 DOWNTO 0),
                 muxIn_11 => s_logisimBus15(31 DOWNTO 0),
                 muxIn_12 => s_logisimBus11(31 DOWNTO 0),
                 muxIn_13 => s_logisimBus1(31 DOWNTO 0),
                 muxIn_14 => s_logisimBus28(31 DOWNTO 0),
                 muxIn_15 => s_logisimBus26(31 DOWNTO 0),
                 muxIn_2  => s_logisimBus17(31 DOWNTO 0),
                 muxIn_3  => s_logisimBus36(31 DOWNTO 0),
                 muxIn_4  => s_logisimBus30(31 DOWNTO 0),
                 muxIn_5  => s_logisimBus25(31 DOWNTO 0),
                 muxIn_6  => s_logisimBus16(31 DOWNTO 0),
                 muxIn_7  => s_logisimBus0(31 DOWNTO 0),
                 muxIn_8  => s_logisimBus14(31 DOWNTO 0),
                 muxIn_9  => s_logisimBus35(31 DOWNTO 0),
                 muxOut   => s_logisimBus29(31 DOWNTO 0),
                 sel      => s_logisimBus13(3 DOWNTO 0) );

   PLEXERS_2 : Multiplexer_bus_16
      GENERIC MAP ( nrOfBits => 32 )
      PORT MAP ( enable   => '1',
                 muxIn_0  => s_logisimBus32(31 DOWNTO 0),
                 muxIn_1  => s_logisimBus19(31 DOWNTO 0),
                 muxIn_10 => s_logisimBus23(31 DOWNTO 0),
                 muxIn_11 => s_logisimBus15(31 DOWNTO 0),
                 muxIn_12 => s_logisimBus11(31 DOWNTO 0),
                 muxIn_13 => s_logisimBus1(31 DOWNTO 0),
                 muxIn_14 => s_logisimBus28(31 DOWNTO 0),
                 muxIn_15 => s_logisimBus26(31 DOWNTO 0),
                 muxIn_2  => s_logisimBus17(31 DOWNTO 0),
                 muxIn_3  => s_logisimBus36(31 DOWNTO 0),
                 muxIn_4  => s_logisimBus30(31 DOWNTO 0),
                 muxIn_5  => s_logisimBus25(31 DOWNTO 0),
                 muxIn_6  => s_logisimBus16(31 DOWNTO 0),
                 muxIn_7  => s_logisimBus0(31 DOWNTO 0),
                 muxIn_8  => s_logisimBus14(31 DOWNTO 0),
                 muxIn_9  => s_logisimBus35(31 DOWNTO 0),
                 muxOut   => s_logisimBus39(31 DOWNTO 0),
                 sel      => s_logisimBus21(3 DOWNTO 0) );

   PLEXERS_3 : Decoder_16
      PORT MAP ( decoderOut_0  => OPEN,
                 decoderOut_1  => s_logisimNet4,
                 decoderOut_10 => s_logisimNet8,
                 decoderOut_11 => s_logisimNet27,
                 decoderOut_12 => s_logisimNet33,
                 decoderOut_13 => s_logisimNet20,
                 decoderOut_14 => s_logisimNet18,
                 decoderOut_15 => s_logisimNet24,
                 decoderOut_2  => s_logisimNet5,
                 decoderOut_3  => s_logisimNet2,
                 decoderOut_4  => s_logisimNet6,
                 decoderOut_5  => s_logisimNet7,
                 decoderOut_6  => s_logisimNet9,
                 decoderOut_7  => s_logisimNet10,
                 decoderOut_8  => s_logisimNet38,
                 decoderOut_9  => s_logisimNet34,
                 enable        => s_logisimNet31,
                 sel           => s_logisimBus37(3 DOWNTO 0) );

   x7 : REGISTER_FLIP_FLOP
      GENERIC MAP ( invertClock => 0,
                    nrOfBits    => 32 )
      PORT MAP ( clock       => s_logisimNet12,
                 clockEnable => s_logisimNet10,
                 d           => s_logisimBus3(31 DOWNTO 0),
                 q           => s_logisimBus0(31 DOWNTO 0),
                 reset       => '0',
                 tick        => '1' );

   x15 : REGISTER_FLIP_FLOP
      GENERIC MAP ( invertClock => 0,
                    nrOfBits    => 32 )
      PORT MAP ( clock       => s_logisimNet12,
                 clockEnable => s_logisimNet24,
                 d           => s_logisimBus3(31 DOWNTO 0),
                 q           => s_logisimBus26(31 DOWNTO 0),
                 reset       => '0',
                 tick        => '1' );

   x0 : REGISTER_FLIP_FLOP
      GENERIC MAP ( invertClock => 0,
                    nrOfBits    => 32 )
      PORT MAP ( clock       => s_logisimNet12,
                 clockEnable => s_logisimNet22,
                 d           => s_logisimBus3(31 DOWNTO 0),
                 q           => s_logisimBus32(31 DOWNTO 0),
                 reset       => '0',
                 tick        => '1' );

   x8 : REGISTER_FLIP_FLOP
      GENERIC MAP ( invertClock => 1,
                    nrOfBits    => 32 )
      PORT MAP ( clock       => s_logisimNet12,
                 clockEnable => s_logisimNet38,
                 d           => s_logisimBus3(31 DOWNTO 0),
                 q           => s_logisimBus14(31 DOWNTO 0),
                 reset       => '0',
                 tick        => '1' );

   x1 : REGISTER_FLIP_FLOP
      GENERIC MAP ( invertClock => 0,
                    nrOfBits    => 32 )
      PORT MAP ( clock       => s_logisimNet12,
                 clockEnable => s_logisimNet4,
                 d           => s_logisimBus3(31 DOWNTO 0),
                 q           => s_logisimBus19(31 DOWNTO 0),
                 reset       => '0',
                 tick        => '1' );

   x9 : REGISTER_FLIP_FLOP
      GENERIC MAP ( invertClock => 0,
                    nrOfBits    => 32 )
      PORT MAP ( clock       => s_logisimNet12,
                 clockEnable => s_logisimNet34,
                 d           => s_logisimBus3(31 DOWNTO 0),
                 q           => s_logisimBus35(31 DOWNTO 0),
                 reset       => '0',
                 tick        => '1' );

   x2 : REGISTER_FLIP_FLOP
      GENERIC MAP ( invertClock => 0,
                    nrOfBits    => 32 )
      PORT MAP ( clock       => s_logisimNet12,
                 clockEnable => s_logisimNet5,
                 d           => s_logisimBus3(31 DOWNTO 0),
                 q           => s_logisimBus17(31 DOWNTO 0),
                 reset       => '0',
                 tick        => '1' );

   x10 : REGISTER_FLIP_FLOP
      GENERIC MAP ( invertClock => 0,
                    nrOfBits    => 32 )
      PORT MAP ( clock       => s_logisimNet12,
                 clockEnable => s_logisimNet8,
                 d           => s_logisimBus3(31 DOWNTO 0),
                 q           => s_logisimBus23(31 DOWNTO 0),
                 reset       => '0',
                 tick        => '1' );

   x3 : REGISTER_FLIP_FLOP
      GENERIC MAP ( invertClock => 0,
                    nrOfBits    => 32 )
      PORT MAP ( clock       => s_logisimNet12,
                 clockEnable => s_logisimNet2,
                 d           => s_logisimBus3(31 DOWNTO 0),
                 q           => s_logisimBus36(31 DOWNTO 0),
                 reset       => '0',
                 tick        => '1' );

   x11 : REGISTER_FLIP_FLOP
      GENERIC MAP ( invertClock => 0,
                    nrOfBits    => 32 )
      PORT MAP ( clock       => s_logisimNet12,
                 clockEnable => s_logisimNet27,
                 d           => s_logisimBus3(31 DOWNTO 0),
                 q           => s_logisimBus15(31 DOWNTO 0),
                 reset       => '0',
                 tick        => '1' );

   x4 : REGISTER_FLIP_FLOP
      GENERIC MAP ( invertClock => 0,
                    nrOfBits    => 32 )
      PORT MAP ( clock       => s_logisimNet12,
                 clockEnable => s_logisimNet6,
                 d           => s_logisimBus3(31 DOWNTO 0),
                 q           => s_logisimBus30(31 DOWNTO 0),
                 reset       => '0',
                 tick        => '1' );

   x12 : REGISTER_FLIP_FLOP
      GENERIC MAP ( invertClock => 0,
                    nrOfBits    => 32 )
      PORT MAP ( clock       => s_logisimNet12,
                 clockEnable => s_logisimNet33,
                 d           => s_logisimBus3(31 DOWNTO 0),
                 q           => s_logisimBus11(31 DOWNTO 0),
                 reset       => '0',
                 tick        => '1' );

   x5 : REGISTER_FLIP_FLOP
      GENERIC MAP ( invertClock => 0,
                    nrOfBits    => 32 )
      PORT MAP ( clock       => s_logisimNet12,
                 clockEnable => s_logisimNet7,
                 d           => s_logisimBus3(31 DOWNTO 0),
                 q           => s_logisimBus25(31 DOWNTO 0),
                 reset       => '0',
                 tick        => '1' );

   x13 : REGISTER_FLIP_FLOP
      GENERIC MAP ( invertClock => 0,
                    nrOfBits    => 32 )
      PORT MAP ( clock       => s_logisimNet12,
                 clockEnable => s_logisimNet20,
                 d           => s_logisimBus3(31 DOWNTO 0),
                 q           => s_logisimBus1(31 DOWNTO 0),
                 reset       => '0',
                 tick        => '1' );

   x6 : REGISTER_FLIP_FLOP
      GENERIC MAP ( invertClock => 0,
                    nrOfBits    => 32 )
      PORT MAP ( clock       => s_logisimNet12,
                 clockEnable => s_logisimNet9,
                 d           => s_logisimBus3(31 DOWNTO 0),
                 q           => s_logisimBus16(31 DOWNTO 0),
                 reset       => '0',
                 tick        => '1' );

   x14 : REGISTER_FLIP_FLOP
      GENERIC MAP ( invertClock => 0,
                    nrOfBits    => 32 )
      PORT MAP ( clock       => s_logisimNet12,
                 clockEnable => s_logisimNet18,
                 d           => s_logisimBus3(31 DOWNTO 0),
                 q           => s_logisimBus28(31 DOWNTO 0),
                 reset       => '0',
                 tick        => '1' );


END platformIndependent;
