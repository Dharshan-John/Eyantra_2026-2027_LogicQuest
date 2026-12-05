// Logic Quest Bot : Task 1A : PWM Generator
/*
Instructions
-------------------
Students are not allowed to make any changes in the Module declaration.
This file is used to design a module which will scale down the clk_5MHz Clock Frequency to 500Hz and perform Pulse Width Modulation on it.

Recommended Quartus Version : 20.1
The submitted project file must be 20.1 compatible as the evaluation will be done on Quartus Prime Lite 20.1.

Warning: The error due to compatibility will not be entertained.
-------------------
*/

//PWM Generator
//Inputs : clk_5MHz, pulse_width
//Output : clk_500Hz, pwm_signal

module pwm_generator(
    input clk_5MHz,
    input reset_n,
    input [4:0] pulse_width,
    output reg clk_500Hz, pwm_signal
);

//////////////////DO NOT MAKE ANY CHANGES ABOVE THIS LINE //////////////////

/*
 add your code here 
 */
 reg [13:0] counter_pwm = 13'd0;
 reg [12:0]counter_clk = 13'd0;
 wire [14:0]duty_threshold;
 assign duty_threshold = (pulse_width * 500);
 
 always @(posedge clk_5MHz or negedge reset_n) begin
	if(!reset_n) begin
		clk_500Hz <= 1'b0;
		pwm_signal <= 1'b0;
		counter_pwm <= 14'd0;
		counter_clk <= 13'd4999;
	end
	
	else begin
		if(counter_pwm < duty_threshold) begin
			pwm_signal <= 1'b1;
		end
	
		else begin
			pwm_signal <= 1'b0;
		end
		
		if(counter_pwm == 14'd9999) begin
			counter_pwm <= 14'd0;
		end
		
		else begin
			counter_pwm <= counter_pwm + 14'd1;
		end	
	
		if(counter_clk == 13'd4999) begin
			clk_500Hz <= ~clk_500Hz;
			counter_clk <= 13'd0;
		end
	
		else begin
			counter_clk <= counter_clk + 13'd1;
		end
	end
end	
 
//////////////////DO NOT MAKE ANY CHANGES BELOW THIS LINE//////////////////

endmodule

