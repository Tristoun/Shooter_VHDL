library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity top_accel is
    Port (
		reset, ck50M : in STD_LOGIC;
		SPI_DI : in std_logic;
	   	swiX, swiY, swiZ : in STD_LOGIC;
		SPI_DO, SPI_CS, SPI_CK : out std_logic; 
		
		resX1, resX2 : out std_logic_vector(7 downto 0);
		resY1, resY2 : out std_logic_vector(7 downto 0)
		);

end top_accel;

architecture vhdl of top_accel is
	
	-- SPI (accelerometer) driver
	Component accelero is
    Port (
		reset, ck50M : in STD_LOGIC;
		start : in std_logic;
		ready : out std_logic;
		Address, wValue : in STD_LOGIC_VECTOR(7 downto 0);
		result_reg : inout STD_LOGIC_VECTOR(7 downto 0);
		SPI_DI : in std_logic;
		SPI_DO, SPI_CS, SPI_CK : out std_logic );
	end Component; 

	
	-- accelero SPI Interface signals
	signal start, ready : std_logic;
	signal address, result, wvalue : std_logic_vector(7 downto 0);

		
	-- save registers for Accelerometer for X
	signal reg0, reg0_mux, reg1, reg1_mux, reg2, reg2_mux : std_logic_vector(7 downto 0);
	-- FSM Signals
	type state is (
		ST01, WST01, ST02, WST02, ST03, WST03, ST04, WST04, ST05, WST05, ST06, WST06, ST07, WST07, ST08, WST08 --to complete
	);
	signal currentState, nextState : state;


begin


	
	-- instanciate SPI Driver
	iacc : accelero port map (
		reset => reset,
		ck50M => ck50M,
		start => start,
		ready => ready,
		address => address,
		wvalue => wvalue,
		result_reg => result,
		SPI_DI => SPI_DI,
		SPI_DO => SPI_DO,
		SPI_CS => SPI_CS,
		SPI_CK => SPI_CK
	);
	
	--===========================
	-- TODO: PUT YOUR FSM HERE!!!
	--===========================
	
	fsm : process (ready, currentState, reg0, reg1, reg2, result) -- todo 
	begin
		--init 
		nextState <= currentState;
		reg0_mux <= reg0;
		reg1_mux <= reg1;
		reg2_mux <= reg2;
		start <= '0';
		address <= "00000000"; -- 8 bit
		wvalue <= "00000000"; -- 8 bit

		-- evaluation nextState
		case currentState is 
			-- Phase d'initialisation
			when ST01 =>
				-- Action
				address <= X"31";
				start <= '1';
				-- transition
				nextState <= WST01;
			when WST01 =>
				if(ready = '1') then nextState <= ST02; end if;
			
			
			when ST02 =>
				-- Action
				address <= X"2D";
				start <= '1';
				wvalue <= X"08";
				-- transition
				nextState <= WST02;
			when WST02 =>
				if(ready = '1') then nextState <= ST03; end if;

			
			when ST03 => -- Lecteur de valeur X
				-- Action
				address <= X"B2";
				start <= '1';
				-- transition
				nextState <= WST03;
			
			when WST03 =>
				if(ready = '1') then resX1 <= result; end if;
				if(ready = '1') then reg0_mux <= result; end if;
				if(ready = '1') then nextState <= ST04; end if;

			when ST04 =>
				-- Action
				address <= X"B3";
				start <= '1';
				-- transition
				nextState <= WST04;
			
			when WST04 =>
				if(ready = '1') then resX2 <= result; end if;
				if(ready = '1') then reg1_mux <= result; end if;
				if(ready = '1') then nextState <= ST05; end if;

			when ST05 =>
				-- Action
				address <= X"80";
				start <= '1';
				-- transition
				nextState <= WST05;
			when WST05 =>
				if(ready = '1') then reg2_mux <= result; end if;
				if (ready = '1') then nextState <= ST06; end if;


			when ST06 => -- Lecteur de valeur Y
				-- Action
				address <= X"B4";
				start <= '1';
				-- transition
				nextState <= WST06;
			when WST06 =>
				if(ready = '1') then resY1 <= result; end if;
				if(ready = '1') then nextState <= ST07; end if;

			when ST07 =>
				-- Action
				address <= X"B5";
				start <= '1';
				-- transition
				nextState <= WST07;
			when WST07 =>
				if(ready = '1') then resY2 <= result; end if;
				if(ready = '1') then nextState <= ST08; end if;

			when ST08 =>
				-- Action
				address <= X"80";
				start <= '1';
				-- transition
				nextState <= WST08;
			when WST08 =>
				if(ready = '1') then reg2_mux <= result; end if;
				if(ready = '1') then nextState <= ST03; end if;

			
		end case;
	end process;
	
		-- mis a jour en dataFlow 
	currentState <= ST01 when reset = '1' else 
						nextState when rising_edge(ck50M);


	

	-- Register managment (regX_mux handled by FSM)
	reg0 <= (others=>'0') when reset='1' else reg0_mux when rising_edge(ck50M);
	reg1 <= (others=>'0') when reset='1' else reg1_mux when rising_edge(ck50M);
	reg2 <= (others=>'0') when reset='1' else reg2_mux when rising_edge(ck50M);


end vhdl;