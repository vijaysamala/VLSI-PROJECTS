//SMART TRAFFIC LIGHT CONTROLLER

module Traffic_rtl(
//inputs 
    input clk,
    input reset,
    input Emergency_NS,
    input Emergency_EW,
    input vehicle_NS,
    input vehicle_EW,
    input Ped_request,
    input green_done,
    input yellow_done,
    input red_done,
    input ped_done,
//outputs
    output reg NS_green,
    output reg NS_yellow,
    output reg NS_red,
    output reg EW_green,
    output reg EW_yellow,
    output reg EW_red,
    output reg PED_walk
    );
//parameters using one-hot encoding
    parameter S0 = 6'b000001,
              S1 = 6'b000010,
              S2 = 6'b000100,
              S3 = 6'b001000,
              S4 = 6'b010000,
              S5 = 6'b100000;
//Next state logic - (combinational)
    reg [5:0] state;
    reg [5:0] next_state;
              
        always @(*)
             begin 
                case(state)
                        S0 : begin  // NS - Green , EW - Red
                               if(Emergency_NS)  //stay here until emergency signal turned off
                                  next_state = S0;
                               else if(Emergency_EW) //Immidietly switch to yellow
                                  next_state = S1;
                               else if(green_done || !vehicle_NS) //NS Green
                                  next_state = S1;
                                else 
                                  next_state = S0;
                             end 
                        S1 : begin // NS - Yellow , EW - Red
                               if(yellow_done || !vehicle_NS) //NS Yellow
                                  next_state = S2;
                                else 
                                  next_state = S1;
                             end
                        S2 : begin // NS - Red , EW - Red
                               if(Ped_request) 
                                    begin 
                                     if(ped_done)
                                       next_state = S3;
                                     else 
                                       next_state = S2;
                                    end                                  
                                else 
                                    begin 
                                     if(red_done || !vehicle_NS) //NS Red
                                       next_state = S3;
                                     else  
                                       next_state = S2;
                                    end 
                            end    
                        S3 : begin // NS - Red , EW - Green
                               if(Emergency_EW)  //stay here until emergency signal turned off
                                  next_state = S3;
                               else if(Emergency_NS) //Immidietly switch to yellow
                                  next_state = S4;
                               else if(green_done || !vehicle_NS) //EW Green
                                  next_state = S4;
                                else 
                                  next_state = S3;
                             end
                        S4 : begin // NS - Red , EW - Yellow
                               if(yellow_done || !vehicle_EW) //Ew Yellow
                                  next_state = S5;
                                else 
                                  next_state = S4;
                             end
                        S5 : begin // NS - Red , EW - Red
                               if(Ped_request ) 
                                    begin 
                                     if(ped_done)
                                       next_state = S0;
                                     else 
                                       next_state = S5;
                                    end                                  
                                else 
                                    begin 
                                     if(red_done || !vehicle_EW) //EW Red
                                       next_state = S0;
                                     else  
                                       next_state = S5;
                                    end 
                            end   
                        default : begin                                    
                                      next_state = S0;                                   
                                   end    
                endcase               
                        
             end  

// State register 
        always @(posedge clk , posedge reset)
          begin 
            if(reset)
              state <= S0;
            else 
              state <= next_state;
          end 
//output logic 
        always @(*)
          begin
            NS_green = 0;
            NS_yellow = 0;
            NS_red = 0;
            EW_green = 0;
            EW_yellow = 0;
            EW_red = 0;
            PED_walk = 0;
            
            case(state)

               S0 : begin 
                      NS_green = 1'b1;
                      EW_red = 1'b1;
                      NS_red = 0;
                      EW_green = 0;
                      EW_yellow = 0;
                      EW_red = 0;
                      PED_walk = 0;
                    end 
               S1 : begin 
                      NS_green = 0;
                      NS_yellow = 1'b1;
                      NS_red = 0;
                      EW_green = 0;
                      EW_yellow = 0;
                      EW_red = 1'b1;
                      PED_walk = 0;
                    end 
               S2 : begin 
                      NS_green = 0;
                      NS_yellow = 0;
                      NS_red = 1'b1;
                      EW_green = 0;
                      EW_yellow = 0;
                      EW_red = 1'b1;
                      PED_walk = 0;
                    end 
               S3 : begin 
                      NS_green = 0;
                      NS_yellow = 0;
                      NS_red = 1'b1;
                      EW_green = 1'b1;
                      EW_yellow = 0;
                      EW_red = 0;
                      PED_walk = 0;
                    end 
               S4 : begin 
                      NS_green = 0;
                      NS_yellow = 0;
                      NS_red = 1'b1;
                      EW_green = 0;
                      EW_yellow = 1'b1;
                      EW_red = 0;
                      PED_walk = 0;
                    end 
               S5 : begin 
                      NS_green = 0;
                      NS_yellow = 0;
                      NS_red = 1'b1;
                      EW_green = 0;
                      EW_yellow = 0;
                      EW_red = 1'b1;
                      PED_walk = 0;
                    end 
               default : begin 
                      NS_green = 1'b1;
                      EW_red = 1'b1;
                      NS_red = 0;
                      EW_green = 0;
                      EW_yellow = 0;
                      EW_red = 0;
                      PED_walk = 0;

                     end 
            endcase
          end 
                              
endmodule