library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity top is
    Port ( reset : in STD_LOGIC;
           clk50 : in STD_LOGIC;
           hsync : out STD_LOGIC;
           vsync : out STD_LOGIC;
           red : out STD_LOGIC_VECTOR(3 downto 0);
           green : out STD_LOGIC_VECTOR(3 downto 0);
           blue : out STD_LOGIC_VECTOR(3 downto 0);
           SPI_DI : in std_logic;
           SPI_DO : out std_logic;
           SPI_CS : out std_logic;
           SPI_CK : out std_logic;
           swiX : in std_logic;
           swiY : in std_logic;
           swiZ : in std_logic;
           hex0top : out std_logic_vector(7 downto 0);
           hex1top : out std_logic_vector(7 downto 0);
           hex2top : out std_logic_vector(7 downto 0);
           hex3top : out std_logic_vector(7 downto 0);
           hex4top : out std_logic_vector(7 downto 0);
           hex5top : out std_logic_vector(7 downto 0);
           shoot : in std_logic
    );
end top;

architecture vhdl of top is
    COMPONENT digit
        PORT(
            val : IN std_logic_vector(3 downto 0);
            posX : IN std_logic_vector(9 downto 0);
            posY : IN std_logic_vector(9 downto 0);
            beamX : IN std_logic_vector(9 downto 0);
            beamY : IN std_logic_vector(9 downto 0);
            beamValid : in std_logic;
            red : IN STD_LOGIC_VECTOR(3 downto 0);
            green : IN STD_LOGIC_VECTOR(3 downto 0);
            blue : IN STD_LOGIC_VECTOR(3 downto 0);
            redOut : OUT STD_LOGIC_VECTOR(3 downto 0);
            greenOut : OUT STD_LOGIC_VECTOR(3 downto 0);
            blueOut : OUT STD_LOGIC_VECTOR(3 downto 0)
        );
    END COMPONENT;

    COMPONENT controlVGA
        PORT(
            clk : in std_logic;
            reset : in std_logic;
            rIn, gIn, bIn : in STD_LOGIC_VECTOR(3 downto 0);
            rOut, gOut, bOut : out STD_LOGIC_VECTOR(3 downto 0);
            beamX, beamY : out std_logic_vector(9 downto 0);
            beamValid : out std_logic;
            hsync : out std_logic;
            vsync : out std_logic
        );
    END COMPONENT;

    -- Composant top_accel
    COMPONENT top_accel
        PORT (
            reset, ck50M : in STD_LOGIC;
            SPI_DI : in std_logic;
            swiX, swiY, swiZ : in std_logic;
            SPI_DO, SPI_CS, SPI_CK : out std_logic;
            resX1, resX2, resY1, resY2 : out std_logic_vector(7 downto 0)
        );
    END COMPONENT;

    Component aff is
        port(
            ch0, ch1, ch2, ch3, ch4, ch5 : IN STD_LOGIC_VECTOR(3 downto 0);
            hex0, hex1, hex2, hex3, hex4, hex5 : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end Component;

    signal rHex, gHex, bHex : STD_LOGIC_VECTOR(3 downto 0);
    signal beamX, beamY : std_logic_vector(9 downto 0);
    signal beamValid : std_logic;
    signal debug, rin, bin, gin : STD_LOGIC_VECTOR(3 downto 0);
    signal resX1, resX2, resY1, resY2 : STD_LOGIC_VECTOR(7 downto 0);
    signal adjX, adjY : integer;
    signal centerX, centerY : unsigned(9 downto 0);
    signal filtX : std_logic_vector(9 downto 0);
    signal filtY : std_logic_vector(9 downto 0);
    signal centerX_s, centerY_s : std_logic_vector(9 downto 0);
    signal muxposX, muxposY : std_logic_vector(9 downto 0);
    signal add, cptpos, mux : std_logic_vector(3 downto 0);
    signal cpt2, mux2, add2 : std_logic_vector(25 downto 0);
    signal comp, comp2 : std_logic;
    signal score, add_score : std_logic_vector(7 downto 0);
    
    signal shoot_prev : std_logic;
    signal shoot_edge : std_logic;
    signal hit_detected : std_logic;
    signal timer_cpt : std_logic_vector(31 downto 0);
    signal timer_sec : std_logic_vector(5 downto 0);
    signal game_over : std_logic;
    signal add_timer : std_logic_vector(31 downto 0);
    signal mux_timer : std_logic_vector(31 downto 0);
    signal comp_timer : std_logic;
    signal add_sec : std_logic_vector(5 downto 0);
    signal mux_sec : std_logic_vector(5 downto 0);
    signal comp_sec : std_logic;
	 signal ch0_reg, ch1_reg : std_logic_vector(3 downto 0);
	 

begin
    -- Timer de jeu (60 secondes)
    add_timer <= std_logic_vector(unsigned(timer_cpt) + 1);
    comp_timer <= '1' when unsigned(timer_cpt) = 50000000 else '0';
    mux_timer <= (others => '0') when comp_timer = '1' or reset = '1' else add_timer;
    timer_cpt <= mux_timer when rising_edge(clk50);
    
    -- Compteur de secondes
    add_sec <= std_logic_vector(unsigned(timer_sec) + 1);
    comp_sec <= '1' when unsigned(timer_sec) >= 60 else '0';
    mux_sec <= (others => '0') when reset = '1' else 
               timer_sec when comp_timer = '0' else
               add_sec when comp_sec = '0' else
               timer_sec;
    timer_sec <= mux_sec when rising_edge(clk50);
    
    -- Game over quand 60 secondes écoulées
    game_over <= comp_sec;

    -- Registres pour l'affichage 7 segments
    ch0_reg <= timer_sec(3 downto 0) when game_over = '0' else score(3 downto 0);
    ch1_reg <= "00" & timer_sec(5 downto 4) when game_over = '0' else score(7 downto 4);

    -- Détection front montant du bouton shoot
    shoot_prev <= shoot when rising_edge(clk50);
    shoot_edge <= '1' when shoot = '1' and shoot_prev = '0' else '0';
    
    -- Détection si la croix est dans le carré cible
    hit_detected <= '1' when (
        unsigned(centerX_s) >= unsigned(muxposX) and 
        unsigned(centerX_s) <= unsigned(muxposX) + 30 and
        unsigned(centerY_s) >= unsigned(muxposY) and 
        unsigned(centerY_s) <= unsigned(muxposY) + 30
    ) else '0';

    -- Compteur de position (change seulement si hit + shoot)
    add <= std_logic_vector(unsigned(cptpos) + 1);
    comp <= '1' when unsigned(cptpos) >= 29 else '0';
    mux <= (others => '0') when comp = '1' or reset = '1' else 
           add when (hit_detected = '1' and shoot_edge = '1' and game_over = '0') else 
           cptpos;
    cptpos <= mux when rising_edge(clk50);
    
    -- Score = nombre de cibles touchées
    add_score <= std_logic_vector(unsigned(score) + 1);
    score <= (others => '0') when reset = '1' else
             add_score when (hit_detected = '1' and shoot_edge = '1' and game_over = '0') and rising_edge(clk50);


    -- Instanciation top_accel
    UUT_accel : top_accel port map (
        reset => reset,
        ck50M => clk50,
        SPI_DI => SPI_DI,
        swiX => swiX,
        swiY => swiY,
        swiZ => swiZ,
        SPI_DO => SPI_DO,
        SPI_CS => SPI_CS,
        SPI_CK => SPI_CK,
        resX1 => resX1,
        resX2 => resX2,
        resY1 => resY1,
        resY2 => resY2
    );

    muxposX <= "0001010110" when unsigned(cptpos)=0 else
               "0010110001" when unsigned(cptpos)=1 else
               "0001011111" when unsigned(cptpos)=2 else
               "0101000100" when unsigned(cptpos)=3 else
               "0001011101" when unsigned(cptpos)=4 else
               "0110001001" when unsigned(cptpos)=5 else
               "0001001000" when unsigned(cptpos)=6 else
               "0111100010" when unsigned(cptpos)=7 else
               "0001110011" when unsigned(cptpos)=8 else
               "0111101011" when unsigned(cptpos)=9 else
               "0001100011" when unsigned(cptpos)=10 else
               "0010010111" when unsigned(cptpos)=11 else
               "0010111010" when unsigned(cptpos)=12 else
               "0101101100" when unsigned(cptpos)=13 else
               "0100111100" when unsigned(cptpos)=14 else
               "0110010001" when unsigned(cptpos)=15 else
               "0111100001" when unsigned(cptpos)=16 else
               "1000100100" when unsigned(cptpos)=17 else
               "0110011011" when unsigned(cptpos)=18 else
               "0110010101" when unsigned(cptpos)=19 else
               "0001100110" when unsigned(cptpos)=20 else
               "0100011000" when unsigned(cptpos)=21 else
               "0011101010" when unsigned(cptpos)=22 else
               "0110110000" when unsigned(cptpos)=23 else
               "0101101000" when unsigned(cptpos)=24 else
               "0010101011" when unsigned(cptpos)=25 else
               "0001110111" when unsigned(cptpos)=26 else
               "0101000010" when unsigned(cptpos)=27 else
               "0101100011" when unsigned(cptpos)=28 else
               "0111101000" when unsigned(cptpos)=29 else
               (others => '0');

    muxposY <= "0011001001" when unsigned(cptpos)=0 else
               "0000101100" when unsigned(cptpos)=1 else
               "0001010110" when unsigned(cptpos)=2 else
               "0010011101" when unsigned(cptpos)=3 else
               "0010111011" when unsigned(cptpos)=4 else
               "0001011001" when unsigned(cptpos)=5 else
               "0010011010" when unsigned(cptpos)=6 else
               "0011101111" when unsigned(cptpos)=7 else
               "0000101001" when unsigned(cptpos)=8 else
               "0001111011" when unsigned(cptpos)=9 else
               "0100100110" when unsigned(cptpos)=10 else
               "0011100000" when unsigned(cptpos)=11 else
               "0011101111" when unsigned(cptpos)=12 else
               "0010110010" when unsigned(cptpos)=13 else
               "0100000000" when unsigned(cptpos)=14 else
               "0100111010" when unsigned(cptpos)=15 else
               "0010011000" when unsigned(cptpos)=16 else
               "0011011110" when unsigned(cptpos)=17 else
               "0001111001" when unsigned(cptpos)=18 else
               "0000111001" when unsigned(cptpos)=19 else
               "0010000010" when unsigned(cptpos)=20 else
               "0010101101" when unsigned(cptpos)=21 else
               "0001100011" when unsigned(cptpos)=22 else
               "0011011010" when unsigned(cptpos)=23 else
               "0001001101" when unsigned(cptpos)=24 else
               "0011011011" when unsigned(cptpos)=25 else
               "0000110001" when unsigned(cptpos)=26 else
               "0100110010" when unsigned(cptpos)=27 else
               "0010010011" when unsigned(cptpos)=28 else
               "0010000011" when unsigned(cptpos)=29 else
               (others => '0');

    -- filtrage
    filtX <= std_logic_vector(- signed((resX2(1 downto 0) & resX1)));
    filtY <= resY2(1 downto 0) & resY1;

    centerX_s <= std_logic_vector(320 + unsigned(filtX));
    centerY_s <= std_logic_vector(240 + unsigned(filtY));

    -- AFFICHAGE (seulement si game pas fini)
    rin <= "1111" when game_over = '0' and (
           unsigned(beamX) >= unsigned(muxposX) and 
           unsigned(beamX) <= unsigned(muxposX) + 30 and 
           unsigned(beamY) >= unsigned(muxposY) and 
           unsigned(beamY) <= unsigned(muxposY) + 30
           ) else (others => '0');

    bin <= "1111" when game_over = '0' and (
           (unsigned(beamX) >= unsigned(centerX_s) - 10 and 
            unsigned(beamX) <= unsigned(centerX_s) + 10 and 
            unsigned(beamY) = unsigned(centerY_s)) or
           (unsigned(beamY) >= unsigned(centerY_s) - 10 and 
            unsigned(beamY) <= unsigned(centerY_s) + 10 and 
            unsigned(beamX) = unsigned(centerX_s))
           ) else (others => '0');

    gin <= "1111" when game_over = '0' and (
           (unsigned(beamX) >= unsigned(centerX_s) - 10 and 
            unsigned(beamX) <= unsigned(centerX_s) + 10 and 
            unsigned(beamY) = unsigned(centerY_s)) or
           (unsigned(beamY) >= unsigned(centerY_s) - 10 and 
            unsigned(beamY) <= unsigned(centerY_s) + 10 and 
            unsigned(beamX) = unsigned(centerX_s))
           ) else 
           "1111" when game_over = '0' and (
           unsigned(beamY) >= 460 and 
           unsigned(beamY) <= 480
           ) and shoot = '0' else (others => '0');

    -- Instanciation du digit (VGA)
    iDigit: digit PORT MAP (
        val => "1011",
        posX => "0001100100",
        posY => "0001100100",
        red => "1111",
        green => "1111",
        blue => "1111",
        beamX => beamX,
        beamY => beamY,
        beamValid => beamValid,
        redOut => rHex,
        greenOut => gHex,
        blueOut => bHex
    );

    -- Instanciation contrôle VGA
    iCtlVga: controlVGA PORT MAP (
        clk => clk50,
        reset => reset,
        rIn => rin,
        gIn => gin,
        bIn => bin,
        beamX => beamX,
        beamY => beamY,
        beamValid => beamValid,
        rOut => red,
        gOut => green,
        bOut => blue,
        hsync => hsync,
        vsync => vsync
    );

    -- Affichage 7 segments: Timer pendant le jeu, Score à la fin
    iaff : aff port map(
        hex0 => hex0top,
        hex1 => hex1top,
        hex2 => hex2top,
        hex3 => hex3top,
        hex4 => hex4top,
        hex5 => hex5top,
        ch0 => ch0_reg,
        ch1 => ch1_reg,
        ch2 => (others => '0'),
        ch3 => (others => '0'),
        ch4 => (others => '0'),
        ch5 => (others => '0')
    );

end vhdl;