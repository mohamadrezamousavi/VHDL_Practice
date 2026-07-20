library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;



use work.seven_segment_package.all;

entity seven_segment is
port (
    input_digit     : in unsigned(3 downto 0);
    output_segments : out std_logic_vector(6 downto 0)
);
end;

architecture rtl of seven_segment is

begin

    output_segments <= seven_segment_from_unsigned(input_digit);

end architecture;