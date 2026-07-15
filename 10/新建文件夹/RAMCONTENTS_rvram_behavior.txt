--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : 9                                                            ==
--== Component : RAMCONTENTS_rvram                                            ==
--==                                                                          ==
--==============================================================================

ARCHITECTURE platformIndependent OF RAMCONTENTS_rvram IS 

--------------------------------------------------------------------------------
-- Here all private types are defined                                         --
--------------------------------------------------------------------------------
   TYPE byteArray IS ARRAY ( 16777216 DOWNTO 0 ) OF std_logic_vector( 7 DOWNTO 0);

--------------------------------------------------------------------------------
-- All used signals are defined here                                          --
--------------------------------------------------------------------------------
   SIGNAL s_byteEnable0      : std_logic;
   SIGNAL s_byteEnable1      : std_logic;
   SIGNAL s_byteEnable2      : std_logic;
   SIGNAL s_byteEnable3      : std_logic;
   SIGNAL s_byteEnableReg    : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_byteMem0Contents : byteArray;
   SIGNAL s_byteMem1Contents : byteArray;
   SIGNAL s_byteMem2Contents : byteArray;
   SIGNAL s_byteMem3Contents : byteArray;
   SIGNAL s_dataInReg        : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_dataOutReg       : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_oeReg            : std_logic;
   SIGNAL s_ramAddress       : std_logic_vector( 23 DOWNTO 0 );
   SIGNAL s_ramDataOut       : std_logic_vector( 31 DOWNTO 0 );
   SIGNAL s_readAddressReg   : std_logic_vector( 23 DOWNTO 0 );
   SIGNAL s_tickDelayLine    : std_logic_vector( 2 DOWNTO 0 );
   SIGNAL s_we0              : std_logic;
   SIGNAL s_we1              : std_logic;
   SIGNAL s_we2              : std_logic;
   SIGNAL s_we3              : std_logic;
   SIGNAL s_weReg            : std_logic;
   SIGNAL s_writeAddressReg  : std_logic_vector( 23 DOWNTO 0 );

BEGIN

   --------------------------------------------------------------------------------
   -- The control signals are defined here                                       --
   --------------------------------------------------------------------------------
   s_byteEnable0 <= s_byteEnableReg(0) AND s_tickDelayLine(2) AND s_oeReg;
   s_we0         <= s_byteEnableReg(0) AND s_tickDelayLine(2) AND s_weReg;
   s_byteEnable1 <= s_byteEnableReg(1) AND s_tickDelayLine(2) AND s_oeReg;
   s_we1         <= s_byteEnableReg(1) AND s_tickDelayLine(2) AND s_weReg;
   s_byteEnable2 <= s_byteEnableReg(2) AND s_tickDelayLine(2) AND s_oeReg;
   s_we2         <= s_byteEnableReg(2) AND s_tickDelayLine(2) AND s_weReg;
   s_byteEnable3 <= s_byteEnableReg(3) AND s_tickDelayLine(2) AND s_oeReg;
   s_we3         <= s_byteEnableReg(3) AND s_tickDelayLine(2) AND s_weReg;

   --------------------------------------------------------------------------------
   -- The input registers are defined here                                       --
   --------------------------------------------------------------------------------
   inputRegs : PROCESS(clock, tick, address, dataIn, we, oe) IS
   BEGIN
      IF (rising_edge(clock)) THEN
         IF (s_tickDelayLine(0) = '1') THEN
            s_readAddressReg  <= address;
         END IF;
           IF (tick = '1') THEN
             s_dataInReg       <= dataIn;
             s_writeAddressReg <= address;
             s_weReg           <= we;
             s_oeReg           <= oe;
            s_byteEnableReg(0) <= byteEnable0;
            s_byteEnableReg(1) <= byteEnable1;
            s_byteEnableReg(2) <= byteEnable2;
            s_byteEnableReg(3) <= byteEnable3;
         END IF;
      END IF;
   END PROCESS inputRegs;

   tickPipeReg : PROCESS(clock) IS
   BEGIN
      IF (rising_edge(clock)) THEN
          s_tickDelayLine(0)          <= tick;
          s_tickDelayLine(2 DOWNTO 1) <= s_tickDelayLine(1 DOWNTO 0);
      END IF;
   END PROCESS tickPipeReg;

   --------------------------------------------------------------------------------
   -- The actual memorie(s) is(are) defined here                                 --
   --------------------------------------------------------------------------------
   s_ramAddress <= s_writeAddressReg WHEN s_tickDelayLine(2) = '1' ELSE s_readAddressReg;

   mem0 : PROCESS(clock, s_we0, s_dataInReg, s_ramAddress) IS
   BEGIN
      IF (rising_edge(clock)) THEN
         IF (s_we0 = '1') THEN
            s_byteMem0Contents(to_integer(unsigned(s_ramAddress))) <= s_dataInReg(7 DOWNTO 0);
         END IF;
         s_ramDataOut(7 DOWNTO 0) <= s_byteMem0Contents(to_integer(unsigned(s_ramAddress)));
      END IF;
   END PROCESS mem0;

   mem1 : PROCESS(clock, s_we1, s_dataInReg, s_ramAddress) IS
   BEGIN
      IF (rising_edge(clock)) THEN
         IF (s_we1 = '1') THEN
            s_byteMem1Contents(to_integer(unsigned(s_ramAddress))) <= s_dataInReg(15 DOWNTO 8);
         END IF;
         s_ramDataOut(15 DOWNTO 8) <= s_byteMem1Contents(to_integer(unsigned(s_ramAddress)));
      END IF;
   END PROCESS mem1;

   mem2 : PROCESS(clock, s_we2, s_dataInReg, s_ramAddress) IS
   BEGIN
      IF (rising_edge(clock)) THEN
         IF (s_we2 = '1') THEN
            s_byteMem2Contents(to_integer(unsigned(s_ramAddress))) <= s_dataInReg(23 DOWNTO 16);
         END IF;
         s_ramDataOut(23 DOWNTO 16) <= s_byteMem2Contents(to_integer(unsigned(s_ramAddress)));
      END IF;
   END PROCESS mem2;

   mem3 : PROCESS(clock, s_we3, s_dataInReg, s_ramAddress) IS
   BEGIN
      IF (rising_edge(clock)) THEN
         IF (s_we3 = '1') THEN
            s_byteMem3Contents(to_integer(unsigned(s_ramAddress))) <= s_dataInReg(31 DOWNTO 24);
         END IF;
         s_ramDataOut(31 DOWNTO 24) <= s_byteMem3Contents(to_integer(unsigned(s_ramAddress)));
      END IF;
   END PROCESS mem3;


   --------------------------------------------------------------------------------
   -- The output register is defined here                                        --
   --------------------------------------------------------------------------------
   res0 : PROCESS(clock, s_byteEnable0, s_ramDataOut) IS
   BEGIN
      IF (rising_edge(clock) THEN
         IF (s_byteEnable0 = '1') THEN
            dataOut(7 DOWNTO 0) <= s_ramDataOut(7 DOWNTO 0);
         END IF;
      END IF;
   END PROCESS res0;
   res1 : PROCESS(clock, s_byteEnable1, s_ramDataOut) IS
   BEGIN
      IF (rising_edge(clock) THEN
         IF (s_byteEnable1 = '1') THEN
            dataOut(15 DOWNTO 8) <= s_ramDataOut(15 DOWNTO 8);
         END IF;
      END IF;
   END PROCESS res1;
   res2 : PROCESS(clock, s_byteEnable2, s_ramDataOut) IS
   BEGIN
      IF (rising_edge(clock) THEN
         IF (s_byteEnable2 = '1') THEN
            dataOut(23 DOWNTO 16) <= s_ramDataOut(23 DOWNTO 16);
         END IF;
      END IF;
   END PROCESS res2;
   res3 : PROCESS(clock, s_byteEnable3, s_ramDataOut) IS
   BEGIN
      IF (rising_edge(clock) THEN
         IF (s_byteEnable3 = '1') THEN
            dataOut(31 DOWNTO 24) <= s_ramDataOut(31 DOWNTO 24);
         END IF;
      END IF;
   END PROCESS res3;

END platformIndependent;
