--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : 9                                                            ==
--== Component : ControlUnit                                                  ==
--==                                                                          ==
--==============================================================================

ARCHITECTURE platformIndependent OF ControlUnit IS 

   -----------------------------------------------------------------------------
   -- Here all used components are defined                                    --
   -----------------------------------------------------------------------------

      COMPONENT OR_GATE_6_INPUTS
         GENERIC ( BubblesMask : std_logic_vector );
         PORT ( input1 : IN  std_logic;
                input2 : IN  std_logic;
                input3 : IN  std_logic;
                input4 : IN  std_logic;
                input5 : IN  std_logic;
                input6 : IN  std_logic;
                result : OUT std_logic );
      END COMPONENT;

      COMPONENT OR_GATE
         GENERIC ( BubblesMask : std_logic_vector );
         PORT ( input1 : IN  std_logic;
                input2 : IN  std_logic;
                result : OUT std_logic );
      END COMPONENT;

      COMPONENT OR_GATE_7_INPUTS
         GENERIC ( BubblesMask : std_logic_vector );
         PORT ( input1 : IN  std_logic;
                input2 : IN  std_logic;
                input3 : IN  std_logic;
                input4 : IN  std_logic;
                input5 : IN  std_logic;
                input6 : IN  std_logic;
                input7 : IN  std_logic;
                result : OUT std_logic );
      END COMPONENT;

      COMPONENT minirvDecoder
         PORT ( Instruction : IN  std_logic_vector( 31 DOWNTO 0 );
                is_add      : OUT std_logic;
                is_addi     : OUT std_logic;
                is_jalr     : OUT std_logic;
                is_lbu      : OUT std_logic;
                is_lui      : OUT std_logic;
                is_lw       : OUT std_logic;
                is_sb       : OUT std_logic;
                is_sw       : OUT std_logic );
      END COMPONENT;

--------------------------------------------------------------------------------
-- All used signals are defined here                                          --
--------------------------------------------------------------------------------
   SIGNAL s_logisimBus13 : std_logic_vector( 2 DOWNTO 0 );
   SIGNAL s_logisimBus14 : std_logic_vector( 1 DOWNTO 0 );
   SIGNAL s_logisimBus4  : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_logisimNet0  : std_logic;
   SIGNAL s_logisimNet1  : std_logic;
   SIGNAL s_logisimNet10 : std_logic;
   SIGNAL s_logisimNet11 : std_logic;
   SIGNAL s_logisimNet12 : std_logic;
   SIGNAL s_logisimNet15 : std_logic;
   SIGNAL s_logisimNet16 : std_logic;
   SIGNAL s_logisimNet17 : std_logic;
   SIGNAL s_logisimNet2  : std_logic;
   SIGNAL s_logisimNet3  : std_logic;
   SIGNAL s_logisimNet5  : std_logic;
   SIGNAL s_logisimNet6  : std_logic;
   SIGNAL s_logisimNet7  : std_logic;
   SIGNAL s_logisimNet8  : std_logic;
   SIGNAL s_logisimNet9  : std_logic;

BEGIN

   --------------------------------------------------------------------------------
   -- Here all wiring is defined                                                 --
   --------------------------------------------------------------------------------
   s_logisimBus13(0) <= s_logisimNet7;
   s_logisimBus13(1) <= s_logisimNet2;
   s_logisimBus13(2) <= s_logisimNet2;
   s_logisimBus14(1) <= s_logisimNet7;

   --------------------------------------------------------------------------------
   -- Here all input connections are defined                                     --
   --------------------------------------------------------------------------------
   s_logisimBus4(31 DOWNTO 0) <= Instruction;

   --------------------------------------------------------------------------------
   -- Here all output connections are defined                                    --
   --------------------------------------------------------------------------------
   ALUOp    <= s_logisimBus13(2 DOWNTO 0);
   ALUSrc   <= s_logisimNet16;
   ImmSel   <= s_logisimBus14(1 DOWNTO 0);
   MemWrite <= s_logisimNet10;
   MemtoReg <= s_logisimNet15;
   RegWrite <= s_logisimNet9;
   WidthSel <= s_logisimNet17;
   is_jalr  <= s_logisimNet5;

   --------------------------------------------------------------------------------
   -- Here all in-lined components are defined                                   --
   --------------------------------------------------------------------------------

   -- 常量
    s_logisimNet2  <=  '0';


   --------------------------------------------------------------------------------
   -- Here all normal components are defined                                     --
   --------------------------------------------------------------------------------
   GATES_1 : OR_GATE_6_INPUTS
      GENERIC MAP ( BubblesMask => "00"&X"0" )
      PORT MAP ( input1 => s_logisimNet11,
                 input2 => s_logisimNet6,
                 input3 => s_logisimNet0,
                 input4 => s_logisimNet8,
                 input5 => s_logisimNet7,
                 input6 => s_logisimNet5,
                 result => s_logisimNet9 );

   GATES_2 : OR_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet1,
                 input2 => s_logisimNet3,
                 result => s_logisimNet10 );

   GATES_3 : OR_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet11,
                 input2 => s_logisimNet6,
                 result => s_logisimNet15 );

   GATES_4 : OR_GATE_7_INPUTS
      GENERIC MAP ( BubblesMask => "000"&X"0" )
      PORT MAP ( input1 => s_logisimNet11,
                 input2 => s_logisimNet6,
                 input3 => s_logisimNet1,
                 input4 => s_logisimNet3,
                 input5 => s_logisimNet0,
                 input6 => s_logisimNet7,
                 input7 => s_logisimNet5,
                 result => s_logisimNet16 );

   GATES_5 : OR_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet6,
                 input2 => s_logisimNet3,
                 result => s_logisimNet17 );

   GATES_6 : OR_GATE
      GENERIC MAP ( BubblesMask => "00" )
      PORT MAP ( input1 => s_logisimNet1,
                 input2 => s_logisimNet3,
                 result => s_logisimBus14(0) );


   --------------------------------------------------------------------------------
   -- Here all sub-circuits are defined                                          --
   --------------------------------------------------------------------------------

   rvdecoder : minirvDecoder
      PORT MAP ( Instruction => s_logisimBus4(31 DOWNTO 0),
                 is_add      => s_logisimNet8,
                 is_addi     => s_logisimNet0,
                 is_jalr     => s_logisimNet5,
                 is_lbu      => s_logisimNet6,
                 is_lui      => s_logisimNet7,
                 is_lw       => s_logisimNet11,
                 is_sb       => s_logisimNet3,
                 is_sw       => s_logisimNet1 );

END platformIndependent;
