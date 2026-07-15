--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : 9                                                            ==
--== Component : main                                                         ==
--==                                                                          ==
--==============================================================================

ARCHITECTURE platformIndependent OF main IS 

   -----------------------------------------------------------------------------
   -- Here all used components are defined                                    --
   -----------------------------------------------------------------------------

      COMPONENT AND_GATE
         GENERIC ( BubblesMask : std_logic_vector );
         PORT ( input1 : IN  std_logic;
                input2 : IN  std_logic;
                result : OUT std_logic );
      END COMPONENT;

      COMPONENT OR_GATE
         GENERIC ( BubblesMask : std_logic_vector );
         PORT ( input1 : IN  std_logic;
                input2 : IN  std_logic;
                result : OUT std_logic );
      END COMPONENT;

      COMPONENT Multiplexer_bus_2
         GENERIC ( nrOfBits : INTEGER );
         PORT ( enable  : IN  std_logic;
                muxIn_0 : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_1 : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                sel     : IN  std_logic;
                muxOut  : OUT std_logic_vector( (nrOfBits - 1) DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT Decoder_4
         PORT ( enable       : IN  std_logic;
                sel          : IN  std_logic_vector( 1 DOWNTO 0 );
                decoderOut_0 : OUT std_logic;
                decoderOut_1 : OUT std_logic;
                decoderOut_2 : OUT std_logic;
                decoderOut_3 : OUT std_logic );
      END COMPONENT;

      COMPONENT Multiplexer_bus_4
         GENERIC ( nrOfBits : INTEGER );
         PORT ( enable  : IN  std_logic;
                muxIn_0 : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_1 : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_2 : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                muxIn_3 : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                sel     : IN  std_logic_vector( 1 DOWNTO 0 );
                muxOut  : OUT std_logic_vector( (nrOfBits - 1) DOWNTO 0 ) );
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

      COMPONENT Adder
         GENERIC ( extendedBits : INTEGER;
                   nrOfBits     : INTEGER );
         PORT ( carryIn  : IN  std_logic;
                dataA    : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                dataB    : IN  std_logic_vector( (nrOfBits - 1) DOWNTO 0 );
                carryOut : OUT std_logic;
                result   : OUT std_logic_vector( (nrOfBits - 1) DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT GPR
         PORT ( Read1SELECT : IN  std_logic_vector( 3 DOWNTO 0 );
                Read2SELECT : IN  std_logic_vector( 3 DOWNTO 0 );
                WriteEN     : IN  std_logic;
                WriteSELECT : IN  std_logic_vector( 3 DOWNTO 0 );
                clk         : IN  std_logic;
                wdata       : IN  std_logic_vector( 31 DOWNTO 0 );
                ReadDATA1   : OUT std_logic_vector( 31 DOWNTO 0 );
                ReadDATA2   : OUT std_logic_vector( 31 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT ImmGen
         PORT ( Instruction : IN  std_logic_vector( 31 DOWNTO 0 );
                ALUOp       : OUT std_logic_vector( 2 DOWNTO 0 );
                ALUSrc      : OUT std_logic;
                Immediate   : OUT std_logic_vector( 31 DOWNTO 0 );
                MemWrite    : OUT std_logic;
                MemtoReg    : OUT std_logic;
                RegWrite    : OUT std_logic;
                WidthSel    : OUT std_logic;
                is_jalr     : OUT std_logic );
      END COMPONENT;

      COMPONENT ALU
         PORT ( ALUOp  : IN  std_logic_vector( 2 DOWNTO 0 );
                InputA : IN  std_logic_vector( 31 DOWNTO 0 );
                InputB : IN  std_logic_vector( 31 DOWNTO 0 );
                Result : OUT std_logic_vector( 31 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT minirvRAM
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
      END COMPONENT;

      COMPONENT PC
         PORT ( DATAIn : IN  std_logic_vector( 31 DOWNTO 0 );
                WE     : IN  std_logic;
                clk    : IN  std_logic;
                reset  : IN  std_logic;
                QOut   : OUT std_logic_vector( 31 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT minirvROM
         PORT ( ROMInput  : IN  std_logic_vector( 31 DOWNTO 0 );
                ROMOutput : OUT std_logic_vector( 31 DOWNTO 0 ) );
      END COMPONENT;

--------------------------------------------------------------------------------
-- All used signals are defined here                                          --
--------------------------------------------------------------------------------
   SIGNAL s_logisimBus1  : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_logisimBus13 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus16 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus2  : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus20 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus22 : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus25 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus27 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus28 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus31 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus33 : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_logisimBus35 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus39 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus4  : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus40 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus48 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus50 : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_logisimBus53 : std_logic_vector( 2 DOWNTO 0 );
   SIGNAL s_logisimBus57 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus59 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus61 : std_logic_vector( 13 DOWNTO 0 );
   SIGNAL s_logisimBus65 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus8  : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimNet0  : std_logic;
   SIGNAL s_logisimNet10 : std_logic;
   SIGNAL s_logisimNet11 : std_logic;
   SIGNAL s_logisimNet12 : std_logic;
   SIGNAL s_logisimNet14 : std_logic;
   SIGNAL s_logisimNet15 : std_logic;
   SIGNAL s_logisimNet18 : std_logic;
   SIGNAL s_logisimNet19 : std_logic;
   SIGNAL s_logisimNet23 : std_logic;
   SIGNAL s_logisimNet24 : std_logic;
   SIGNAL s_logisimNet26 : std_logic;
   SIGNAL s_logisimNet3  : std_logic;
   SIGNAL s_logisimNet30 : std_logic;
   SIGNAL s_logisimNet34 : std_logic;
   SIGNAL s_logisimNet37 : std_logic;
   SIGNAL s_logisimNet38 : std_logic;
   SIGNAL s_logisimNet41 : std_logic;
   SIGNAL s_logisimNet42 : std_logic;
   SIGNAL s_logisimNet43 : std_logic;
   SIGNAL s_logisimNet45 : std_logic;
   SIGNAL s_logisimNet49 : std_logic;
   SIGNAL s_logisimNet52 : std_logic;
   SIGNAL s_logisimNet56 : std_logic;
   SIGNAL s_logisimNet60 : std_logic;
   SIGNAL s_logisimNet62 : std_logic;
   SIGNAL s_logisimNet63 : std_logic;
   SIGNAL s_logisimNet7  : std_logic;

BEGIN

   --------------------------------------------------------------------------------
   -- Here all input connections are defined                                     --
   --------------------------------------------------------------------------------
   s_logisimNet12 <= reset;
   s_logisimNet15 <= clk;

   --------------------------------------------------------------------------------
   -- Here all in-lined components are defined                                   --
   --------------------------------------------------------------------------------

   -- 位扩展器
    s_logisimBus16(0)  <=  s_logisimBus20(2);
    s_logisimBus16(1)  <=  s_logisimBus20(3);
    s_logisimBus16(2)  <=  s_logisimBus20(4);
    s_logisimBus16(3)  <=  s_logisimBus20(5);
    s_logisimBus16(4)  <=  s_logisimBus20(6);
    s_logisimBus16(5)  <=  s_logisimBus20(7);
    s_logisimBus16(6)  <=  s_logisimBus20(8);
    s_logisimBus16(7)  <=  s_logisimBus20(9);
    s_logisimBus16(8)  <=  s_logisimBus20(10);
    s_logisimBus16(9)  <=  s_logisimBus20(11);
    s_logisimBus16(10)  <=  s_logisimBus20(12);
    s_logisimBus16(11)  <=  s_logisimBus20(13);
    s_logisimBus16(12)  <=  s_logisimBus20(14);
    s_logisimBus16(13)  <=  s_logisimBus20(15);
    s_logisimBus16(14)  <=  s_logisimBus20(16);
    s_logisimBus16(15)  <=  s_logisimBus20(17);
    s_logisimBus16(16)  <=  s_logisimBus20(18);
    s_logisimBus16(17)  <=  s_logisimBus20(19);
    s_logisimBus16(18)  <=  s_logisimBus20(20);
    s_logisimBus16(19)  <=  s_logisimBus20(21);
    s_logisimBus16(20)  <=  s_logisimBus20(22);
    s_logisimBus16(21)  <=  s_logisimBus20(23);
    s_logisimBus16(22)  <=  s_logisimBus20(24);
    s_logisimBus16(23)  <=  s_logisimBus20(25);
    s_logisimBus16(24)  <=  s_logisimBus20(26);
    s_logisimBus16(25)  <=  s_logisimBus20(27);
    s_logisimBus16(26)  <=  s_logisimBus20(28);
    s_logisimBus16(27)  <=  s_logisimBus20(29);
    s_logisimBus16(28)  <=  s_logisimBus20(30);
    s_logisimBus16(29)  <=  s_logisimBus20(31);
    s_logisimBus16(30)  <=  '0';
    s_logisimBus16(31)  <=  '0';


   -- 常量
    s_logisimNet24  <=  '1';


   -- 常量
    s_logisimBus61(13 DOWNTO 0)  <=  "00"&X"800";


   -- 位扩展器
    s_logisimBus39(0)  <=  s_logisimBus22(0);
    s_logisimBus39(1)  <=  s_logisimBus22(1);
    s_logisimBus39(2)  <=  s_logisimBus22(2);
    s_logisimBus39(3)  <=  s_logisimBus22(3);
    s_logisimBus39(4)  <=  s_logisimBus22(4);
    s_logisimBus39(5)  <=  s_logisimBus22(5);
    s_logisimBus39(6)  <=  s_logisimBus22(6);
    s_logisimBus39(7)  <=  s_logisimBus22(7);
    s_logisimBus39(8)  <=  '0';
    s_logisimBus39(9)  <=  '0';
    s_logisimBus39(10)  <=  '0';
    s_logisimBus39(11)  <=  '0';
    s_logisimBus39(12)  <=  '0';
    s_logisimBus39(13)  <=  '0';
    s_logisimBus39(14)  <=  '0';
    s_logisimBus39(15)  <=  '0';
    s_logisimBus39(16)  <=  '0';
    s_logisimBus39(17)  <=  '0';
    s_logisimBus39(18)  <=  '0';
    s_logisimBus39(19)  <=  '0';
    s_logisimBus39(20)  <=  '0';
    s_logisimBus39(21)  <=  '0';
    s_logisimBus39(22)  <=  '0';
    s_logisimBus39(23)  <=  '0';
    s_logisimBus39(24)  <=  '0';
    s_logisimBus39(25)  <=  '0';
    s_logisimBus39(26)  <=  '0';
    s_logisimBus39(27)  <=  '0';
    s_logisimBus39(28)  <=  '0';
    s_logisimBus39(29)  <=  '0';
    s_logisimBus39(30)  <=  '0';
    s_logisimBus39(31)  <=  '0';


   -- 常量
    s_logisimNet60  <=  '1';


   -- 位扩展器
    s_logisimBus35(0)  <=  s_logisimBus13(2);
    s_logisimBus35(1)  <=  s_logisimBus13(3);
    s_logisimBus35(2)  <=  s_logisimBus13(4);
    s_logisimBus35(3)  <=  s_logisimBus13(5);
    s_logisimBus35(4)  <=  s_logisimBus13(6);
    s_logisimBus35(5)  <=  s_logisimBus13(7);
    s_logisimBus35(6)  <=  s_logisimBus13(8);
    s_logisimBus35(7)  <=  s_logisimBus13(9);
    s_logisimBus35(8)  <=  s_logisimBus13(10);
    s_logisimBus35(9)  <=  s_logisimBus13(11);
    s_logisimBus35(10)  <=  s_logisimBus13(12);
    s_logisimBus35(11)  <=  s_logisimBus13(13);
    s_logisimBus35(12)  <=  s_logisimBus13(14);
    s_logisimBus35(13)  <=  s_logisimBus13(15);
    s_logisimBus35(14)  <=  s_logisimBus13(16);
    s_logisimBus35(15)  <=  s_logisimBus13(17);
    s_logisimBus35(16)  <=  s_logisimBus13(18);
    s_logisimBus35(17)  <=  s_logisimBus13(19);
    s_logisimBus35(18)  <=  s_logisimBus13(20);
    s_logisimBus35(19)  <=  s_logisimBus13(21);
    s_logisimBus35(20)  <=  s_logisimBus13(22);
    s_logisimBus35(21)  <=  s_logisimBus13(23);
    s_logisimBus35(22)  <=  s_logisimBus13(24);
    s_logisimBus35(23)  <=  s_logisimBus13(25);
    s_logisimBus35(24)  <=  s_logisimBus13(26);
    s_logisimBus35(25)  <=  s_logisimBus13(27);
    s_logisimBus35(26)  <=  s_logisimBus13(28);
    s_logisimBus35(27)  <=  s_logisimBus13(29);
    s_logisimBus35(28)  <=  s_logisimBus13(30);
    s_logisimBus35(29)  <=  s_logisimBus13(31);
    s_logisimBus35(30)  <=  s_logisimBus13(31);
    s_logisimBus35(31)  <=  s_logisimBus13(31);


   -- 常量
    s_logisimBus59(31 DOWNTO 0)  <=  X"00000004";


   -- 位扩展器
    s_logisimBus33(0)  <=  s_logisimBus4(7);
    s_logisimBus33(1)  <=  s_logisimBus4(8);
    s_logisimBus33(2)  <=  s_logisimBus4(9);
    s_logisimBus33(3)  <=  s_logisimBus4(10);


   -- 位扩展器
    s_logisimBus1(0)  <=  s_logisimBus4(15);
    s_logisimBus1(1)  <=  s_logisimBus4(16);
    s_logisimBus1(2)  <=  s_logisimBus4(17);
    s_logisimBus1(3)  <=  s_logisimBus4(18);


   -- 位扩展器
    s_logisimBus50(0)  <=  s_logisimBus4(20);
    s_logisimBus50(1)  <=  s_logisimBus4(21);
    s_logisimBus50(2)  <=  s_logisimBus4(22);
    s_logisimBus50(3)  <=  s_logisimBus4(23);


   -- 非门
   s_logisimNet18 <=  NOT s_logisimNet7;

   -- 非门
   s_logisimNet63 <=  NOT s_logisimNet34;

   --------------------------------------------------------------------------------
   -- Here all normal components are defined                                     --
   --------------------------------------------------------------------------------
   GATES_1 : AND_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet30,
                 input2 => s_logisimNet7,
                 result => s_logisimNet49 );

   GATES_2 : AND_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet23,
                 input2 => s_logisimNet7,
                 result => s_logisimNet56 );

   GATES_3 : AND_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet38,
                 input2 => s_logisimNet7,
                 result => s_logisimNet62 );

   GATES_4 : AND_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet37,
                 input2 => s_logisimNet7,
                 result => s_logisimNet19 );

   GATES_5 : OR_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet49,
                 input2 => s_logisimNet18,
                 result => s_logisimNet0 );

   GATES_6 : OR_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet56,
                 input2 => s_logisimNet18,
                 result => s_logisimNet11 );

   GATES_7 : OR_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet62,
                 input2 => s_logisimNet18,
                 result => s_logisimNet52 );

   GATES_8 : OR_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet19,
                 input2 => s_logisimNet18,
                 result => s_logisimNet14 );

   GATES_9 : AND_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet34,
                 input2 => s_logisimNet42,
                 result => s_logisimNet10 );

   GATES_10 : AND_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet42,
                 input2 => s_logisimNet63,
                 result => s_logisimNet3 );

   PLEXERS_11 : Multiplexer_bus_2
      GENERIC MAP ( nrOfBits => 32 )
      PORT MAP ( enable  => '1',
                 muxIn_0 => s_logisimBus8(31 DOWNTO 0),
                 muxIn_1 => s_logisimBus40(31 DOWNTO 0),
                 muxOut  => s_logisimBus31(31 DOWNTO 0),
                 sel     => s_logisimNet45 );

   PLEXERS_12 : Decoder_4
      PORT MAP ( decoderOut_0 => s_logisimNet23,
                 decoderOut_1 => s_logisimNet38,
                 decoderOut_2 => s_logisimNet37,
                 decoderOut_3 => s_logisimNet30,
                 enable       => '1',
                 sel          => s_logisimBus20(1 DOWNTO 0) );

   PLEXERS_13 : Multiplexer_bus_2
      GENERIC MAP ( nrOfBits => 32 )
      PORT MAP ( enable  => '1',
                 muxIn_0 => s_logisimBus20(31 DOWNTO 0),
                 muxIn_1 => s_logisimBus25(31 DOWNTO 0),
                 muxOut  => s_logisimBus65(31 DOWNTO 0),
                 sel     => s_logisimNet43 );

   PLEXERS_14 : Multiplexer_bus_2
      GENERIC MAP ( nrOfBits => 32 )
      PORT MAP ( enable  => '1',
                 muxIn_0 => s_logisimBus65(31 DOWNTO 0),
                 muxIn_1 => s_logisimBus27(31 DOWNTO 0),
                 muxOut  => s_logisimBus2(31 DOWNTO 0),
                 sel     => s_logisimNet26 );

   PLEXERS_15 : Multiplexer_bus_4
      GENERIC MAP ( nrOfBits => 8 )
      PORT MAP ( enable  => '1',
                 muxIn_0 => s_logisimBus28(7 DOWNTO 0),
                 muxIn_1 => s_logisimBus28(15 DOWNTO 8),
                 muxIn_2 => s_logisimBus28(23 DOWNTO 16),
                 muxIn_3 => s_logisimBus28(31 DOWNTO 24),
                 muxOut  => s_logisimBus22(7 DOWNTO 0),
                 sel     => s_logisimBus20(1 DOWNTO 0) );

   PLEXERS_16 : Multiplexer_bus_2
      GENERIC MAP ( nrOfBits => 32 )
      PORT MAP ( enable  => '1',
                 muxIn_0 => s_logisimBus28(31 DOWNTO 0),
                 muxIn_1 => s_logisimBus39(31 DOWNTO 0),
                 muxOut  => s_logisimBus25(31 DOWNTO 0),
                 sel     => s_logisimNet7 );

   PLEXERS_17 : Multiplexer_bus_2
      GENERIC MAP ( nrOfBits => 32 )
      PORT MAP ( enable  => '1',
                 muxIn_0 => s_logisimBus27(31 DOWNTO 0),
                 muxIn_1 => s_logisimBus20(31 DOWNTO 0),
                 muxOut  => s_logisimBus48(31 DOWNTO 0),
                 sel     => s_logisimNet26 );

   ARITH_18 : Comparator
      GENERIC MAP ( nrOfBits       => 14,
                    twosComplement => 1 )
      PORT MAP ( aEqualsB      => s_logisimNet34,
                 aGreaterThanB => OPEN,
                 aLessThanB    => OPEN,
                 dataA         => s_logisimBus16(31 DOWNTO 18),
                 dataB         => s_logisimBus61(13 DOWNTO 0) );

   ARITH_19 : Adder
      GENERIC MAP ( extendedBits => 33,
                    nrOfBits     => 32 )
      PORT MAP ( carryIn  => '0',
                 carryOut => OPEN,
                 dataA    => s_logisimBus13(31 DOWNTO 0),
                 dataB    => s_logisimBus59(31 DOWNTO 0),
                 result   => s_logisimBus27(31 DOWNTO 0) );


   --------------------------------------------------------------------------------
   -- Here all sub-circuits are defined                                          --
   --------------------------------------------------------------------------------

   gprs : GPR
      PORT MAP ( Read1SELECT => s_logisimBus1(3 DOWNTO 0),
                 Read2SELECT => s_logisimBus50(3 DOWNTO 0),
                 ReadDATA1   => s_logisimBus57(31 DOWNTO 0),
                 ReadDATA2   => s_logisimBus8(31 DOWNTO 0),
                 WriteEN     => s_logisimNet41,
                 WriteSELECT => s_logisimBus33(3 DOWNTO 0),
                 clk         => s_logisimNet15,
                 wdata       => s_logisimBus2(31 DOWNTO 0) );

   genimm : ImmGen
      PORT MAP ( ALUOp       => s_logisimBus53(2 DOWNTO 0),
                 ALUSrc      => s_logisimNet45,
                 Immediate   => s_logisimBus40(31 DOWNTO 0),
                 Instruction => s_logisimBus4(31 DOWNTO 0),
                 MemWrite    => s_logisimNet42,
                 MemtoReg    => s_logisimNet43,
                 RegWrite    => s_logisimNet41,
                 WidthSel    => s_logisimNet7,
                 is_jalr     => s_logisimNet26 );

   rvalu : ALU
      PORT MAP ( ALUOp  => s_logisimBus53(2 DOWNTO 0),
                 InputA => s_logisimBus57(31 DOWNTO 0),
                 InputB => s_logisimBus31(31 DOWNTO 0),
                 Result => s_logisimBus20(31 DOWNTO 0) );

   rvram : minirvRAM
      PORT MAP ( A       => s_logisimBus16(31 DOWNTO 0),
                 BE0     => s_logisimNet11,
                 BE1     => s_logisimNet52,
                 BE2     => s_logisimNet14,
                 BE3     => s_logisimNet0,
                 InputD  => s_logisimBus8(31 DOWNTO 0),
                 OE      => s_logisimNet24,
                 OutputD => s_logisimBus28(31 DOWNTO 0),
                 WE      => s_logisimNet3,
                 clk     => s_logisimNet15 );

   pc_val : PC
      PORT MAP ( DATAIn => s_logisimBus48(31 DOWNTO 0),
                 QOut   => s_logisimBus13(31 DOWNTO 0),
                 WE     => s_logisimNet60,
                 clk    => s_logisimNet15,
                 reset  => s_logisimNet12 );

   rvrom : minirvROM
      PORT MAP ( ROMInput  => s_logisimBus35(31 DOWNTO 0),
                 ROMOutput => s_logisimBus4(31 DOWNTO 0) );

END platformIndependent;
