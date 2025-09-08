library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;
entity Modded_ALU is
port( Clk : in std_logic; -- input clock signal
	A,B : in unsigned(7 downto 0); -- 8-bit stuent id from latches
	OP : in unsigned(15 downto 0); -- 16-bit selector for opertion from decoder
	Neg : out std_logic; -- set -ve bit output
	R1 : out unsigned(3 downto 0); -- owder 4bits of 8bit result: output
	R2 : out unsigned(3 downto 0)); --higher 4 bits of 8bit result output
end Modded_ALU;

architecture calcultion of Modded_ALU is
signal Reg1,Reg2,Result : unsigned(7 downto 0):=(others => '0');
signal Reg4 : unsigned(0 to 7);
begin
	Reg1 <= A; --temp store A in Reg1 local variable
	Reg2 <= B; --temp store B in Reg2 local variable
	process(Clk, OP)
	begin
		if(rising_edge(Clk))THEN -- calcultions @positive edge og clk cycle
			case OP is
				WHEN "0000000000000001" =>
				--add Reg1 and Reg2
				Result <= Reg1 ror 4;
				Neg <= '0';
				
				WHEN "0000000000000010" =>
				--subtract(neg bit set if needed)
				Result <= (Reg1 XOR Reg2);
				
				WHEN "0000000000000100" =>
				Result(7) <= Reg2(0);
				Result(6) <= Reg2(1);
				Result(5) <= Reg2(2);
				Result(4) <= Reg2(3);
				Result(3) <= Reg2(4);
				Result(2) <= Reg2(5);
				Result(1) <= Reg2(6);
				Result(0) <= Reg2(7);
				
				WHEN "0000000000001000" =>
				Result <= (Reg1 + Reg2) - "00000010";
				
				WHEN "0000000000010000" =>
				Result <= Reg2 rol 2;
				
				WHEN "0000000000100000" =>
				Result(7) <= Reg2(7);
				Result(6) <= Not Reg2(6);
				Result(5) <= Reg2(5);
				Result(4) <= Not Reg2(4);
				Result(3) <= Reg2(3);
				Result(2) <= Not Reg2(2);
				Result(1) <= Reg2(1);
				Result(0) <= Not Reg2(0);
				
				WHEN "0000000001000000" =>
				Result(7 downto 4) <= Reg2(7 downto 4);
				Result(3 downto 0) <= Reg1(3 downto 0);
				
				WHEN "0000000010000000" =>
				Result <= Reg2 srl 2;
				
				WHEN "0000000100000000" =>
				Result(7 downto 4) <= Reg1(7 downto 4);
				Result(3 downto 0) <= NOT Reg1(3 downto 0);
				
				
				WHEN OTHERS =>
				Result <= "00000000";
			end case;
		end if;
	end process;
R1 <= Result(3 downto 0); --split the 8bits into two 4 bits for sseg
R2 <= Result(7 downto 4);
end calcultion;

