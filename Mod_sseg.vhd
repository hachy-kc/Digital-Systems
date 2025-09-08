LIBRARY ieee;
USE ieee.std_logic_1164.all;

Entity Mod_sseg IS 
PORT(
	bcd: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
	Cout: IN  STD_LOGIC;
	leds: OUT  STD_LOGIC_VECTOR(0 TO 6);
	negleds: OUT STD_LOGIC_VECTOR(0 TO 6));
END Mod_sseg;

ARCHITECTURE Behaviour OF Mod_sseg IS
BEGIN
	PROCESS(bcd)
	BEGIN
		CASE bcd IS 				-- abcdefg
			WHEN "0000" => leds <= "0010101"; --n
			WHEN "0001" => leds <= "0110000"; --1
			WHEN "0010" => leds <= "1101101"; --2
			WHEN "0011" => leds <= "1111001"; --3
			WHEN "0100" => leds <= "0110011"; --4
			WHEN "0101" => leds <= "1011011"; --5
			WHEN "0110" => leds <= "1011111"; --6
			WHEN "0111" => leds <= "1110000"; --7		
			WHEN "1000" => leds <= "1111111"; --8
			WHEN "1001" => leds <= "1110011"; --9
			
			WHEN "1010" => leds <= "1110111"; --A
			WHEN "1011" => leds <= "0011111"; --b
			WHEN "1100" => leds <= "1001110"; --C
			WHEN "1101" => leds <= "0111101"; --d
			WHEN "1110" => leds <= "1001111"; --E
			WHEN "1111" => leds <= "0111011"; --y
			
			WHEN OTHERS => leds <= "-------";
		END CASE;
	END PROCESS;
	PROCESS(Cout)
	BEGIN 
		CASE Cout IS
			WHEN	'0' => negleds <= "0000000";
			WHEN  '1' => negleds <= "0000001";
		END CASE;
	END PROCESS;
END Behaviour;
