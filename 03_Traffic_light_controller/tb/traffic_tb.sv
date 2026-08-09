\\ SMART TRAFFIC LIGHT CONTROLLER Testbench

module Traffic_tb;
   //INPUTS 
    logic clk;
    logic reset;
    logic Emergency_NS;
    logic Emergency_EW;
    logic vehicle_NS;
    logic vehicle_EW;
    logic Ped_request;
    logic green_done;
    logic yellow_done;
    logic red_done;
    logic ped_done;
    
    //OUTPUTS
    logic NS_green;
    logic NS_yellow;
    logic NS_red;
    logic EW_green;
    logic EW_yellow;
    logic EW_red;
    logic PED_walk;

    //MODULE INSTANTIATION

    Traffic_rtl dut ( 
         .clk(clk),
         .reset(reset),
         .Emergency_NS(Emergency_NS),
         .Emergency_EW(Emergency_EW),
         .vehicle_NS(vehicle_NS),
         .vehicle_EW(vehicle_EW),
         .Ped_request(Ped_request),
         .green_done(green_done),
         .yellow_done(yellow_done),
         .red_done(red_done),
         .ped_done(ped_done),
            
         .NS_green(NS_green),
         .NS_yellow(NS_yellow),
         .NS_red(NS_red),
         .EW_green(EW_green),
         .EW_yellow(EW_yellow),
         .EW_red(EW_red),
         .PED_walk(PED_walk)
    );

    //CLOCK GENERATION

    initial 
      begin 
        clk = 0;
        forever #5 clk = ~clk;
      end 

    //TASK METHODS
        task reset_dut();
            begin 
                reset = 1;
                repeat(2) @(posedge clk);
                reset = 0;
            end 
        endtask

        task normal_operation();
            begin 
                vehicle_NS = 1;
                vehicle_EW = 1;
                Ped_request = 0;
                Emergency_NS = 0;
                Emergency_EW = 0;
            end 
        endtask

        task normal_operation_2();
            begin 
                vehicle_NS = 1;
                vehicle_EW = 0;
                Ped_request = 0;
                Emergency_NS = 0;
                Emergency_EW = 0;
            end 
        endtask
        
        task normal_operation_3();
            begin 
                vehicle_NS = 0;
                vehicle_EW = 1;
                Ped_request = 0;
                Emergency_NS = 0;
                Emergency_EW = 0;
            end 
        endtask

        task Emergency_EW_test();
            begin 
                Emergency_EW = 1;
                @(posedge clk);
                Emergency_EW = 0;
            end 
        endtask

         task Emergency_NS_test();
            begin 
                Emergency_NS = 1;
                @(posedge clk);
                Emergency_NS = 0;
            end 
        endtask
        task green_done_test();
            begin
                green_done = 1;
                @(posedge clk);
                green_done = 0;
            end
        endtask
        task yellow_done_test();
            begin
                yellow_done = 1;
                @(posedge clk);
                yellow_done = 0;
            end
        endtask
        task red_done_test();
            begin
                red_done = 1;
                @(posedge clk);
                red_done = 0;
            end
        endtask
        task ped_request_test();
             begin
                Ped_request = 1;
                ped_done = 0;

               repeat(2) @(posedge clk);

                ped_done = 1;
                 @(posedge clk);

                ped_done = 0;
                Ped_request = 0;
            end
        endtask 

              //==================================================
    // MONITOR
    //==================================================
    initial begin

        $monitor(
            "TIME=%0t | RESET=%b | NS_G=%b NS_Y=%b NS_R=%b | EW_G=%b EW_Y=%b EW_R=%b | PED_WALK=%b | EM_NS=%b EM_EW=%b | VEH_NS=%b VEH_EW=%b | PED_REQ=%b",
            $time,
            reset,
            NS_green,
            NS_yellow,
            NS_red,
            EW_green,
            EW_yellow,
            EW_red,
            PED_walk,
            Emergency_NS,
            Emergency_EW,
            vehicle_NS,
            vehicle_EW,
            Ped_request
        );

    end


    //==================================================
    // WAVEFORM
    //==================================================
    initial begin

        $dumpfile("traffic.vcd");
        $dumpvars(0, Traffic_tb);

    end


    //==================================================
    // MAIN TEST
    //==================================================
    initial begin

        // Initial values
        reset         = 0;

        Emergency_NS  = 0;
        Emergency_EW  = 0;

        vehicle_NS    = 0;
        vehicle_EW    = 0;

        Ped_request   = 0;

        green_done    = 0;
        yellow_done   = 0;
        red_done      = 0;
        ped_done      = 0;


        //==============================================
        // TEST 1: RESET
        //==============================================
        $display("\n===== TEST 1: RESET =====");

        reset_dut();


        //==============================================
        // TEST 2: NORMAL OPERATION
        //==============================================
        $display("\n===== TEST 2: NORMAL OPERATION =====");

        normal_operation();

        repeat(3) @(posedge clk);


        //==============================================
        // S0 -> S1
        //==============================================
        $display("\n===== TEST 3: GREEN DONE =====");

        green_done_test();


        //==============================================
        // S1 -> S2
        //==============================================
        $display("\n===== TEST 4: YELLOW DONE =====");

        yellow_done_test();


        //==============================================
        // S2 -> S3
        //==============================================
        $display("\n===== TEST 5: RED DONE =====");

        red_done_test();


        //==============================================
        // NORMAL EW OPERATION
        //==============================================
        $display("\n===== TEST 6: EW NORMAL OPERATION =====");

        normal_operation_3();

        repeat(3) @(posedge clk);


        //==============================================
        // EW EMERGENCY
        //==============================================
        $display("\n===== TEST 7: EW EMERGENCY =====");

        emergency_EW_test();


        //==============================================
        // NS EMERGENCY
        //==============================================
        $display("\n===== TEST 8: NS EMERGENCY =====");

        emergency_NS_test();


        //==============================================
        // PEDESTRIAN
        //==============================================
        $display("\n===== TEST 9: PEDESTRIAN REQUEST =====");

        ped_request_test();


        //==============================================
        // END SIMULATION
        //==============================================
        #20;

        $display("\n===== SIMULATION FINISHED =====");

        $finish;

    end

endmodule
        


