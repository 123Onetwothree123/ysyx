--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : 9                                                            ==
--== Component : ImmGen                                                       ==
--==                                                                          ==
--==============================================================================

ARCHITECTURE platformIndependent OF ImmGen IS 

   -----------------------------------------------------------------------------
   -- Here all used components are defined                                    --
   -----------------------------------------------------------------------------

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

      COMPONENT ControlUnit
         PORT ( Instruction : IN  std_logic_vector( 31 DOWNTO 0 );
                ALUOp       : OUT std_logic_vector( 2 DOWNTO 0 );
                ALUSrc      : OUT std_logic;
                ImmSel      : OUT std_logic_vector( 1 DOWNTO 0 );
                MemWrite    : OUT std_logic;
                MemtoReg    : OUT std_logic;
                RegWrite    : OUT std_logic;
                WidthSel    : OUT std_logic;
                is_jalr     : OUT std_logic );
      END COMPONENT;

--------------------------------------------------------------------------------
-- All used signals are defined here                                          --
--------------------------------------------------------------------------------
   SIGNAL s_logisimBus0  : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus1  : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus10 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus13 : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus19 : std_logic_vector( 2 DOWNTO 0 );
   SIGNAL s_logisimBus2  : std_logic_vector( 4 DOWNTO 0 );
   SIGNAL s_logisimBus3  : std_logic_vector( 11 DOWNTO 0 );
   SIGNAL s_logisimBus4  : std_logic_vector( 11 DOWNTO 0 );
   SIGNAL s_logisimBus5  : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus6  : std_logic_vector( 4 DOWNTO 0 );
   SIGNAL s_logisimBus7  : std_logic_vector( 1 DOWNTO 0 );
   SIGNAL s_logisimBus8  : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimBus9  : std_logic_vector( 6 DOWNTO 0 );
   SIGNAL s_logisimNet12 : std_logic;
   SIGNAL s_logisimNet14 : std_logic;
   SIGNAL s_logisimNet15 : std_logic;
   SIGNAL s_logisimNet16 : std_logic;
   SIGNAL s_logisimNet17 : std_logic;
   SIGNAL s_logisimNet18 : std_logic;

BEGIN

   --------------------------------------------------------------------------------
   -- Here all wiring is defined                                                 --
   --------------------------------------------------------------------------------
   s_logisimBus2(0)  <= s_logisimBus1(20);
   s_logisimBus2(1)  <= s_logisimBus1(21);
   s_logisimBus2(2)  <= s_logisimBus1(22);
   s_logisimBus2(3)  <= s_logisimBus1(23);
   s_logisimBus2(4)  <= s_logisimBus1(24);
   s_logisimBus3(0)  <= s_logisimBus2(0);
   s_logisimBus3(1)  <= s_logisimBus2(1);
   s_logisimBus3(10) <= s_logisimBus9(5);
   s_logisimBus3(11) <= s_logisimBus9(6);
   s_logisimBus3(2)  <= s_logisimBus2(2);
   s_logisimBus3(3)  <= s_logisimBus2(3);
   s_logisimBus3(4)  <= s_logisimBus2(4);
   s_logisimBus3(5)  <= s_logisimBus9(0);
   s_logisimBus3(6)  <= s_logisimBus9(1);
   s_logisimBus3(7)  <= s_logisimBus9(2);
   s_logisimBus3(8)  <= s_logisimBus9(3);
   s_logisimBus3(9)  <= s_logisimBus9(4);
   s_logisimBus4(0)  <= s_logisimBus6(0);
   s_logisimBus4(1)  <= s_logisimBus6(1);
   s_logisimBus4(10) <= s_logisimBus9(5);
   s_logisimBus4(11) <= s_logisimBus9(6);
   s_logisimBus4(2)  <= s_logisimBus6(2);
   s_logisimBus4(3)  <= s_logisimBus6(3);
   s_logisimBus4(4)  <= s_logisimBus6(4);
   s_logisimBus4(5)  <= s_logisimBus9(0);
   s_logisimBus4(6)  <= s_logisimBus9(1);
   s_logisimBus4(7)  <= s_logisimBus9(2);
   s_logisimBus4(8)  <= s_logisimBus9(3);
   s_logisimBus4(9)  <= s_logisimBus9(4);
   s_logisimBus5(0)  <= s_logisimBus1(12);
   s_logisimBus5(1)  <= s_logisimBus1(13);
   s_logisimBus5(2)  <= s_logisimBus1(14);
   s_logisimBus5(3)  <= s_logisimBus1(15);
   s_logisimBus5(4)  <= s_logisimBus1(16);
   s_logisimBus5(5)  <= s_logisimBus1(17);
   s_logisimBus5(6)  <= s_logisimBus1(18);
   s_logisimBus5(7)  <= s_logisimBus1(19);
   s_logisimBus6(0)  <= s_logisimBus1(7);
   s_logisimBus6(1)  <= s_logisimBus1(8);
   s_logisimBus6(2)  <= s_logisimBus1(9);
   s_logisimBus6(3)  <= s_logisimBus1(10);
   s_logisimBus6(4)  <= s_logisimBus1(11);
   s_logisimBus8(12) <= s_logisimBus5(0);
   s_logisimBus8(13) <= s_logisimBus5(1);
   s_logisimBus8(14) <= s_logisimBus5(2);
   s_logisimBus8(15) <= s_logisimBus5(3);
   s_logisimBus8(16) <= s_logisimBus5(4);
   s_logisimBus8(17) <= s_logisimBus5(5);
   s_logisimBus8(18) <= s_logisimBus5(6);
   s_logisimBus8(19) <= s_logisimBus5(7);
   s_logisimBus8(20) <= s_logisimBus2(0);
   s_logisimBus8(21) <= s_logisimBus2(1);
   s_logisimBus8(22) <= s_logisimBus2(2);
   s_logisimBus8(23) <= s_logisimBus2(3);
   s_logisimBus8(24) <= s_logisimBus2(4);
   s_logisimBus8(25) <= s_logisimBus9(0);
   s_logisimBus8(26) <= s_logisimBus9(1);
   s_logisimBus8(27) <= s_logisimBus9(2);
   s_logisimBus8(28) <= s_logisimBus9(3);
   s_logisimBus8(29) <= s_logisimBus9(4);
   s_logisimBus8(30) <= s_logisimBus9(5);
   s_logisimBus8(31) <= s_logisimBus9(6);
   s_logisimBus9(0)  <= s_logisimBus1(25);
   s_logisimBus9(1)  <= s_logisimBus1(26);
   s_logisimBus9(2)  <= s_logisimBus1(27);
   s_logisimBus9(3)  <= s_logisimBus1(28);
   s_logisimBus9(4)  <= s_logisimBus1(29);
   s_logisimBus9(5)  <= s_logisimBus1(30);
   s_logisimBus9(6)  <= s_logisimBus1(31);

   --------------------------------------------------------------------------------
   -- Here all input connections are defined                                     --
   --------------------------------------------------------------------------------
   s_logisimBus1(31 DOWNTO 0) <= Instruction;

   --------------------------------------------------------------------------------
   -- Here all output connections are defined                                    --
   --------------------------------------------------------------------------------
   ALUOp     <= s_logisimBus19(2 DOWNTO 0);
   ALUSrc    <= s_logisimNet17;
   Immediate <= s_logisimBus13(31 DOWNTO 0);
   MemWrite  <= s_logisimNet15;
   MemtoReg  <= s_logisimNet16;
   RegWrite  <= s_logisimNet14;
   WidthSel  <= s_logisimNet18;
   is_jalr   <= s_logisimNet12;

   --------------------------------------------------------------------------------
   -- Here all in-lined components are defined                                   --
   --------------------------------------------------------------------------------

   -- 常量
    s_logisimBus8(11 DOWNTO 0)  <=  X"000";


   -- 位扩展器
    s_logisimBus10(0)  <=  s_logisimBus3(0);
    s_logisimBus10(1)  <=  s_logisimBus3(1);
    s_logisimBus10(2)  <=  s_logisimBus3(2);
    s_logisimBus10(3)  <=  s_logisimBus3(3);
    s_logisimBus10(4)  <=  s_logisimBus3(4);
    s_logisimBus10(5)  <=  s_logisimBus3(5);
    s_logisimBus10(6)  <=  s_logisimBus3(6);
    s_logisimBus10(7)  <=  s_logisimBus3(7);
    s_logisimBus10(8)  <=  s_logisimBus3(8);
    s_logisimBus10(9)  <=  s_logisimBus3(9);
    s_logisimBus10(10)  <=  s_logisimBus3(10);
    s_logisimBus10(11)  <=  s_logisimBus3(11);
    s_logisimBus10(12)  <=  s_logisimBus3(11);
    s_logisimBus10(13)  <=  s_logisimBus3(11);
    s_logisimBus10(14)  <=  s_logisimBus3(11);
    s_logisimBus10(15)  <=  s_logisimBus3(11);
    s_logisimBus10(16)  <=  s_logisimBus3(11);
    s_logisimBus10(17)  <=  s_logisimBus3(11);
    s_logisimBus10(18)  <=  s_logisimBus3(11);
    s_logisimBus10(19)  <=  s_logisimBus3(11);
    s_logisimBus10(20)  <=  s_logisimBus3(11);
    s_logisimBus10(21)  <=  s_logisimBus3(11);
    s_logisimBus10(22)  <=  s_logisimBus3(11);
    s_logisimBus10(23)  <=  s_logisimBus3(11);
    s_logisimBus10(24)  <=  s_logisimBus3(11);
    s_logisimBus10(25)  <=  s_logisimBus3(11);
    s_logisimBus10(26)  <=  s_logisimBus3(11);
    s_logisimBus10(27)  <=  s_logisimBus3(11);
    s_logisimBus10(28)  <=  s_logisimBus3(11);
    s_logisimBus10(29)  <=  s_logisimBus3(11);
    s_logisimBus10(30)  <=  s_logisimBus3(11);
    s_logisimBus10(31)  <=  s_logisimBus3(11);


   -- 位扩展器
    s_logisimBus0(0)  <=  s_logisimBus4(0);
    s_logisimBus0(1)  <=  s_logisimBus4(1);
    s_logisimBus0(2)  <=  s_logisimBus4(2);
    s_logisimBus0(3)  <=  s_logisimBus4(3);
    s_logisimBus0(4)  <=  s_logisimBus4(4);
    s_logisimBus0(5)  <=  s_logisimBus4(5);
    s_logisimBus0(6)  <=  s_logisimBus4(6);
    s_logisimBus0(7)  <=  s_logisimBus4(7);
    s_logisimBus0(8)  <=  s_logisimBus4(8);
    s_logisimBus0(9)  <=  s_logisimBus4(9);
    s_logisimBus0(10)  <=  s_logisimBus4(10);
    s_logisimBus0(11)  <=  s_logisimBus4(11);
    s_logisimBus0(12)  <=  s_logisimBus4(11);
    s_logisimBus0(13)  <=  s_logisimBus4(11);
    s_logisimBus0(14)  <=  s_logisimBus4(11);
    s_logisimBus0(15)  <=  s_logisimBus4(11);
    s_logisimBus0(16)  <=  s_logisimBus4(11);
    s_logisimBus0(17)  <=  s_logisimBus4(11);
    s_logisimBus0(18)  <=  s_logisimBus4(11);
    s_logisimBus0(19)  <=  s_logisimBus4(11);
    s_logisimBus0(20)  <=  s_logisimBus4(11);
    s_logisimBus0(21)  <=  s_logisimBus4(11);
    s_logisimBus0(22)  <=  s_logisimBus4(11);
    s_logisimBus0(23)  <=  s_logisimBus4(11);
    s_logisimBus0(24)  <=  s_logisimBus4(11);
    s_logisimBus0(25)  <=  s_logisimBus4(11);
    s_logisimBus0(26)  <=  s_logisimBus4(11);
    s_logisimBus0(27)  <=  s_logisimBus4(11);
    s_logisimBus0(28)  <=  s_logisimBus4(11);
    s_logisimBus0(29)  <=  s_logisimBus4(11);
    s_logisimBus0(30)  <=  s_logisimBus4(11);
    s_logisimBus0(31)  <=  s_logisimBus4(11);


   --------------------------------------------------------------------------------
   -- Here all normal components are defined                                     --
   --------------------------------------------------------------------------------
   PLEXERS_1 : Multiplexer_bus_4
      GENERIC MAP ( nrOfBits => 32 )
      PORT MAP ( enable  => '1',
                 muxIn_0 => s_logisimBus10(31 DOWNTO 0),
                 muxIn_1 => s_logisimBus0(31 DOWNTO 0),
                 muxIn_2 => s_logisimBus8(31 DOWNTO 0),
                 muxIn_3 => X"00000000",
                 muxOut  => s_logisimBus13(31 DOWNTO 0),
                 sel     => s_logisimBus7(1 DOWNTO 0) );


   --------------------------------------------------------------------------------
   -- Here all sub-circuits are defined                                          --
   --------------------------------------------------------------------------------

   decoder : ControlUnit
      PORT MAP ( ALUOp       => s_logisimBus19(2 DOWNTO 0),
                 ALUSrc      => s_logisimNet17,
                 ImmSel      => s_logisimBus7(1 DOWNTO 0),
                 Instruction => s_logisimBus1(31 DOWNTO 0),
                 MemWrite    => s_logisimNet15,
                 MemtoReg    => s_logisimNet16,
                 RegWrite    => s_logisimNet14,
                 WidthSel    => s_logisimNet18,
                 is_jalr     => s_logisimNet12 );

END platformIndependent;
