-- ============================================================================
-- File        : 00_seven_segment_package.vhd
-- Author      : Mohammadreza Mousavi
-- Created     : 2026-07-10
-- Description : Seven-segment decoder package providing reusable functions for
--               converting decimal digits to 7-segment display patterns.
-- ============================================================================

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package seven_segment_package is --package declaration
    subtype seven_seg_t is std_logic_vector(6 downto 0);
    function seven_segment_from_unsigned(digit:unsigned(3 downto 0))
     return seven_seg_t; 
end package;

package body seven_segment_package is --package body
    function seven_segment_from_unsigned(digit:unsigned(3 downto 0))
     return seven_seg_t is
    begin
        case to_integer(digit) is    --bit order is for gfedcba and active high
            when 0      => return "0111111";
            when 1      => return "0000110";
            when 2      => return "1011011";
            when 3      => return "1001111";
            when 4      => return "1100110";
            when 5      => return "1101101";
            when 6      => return "1111101";
            when 7      => return "0000111";
            when 8      => return "1111111";
            when 9      => return "1101111";
            when others => return "0000000";
        end case;
    end function;
end package body; 
