library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;
entity Mod_CU is
port( Clk : in std_logic; -- input clock signal
	A,B : in unsigned(7 downto 0); -- 8-bit stuent id from latches
	student_id : in unsigned(3 downto 0); -- 4-bit stuent if from fsm
	OP : in unsigned(15 downto 0); -- 16-bit selector for opertion from decoder
	Neg : out std_logic; -- set -ve bit output
	R : out unsigned(3 downto 0)); -- owder 4bits of 8bit result: output
end Mod_CU;

architecture calcultion of Mod_CU is
signal Reg1,Reg2,Result : unsigned(7 downto 0):=(others => '0');
signal Reg4 : unsigned(0 to 7);
begin
	Reg1 <= A; --temp store A in Reg1 local variable
	Reg2 <= B; --temp store B in Reg2 local variable
	process(Clk, OP)
	begin
		if(falling_edge(Clk))THEN -- calcultions @positive edge og clk cycle
			case OP is
				WHEN "0000000000000001" =>
				if (Reg2(7 downto 4) > student_id) then
					Result <= "11111111";
				elsif (Reg2(3 downto 0) > student_id) then
					Result <= "11111111";
				else
					Result <= "00000000";
				end if;
				
				WHEN "0000000000000010" =>
				if (Reg2(7 downto 4) > student_id) then
					Result <= "11111111";
				elsif (Reg2(3 downto 0) > student_id) then
					Result <= "11111111";
				else
					Result <= "00000000";
				end if;
				
				WHEN "0000000000000100" =>
				if (Reg2(7 downto 4) > student_id) then
					Result <= "11111111";
				elsif (Reg2(3 downto 0) > student_id) then
					Result <= "11111111";
				else
					Result <= "00000000";
				end if;
				
				WHEN "0000000000001000" =>
				if (Reg2(7 downto 4) > student_id) then
					Result <= "11111111";
				elsif (Reg2(3 downto 0) > student_id) then
					Result <= "11111111";
				else
					Result <= "00000000";
				end if;
				
				WHEN "0000000000010000" =>
				if (Reg2(7 downto 4) > student_id) then
					Result <= "11111111";
				elsif (Reg2(3 downto 0) > student_id) then
					Result <= "11111111";
				else
					Result <= "00000000";
				end if;
				
				WHEN "0000000000100000" =>
				if (Reg2(7 downto 4) > student_id) then
					Result <= "11111111";
				elsif (Reg2(3 downto 0) > student_id) then
					Result <= "11111111";
				else
					Result <= "00000000";
				end if;
				
				WHEN "0000000001000000" =>
				if (Reg2(7 downto 4) > student_id) then
					Result <= "11111111";
				elsif (Reg2(3 downto 0) > student_id) then
					Result <= "11111111";
				else
					Result <= "00000000";
				end if;
				
				WHEN "0000000010000000" =>
				if (Reg2(7 downto 4) > student_id) then
					Result <= "11111111";
				elsif (Reg2(3 downto 0) > student_id) then
					Result <= "11111111";
				else
					Result <= "00000000";
				end if;
				
				WHEN "0000000100000000" =>
				if (Reg2(7 downto 4) > student_id) then
					Result <= "11111111";
				elsif (Reg2(3 downto 0) > student_id) then
					Result <= "11111111";
				else
					Result <= "00000000";
				end if;
				
				WHEN OTHERS =>
				Result <= "00001110";
			end case;
		end if;
	end process;
R <= Result(3 downto 0); --split the 8bits into 4 bits for sseg and discarded other half
end calcultion;

