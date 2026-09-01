module adaptive_dvfs_fir_top (auto_sleep_o,
    clk_i,
    gated_clk_o,
    result_valid_o,
    rst_ni,
    sample_valid_i,
    voltage_stable_o,
    activity_count_o,
    actual_voltage_o,
    adaptive_perf_level_o,
    requested_voltage_o,
    result_o,
    sample_i);
 output auto_sleep_o;
 input clk_i;
 output gated_clk_o;
 output result_valid_o;
 input rst_ni;
 input sample_valid_i;
 output voltage_stable_o;
 output [7:0] activity_count_o;
 output [1:0] actual_voltage_o;
 output [1:0] adaptive_perf_level_o;
 output [1:0] requested_voltage_o;
 output [33:0] result_o;
 input [15:0] sample_i;

 wire _0000_;
 wire _0001_;
 wire _0002_;
 wire _0003_;
 wire _0004_;
 wire _0005_;
 wire _0006_;
 wire _0007_;
 wire _0008_;
 wire _0009_;
 wire _0010_;
 wire _0011_;
 wire _0012_;
 wire _0013_;
 wire _0014_;
 wire _0015_;
 wire _0016_;
 wire _0017_;
 wire _0018_;
 wire _0019_;
 wire _0020_;
 wire _0021_;
 wire _0022_;
 wire _0023_;
 wire _0024_;
 wire _0025_;
 wire _0026_;
 wire _0027_;
 wire _0028_;
 wire _0029_;
 wire _0030_;
 wire _0031_;
 wire _0032_;
 wire _0033_;
 wire _0034_;
 wire _0035_;
 wire _0036_;
 wire _0037_;
 wire _0038_;
 wire _0039_;
 wire _0040_;
 wire _0041_;
 wire _0042_;
 wire _0043_;
 wire _0044_;
 wire _0045_;
 wire _0046_;
 wire _0047_;
 wire _0048_;
 wire _0049_;
 wire _0050_;
 wire _0051_;
 wire _0052_;
 wire _0053_;
 wire _0054_;
 wire _0055_;
 wire _0056_;
 wire _0057_;
 wire _0058_;
 wire _0059_;
 wire _0060_;
 wire _0061_;
 wire _0062_;
 wire _0063_;
 wire _0064_;
 wire _0065_;
 wire _0066_;
 wire _0067_;
 wire _0068_;
 wire _0069_;
 wire _0070_;
 wire _0071_;
 wire _0072_;
 wire _0073_;
 wire _0074_;
 wire _0075_;
 wire _0076_;
 wire _0077_;
 wire _0078_;
 wire _0079_;
 wire _0080_;
 wire _0081_;
 wire _0082_;
 wire _0083_;
 wire _0084_;
 wire _0085_;
 wire _0086_;
 wire _0087_;
 wire _0088_;
 wire _0089_;
 wire _0090_;
 wire _0091_;
 wire _0092_;
 wire _0093_;
 wire _0094_;
 wire _0095_;
 wire _0096_;
 wire _0097_;
 wire _0098_;
 wire _0099_;
 wire _0100_;
 wire _0101_;
 wire _0102_;
 wire _0103_;
 wire _0104_;
 wire _0105_;
 wire _0106_;
 wire _0107_;
 wire _0108_;
 wire _0109_;
 wire _0110_;
 wire _0111_;
 wire _0112_;
 wire _0113_;
 wire _0114_;
 wire _0115_;
 wire _0116_;
 wire _0117_;
 wire _0118_;
 wire _0119_;
 wire _0120_;
 wire _0121_;
 wire _0122_;
 wire _0123_;
 wire _0124_;
 wire _0125_;
 wire _0126_;
 wire _0127_;
 wire _0128_;
 wire _0129_;
 wire _0130_;
 wire _0131_;
 wire _0132_;
 wire _0133_;
 wire _0134_;
 wire _0135_;
 wire _0136_;
 wire _0137_;
 wire _0138_;
 wire _0139_;
 wire _0140_;
 wire _0141_;
 wire _0142_;
 wire _0143_;
 wire _0144_;
 wire _0145_;
 wire _0146_;
 wire _0147_;
 wire _0148_;
 wire _0149_;
 wire _0150_;
 wire _0151_;
 wire _0152_;
 wire _0153_;
 wire _0154_;
 wire _0155_;
 wire _0156_;
 wire _0157_;
 wire _0158_;
 wire _0159_;
 wire _0160_;
 wire _0161_;
 wire _0162_;
 wire _0163_;
 wire _0164_;
 wire _0165_;
 wire _0166_;
 wire _0167_;
 wire _0168_;
 wire _0169_;
 wire _0170_;
 wire _0171_;
 wire _0172_;
 wire _0173_;
 wire _0174_;
 wire _0175_;
 wire _0176_;
 wire _0177_;
 wire _0178_;
 wire _0179_;
 wire _0180_;
 wire _0181_;
 wire _0182_;
 wire _0183_;
 wire _0184_;
 wire _0185_;
 wire _0186_;
 wire _0187_;
 wire _0188_;
 wire _0190_;
 wire _0191_;
 wire _0192_;
 wire _0193_;
 wire _0194_;
 wire _0195_;
 wire _0196_;
 wire _0197_;
 wire _0198_;
 wire _0199_;
 wire _0200_;
 wire _0201_;
 wire _0202_;
 wire _0203_;
 wire _0204_;
 wire _0205_;
 wire _0206_;
 wire _0207_;
 wire _0208_;
 wire _0209_;
 wire _0210_;
 wire _0211_;
 wire _0212_;
 wire _0213_;
 wire _0214_;
 wire _0215_;
 wire _0216_;
 wire _0217_;
 wire _0218_;
 wire _0219_;
 wire _0220_;
 wire _0221_;
 wire _0222_;
 wire _0223_;
 wire _0224_;
 wire _0225_;
 wire _0226_;
 wire _0227_;
 wire _0228_;
 wire _0229_;
 wire _0230_;
 wire _0231_;
 wire _0232_;
 wire _0233_;
 wire _0234_;
 wire _0235_;
 wire _0236_;
 wire _0237_;
 wire _0238_;
 wire _0239_;
 wire _0240_;
 wire _0241_;
 wire _0242_;
 wire _0243_;
 wire _0244_;
 wire _0245_;
 wire _0246_;
 wire _0247_;
 wire _0248_;
 wire _0249_;
 wire _0250_;
 wire _0251_;
 wire _0252_;
 wire _0253_;
 wire _0254_;
 wire _0255_;
 wire _0256_;
 wire _0257_;
 wire _0258_;
 wire _0259_;
 wire _0260_;
 wire _0261_;
 wire _0262_;
 wire _0263_;
 wire _0264_;
 wire _0265_;
 wire _0266_;
 wire _0267_;
 wire _0268_;
 wire _0269_;
 wire _0270_;
 wire _0271_;
 wire _0272_;
 wire _0273_;
 wire _0274_;
 wire _0275_;
 wire _0277_;
 wire _0278_;
 wire _0279_;
 wire _0280_;
 wire _0281_;
 wire _0282_;
 wire _0283_;
 wire _0284_;
 wire _0285_;
 wire _0286_;
 wire _0287_;
 wire _0288_;
 wire _0289_;
 wire _0290_;
 wire _0291_;
 wire _0292_;
 wire _0293_;
 wire _0294_;
 wire _0295_;
 wire _0296_;
 wire _0297_;
 wire _0298_;
 wire _0299_;
 wire _0300_;
 wire _0301_;
 wire _0302_;
 wire _0303_;
 wire _0304_;
 wire _0305_;
 wire _0306_;
 wire _0307_;
 wire _0308_;
 wire _0309_;
 wire _0310_;
 wire _0311_;
 wire _0312_;
 wire _0313_;
 wire _0314_;
 wire _0315_;
 wire _0316_;
 wire _0317_;
 wire _0318_;
 wire _0319_;
 wire _0320_;
 wire _0321_;
 wire _0322_;
 wire _0323_;
 wire _0324_;
 wire _0325_;
 wire _0326_;
 wire _0327_;
 wire _0328_;
 wire _0329_;
 wire _0330_;
 wire _0331_;
 wire _0332_;
 wire _0333_;
 wire _0334_;
 wire _0335_;
 wire _0336_;
 wire _0337_;
 wire _0338_;
 wire _0339_;
 wire _0340_;
 wire _0341_;
 wire _0342_;
 wire _0343_;
 wire _0344_;
 wire _0345_;
 wire _0346_;
 wire _0347_;
 wire _0348_;
 wire _0349_;
 wire _0351_;
 wire _0352_;
 wire _0353_;
 wire _0354_;
 wire _0355_;
 wire _0356_;
 wire _0357_;
 wire _0358_;
 wire _0359_;
 wire _0360_;
 wire _0361_;
 wire _0362_;
 wire _0363_;
 wire _0365_;
 wire _0366_;
 wire _0367_;
 wire _0368_;
 wire _0369_;
 wire _0370_;
 wire _0371_;
 wire _0372_;
 wire _0373_;
 wire _0374_;
 wire _0375_;
 wire _0376_;
 wire _0377_;
 wire _0378_;
 wire _0379_;
 wire _0380_;
 wire _0381_;
 wire _0382_;
 wire _0383_;
 wire _0384_;
 wire _0385_;
 wire _0386_;
 wire _0387_;
 wire _0388_;
 wire _0389_;
 wire _0390_;
 wire _0391_;
 wire _0392_;
 wire _0393_;
 wire _0394_;
 wire _0395_;
 wire _0396_;
 wire _0397_;
 wire _0398_;
 wire _0399_;
 wire _0400_;
 wire _0401_;
 wire _0402_;
 wire _0403_;
 wire _0404_;
 wire _0405_;
 wire _0406_;
 wire _0407_;
 wire _0408_;
 wire _0409_;
 wire _0410_;
 wire _0411_;
 wire _0412_;
 wire _0413_;
 wire _0414_;
 wire _0415_;
 wire _0416_;
 wire _0417_;
 wire _0418_;
 wire _0429_;
 wire _0430_;
 wire _0431_;
 wire _0432_;
 wire _0434_;
 wire _0435_;
 wire _0436_;
 wire _0437_;
 wire _0438_;
 wire _0439_;
 wire _0440_;
 wire _0441_;
 wire _0442_;
 wire _0443_;
 wire _0444_;
 wire _0445_;
 wire _0446_;
 wire _0448_;
 wire _0449_;
 wire _0450_;
 wire _0451_;
 wire _0452_;
 wire _0453_;
 wire _0454_;
 wire _0456_;
 wire _0457_;
 wire _0458_;
 wire _0459_;
 wire _0460_;
 wire _0461_;
 wire _0462_;
 wire _0463_;
 wire _0464_;
 wire _0465_;
 wire _0466_;
 wire _0467_;
 wire _0468_;
 wire _0469_;
 wire _0470_;
 wire _0471_;
 wire _0472_;
 wire _0473_;
 wire _0474_;
 wire _0475_;
 wire _0476_;
 wire _0477_;
 wire _0478_;
 wire _0479_;
 wire _0480_;
 wire _0481_;
 wire _0482_;
 wire _0483_;
 wire _0484_;
 wire _0485_;
 wire _0486_;
 wire _0487_;
 wire _0488_;
 wire _0489_;
 wire _0490_;
 wire _0491_;
 wire _0493_;
 wire _0494_;
 wire _0495_;
 wire _0496_;
 wire _0497_;
 wire _0498_;
 wire _0499_;
 wire _0500_;
 wire _0501_;
 wire _0502_;
 wire _0503_;
 wire _0504_;
 wire _0505_;
 wire _0506_;
 wire _0507_;
 wire _0508_;
 wire _0509_;
 wire _0510_;
 wire _0511_;
 wire _0512_;
 wire _0513_;
 wire _0514_;
 wire _0515_;
 wire _0516_;
 wire _0517_;
 wire _0518_;
 wire _0519_;
 wire _0520_;
 wire _0521_;
 wire _0522_;
 wire _0524_;
 wire _0525_;
 wire _0526_;
 wire _0527_;
 wire _0528_;
 wire _0530_;
 wire _0531_;
 wire _0532_;
 wire _0533_;
 wire _0534_;
 wire _0536_;
 wire _0537_;
 wire _0538_;
 wire _0539_;
 wire _0540_;
 wire _0541_;
 wire _0542_;
 wire _0543_;
 wire _0544_;
 wire _0545_;
 wire _0546_;
 wire _0548_;
 wire _0549_;
 wire _0550_;
 wire _0551_;
 wire _0552_;
 wire _0553_;
 wire _0554_;
 wire _0555_;
 wire _0556_;
 wire _0557_;
 wire _0558_;
 wire _0559_;
 wire _0560_;
 wire _0561_;
 wire _0562_;
 wire _0563_;
 wire _0564_;
 wire _0565_;
 wire _0566_;
 wire _0567_;
 wire _0568_;
 wire _0569_;
 wire _0570_;
 wire _0571_;
 wire _0572_;
 wire _0573_;
 wire _0574_;
 wire _0575_;
 wire _0576_;
 wire _0577_;
 wire _0578_;
 wire _0579_;
 wire _0580_;
 wire _0581_;
 wire _0582_;
 wire _0583_;
 wire _0584_;
 wire _0585_;
 wire _0586_;
 wire _0587_;
 wire _0588_;
 wire _0589_;
 wire _0590_;
 wire _0591_;
 wire _0592_;
 wire _0593_;
 wire _0594_;
 wire _0595_;
 wire _0596_;
 wire _0597_;
 wire _0599_;
 wire _0600_;
 wire _0601_;
 wire _0602_;
 wire _0604_;
 wire _0605_;
 wire _0606_;
 wire _0607_;
 wire _0608_;
 wire _0609_;
 wire _0610_;
 wire _0611_;
 wire _0612_;
 wire _0613_;
 wire _0614_;
 wire _0615_;
 wire _0616_;
 wire _0617_;
 wire _0618_;
 wire _0619_;
 wire _0620_;
 wire _0621_;
 wire _0622_;
 wire _0623_;
 wire _0624_;
 wire _0625_;
 wire _0626_;
 wire _0627_;
 wire _0628_;
 wire _0629_;
 wire _0630_;
 wire _0631_;
 wire _0632_;
 wire _0633_;
 wire _0634_;
 wire _0635_;
 wire _0636_;
 wire _0637_;
 wire _0638_;
 wire _0639_;
 wire _0640_;
 wire _0641_;
 wire _0642_;
 wire _0643_;
 wire _0644_;
 wire _0646_;
 wire _0647_;
 wire _0648_;
 wire _0649_;
 wire _0650_;
 wire _0651_;
 wire _0652_;
 wire _0653_;
 wire _0654_;
 wire _0655_;
 wire _0656_;
 wire _0657_;
 wire _0658_;
 wire _0659_;
 wire _0660_;
 wire _0661_;
 wire _0662_;
 wire _0663_;
 wire _0664_;
 wire _0665_;
 wire _0666_;
 wire _0667_;
 wire _0668_;
 wire _0669_;
 wire _0670_;
 wire _0671_;
 wire _0672_;
 wire _0673_;
 wire _0674_;
 wire _0675_;
 wire _0676_;
 wire _0677_;
 wire _0678_;
 wire _0679_;
 wire _0680_;
 wire _0681_;
 wire _0682_;
 wire _0683_;
 wire _0684_;
 wire _0685_;
 wire _0686_;
 wire _0687_;
 wire _0688_;
 wire _0689_;
 wire _0690_;
 wire _0691_;
 wire _0692_;
 wire _0693_;
 wire _0694_;
 wire _0695_;
 wire _0696_;
 wire _0697_;
 wire _0698_;
 wire _0699_;
 wire _0700_;
 wire _0701_;
 wire _0702_;
 wire _0703_;
 wire _0704_;
 wire _0705_;
 wire _0706_;
 wire _0707_;
 wire _0708_;
 wire _0709_;
 wire _0710_;
 wire _0711_;
 wire _0712_;
 wire _0713_;
 wire _0714_;
 wire _0715_;
 wire _0716_;
 wire _0717_;
 wire _0718_;
 wire _0719_;
 wire _0720_;
 wire _0721_;
 wire _0722_;
 wire _0723_;
 wire _0724_;
 wire _0725_;
 wire _0726_;
 wire _0727_;
 wire _0728_;
 wire _0729_;
 wire _0730_;
 wire _0731_;
 wire _0732_;
 wire _0733_;
 wire _0734_;
 wire _0735_;
 wire _0736_;
 wire _0737_;
 wire _0738_;
 wire _0739_;
 wire _0740_;
 wire _0741_;
 wire _0742_;
 wire _0743_;
 wire _0744_;
 wire _0745_;
 wire _0746_;
 wire _0747_;
 wire _0748_;
 wire _0749_;
 wire _0750_;
 wire _0751_;
 wire _0752_;
 wire _0753_;
 wire _0754_;
 wire _0755_;
 wire _0756_;
 wire _0757_;
 wire _0758_;
 wire _0759_;
 wire _0760_;
 wire _0761_;
 wire _0762_;
 wire _0763_;
 wire _0764_;
 wire _0765_;
 wire _0766_;
 wire _0767_;
 wire _0768_;
 wire _0769_;
 wire _0770_;
 wire _0771_;
 wire _0772_;
 wire net19;
 wire net20;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net29;
 wire net30;
 wire net31;
 wire net32;
 wire net33;
 wire net34;
 wire net35;
 wire net36;
 wire net37;
 wire net38;
 wire net39;
 wire net40;
 wire net41;
 wire net42;
 wire net43;
 wire net44;
 wire net45;
 wire net46;
 wire net47;
 wire net48;
 wire net49;
 wire net50;
 wire net51;
 wire net52;
 wire net53;
 wire net54;
 wire net55;
 wire net56;
 wire net57;
 wire net58;
 wire net59;
 wire net60;
 wire net61;
 wire net62;
 wire net63;
 wire net64;
 wire net65;
 wire net66;
 wire net67;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire \u_fir.delay_q[0][0] ;
 wire \u_fir.delay_q[0][10] ;
 wire \u_fir.delay_q[0][11] ;
 wire \u_fir.delay_q[0][12] ;
 wire \u_fir.delay_q[0][13] ;
 wire \u_fir.delay_q[0][14] ;
 wire \u_fir.delay_q[0][15] ;
 wire \u_fir.delay_q[0][1] ;
 wire \u_fir.delay_q[0][2] ;
 wire \u_fir.delay_q[0][3] ;
 wire \u_fir.delay_q[0][4] ;
 wire \u_fir.delay_q[0][5] ;
 wire \u_fir.delay_q[0][6] ;
 wire \u_fir.delay_q[0][7] ;
 wire \u_fir.delay_q[0][8] ;
 wire \u_fir.delay_q[0][9] ;
 wire \u_fir.delay_q[1][0] ;
 wire \u_fir.delay_q[1][10] ;
 wire \u_fir.delay_q[1][11] ;
 wire \u_fir.delay_q[1][12] ;
 wire \u_fir.delay_q[1][13] ;
 wire \u_fir.delay_q[1][14] ;
 wire \u_fir.delay_q[1][15] ;
 wire \u_fir.delay_q[1][1] ;
 wire \u_fir.delay_q[1][2] ;
 wire \u_fir.delay_q[1][3] ;
 wire \u_fir.delay_q[1][4] ;
 wire \u_fir.delay_q[1][5] ;
 wire \u_fir.delay_q[1][6] ;
 wire \u_fir.delay_q[1][7] ;
 wire \u_fir.delay_q[1][8] ;
 wire \u_fir.delay_q[1][9] ;
 wire \u_fir.delay_q[2][0] ;
 wire \u_fir.delay_q[2][10] ;
 wire \u_fir.delay_q[2][11] ;
 wire \u_fir.delay_q[2][12] ;
 wire \u_fir.delay_q[2][13] ;
 wire \u_fir.delay_q[2][14] ;
 wire \u_fir.delay_q[2][15] ;
 wire \u_fir.delay_q[2][1] ;
 wire \u_fir.delay_q[2][2] ;
 wire \u_fir.delay_q[2][3] ;
 wire \u_fir.delay_q[2][4] ;
 wire \u_fir.delay_q[2][5] ;
 wire \u_fir.delay_q[2][6] ;
 wire \u_fir.delay_q[2][7] ;
 wire \u_fir.delay_q[2][8] ;
 wire \u_fir.delay_q[2][9] ;
 wire \u_fir_icg.clk_en_latch ;
 wire \u_vreg_fir.target_level_q[0] ;
 wire \u_vreg_fir.target_level_q[1] ;
 wire \u_vreg_fir.timer_q[0] ;
 wire \u_vreg_fir.timer_q[10] ;
 wire \u_vreg_fir.timer_q[11] ;
 wire \u_vreg_fir.timer_q[12] ;
 wire \u_vreg_fir.timer_q[13] ;
 wire \u_vreg_fir.timer_q[14] ;
 wire \u_vreg_fir.timer_q[15] ;
 wire \u_vreg_fir.timer_q[16] ;
 wire \u_vreg_fir.timer_q[17] ;
 wire \u_vreg_fir.timer_q[18] ;
 wire \u_vreg_fir.timer_q[19] ;
 wire \u_vreg_fir.timer_q[1] ;
 wire \u_vreg_fir.timer_q[20] ;
 wire \u_vreg_fir.timer_q[21] ;
 wire \u_vreg_fir.timer_q[22] ;
 wire \u_vreg_fir.timer_q[23] ;
 wire \u_vreg_fir.timer_q[24] ;
 wire \u_vreg_fir.timer_q[25] ;
 wire \u_vreg_fir.timer_q[26] ;
 wire \u_vreg_fir.timer_q[27] ;
 wire \u_vreg_fir.timer_q[28] ;
 wire \u_vreg_fir.timer_q[29] ;
 wire \u_vreg_fir.timer_q[2] ;
 wire \u_vreg_fir.timer_q[30] ;
 wire \u_vreg_fir.timer_q[31] ;
 wire \u_vreg_fir.timer_q[3] ;
 wire \u_vreg_fir.timer_q[4] ;
 wire \u_vreg_fir.timer_q[5] ;
 wire \u_vreg_fir.timer_q[6] ;
 wire \u_vreg_fir.timer_q[7] ;
 wire \u_vreg_fir.timer_q[8] ;
 wire \u_vreg_fir.timer_q[9] ;
 wire \u_workload_monitor.idle_count_q[0] ;
 wire \u_workload_monitor.idle_count_q[1] ;
 wire \u_workload_monitor.idle_count_q[2] ;
 wire \u_workload_monitor.idle_count_q[3] ;
 wire \u_workload_monitor.window_q[0] ;
 wire \u_workload_monitor.window_q[1] ;
 wire \u_workload_monitor.window_q[2] ;
 wire net68;
 wire clk_i_regs;
 wire net74;
 wire net75;
 wire net78;
 wire net76;
 wire net77;
 wire net79;
 wire net32_regs;
 wire clknet_0_clk_i;
 wire clknet_1_0__leaf_clk_i;
 wire clknet_1_1__leaf_clk_i;
 wire clknet_0_clk_i_regs;
 wire clknet_2_0__leaf_clk_i_regs;
 wire clknet_2_1__leaf_clk_i_regs;
 wire clknet_2_2__leaf_clk_i_regs;
 wire clknet_2_3__leaf_clk_i_regs;
 wire clknet_0_net32;
 wire clknet_1_0__leaf_net32;
 wire clknet_0_net32_regs;
 wire clknet_3_0__leaf_net32_regs;
 wire clknet_3_1__leaf_net32_regs;
 wire clknet_3_2__leaf_net32_regs;
 wire clknet_3_3__leaf_net32_regs;
 wire clknet_3_4__leaf_net32_regs;
 wire clknet_3_5__leaf_net32_regs;
 wire clknet_3_6__leaf_net32_regs;
 wire clknet_3_7__leaf_net32_regs;
 wire delaynet_0_core_clock;
 wire delaynet_1_core_clock;
 wire delaynet_2_core_clock;
 wire delaynet_3_core_clock;
 wire delaynet_4_core_clock;
 wire delaynet_5_core_clock;
 wire delaynet_6_core_clock;
 wire delaynet_7_core_clock;
 wire delaynet_8_core_clock;
 wire delaynet_9_core_clock;
 wire delaynet_10_core_clock;
 wire delaynet_11_core_clock;
 wire delaynet_12_core_clock;
 wire net80;
 wire net81;
 wire net82;
 wire net83;
 wire net84;
 wire net85;
 wire net86;
 wire net87;
 wire net88;
 wire net89;
 wire net90;
 wire net91;

 sky130_fd_sc_hd__inv_1 _0773_ (.A(\u_vreg_fir.timer_q[1] ),
    .Y(_0072_));
 sky130_fd_sc_hd__inv_1 _0774_ (.A(_0095_),
    .Y(_0297_));
 sky130_fd_sc_hd__and3_1 _0775_ (.A(_0057_),
    .B(_0139_),
    .C(_0081_),
    .X(_0298_));
 sky130_fd_sc_hd__o21a_1 _0776_ (.A1(_0137_),
    .A2(_0136_),
    .B1(_0104_),
    .X(_0299_));
 sky130_fd_sc_hd__a211oi_1 _0777_ (.A1(_0143_),
    .A2(_0006_),
    .B1(_0134_),
    .C1(_0142_),
    .Y(_0300_));
 sky130_fd_sc_hd__o21ai_0 _0778_ (.A1(_0135_),
    .A2(_0134_),
    .B1(_0147_),
    .Y(_0301_));
 sky130_fd_sc_hd__nor2_1 _0779_ (.A(_0300_),
    .B(_0301_),
    .Y(_0302_));
 sky130_fd_sc_hd__or3_1 _0780_ (.A(_0103_),
    .B(_0136_),
    .C(_0146_),
    .X(_0303_));
 sky130_fd_sc_hd__o221a_2 _0781_ (.A1(_0103_),
    .A2(_0299_),
    .B1(_0302_),
    .B2(_0303_),
    .C1(_0083_),
    .X(_0304_));
 sky130_fd_sc_hd__a21oi_1 _0782_ (.A1(_0082_),
    .A2(_0298_),
    .B1(_0056_),
    .Y(_0305_));
 sky130_fd_sc_hd__nor2b_1 _0783_ (.A(_0305_),
    .B_N(_0061_),
    .Y(_0306_));
 sky130_fd_sc_hd__a21oi_1 _0784_ (.A1(_0139_),
    .A2(_0080_),
    .B1(_0138_),
    .Y(_0307_));
 sky130_fd_sc_hd__nand2_1 _0785_ (.A(_0061_),
    .B(_0057_),
    .Y(_0308_));
 sky130_fd_sc_hd__o21bai_1 _0786_ (.A1(_0307_),
    .A2(_0308_),
    .B1_N(_0060_),
    .Y(_0309_));
 sky130_fd_sc_hd__a311oi_1 _0787_ (.A1(_0061_),
    .A2(_0298_),
    .A3(_0304_),
    .B1(_0306_),
    .C1(_0309_),
    .Y(_0310_));
 sky130_fd_sc_hd__nand3_1 _0788_ (.A(_0106_),
    .B(_0067_),
    .C(_0063_),
    .Y(_0311_));
 sky130_fd_sc_hd__a21oi_1 _0789_ (.A1(_0067_),
    .A2(_0062_),
    .B1(_0066_),
    .Y(_0312_));
 sky130_fd_sc_hd__nor2b_1 _0790_ (.A(_0312_),
    .B_N(_0106_),
    .Y(_0313_));
 sky130_fd_sc_hd__nor3_1 _0791_ (.A(_0105_),
    .B(_0095_),
    .C(_0313_),
    .Y(_0314_));
 sky130_fd_sc_hd__o211ai_1 _0792_ (.A1(_0310_),
    .A2(_0311_),
    .B1(_0314_),
    .C1(_0096_),
    .Y(_0315_));
 sky130_fd_sc_hd__o21ai_0 _0793_ (.A1(_0096_),
    .A2(_0297_),
    .B1(_0315_),
    .Y(_0000_));
 sky130_fd_sc_hd__nand4_1 _0794_ (.A(_0106_),
    .B(_0067_),
    .C(_0063_),
    .D(_0061_),
    .Y(_0316_));
 sky130_fd_sc_hd__o21ai_0 _0795_ (.A1(_0147_),
    .A2(_0146_),
    .B1(_0137_),
    .Y(_0317_));
 sky130_fd_sc_hd__nand2b_1 _0796_ (.A_N(_0136_),
    .B(_0317_),
    .Y(_0318_));
 sky130_fd_sc_hd__a211oi_1 _0797_ (.A1(_0065_),
    .A2(_0005_),
    .B1(_0142_),
    .C1(_0064_),
    .Y(_0319_));
 sky130_fd_sc_hd__o21ai_0 _0798_ (.A1(_0143_),
    .A2(_0142_),
    .B1(_0135_),
    .Y(_0320_));
 sky130_fd_sc_hd__nor3_1 _0799_ (.A(_0136_),
    .B(_0146_),
    .C(_0134_),
    .Y(_0321_));
 sky130_fd_sc_hd__o21ai_0 _0800_ (.A1(_0319_),
    .A2(_0320_),
    .B1(_0321_),
    .Y(_0322_));
 sky130_fd_sc_hd__a31o_2 _0801_ (.A1(_0104_),
    .A2(_0318_),
    .A3(_0322_),
    .B1(_0103_),
    .X(_0323_));
 sky130_fd_sc_hd__inv_1 _0802_ (.A(_0057_),
    .Y(_0324_));
 sky130_fd_sc_hd__o21ai_0 _0803_ (.A1(_0324_),
    .A2(_0307_),
    .B1(_0305_),
    .Y(_0325_));
 sky130_fd_sc_hd__a31oi_1 _0804_ (.A1(_0083_),
    .A2(_0298_),
    .A3(_0323_),
    .B1(_0325_),
    .Y(_0326_));
 sky130_fd_sc_hd__a21o_1 _0805_ (.A1(_0063_),
    .A2(_0060_),
    .B1(_0062_),
    .X(_0327_));
 sky130_fd_sc_hd__a21o_1 _0806_ (.A1(_0067_),
    .A2(_0327_),
    .B1(_0066_),
    .X(_0328_));
 sky130_fd_sc_hd__a21oi_1 _0807_ (.A1(_0106_),
    .A2(_0328_),
    .B1(_0105_),
    .Y(_0329_));
 sky130_fd_sc_hd__o21ai_0 _0808_ (.A1(_0316_),
    .A2(_0326_),
    .B1(_0329_),
    .Y(_0330_));
 sky130_fd_sc_hd__xor2_1 _0809_ (.A(_0096_),
    .B(_0330_),
    .X(_0010_));
 sky130_fd_sc_hd__nand2_1 _0810_ (.A(_0067_),
    .B(_0063_),
    .Y(_0331_));
 sky130_fd_sc_hd__o21ai_0 _0811_ (.A1(_0310_),
    .A2(_0331_),
    .B1(_0312_),
    .Y(_0332_));
 sky130_fd_sc_hd__xor2_1 _0812_ (.A(_0106_),
    .B(_0332_),
    .X(_0012_));
 sky130_fd_sc_hd__and3_1 _0813_ (.A(_0061_),
    .B(_0083_),
    .C(_0298_),
    .X(_0333_));
 sky130_fd_sc_hd__a221o_1 _0814_ (.A1(_0061_),
    .A2(_0325_),
    .B1(_0323_),
    .B2(_0333_),
    .C1(_0060_),
    .X(_0334_));
 sky130_fd_sc_hd__a21oi_1 _0815_ (.A1(_0063_),
    .A2(_0334_),
    .B1(_0062_),
    .Y(_0335_));
 sky130_fd_sc_hd__xnor2_1 _0816_ (.A(_0067_),
    .B(_0335_),
    .Y(_0014_));
 sky130_fd_sc_hd__xnor2_1 _0817_ (.A(_0063_),
    .B(_0310_),
    .Y(_0016_));
 sky130_fd_sc_hd__xnor2_1 _0818_ (.A(_0061_),
    .B(_0326_),
    .Y(_0018_));
 sky130_fd_sc_hd__nand2_1 _0819_ (.A(_0139_),
    .B(_0081_),
    .Y(_0336_));
 sky130_fd_sc_hd__nor2_1 _0820_ (.A(_0082_),
    .B(_0304_),
    .Y(_0337_));
 sky130_fd_sc_hd__o21ai_0 _0821_ (.A1(_0336_),
    .A2(_0337_),
    .B1(_0307_),
    .Y(_0338_));
 sky130_fd_sc_hd__xnor2_1 _0822_ (.A(_0324_),
    .B(_0338_),
    .Y(_0020_));
 sky130_fd_sc_hd__a21o_1 _0823_ (.A1(_0083_),
    .A2(_0323_),
    .B1(_0082_),
    .X(_0339_));
 sky130_fd_sc_hd__a21oi_1 _0824_ (.A1(_0081_),
    .A2(_0339_),
    .B1(_0080_),
    .Y(_0340_));
 sky130_fd_sc_hd__xnor2_1 _0825_ (.A(_0139_),
    .B(_0340_),
    .Y(_0022_));
 sky130_fd_sc_hd__xnor2_1 _0826_ (.A(_0081_),
    .B(_0337_),
    .Y(_0024_));
 sky130_fd_sc_hd__xor2_1 _0827_ (.A(_0083_),
    .B(_0323_),
    .X(_0026_));
 sky130_fd_sc_hd__o21a_1 _0828_ (.A1(_0146_),
    .A2(_0302_),
    .B1(_0137_),
    .X(_0341_));
 sky130_fd_sc_hd__nor2_1 _0829_ (.A(_0136_),
    .B(_0341_),
    .Y(_0342_));
 sky130_fd_sc_hd__xnor2_1 _0830_ (.A(_0104_),
    .B(_0342_),
    .Y(_0028_));
 sky130_fd_sc_hd__o21bai_1 _0831_ (.A1(_0319_),
    .A2(_0320_),
    .B1_N(_0134_),
    .Y(_0343_));
 sky130_fd_sc_hd__a21oi_1 _0832_ (.A1(_0147_),
    .A2(_0343_),
    .B1(_0146_),
    .Y(_0344_));
 sky130_fd_sc_hd__xnor2_1 _0833_ (.A(_0137_),
    .B(_0344_),
    .Y(_0030_));
 sky130_fd_sc_hd__a21o_1 _0834_ (.A1(_0143_),
    .A2(_0006_),
    .B1(_0142_),
    .X(_0345_));
 sky130_fd_sc_hd__a211oi_1 _0835_ (.A1(_0135_),
    .A2(_0345_),
    .B1(_0134_),
    .C1(_0147_),
    .Y(_0346_));
 sky130_fd_sc_hd__nor2_1 _0836_ (.A(_0302_),
    .B(_0346_),
    .Y(_0032_));
 sky130_fd_sc_hd__a21o_1 _0837_ (.A1(_0065_),
    .A2(_0005_),
    .B1(_0064_),
    .X(_0347_));
 sky130_fd_sc_hd__a21oi_1 _0838_ (.A1(_0143_),
    .A2(_0347_),
    .B1(_0142_),
    .Y(_0348_));
 sky130_fd_sc_hd__xnor2_1 _0839_ (.A(_0135_),
    .B(_0348_),
    .Y(_0034_));
 sky130_fd_sc_hd__xor2_1 _0840_ (.A(_0143_),
    .B(_0006_),
    .X(_0036_));
 sky130_fd_sc_hd__inv_1 _0841_ (.A(\u_vreg_fir.timer_q[0] ),
    .Y(_0071_));
 sky130_fd_sc_hd__inv_1 _0842_ (.A(_0047_),
    .Y(_0349_));
 sky130_fd_sc_hd__a21o_1 _0844_ (.A1(_0108_),
    .A2(_0114_),
    .B1(_0107_),
    .X(_0351_));
 sky130_fd_sc_hd__a21oi_1 _0845_ (.A1(_0051_),
    .A2(_0351_),
    .B1(_0050_),
    .Y(_0352_));
 sky130_fd_sc_hd__o21ai_0 _0846_ (.A1(_0079_),
    .A2(_0078_),
    .B1(_0049_),
    .Y(_0353_));
 sky130_fd_sc_hd__nor2_1 _0847_ (.A(_0076_),
    .B(_0048_),
    .Y(_0354_));
 sky130_fd_sc_hd__or2_2 _0848_ (.A(_0076_),
    .B(_0077_),
    .X(_0355_));
 sky130_fd_sc_hd__a21boi_0 _0849_ (.A1(_0353_),
    .A2(_0354_),
    .B1_N(_0355_),
    .Y(_0356_));
 sky130_fd_sc_hd__inv_1 _0850_ (.A(_0098_),
    .Y(_0357_));
 sky130_fd_sc_hd__a21o_1 _0851_ (.A1(_0008_),
    .A2(_0059_),
    .B1(_0058_),
    .X(_0358_));
 sky130_fd_sc_hd__a21oi_1 _0852_ (.A1(_0102_),
    .A2(_0358_),
    .B1(_0101_),
    .Y(_0359_));
 sky130_fd_sc_hd__nor4_1 _0853_ (.A(_0076_),
    .B(_0078_),
    .C(_0097_),
    .D(_0048_),
    .Y(_0360_));
 sky130_fd_sc_hd__o21ai_0 _0854_ (.A1(_0357_),
    .A2(_0359_),
    .B1(_0360_),
    .Y(_0361_));
 sky130_fd_sc_hd__nand2_1 _0855_ (.A(_0356_),
    .B(_0361_),
    .Y(_0362_));
 sky130_fd_sc_hd__and3_1 _0856_ (.A(_0051_),
    .B(_0108_),
    .C(_0115_),
    .X(_0363_));
 sky130_fd_sc_hd__and3_1 _0858_ (.A(_0053_),
    .B(_0040_),
    .C(_0141_),
    .X(_0365_));
 sky130_fd_sc_hd__nand3_1 _0859_ (.A(_0047_),
    .B(_0363_),
    .C(_0365_),
    .Y(_0366_));
 sky130_fd_sc_hd__a21o_1 _0860_ (.A1(_0053_),
    .A2(_0140_),
    .B1(_0052_),
    .X(_0367_));
 sky130_fd_sc_hd__a21o_1 _0861_ (.A1(_0040_),
    .A2(_0367_),
    .B1(_0039_),
    .X(_0368_));
 sky130_fd_sc_hd__nand3_1 _0862_ (.A(_0047_),
    .B(_0363_),
    .C(_0368_),
    .Y(_0369_));
 sky130_fd_sc_hd__o221ai_1 _0863_ (.A1(_0349_),
    .A2(_0352_),
    .B1(_0362_),
    .B2(_0366_),
    .C1(_0369_),
    .Y(_0370_));
 sky130_fd_sc_hd__xor2_1 _0864_ (.A(\u_fir.delay_q[1][15] ),
    .B(_0370_),
    .X(_0001_));
 sky130_fd_sc_hd__inv_1 _0865_ (.A(_0102_),
    .Y(_0371_));
 sky130_fd_sc_hd__a21o_1 _0866_ (.A1(_0007_),
    .A2(_0044_),
    .B1(_0043_),
    .X(_0372_));
 sky130_fd_sc_hd__a21oi_1 _0867_ (.A1(_0059_),
    .A2(_0372_),
    .B1(_0058_),
    .Y(_0373_));
 sky130_fd_sc_hd__nor3_1 _0868_ (.A(_0078_),
    .B(_0101_),
    .C(_0097_),
    .Y(_0374_));
 sky130_fd_sc_hd__o21a_1 _0869_ (.A1(_0371_),
    .A2(_0373_),
    .B1(_0374_),
    .X(_0375_));
 sky130_fd_sc_hd__o21a_1 _0870_ (.A1(_0098_),
    .A2(_0097_),
    .B1(_0079_),
    .X(_0376_));
 sky130_fd_sc_hd__o21a_1 _0871_ (.A1(_0078_),
    .A2(_0376_),
    .B1(_0049_),
    .X(_0377_));
 sky130_fd_sc_hd__nand3_1 _0872_ (.A(_0077_),
    .B(_0365_),
    .C(_0377_),
    .Y(_0378_));
 sky130_fd_sc_hd__inv_1 _0873_ (.A(_0053_),
    .Y(_0379_));
 sky130_fd_sc_hd__a21oi_1 _0874_ (.A1(_0076_),
    .A2(_0141_),
    .B1(_0140_),
    .Y(_0380_));
 sky130_fd_sc_hd__o21bai_1 _0875_ (.A1(_0379_),
    .A2(_0380_),
    .B1_N(_0052_),
    .Y(_0381_));
 sky130_fd_sc_hd__and3_1 _0876_ (.A(_0077_),
    .B(_0048_),
    .C(_0365_),
    .X(_0382_));
 sky130_fd_sc_hd__a211oi_1 _0877_ (.A1(_0040_),
    .A2(_0381_),
    .B1(_0382_),
    .C1(_0039_),
    .Y(_0383_));
 sky130_fd_sc_hd__o21ai_0 _0878_ (.A1(_0375_),
    .A2(_0378_),
    .B1(_0383_),
    .Y(_0384_));
 sky130_fd_sc_hd__nand2_1 _0879_ (.A(\u_fir.delay_q[1][15] ),
    .B(_0352_),
    .Y(_0385_));
 sky130_fd_sc_hd__nand3_1 _0880_ (.A(_0051_),
    .B(_0108_),
    .C(_0115_),
    .Y(_0386_));
 sky130_fd_sc_hd__and3_1 _0881_ (.A(\u_fir.delay_q[1][15] ),
    .B(_0352_),
    .C(_0386_),
    .X(_0387_));
 sky130_fd_sc_hd__nand2b_1 _0882_ (.A_N(\u_fir.delay_q[1][15] ),
    .B(_0047_),
    .Y(_0388_));
 sky130_fd_sc_hd__nor2_1 _0883_ (.A(_0352_),
    .B(_0388_),
    .Y(_0389_));
 sky130_fd_sc_hd__a211oi_1 _0884_ (.A1(_0349_),
    .A2(\u_fir.delay_q[1][15] ),
    .B1(_0387_),
    .C1(_0389_),
    .Y(_0390_));
 sky130_fd_sc_hd__nor2_1 _0885_ (.A(_0386_),
    .B(_0388_),
    .Y(_0391_));
 sky130_fd_sc_hd__nand2_1 _0886_ (.A(_0384_),
    .B(_0391_),
    .Y(_0392_));
 sky130_fd_sc_hd__o211ai_1 _0887_ (.A1(_0384_),
    .A2(_0385_),
    .B1(_0390_),
    .C1(_0392_),
    .Y(_0009_));
 sky130_fd_sc_hd__a31oi_1 _0888_ (.A1(_0356_),
    .A2(_0361_),
    .A3(_0365_),
    .B1(_0368_),
    .Y(_0393_));
 sky130_fd_sc_hd__nand2b_1 _0889_ (.A_N(_0393_),
    .B(_0363_),
    .Y(_0394_));
 sky130_fd_sc_hd__a31oi_1 _0890_ (.A1(_0349_),
    .A2(_0352_),
    .A3(_0394_),
    .B1(_0370_),
    .Y(_0011_));
 sky130_fd_sc_hd__inv_1 _0891_ (.A(_0051_),
    .Y(_0395_));
 sky130_fd_sc_hd__nand4_1 _0892_ (.A(_0395_),
    .B(_0108_),
    .C(_0115_),
    .D(_0384_),
    .Y(_0396_));
 sky130_fd_sc_hd__or4_1 _0893_ (.A(_0395_),
    .B(_0107_),
    .C(_0114_),
    .D(_0384_),
    .X(_0397_));
 sky130_fd_sc_hd__nor4_1 _0894_ (.A(_0395_),
    .B(_0115_),
    .C(_0107_),
    .D(_0114_),
    .Y(_0398_));
 sky130_fd_sc_hd__a31oi_1 _0895_ (.A1(_0395_),
    .A2(_0108_),
    .A3(_0114_),
    .B1(_0398_),
    .Y(_0399_));
 sky130_fd_sc_hd__nor3_1 _0896_ (.A(_0395_),
    .B(_0108_),
    .C(_0107_),
    .Y(_0400_));
 sky130_fd_sc_hd__a21oi_1 _0897_ (.A1(_0395_),
    .A2(_0107_),
    .B1(_0400_),
    .Y(_0401_));
 sky130_fd_sc_hd__nand4_1 _0898_ (.A(_0396_),
    .B(_0397_),
    .C(_0399_),
    .D(_0401_),
    .Y(_0013_));
 sky130_fd_sc_hd__inv_1 _0899_ (.A(_0115_),
    .Y(_0402_));
 sky130_fd_sc_hd__o21bai_1 _0900_ (.A1(_0402_),
    .A2(_0393_),
    .B1_N(_0114_),
    .Y(_0403_));
 sky130_fd_sc_hd__xor2_1 _0901_ (.A(_0108_),
    .B(_0403_),
    .X(_0015_));
 sky130_fd_sc_hd__xnor2_1 _0902_ (.A(_0402_),
    .B(_0384_),
    .Y(_0017_));
 sky130_fd_sc_hd__a31o_2 _0903_ (.A1(_0141_),
    .A2(_0356_),
    .A3(_0361_),
    .B1(_0140_),
    .X(_0404_));
 sky130_fd_sc_hd__a21oi_1 _0904_ (.A1(_0053_),
    .A2(_0404_),
    .B1(_0052_),
    .Y(_0405_));
 sky130_fd_sc_hd__xnor2_1 _0905_ (.A(_0040_),
    .B(_0405_),
    .Y(_0019_));
 sky130_fd_sc_hd__o21ai_0 _0906_ (.A1(_0371_),
    .A2(_0373_),
    .B1(_0374_),
    .Y(_0406_));
 sky130_fd_sc_hd__a21o_1 _0907_ (.A1(_0406_),
    .A2(_0377_),
    .B1(_0048_),
    .X(_0407_));
 sky130_fd_sc_hd__nand2b_1 _0908_ (.A_N(_0140_),
    .B(_0053_),
    .Y(_0408_));
 sky130_fd_sc_hd__a21oi_1 _0909_ (.A1(_0141_),
    .A2(_0355_),
    .B1(_0408_),
    .Y(_0409_));
 sky130_fd_sc_hd__nor2b_1 _0910_ (.A(_0053_),
    .B_N(_0140_),
    .Y(_0410_));
 sky130_fd_sc_hd__a311oi_1 _0911_ (.A1(_0379_),
    .A2(_0076_),
    .A3(_0141_),
    .B1(_0409_),
    .C1(_0410_),
    .Y(_0411_));
 sky130_fd_sc_hd__nand4_1 _0912_ (.A(_0379_),
    .B(_0141_),
    .C(_0077_),
    .D(_0407_),
    .Y(_0412_));
 sky130_fd_sc_hd__o311ai_0 _0913_ (.A1(_0076_),
    .A2(_0407_),
    .A3(_0408_),
    .B1(_0411_),
    .C1(_0412_),
    .Y(_0021_));
 sky130_fd_sc_hd__xnor2_1 _0914_ (.A(_0141_),
    .B(_0362_),
    .Y(_0023_));
 sky130_fd_sc_hd__xor2_1 _0915_ (.A(_0077_),
    .B(_0407_),
    .X(_0025_));
 sky130_fd_sc_hd__o21bai_1 _0916_ (.A1(_0357_),
    .A2(_0359_),
    .B1_N(_0097_),
    .Y(_0413_));
 sky130_fd_sc_hd__a21oi_1 _0917_ (.A1(_0079_),
    .A2(_0413_),
    .B1(_0078_),
    .Y(_0414_));
 sky130_fd_sc_hd__xnor2_1 _0918_ (.A(_0049_),
    .B(_0414_),
    .Y(_0027_));
 sky130_fd_sc_hd__o21bai_1 _0919_ (.A1(_0371_),
    .A2(_0373_),
    .B1_N(_0101_),
    .Y(_0415_));
 sky130_fd_sc_hd__a21oi_1 _0920_ (.A1(_0098_),
    .A2(_0415_),
    .B1(_0097_),
    .Y(_0416_));
 sky130_fd_sc_hd__xnor2_1 _0921_ (.A(_0079_),
    .B(_0416_),
    .Y(_0029_));
 sky130_fd_sc_hd__xnor2_1 _0922_ (.A(_0098_),
    .B(_0359_),
    .Y(_0031_));
 sky130_fd_sc_hd__xnor2_1 _0923_ (.A(_0102_),
    .B(_0373_),
    .Y(_0033_));
 sky130_fd_sc_hd__xor2_1 _0924_ (.A(_0008_),
    .B(_0059_),
    .X(_0035_));
 sky130_fd_sc_hd__nand2_1 _0925_ (.A(_0088_),
    .B(\u_workload_monitor.window_q[2] ),
    .Y(_0417_));
 sky130_fd_sc_hd__and2_1 _0926_ (.A(_0089_),
    .B(_0417_),
    .X(_0285_));
 sky130_fd_sc_hd__and2_1 _0927_ (.A(_0088_),
    .B(\u_workload_monitor.window_q[2] ),
    .X(_0418_));
 sky130_fd_sc_hd__nor2_1 _0929_ (.A(\u_workload_monitor.window_q[0] ),
    .B(_0418_),
    .Y(_0284_));
 sky130_fd_sc_hd__mux2_2 _0932_ (.A0(\u_fir.delay_q[2][14] ),
    .A1(\u_fir.delay_q[1][14] ),
    .S(net18),
    .X(_0148_));
 sky130_fd_sc_hd__mux2_2 _0933_ (.A0(\u_fir.delay_q[2][13] ),
    .A1(\u_fir.delay_q[1][13] ),
    .S(net18),
    .X(_0149_));
 sky130_fd_sc_hd__mux2_2 _0935_ (.A0(\u_fir.delay_q[2][12] ),
    .A1(\u_fir.delay_q[1][12] ),
    .S(net18),
    .X(_0150_));
 sky130_fd_sc_hd__mux2_2 _0937_ (.A0(\u_fir.delay_q[2][11] ),
    .A1(\u_fir.delay_q[1][11] ),
    .S(net18),
    .X(_0151_));
 sky130_fd_sc_hd__mux2_2 _0939_ (.A0(\u_fir.delay_q[2][10] ),
    .A1(\u_fir.delay_q[1][10] ),
    .S(net18),
    .X(_0152_));
 sky130_fd_sc_hd__mux2_2 _0941_ (.A0(\u_fir.delay_q[2][9] ),
    .A1(\u_fir.delay_q[1][9] ),
    .S(net18),
    .X(_0153_));
 sky130_fd_sc_hd__mux2_2 _0942_ (.A0(\u_fir.delay_q[2][8] ),
    .A1(\u_fir.delay_q[1][8] ),
    .S(net18),
    .X(_0154_));
 sky130_fd_sc_hd__mux2_2 _0943_ (.A0(\u_fir.delay_q[2][7] ),
    .A1(\u_fir.delay_q[1][7] ),
    .S(net18),
    .X(_0155_));
 sky130_fd_sc_hd__mux2_2 _0944_ (.A0(\u_fir.delay_q[2][6] ),
    .A1(\u_fir.delay_q[1][6] ),
    .S(net18),
    .X(_0156_));
 sky130_fd_sc_hd__mux2_2 _0945_ (.A0(\u_fir.delay_q[2][5] ),
    .A1(\u_fir.delay_q[1][5] ),
    .S(net18),
    .X(_0157_));
 sky130_fd_sc_hd__mux2_2 _0946_ (.A0(\u_fir.delay_q[2][4] ),
    .A1(\u_fir.delay_q[1][4] ),
    .S(net77),
    .X(_0158_));
 sky130_fd_sc_hd__mux2_2 _0947_ (.A0(\u_fir.delay_q[2][3] ),
    .A1(\u_fir.delay_q[1][3] ),
    .S(net18),
    .X(_0159_));
 sky130_fd_sc_hd__mux2_2 _0949_ (.A0(\u_fir.delay_q[2][2] ),
    .A1(\u_fir.delay_q[1][2] ),
    .S(net77),
    .X(_0160_));
 sky130_fd_sc_hd__mux2_2 _0950_ (.A0(\u_fir.delay_q[2][1] ),
    .A1(\u_fir.delay_q[1][1] ),
    .S(net77),
    .X(_0161_));
 sky130_fd_sc_hd__mux2_2 _0951_ (.A0(\u_fir.delay_q[2][0] ),
    .A1(\u_fir.delay_q[1][0] ),
    .S(net77),
    .X(_0162_));
 sky130_fd_sc_hd__nor2b_1 _0954_ (.A(\u_workload_monitor.idle_count_q[3] ),
    .B_N(_0109_),
    .Y(_0429_));
 sky130_fd_sc_hd__xnor2_1 _0955_ (.A(\u_workload_monitor.idle_count_q[2] ),
    .B(_0429_),
    .Y(_0430_));
 sky130_fd_sc_hd__nor2_1 _0956_ (.A(net77),
    .B(_0430_),
    .Y(_0163_));
 sky130_fd_sc_hd__mux2i_1 _0957_ (.A0(_0110_),
    .A1(\u_workload_monitor.idle_count_q[1] ),
    .S(\u_workload_monitor.idle_count_q[3] ),
    .Y(_0431_));
 sky130_fd_sc_hd__nor2_1 _0958_ (.A(net77),
    .B(_0431_),
    .Y(_0164_));
 sky130_fd_sc_hd__xor2_1 _0959_ (.A(\u_workload_monitor.idle_count_q[3] ),
    .B(\u_workload_monitor.idle_count_q[0] ),
    .X(_0432_));
 sky130_fd_sc_hd__nor2_1 _0960_ (.A(net77),
    .B(_0432_),
    .Y(_0165_));
 sky130_fd_sc_hd__and3_1 _0962_ (.A(net24),
    .B(net23),
    .C(net22),
    .X(_0434_));
 sky130_fd_sc_hd__nand4_1 _0963_ (.A(net21),
    .B(_0084_),
    .C(net77),
    .D(_0434_),
    .Y(_0435_));
 sky130_fd_sc_hd__xor2_1 _0964_ (.A(net25),
    .B(_0435_),
    .X(_0436_));
 sky130_fd_sc_hd__nor2_1 _0965_ (.A(_0418_),
    .B(_0436_),
    .Y(_0166_));
 sky130_fd_sc_hd__nand2_1 _0966_ (.A(net23),
    .B(net22),
    .Y(_0437_));
 sky130_fd_sc_hd__nand4_1 _0967_ (.A(net21),
    .B(net20),
    .C(net19),
    .D(net77),
    .Y(_0438_));
 sky130_fd_sc_hd__o21ai_0 _0968_ (.A1(_0437_),
    .A2(_0438_),
    .B1(net24),
    .Y(_0439_));
 sky130_fd_sc_hd__or3_1 _0969_ (.A(net24),
    .B(_0437_),
    .C(_0438_),
    .X(_0440_));
 sky130_fd_sc_hd__a21oi_1 _0970_ (.A1(_0439_),
    .A2(_0440_),
    .B1(_0418_),
    .Y(_0167_));
 sky130_fd_sc_hd__nand4_1 _0971_ (.A(net22),
    .B(net21),
    .C(_0084_),
    .D(net77),
    .Y(_0441_));
 sky130_fd_sc_hd__xor2_1 _0972_ (.A(net23),
    .B(_0441_),
    .X(_0442_));
 sky130_fd_sc_hd__nor2_1 _0973_ (.A(_0418_),
    .B(_0442_),
    .Y(_0168_));
 sky130_fd_sc_hd__inv_1 _0974_ (.A(net22),
    .Y(_0443_));
 sky130_fd_sc_hd__xnor2_1 _0975_ (.A(_0443_),
    .B(_0438_),
    .Y(_0444_));
 sky130_fd_sc_hd__nor2_1 _0976_ (.A(_0418_),
    .B(_0444_),
    .Y(_0169_));
 sky130_fd_sc_hd__nand2_1 _0977_ (.A(_0084_),
    .B(net77),
    .Y(_0445_));
 sky130_fd_sc_hd__xor2_1 _0978_ (.A(net21),
    .B(_0445_),
    .X(_0446_));
 sky130_fd_sc_hd__nor2_1 _0979_ (.A(_0418_),
    .B(_0446_),
    .Y(_0170_));
 sky130_fd_sc_hd__mux2i_1 _0981_ (.A0(net20),
    .A1(_0085_),
    .S(net77),
    .Y(_0448_));
 sky130_fd_sc_hd__nor2_1 _0982_ (.A(_0418_),
    .B(_0448_),
    .Y(_0171_));
 sky130_fd_sc_hd__xnor2_1 _0983_ (.A(net19),
    .B(net77),
    .Y(_0449_));
 sky130_fd_sc_hd__nor2_1 _0984_ (.A(_0418_),
    .B(_0449_),
    .Y(_0172_));
 sky130_fd_sc_hd__o21ai_0 _0985_ (.A1(net25),
    .A2(_0437_),
    .B1(net24),
    .Y(_0450_));
 sky130_fd_sc_hd__nand2_1 _0986_ (.A(net25),
    .B(_0434_),
    .Y(_0451_));
 sky130_fd_sc_hd__nand2_1 _0987_ (.A(net26),
    .B(_0451_),
    .Y(_0452_));
 sky130_fd_sc_hd__o21ai_0 _0988_ (.A1(net26),
    .A2(_0450_),
    .B1(_0452_),
    .Y(_0453_));
 sky130_fd_sc_hd__nand3_1 _0989_ (.A(net21),
    .B(net20),
    .C(_0086_),
    .Y(_0454_));
 sky130_fd_sc_hd__nor3_1 _0991_ (.A(_0443_),
    .B(_0093_),
    .C(_0454_),
    .Y(_0456_));
 sky130_fd_sc_hd__a21oi_1 _0992_ (.A1(_0443_),
    .A2(_0454_),
    .B1(_0456_),
    .Y(_0457_));
 sky130_fd_sc_hd__nand3_1 _0993_ (.A(net23),
    .B(net22),
    .C(_0093_),
    .Y(_0458_));
 sky130_fd_sc_hd__o22a_1 _0994_ (.A1(net23),
    .A2(_0457_),
    .B1(_0458_),
    .B2(_0454_),
    .X(_0459_));
 sky130_fd_sc_hd__nand3_1 _0995_ (.A(net21),
    .B(_0093_),
    .C(_0434_),
    .Y(_0460_));
 sky130_fd_sc_hd__xnor2_1 _0996_ (.A(net25),
    .B(_0460_),
    .Y(_0461_));
 sky130_fd_sc_hd__nand2_1 _0997_ (.A(net20),
    .B(_0086_),
    .Y(_0462_));
 sky130_fd_sc_hd__nand2b_1 _0998_ (.A_N(net24),
    .B(net21),
    .Y(_0463_));
 sky130_fd_sc_hd__xor2_1 _0999_ (.A(net21),
    .B(_0093_),
    .X(_0464_));
 sky130_fd_sc_hd__o21ai_0 _1000_ (.A1(_0087_),
    .A2(_0094_),
    .B1(_0464_),
    .Y(_0465_));
 sky130_fd_sc_hd__o311ai_0 _1001_ (.A1(_0437_),
    .A2(_0462_),
    .A3(_0463_),
    .B1(_0465_),
    .C1(_0418_),
    .Y(_0466_));
 sky130_fd_sc_hd__nor4_1 _1002_ (.A(_0453_),
    .B(_0459_),
    .C(_0461_),
    .D(_0466_),
    .Y(_0467_));
 sky130_fd_sc_hd__nand3_1 _1003_ (.A(net21),
    .B(_0093_),
    .C(_0462_),
    .Y(_0468_));
 sky130_fd_sc_hd__o21ai_0 _1004_ (.A1(net21),
    .A2(_0093_),
    .B1(_0468_),
    .Y(_0469_));
 sky130_fd_sc_hd__nand2_1 _1005_ (.A(net21),
    .B(_0093_),
    .Y(_0470_));
 sky130_fd_sc_hd__nor3_1 _1006_ (.A(_0443_),
    .B(_0470_),
    .C(_0462_),
    .Y(_0471_));
 sky130_fd_sc_hd__a21oi_1 _1007_ (.A1(_0443_),
    .A2(_0469_),
    .B1(_0471_),
    .Y(_0472_));
 sky130_fd_sc_hd__a21o_1 _1008_ (.A1(_0087_),
    .A2(_0094_),
    .B1(_0472_),
    .X(_0473_));
 sky130_fd_sc_hd__a22o_1 _1009_ (.A1(net29),
    .A2(_0417_),
    .B1(_0467_),
    .B2(_0473_),
    .X(_0173_));
 sky130_fd_sc_hd__mux2_2 _1010_ (.A0(\u_fir.delay_q[0][14] ),
    .A1(net7),
    .S(net18),
    .X(_0174_));
 sky130_fd_sc_hd__mux2_2 _1011_ (.A0(\u_fir.delay_q[0][13] ),
    .A1(net6),
    .S(net18),
    .X(_0175_));
 sky130_fd_sc_hd__mux2_2 _1012_ (.A0(\u_fir.delay_q[0][12] ),
    .A1(net5),
    .S(net18),
    .X(_0176_));
 sky130_fd_sc_hd__mux2_2 _1013_ (.A0(\u_fir.delay_q[0][11] ),
    .A1(net4),
    .S(net18),
    .X(_0177_));
 sky130_fd_sc_hd__mux2_2 _1014_ (.A0(\u_fir.delay_q[0][10] ),
    .A1(net3),
    .S(net18),
    .X(_0178_));
 sky130_fd_sc_hd__mux2_2 _1015_ (.A0(\u_fir.delay_q[0][9] ),
    .A1(net17),
    .S(net18),
    .X(_0179_));
 sky130_fd_sc_hd__mux2_2 _1016_ (.A0(\u_fir.delay_q[0][8] ),
    .A1(net16),
    .S(net18),
    .X(_0180_));
 sky130_fd_sc_hd__mux2_2 _1017_ (.A0(\u_fir.delay_q[0][7] ),
    .A1(net15),
    .S(net18),
    .X(_0181_));
 sky130_fd_sc_hd__mux2_2 _1018_ (.A0(\u_fir.delay_q[0][6] ),
    .A1(net14),
    .S(net18),
    .X(_0182_));
 sky130_fd_sc_hd__mux2_2 _1019_ (.A0(\u_fir.delay_q[0][5] ),
    .A1(net13),
    .S(net18),
    .X(_0183_));
 sky130_fd_sc_hd__mux2_2 _1020_ (.A0(\u_fir.delay_q[0][4] ),
    .A1(net12),
    .S(net18),
    .X(_0184_));
 sky130_fd_sc_hd__mux2_2 _1021_ (.A0(\u_fir.delay_q[0][3] ),
    .A1(net11),
    .S(net77),
    .X(_0185_));
 sky130_fd_sc_hd__mux2_2 _1022_ (.A0(\u_fir.delay_q[0][2] ),
    .A1(net10),
    .S(net77),
    .X(_0186_));
 sky130_fd_sc_hd__mux2_2 _1023_ (.A0(\u_fir.delay_q[0][1] ),
    .A1(net9),
    .S(net77),
    .X(_0187_));
 sky130_fd_sc_hd__mux2_2 _1024_ (.A0(\u_fir.delay_q[0][0] ),
    .A1(net2),
    .S(net77),
    .X(_0188_));
 sky130_fd_sc_hd__mux2_2 _1026_ (.A0(\u_fir.delay_q[1][14] ),
    .A1(\u_fir.delay_q[0][14] ),
    .S(net18),
    .X(_0190_));
 sky130_fd_sc_hd__mux2_2 _1027_ (.A0(\u_fir.delay_q[1][13] ),
    .A1(\u_fir.delay_q[0][13] ),
    .S(net18),
    .X(_0191_));
 sky130_fd_sc_hd__mux2_2 _1028_ (.A0(\u_fir.delay_q[1][12] ),
    .A1(\u_fir.delay_q[0][12] ),
    .S(net18),
    .X(_0192_));
 sky130_fd_sc_hd__mux2_2 _1029_ (.A0(\u_fir.delay_q[1][11] ),
    .A1(\u_fir.delay_q[0][11] ),
    .S(net18),
    .X(_0193_));
 sky130_fd_sc_hd__mux2_2 _1030_ (.A0(\u_fir.delay_q[1][10] ),
    .A1(\u_fir.delay_q[0][10] ),
    .S(net18),
    .X(_0194_));
 sky130_fd_sc_hd__mux2_2 _1031_ (.A0(\u_fir.delay_q[1][9] ),
    .A1(\u_fir.delay_q[0][9] ),
    .S(net18),
    .X(_0195_));
 sky130_fd_sc_hd__mux2_2 _1032_ (.A0(\u_fir.delay_q[1][8] ),
    .A1(\u_fir.delay_q[0][8] ),
    .S(net18),
    .X(_0196_));
 sky130_fd_sc_hd__mux2_2 _1033_ (.A0(\u_fir.delay_q[1][7] ),
    .A1(\u_fir.delay_q[0][7] ),
    .S(net18),
    .X(_0197_));
 sky130_fd_sc_hd__mux2_2 _1034_ (.A0(\u_fir.delay_q[1][6] ),
    .A1(\u_fir.delay_q[0][6] ),
    .S(net18),
    .X(_0198_));
 sky130_fd_sc_hd__mux2_2 _1035_ (.A0(\u_fir.delay_q[1][5] ),
    .A1(\u_fir.delay_q[0][5] ),
    .S(net18),
    .X(_0199_));
 sky130_fd_sc_hd__mux2_2 _1036_ (.A0(\u_fir.delay_q[1][4] ),
    .A1(\u_fir.delay_q[0][4] ),
    .S(net18),
    .X(_0200_));
 sky130_fd_sc_hd__mux2_2 _1037_ (.A0(\u_fir.delay_q[1][3] ),
    .A1(\u_fir.delay_q[0][3] ),
    .S(net18),
    .X(_0201_));
 sky130_fd_sc_hd__mux2_2 _1038_ (.A0(\u_fir.delay_q[1][2] ),
    .A1(\u_fir.delay_q[0][2] ),
    .S(net77),
    .X(_0202_));
 sky130_fd_sc_hd__mux2_2 _1039_ (.A0(\u_fir.delay_q[1][1] ),
    .A1(\u_fir.delay_q[0][1] ),
    .S(net77),
    .X(_0203_));
 sky130_fd_sc_hd__mux2_2 _1040_ (.A0(\u_fir.delay_q[1][0] ),
    .A1(\u_fir.delay_q[0][0] ),
    .S(net77),
    .X(_0204_));
 sky130_fd_sc_hd__xnor2_1 _1041_ (.A(net30),
    .B(\u_vreg_fir.target_level_q[1] ),
    .Y(_0474_));
 sky130_fd_sc_hd__xnor2_1 _1042_ (.A(net29),
    .B(\u_vreg_fir.target_level_q[0] ),
    .Y(_0475_));
 sky130_fd_sc_hd__nand2_1 _1043_ (.A(_0474_),
    .B(_0475_),
    .Y(_0476_));
 sky130_fd_sc_hd__or4_4 _1044_ (.A(\u_vreg_fir.timer_q[10] ),
    .B(\u_vreg_fir.timer_q[12] ),
    .C(\u_vreg_fir.timer_q[11] ),
    .D(\u_vreg_fir.timer_q[9] ),
    .X(_0477_));
 sky130_fd_sc_hd__or3_1 _1045_ (.A(\u_vreg_fir.timer_q[15] ),
    .B(\u_vreg_fir.timer_q[14] ),
    .C(\u_vreg_fir.timer_q[13] ),
    .X(_0478_));
 sky130_fd_sc_hd__or4_1 _1046_ (.A(\u_vreg_fir.timer_q[19] ),
    .B(\u_vreg_fir.timer_q[18] ),
    .C(\u_vreg_fir.timer_q[17] ),
    .D(\u_vreg_fir.timer_q[16] ),
    .X(_0479_));
 sky130_fd_sc_hd__nor4_2 _1047_ (.A(\u_vreg_fir.timer_q[20] ),
    .B(_0477_),
    .C(_0478_),
    .D(_0479_),
    .Y(_0480_));
 sky130_fd_sc_hd__nor3_1 _1048_ (.A(\u_vreg_fir.timer_q[2] ),
    .B(\u_vreg_fir.timer_q[4] ),
    .C(\u_vreg_fir.timer_q[3] ),
    .Y(_0481_));
 sky130_fd_sc_hd__nor3_1 _1049_ (.A(\u_vreg_fir.timer_q[7] ),
    .B(\u_vreg_fir.timer_q[6] ),
    .C(\u_vreg_fir.timer_q[5] ),
    .Y(_0482_));
 sky130_fd_sc_hd__nand2_1 _1050_ (.A(_0481_),
    .B(_0482_),
    .Y(_0483_));
 sky130_fd_sc_hd__nor4_1 _1051_ (.A(\u_vreg_fir.timer_q[30] ),
    .B(\u_vreg_fir.timer_q[29] ),
    .C(\u_vreg_fir.timer_q[28] ),
    .D(\u_vreg_fir.timer_q[27] ),
    .Y(_0484_));
 sky130_fd_sc_hd__nor3_1 _1052_ (.A(\u_vreg_fir.timer_q[26] ),
    .B(\u_vreg_fir.timer_q[25] ),
    .C(\u_vreg_fir.timer_q[24] ),
    .Y(_0485_));
 sky130_fd_sc_hd__nand4b_1 _1053_ (.A_N(\u_vreg_fir.timer_q[31] ),
    .B(_0484_),
    .C(_0485_),
    .D(_0075_),
    .Y(_0486_));
 sky130_fd_sc_hd__nor2_1 _1054_ (.A(_0483_),
    .B(_0486_),
    .Y(_0487_));
 sky130_fd_sc_hd__or3_1 _1055_ (.A(\u_vreg_fir.timer_q[22] ),
    .B(\u_vreg_fir.timer_q[23] ),
    .C(\u_vreg_fir.timer_q[21] ),
    .X(_0488_));
 sky130_fd_sc_hd__nor2_1 _1056_ (.A(\u_vreg_fir.timer_q[8] ),
    .B(_0488_),
    .Y(_0489_));
 sky130_fd_sc_hd__nand3_1 _1057_ (.A(_0480_),
    .B(_0487_),
    .C(_0489_),
    .Y(_0490_));
 sky130_fd_sc_hd__nor3_1 _1058_ (.A(net68),
    .B(net76),
    .C(_0490_),
    .Y(_0491_));
 sky130_fd_sc_hd__mux2_2 _1059_ (.A0(net27),
    .A1(\u_vreg_fir.target_level_q[0] ),
    .S(_0491_),
    .X(_0205_));
 sky130_fd_sc_hd__or3_1 _1061_ (.A(\u_vreg_fir.timer_q[29] ),
    .B(\u_vreg_fir.timer_q[28] ),
    .C(\u_vreg_fir.timer_q[27] ),
    .X(_0493_));
 sky130_fd_sc_hd__nor3_1 _1062_ (.A(\u_vreg_fir.timer_q[22] ),
    .B(\u_vreg_fir.timer_q[23] ),
    .C(\u_vreg_fir.timer_q[21] ),
    .Y(_0494_));
 sky130_fd_sc_hd__nand2_1 _1063_ (.A(_0494_),
    .B(_0485_),
    .Y(_0495_));
 sky130_fd_sc_hd__or4_4 _1064_ (.A(\u_vreg_fir.timer_q[20] ),
    .B(_0477_),
    .C(_0478_),
    .D(_0479_),
    .X(_0496_));
 sky130_fd_sc_hd__nor2_1 _1065_ (.A(net68),
    .B(_0496_),
    .Y(_0497_));
 sky130_fd_sc_hd__and4b_1 _1066_ (.A_N(\u_vreg_fir.timer_q[8] ),
    .B(_0073_),
    .C(_0481_),
    .D(_0482_),
    .X(_0498_));
 sky130_fd_sc_hd__o31a_1 _1067_ (.A1(_0488_),
    .A2(_0483_),
    .A3(_0486_),
    .B1(_0498_),
    .X(_0499_));
 sky130_fd_sc_hd__and4bb_2 _1068_ (.A_N(_0493_),
    .B_N(_0495_),
    .C(_0497_),
    .D(_0499_),
    .X(_0500_));
 sky130_fd_sc_hd__xnor2_1 _1069_ (.A(\u_vreg_fir.timer_q[30] ),
    .B(_0500_),
    .Y(_0501_));
 sky130_fd_sc_hd__nor2_1 _1070_ (.A(net76),
    .B(_0501_),
    .Y(_0206_));
 sky130_fd_sc_hd__inv_1 _1071_ (.A(net76),
    .Y(_0502_));
 sky130_fd_sc_hd__nand2_1 _1072_ (.A(\u_vreg_fir.timer_q[29] ),
    .B(_0502_),
    .Y(_0503_));
 sky130_fd_sc_hd__or2_2 _1073_ (.A(\u_vreg_fir.timer_q[29] ),
    .B(net76),
    .X(_0504_));
 sky130_fd_sc_hd__and4b_1 _1074_ (.A_N(\u_vreg_fir.timer_q[31] ),
    .B(_0484_),
    .C(_0485_),
    .D(_0075_),
    .X(_0505_));
 sky130_fd_sc_hd__and4b_1 _1075_ (.A_N(\u_vreg_fir.timer_q[8] ),
    .B(_0494_),
    .C(_0481_),
    .D(_0482_),
    .X(_0506_));
 sky130_fd_sc_hd__a21oi_1 _1076_ (.A1(_0505_),
    .A2(_0506_),
    .B1(net68),
    .Y(_0507_));
 sky130_fd_sc_hd__nor2_1 _1077_ (.A(\u_vreg_fir.timer_q[1] ),
    .B(\u_vreg_fir.timer_q[0] ),
    .Y(_0508_));
 sky130_fd_sc_hd__nand4b_1 _1078_ (.A_N(\u_vreg_fir.timer_q[8] ),
    .B(_0481_),
    .C(_0482_),
    .D(_0508_),
    .Y(_0509_));
 sky130_fd_sc_hd__nor3_1 _1079_ (.A(_0496_),
    .B(_0495_),
    .C(_0509_),
    .Y(_0510_));
 sky130_fd_sc_hd__o21ai_1 _1080_ (.A1(net76),
    .A2(_0507_),
    .B1(_0510_),
    .Y(_0511_));
 sky130_fd_sc_hd__nor3_1 _1081_ (.A(\u_vreg_fir.timer_q[28] ),
    .B(\u_vreg_fir.timer_q[27] ),
    .C(_0511_),
    .Y(_0512_));
 sky130_fd_sc_hd__mux2i_1 _1082_ (.A0(_0503_),
    .A1(_0504_),
    .S(_0512_),
    .Y(_0207_));
 sky130_fd_sc_hd__nand4b_1 _1083_ (.A_N(\u_vreg_fir.timer_q[8] ),
    .B(_0073_),
    .C(_0481_),
    .D(_0482_),
    .Y(_0513_));
 sky130_fd_sc_hd__a2111o_1 _1084_ (.A1(_0494_),
    .A2(_0487_),
    .B1(_0513_),
    .C1(_0496_),
    .D1(net68),
    .X(_0514_));
 sky130_fd_sc_hd__or2_2 _1085_ (.A(\u_vreg_fir.timer_q[28] ),
    .B(net76),
    .X(_0515_));
 sky130_fd_sc_hd__o311ai_1 _1086_ (.A1(\u_vreg_fir.timer_q[27] ),
    .A2(_0495_),
    .A3(_0514_),
    .B1(_0502_),
    .C1(\u_vreg_fir.timer_q[28] ),
    .Y(_0516_));
 sky130_fd_sc_hd__o41ai_1 _1087_ (.A1(\u_vreg_fir.timer_q[27] ),
    .A2(_0495_),
    .A3(_0514_),
    .A4(_0515_),
    .B1(_0516_),
    .Y(_0208_));
 sky130_fd_sc_hd__xor2_1 _1088_ (.A(\u_vreg_fir.timer_q[27] ),
    .B(_0511_),
    .X(_0517_));
 sky130_fd_sc_hd__nor2_1 _1089_ (.A(net76),
    .B(_0517_),
    .Y(_0209_));
 sky130_fd_sc_hd__nor3_1 _1090_ (.A(\u_vreg_fir.timer_q[25] ),
    .B(\u_vreg_fir.timer_q[24] ),
    .C(_0488_),
    .Y(_0518_));
 sky130_fd_sc_hd__nand3_1 _1091_ (.A(_0518_),
    .B(_0497_),
    .C(_0499_),
    .Y(_0519_));
 sky130_fd_sc_hd__xor2_1 _1092_ (.A(\u_vreg_fir.timer_q[26] ),
    .B(_0519_),
    .X(_0520_));
 sky130_fd_sc_hd__nor2_1 _1093_ (.A(net76),
    .B(_0520_),
    .Y(_0210_));
 sky130_fd_sc_hd__nor4_1 _1094_ (.A(\u_vreg_fir.timer_q[8] ),
    .B(\u_vreg_fir.timer_q[1] ),
    .C(\u_vreg_fir.timer_q[0] ),
    .D(_0483_),
    .Y(_0521_));
 sky130_fd_sc_hd__a31oi_1 _1095_ (.A1(_0480_),
    .A2(_0505_),
    .A3(_0506_),
    .B1(net68),
    .Y(_0522_));
 sky130_fd_sc_hd__nor2_1 _1097_ (.A(\u_vreg_fir.timer_q[24] ),
    .B(_0488_),
    .Y(_0524_));
 sky130_fd_sc_hd__nand4_1 _1098_ (.A(_0480_),
    .B(net75),
    .C(_0522_),
    .D(_0524_),
    .Y(_0525_));
 sky130_fd_sc_hd__xor2_1 _1099_ (.A(\u_vreg_fir.timer_q[25] ),
    .B(_0525_),
    .X(_0526_));
 sky130_fd_sc_hd__nor2_1 _1100_ (.A(net76),
    .B(_0526_),
    .Y(_0211_));
 sky130_fd_sc_hd__nand4b_1 _1101_ (.A_N(_0487_),
    .B(_0497_),
    .C(_0506_),
    .D(_0073_),
    .Y(_0527_));
 sky130_fd_sc_hd__xor2_1 _1102_ (.A(\u_vreg_fir.timer_q[24] ),
    .B(_0527_),
    .X(_0528_));
 sky130_fd_sc_hd__nor2_1 _1103_ (.A(net76),
    .B(_0528_),
    .Y(_0212_));
 sky130_fd_sc_hd__nor2_1 _1105_ (.A(\u_vreg_fir.timer_q[22] ),
    .B(\u_vreg_fir.timer_q[21] ),
    .Y(_0530_));
 sky130_fd_sc_hd__nand4_1 _1106_ (.A(_0480_),
    .B(_0530_),
    .C(net75),
    .D(net74),
    .Y(_0531_));
 sky130_fd_sc_hd__xor2_1 _1107_ (.A(\u_vreg_fir.timer_q[23] ),
    .B(_0531_),
    .X(_0532_));
 sky130_fd_sc_hd__nor2_1 _1108_ (.A(net76),
    .B(_0532_),
    .Y(_0213_));
 sky130_fd_sc_hd__and3b_1 _1109_ (.A_N(\u_vreg_fir.timer_q[21] ),
    .B(_0497_),
    .C(_0499_),
    .X(_0533_));
 sky130_fd_sc_hd__xnor2_1 _1110_ (.A(\u_vreg_fir.timer_q[22] ),
    .B(_0533_),
    .Y(_0534_));
 sky130_fd_sc_hd__nor2_1 _1111_ (.A(net76),
    .B(_0534_),
    .Y(_0214_));
 sky130_fd_sc_hd__nand3_1 _1113_ (.A(_0480_),
    .B(net75),
    .C(net74),
    .Y(_0536_));
 sky130_fd_sc_hd__xor2_1 _1114_ (.A(\u_vreg_fir.timer_q[21] ),
    .B(_0536_),
    .X(_0537_));
 sky130_fd_sc_hd__nor2_1 _1115_ (.A(net76),
    .B(_0537_),
    .Y(_0215_));
 sky130_fd_sc_hd__or2_2 _1116_ (.A(_0477_),
    .B(_0478_),
    .X(_0538_));
 sky130_fd_sc_hd__nor2_1 _1117_ (.A(_0538_),
    .B(_0513_),
    .Y(_0539_));
 sky130_fd_sc_hd__nand2_1 _1118_ (.A(net74),
    .B(_0539_),
    .Y(_0540_));
 sky130_fd_sc_hd__o211ai_1 _1119_ (.A1(_0479_),
    .A2(_0540_),
    .B1(\u_vreg_fir.timer_q[20] ),
    .C1(_0502_),
    .Y(_0541_));
 sky130_fd_sc_hd__o21ai_0 _1120_ (.A1(net76),
    .A2(_0514_),
    .B1(_0541_),
    .Y(_0216_));
 sky130_fd_sc_hd__nor3_1 _1121_ (.A(\u_vreg_fir.timer_q[18] ),
    .B(\u_vreg_fir.timer_q[17] ),
    .C(\u_vreg_fir.timer_q[16] ),
    .Y(_0542_));
 sky130_fd_sc_hd__nand4b_1 _1122_ (.A_N(_0538_),
    .B(_0542_),
    .C(net75),
    .D(net74),
    .Y(_0543_));
 sky130_fd_sc_hd__xor2_1 _1123_ (.A(\u_vreg_fir.timer_q[19] ),
    .B(_0543_),
    .X(_0544_));
 sky130_fd_sc_hd__nor2_1 _1124_ (.A(net76),
    .B(_0544_),
    .Y(_0217_));
 sky130_fd_sc_hd__o31ai_1 _1125_ (.A1(\u_vreg_fir.timer_q[17] ),
    .A2(\u_vreg_fir.timer_q[16] ),
    .A3(_0540_),
    .B1(\u_vreg_fir.timer_q[18] ),
    .Y(_0545_));
 sky130_fd_sc_hd__or4_1 _1126_ (.A(\u_vreg_fir.timer_q[18] ),
    .B(\u_vreg_fir.timer_q[17] ),
    .C(\u_vreg_fir.timer_q[16] ),
    .D(_0540_),
    .X(_0546_));
 sky130_fd_sc_hd__a21oi_1 _1127_ (.A1(_0545_),
    .A2(_0546_),
    .B1(net76),
    .Y(_0218_));
 sky130_fd_sc_hd__nor3_1 _1129_ (.A(\u_vreg_fir.timer_q[16] ),
    .B(_0538_),
    .C(_0509_),
    .Y(_0548_));
 sky130_fd_sc_hd__nand2_1 _1130_ (.A(net74),
    .B(_0548_),
    .Y(_0549_));
 sky130_fd_sc_hd__xor2_1 _1131_ (.A(\u_vreg_fir.timer_q[17] ),
    .B(_0549_),
    .X(_0550_));
 sky130_fd_sc_hd__nor2_1 _1132_ (.A(net76),
    .B(_0550_),
    .Y(_0219_));
 sky130_fd_sc_hd__xor2_1 _1133_ (.A(\u_vreg_fir.timer_q[16] ),
    .B(_0540_),
    .X(_0551_));
 sky130_fd_sc_hd__nor2_1 _1134_ (.A(net76),
    .B(_0551_),
    .Y(_0220_));
 sky130_fd_sc_hd__nor3_1 _1135_ (.A(\u_vreg_fir.timer_q[10] ),
    .B(\u_vreg_fir.timer_q[11] ),
    .C(\u_vreg_fir.timer_q[9] ),
    .Y(_0552_));
 sky130_fd_sc_hd__nor2_1 _1136_ (.A(\u_vreg_fir.timer_q[13] ),
    .B(\u_vreg_fir.timer_q[12] ),
    .Y(_0553_));
 sky130_fd_sc_hd__nand2_1 _1137_ (.A(_0552_),
    .B(_0553_),
    .Y(_0554_));
 sky130_fd_sc_hd__or4b_2 _1138_ (.A(\u_vreg_fir.timer_q[14] ),
    .B(_0554_),
    .C(_0509_),
    .D_N(net74),
    .X(_0555_));
 sky130_fd_sc_hd__xor2_1 _1139_ (.A(\u_vreg_fir.timer_q[15] ),
    .B(_0555_),
    .X(_0556_));
 sky130_fd_sc_hd__nor2_1 _1140_ (.A(net76),
    .B(_0556_),
    .Y(_0221_));
 sky130_fd_sc_hd__nand4_1 _1141_ (.A(_0552_),
    .B(_0553_),
    .C(_0498_),
    .D(net74),
    .Y(_0557_));
 sky130_fd_sc_hd__xor2_1 _1142_ (.A(\u_vreg_fir.timer_q[14] ),
    .B(_0557_),
    .X(_0558_));
 sky130_fd_sc_hd__nor2_1 _1143_ (.A(net76),
    .B(_0558_),
    .Y(_0222_));
 sky130_fd_sc_hd__nand3b_1 _1144_ (.A_N(_0477_),
    .B(net75),
    .C(net74),
    .Y(_0559_));
 sky130_fd_sc_hd__xor2_1 _1145_ (.A(\u_vreg_fir.timer_q[13] ),
    .B(_0559_),
    .X(_0560_));
 sky130_fd_sc_hd__nor2_1 _1146_ (.A(net76),
    .B(_0560_),
    .Y(_0223_));
 sky130_fd_sc_hd__nand3_1 _1147_ (.A(_0552_),
    .B(_0498_),
    .C(net74),
    .Y(_0561_));
 sky130_fd_sc_hd__xor2_1 _1148_ (.A(\u_vreg_fir.timer_q[12] ),
    .B(_0561_),
    .X(_0562_));
 sky130_fd_sc_hd__nor2_1 _1149_ (.A(net76),
    .B(_0562_),
    .Y(_0224_));
 sky130_fd_sc_hd__nor2_1 _1150_ (.A(\u_vreg_fir.timer_q[10] ),
    .B(\u_vreg_fir.timer_q[9] ),
    .Y(_0563_));
 sky130_fd_sc_hd__nand3_1 _1151_ (.A(_0563_),
    .B(net75),
    .C(net74),
    .Y(_0564_));
 sky130_fd_sc_hd__xor2_1 _1152_ (.A(\u_vreg_fir.timer_q[11] ),
    .B(_0564_),
    .X(_0565_));
 sky130_fd_sc_hd__nor2_1 _1153_ (.A(net76),
    .B(_0565_),
    .Y(_0225_));
 sky130_fd_sc_hd__nor2_1 _1154_ (.A(\u_vreg_fir.timer_q[9] ),
    .B(_0513_),
    .Y(_0566_));
 sky130_fd_sc_hd__nand2_1 _1155_ (.A(net74),
    .B(_0566_),
    .Y(_0567_));
 sky130_fd_sc_hd__xor2_1 _1156_ (.A(\u_vreg_fir.timer_q[10] ),
    .B(_0567_),
    .X(_0568_));
 sky130_fd_sc_hd__nor2_1 _1157_ (.A(net76),
    .B(_0568_),
    .Y(_0226_));
 sky130_fd_sc_hd__nand2_1 _1158_ (.A(net75),
    .B(net74),
    .Y(_0569_));
 sky130_fd_sc_hd__xor2_1 _1159_ (.A(\u_vreg_fir.timer_q[9] ),
    .B(_0569_),
    .X(_0570_));
 sky130_fd_sc_hd__nor2_1 _1160_ (.A(net76),
    .B(_0570_),
    .Y(_0227_));
 sky130_fd_sc_hd__nand2_1 _1161_ (.A(_0498_),
    .B(_0522_),
    .Y(_0571_));
 sky130_fd_sc_hd__nand2_1 _1162_ (.A(_0073_),
    .B(_0522_),
    .Y(_0572_));
 sky130_fd_sc_hd__o21ai_0 _1163_ (.A1(_0483_),
    .A2(_0572_),
    .B1(\u_vreg_fir.timer_q[8] ),
    .Y(_0573_));
 sky130_fd_sc_hd__a21oi_1 _1164_ (.A1(_0571_),
    .A2(_0573_),
    .B1(net76),
    .Y(_0228_));
 sky130_fd_sc_hd__nor4_1 _1165_ (.A(\u_vreg_fir.timer_q[2] ),
    .B(\u_vreg_fir.timer_q[5] ),
    .C(\u_vreg_fir.timer_q[4] ),
    .D(\u_vreg_fir.timer_q[3] ),
    .Y(_0574_));
 sky130_fd_sc_hd__and4b_1 _1166_ (.A_N(\u_vreg_fir.timer_q[6] ),
    .B(_0508_),
    .C(_0522_),
    .D(_0574_),
    .X(_0575_));
 sky130_fd_sc_hd__xnor2_1 _1167_ (.A(\u_vreg_fir.timer_q[7] ),
    .B(_0575_),
    .Y(_0576_));
 sky130_fd_sc_hd__nor2_1 _1168_ (.A(net76),
    .B(_0576_),
    .Y(_0229_));
 sky130_fd_sc_hd__nand3_1 _1169_ (.A(_0073_),
    .B(_0522_),
    .C(_0574_),
    .Y(_0577_));
 sky130_fd_sc_hd__xor2_1 _1170_ (.A(\u_vreg_fir.timer_q[6] ),
    .B(_0577_),
    .X(_0578_));
 sky130_fd_sc_hd__nor2_1 _1171_ (.A(net76),
    .B(_0578_),
    .Y(_0230_));
 sky130_fd_sc_hd__nand3_1 _1172_ (.A(_0481_),
    .B(_0508_),
    .C(_0522_),
    .Y(_0579_));
 sky130_fd_sc_hd__xor2_1 _1173_ (.A(\u_vreg_fir.timer_q[5] ),
    .B(_0579_),
    .X(_0580_));
 sky130_fd_sc_hd__nor2_1 _1174_ (.A(net76),
    .B(_0580_),
    .Y(_0231_));
 sky130_fd_sc_hd__nor2_1 _1175_ (.A(\u_vreg_fir.timer_q[2] ),
    .B(\u_vreg_fir.timer_q[3] ),
    .Y(_0581_));
 sky130_fd_sc_hd__nand3_1 _1176_ (.A(_0073_),
    .B(_0581_),
    .C(_0522_),
    .Y(_0582_));
 sky130_fd_sc_hd__xor2_1 _1177_ (.A(\u_vreg_fir.timer_q[4] ),
    .B(_0582_),
    .X(_0583_));
 sky130_fd_sc_hd__nor2_1 _1178_ (.A(net76),
    .B(_0583_),
    .Y(_0232_));
 sky130_fd_sc_hd__nand3b_1 _1179_ (.A_N(\u_vreg_fir.timer_q[2] ),
    .B(_0508_),
    .C(_0522_),
    .Y(_0584_));
 sky130_fd_sc_hd__xor2_1 _1180_ (.A(\u_vreg_fir.timer_q[3] ),
    .B(_0584_),
    .X(_0585_));
 sky130_fd_sc_hd__nor2_1 _1181_ (.A(net76),
    .B(_0585_),
    .Y(_0233_));
 sky130_fd_sc_hd__xor2_1 _1182_ (.A(\u_vreg_fir.timer_q[2] ),
    .B(_0572_),
    .X(_0586_));
 sky130_fd_sc_hd__nand2_1 _1183_ (.A(_0502_),
    .B(_0586_),
    .Y(_0234_));
 sky130_fd_sc_hd__nor2_1 _1184_ (.A(\u_vreg_fir.timer_q[1] ),
    .B(_0522_),
    .Y(_0587_));
 sky130_fd_sc_hd__a211oi_1 _1185_ (.A1(_0074_),
    .A2(_0522_),
    .B1(_0587_),
    .C1(net76),
    .Y(_0235_));
 sky130_fd_sc_hd__xnor2_1 _1186_ (.A(\u_vreg_fir.timer_q[0] ),
    .B(_0522_),
    .Y(_0588_));
 sky130_fd_sc_hd__nor2_1 _1187_ (.A(net76),
    .B(_0588_),
    .Y(_0236_));
 sky130_fd_sc_hd__inv_1 _1188_ (.A(_0091_),
    .Y(_0589_));
 sky130_fd_sc_hd__o21ai_0 _1189_ (.A1(_0092_),
    .A2(_0589_),
    .B1(net18),
    .Y(_0590_));
 sky130_fd_sc_hd__inv_1 _1190_ (.A(_0123_),
    .Y(_0591_));
 sky130_fd_sc_hd__nand2_1 _1191_ (.A(_0124_),
    .B(_0132_),
    .Y(_0592_));
 sky130_fd_sc_hd__nand2_1 _1192_ (.A(_0591_),
    .B(_0592_),
    .Y(_0593_));
 sky130_fd_sc_hd__nand2_1 _1193_ (.A(_0092_),
    .B(_0589_),
    .Y(_0594_));
 sky130_fd_sc_hd__a211oi_1 _1194_ (.A1(_0117_),
    .A2(_0593_),
    .B1(_0594_),
    .C1(_0116_),
    .Y(_0595_));
 sky130_fd_sc_hd__nor2_1 _1195_ (.A(_0590_),
    .B(_0595_),
    .Y(_0596_));
 sky130_fd_sc_hd__a21oi_1 _1196_ (.A1(_0112_),
    .A2(_0037_),
    .B1(_0111_),
    .Y(_0597_));
 sky130_fd_sc_hd__a21o_1 _1198_ (.A1(_0100_),
    .A2(_0125_),
    .B1(_0099_),
    .X(_0599_));
 sky130_fd_sc_hd__nand3_1 _1199_ (.A(_0070_),
    .B(_0131_),
    .C(_0599_),
    .Y(_0600_));
 sky130_fd_sc_hd__a21oi_1 _1200_ (.A1(_0070_),
    .A2(_0130_),
    .B1(_0069_),
    .Y(_0601_));
 sky130_fd_sc_hd__nor2_1 _1201_ (.A(_0121_),
    .B(_0127_),
    .Y(_0602_));
 sky130_fd_sc_hd__or3_1 _1203_ (.A(_0121_),
    .B(_0128_),
    .C(_0127_),
    .X(_0604_));
 sky130_fd_sc_hd__o21ai_0 _1204_ (.A1(_0121_),
    .A2(_0122_),
    .B1(_0604_),
    .Y(_0605_));
 sky130_fd_sc_hd__a31o_2 _1205_ (.A1(_0600_),
    .A2(_0601_),
    .A3(_0602_),
    .B1(_0605_),
    .X(_0606_));
 sky130_fd_sc_hd__a211o_1 _1206_ (.A1(_0068_),
    .A2(_0002_),
    .B1(_0144_),
    .C1(_0113_),
    .X(_0607_));
 sky130_fd_sc_hd__o211ai_1 _1207_ (.A1(_0145_),
    .A2(_0144_),
    .B1(_0607_),
    .C1(_0119_),
    .Y(_0608_));
 sky130_fd_sc_hd__and2_1 _1208_ (.A(_0042_),
    .B(_0045_),
    .X(_0609_));
 sky130_fd_sc_hd__nor4_1 _1209_ (.A(_0118_),
    .B(_0054_),
    .C(_0041_),
    .D(_0609_),
    .Y(_0610_));
 sky130_fd_sc_hd__o211a_1 _1210_ (.A1(_0054_),
    .A2(_0055_),
    .B1(_0046_),
    .C1(_0042_),
    .X(_0611_));
 sky130_fd_sc_hd__nor3_1 _1211_ (.A(_0041_),
    .B(_0609_),
    .C(_0611_),
    .Y(_0612_));
 sky130_fd_sc_hd__and4_1 _1212_ (.A(_0070_),
    .B(_0131_),
    .C(_0100_),
    .D(_0126_),
    .X(_0613_));
 sky130_fd_sc_hd__nand3_1 _1213_ (.A(_0122_),
    .B(_0128_),
    .C(_0613_),
    .Y(_0614_));
 sky130_fd_sc_hd__a211o_1 _1214_ (.A1(_0608_),
    .A2(_0610_),
    .B1(_0612_),
    .C1(_0614_),
    .X(_0615_));
 sky130_fd_sc_hd__nand2_1 _1215_ (.A(_0112_),
    .B(_0038_),
    .Y(_0616_));
 sky130_fd_sc_hd__a21o_1 _1216_ (.A1(_0606_),
    .A2(_0615_),
    .B1(_0616_),
    .X(_0617_));
 sky130_fd_sc_hd__nand2_1 _1217_ (.A(_0133_),
    .B(_0124_),
    .Y(_0618_));
 sky130_fd_sc_hd__nand3_1 _1218_ (.A(_0092_),
    .B(_0117_),
    .C(net18),
    .Y(_0619_));
 sky130_fd_sc_hd__a211oi_1 _1219_ (.A1(_0597_),
    .A2(_0617_),
    .B1(_0618_),
    .C1(_0619_),
    .Y(_0620_));
 sky130_fd_sc_hd__nor2_1 _1220_ (.A(net18),
    .B(net58),
    .Y(_0621_));
 sky130_fd_sc_hd__nor3_1 _1221_ (.A(_0596_),
    .B(_0620_),
    .C(_0621_),
    .Y(_0237_));
 sky130_fd_sc_hd__inv_1 _1222_ (.A(_0117_),
    .Y(_0622_));
 sky130_fd_sc_hd__nand3_1 _1223_ (.A(_0133_),
    .B(_0112_),
    .C(_0124_),
    .Y(_0623_));
 sky130_fd_sc_hd__o21ai_0 _1224_ (.A1(_0042_),
    .A2(_0041_),
    .B1(_0126_),
    .Y(_0624_));
 sky130_fd_sc_hd__nand2b_1 _1225_ (.A_N(_0125_),
    .B(_0624_),
    .Y(_0625_));
 sky130_fd_sc_hd__a211oi_1 _1226_ (.A1(_0145_),
    .A2(_0003_),
    .B1(_0144_),
    .C1(_0118_),
    .Y(_0626_));
 sky130_fd_sc_hd__o211ai_1 _1227_ (.A1(_0118_),
    .A2(_0119_),
    .B1(_0055_),
    .C1(_0046_),
    .Y(_0627_));
 sky130_fd_sc_hd__a21oi_1 _1228_ (.A1(_0054_),
    .A2(_0046_),
    .B1(_0045_),
    .Y(_0628_));
 sky130_fd_sc_hd__nor2_1 _1229_ (.A(_0125_),
    .B(_0041_),
    .Y(_0629_));
 sky130_fd_sc_hd__o211ai_1 _1230_ (.A1(_0626_),
    .A2(_0627_),
    .B1(_0628_),
    .C1(_0629_),
    .Y(_0630_));
 sky130_fd_sc_hd__a21o_1 _1231_ (.A1(_0128_),
    .A2(_0069_),
    .B1(_0127_),
    .X(_0631_));
 sky130_fd_sc_hd__a2111oi_0 _1232_ (.A1(_0625_),
    .A2(_0630_),
    .B1(_0631_),
    .C1(_0099_),
    .D1(_0130_),
    .Y(_0632_));
 sky130_fd_sc_hd__nor3_1 _1233_ (.A(_0100_),
    .B(_0130_),
    .C(_0099_),
    .Y(_0633_));
 sky130_fd_sc_hd__o211ai_1 _1234_ (.A1(_0131_),
    .A2(_0130_),
    .B1(_0128_),
    .C1(_0070_),
    .Y(_0634_));
 sky130_fd_sc_hd__nor2_1 _1235_ (.A(_0633_),
    .B(_0634_),
    .Y(_0635_));
 sky130_fd_sc_hd__o211ai_1 _1236_ (.A1(_0631_),
    .A2(_0635_),
    .B1(_0038_),
    .C1(_0122_),
    .Y(_0636_));
 sky130_fd_sc_hd__inv_1 _1237_ (.A(_0124_),
    .Y(_0637_));
 sky130_fd_sc_hd__a21oi_1 _1238_ (.A1(_0133_),
    .A2(_0111_),
    .B1(_0132_),
    .Y(_0638_));
 sky130_fd_sc_hd__a21oi_1 _1239_ (.A1(_0038_),
    .A2(_0121_),
    .B1(_0037_),
    .Y(_0639_));
 sky130_fd_sc_hd__o221ai_1 _1240_ (.A1(_0637_),
    .A2(_0638_),
    .B1(_0639_),
    .B2(_0623_),
    .C1(_0591_),
    .Y(_0640_));
 sky130_fd_sc_hd__a21oi_1 _1241_ (.A1(_0117_),
    .A2(_0640_),
    .B1(_0116_),
    .Y(_0641_));
 sky130_fd_sc_hd__o41ai_1 _1242_ (.A1(_0622_),
    .A2(_0623_),
    .A3(_0632_),
    .A4(_0636_),
    .B1(_0641_),
    .Y(_0642_));
 sky130_fd_sc_hd__o21bai_1 _1243_ (.A1(_0594_),
    .A2(_0642_),
    .B1_N(_0590_),
    .Y(_0643_));
 sky130_fd_sc_hd__o21a_1 _1244_ (.A1(net77),
    .A2(net57),
    .B1(_0643_),
    .X(_0238_));
 sky130_fd_sc_hd__nor2_1 _1245_ (.A(net18),
    .B(net56),
    .Y(_0644_));
 sky130_fd_sc_hd__nor3_1 _1246_ (.A(_0596_),
    .B(_0620_),
    .C(_0644_),
    .Y(_0239_));
 sky130_fd_sc_hd__o21a_1 _1248_ (.A1(net77),
    .A2(net54),
    .B1(_0643_),
    .X(_0240_));
 sky130_fd_sc_hd__nor2_1 _1249_ (.A(net18),
    .B(net53),
    .Y(_0646_));
 sky130_fd_sc_hd__nor3_1 _1250_ (.A(_0596_),
    .B(_0620_),
    .C(_0646_),
    .Y(_0241_));
 sky130_fd_sc_hd__o21a_1 _1251_ (.A1(net77),
    .A2(net52),
    .B1(_0643_),
    .X(_0242_));
 sky130_fd_sc_hd__nor2_1 _1252_ (.A(net18),
    .B(net51),
    .Y(_0647_));
 sky130_fd_sc_hd__nor3_1 _1253_ (.A(_0596_),
    .B(_0620_),
    .C(_0647_),
    .Y(_0243_));
 sky130_fd_sc_hd__o21a_1 _1254_ (.A1(net77),
    .A2(net50),
    .B1(_0643_),
    .X(_0244_));
 sky130_fd_sc_hd__nor2_1 _1255_ (.A(net18),
    .B(net49),
    .Y(_0648_));
 sky130_fd_sc_hd__nor3_1 _1256_ (.A(_0596_),
    .B(_0620_),
    .C(_0648_),
    .Y(_0245_));
 sky130_fd_sc_hd__o21a_1 _1257_ (.A1(net77),
    .A2(net48),
    .B1(_0643_),
    .X(_0246_));
 sky130_fd_sc_hd__nor2_1 _1258_ (.A(net18),
    .B(net47),
    .Y(_0649_));
 sky130_fd_sc_hd__nor3_1 _1259_ (.A(_0596_),
    .B(_0620_),
    .C(_0649_),
    .Y(_0247_));
 sky130_fd_sc_hd__o21a_1 _1260_ (.A1(net77),
    .A2(net46),
    .B1(_0643_),
    .X(_0248_));
 sky130_fd_sc_hd__nor2_1 _1261_ (.A(net18),
    .B(net45),
    .Y(_0650_));
 sky130_fd_sc_hd__nor3_1 _1262_ (.A(_0596_),
    .B(_0620_),
    .C(_0650_),
    .Y(_0249_));
 sky130_fd_sc_hd__xor2_1 _1263_ (.A(_0092_),
    .B(_0642_),
    .X(_0651_));
 sky130_fd_sc_hd__mux2_2 _1264_ (.A0(net43),
    .A1(_0651_),
    .S(net18),
    .X(_0250_));
 sky130_fd_sc_hd__a21oi_1 _1265_ (.A1(_0597_),
    .A2(_0617_),
    .B1(_0618_),
    .Y(_0652_));
 sky130_fd_sc_hd__nand2_1 _1266_ (.A(_0117_),
    .B(net18),
    .Y(_0653_));
 sky130_fd_sc_hd__inv_1 _1267_ (.A(net18),
    .Y(_0654_));
 sky130_fd_sc_hd__nand2_1 _1268_ (.A(_0654_),
    .B(net42),
    .Y(_0655_));
 sky130_fd_sc_hd__a211oi_1 _1269_ (.A1(_0606_),
    .A2(_0615_),
    .B1(_0616_),
    .C1(_0618_),
    .Y(_0656_));
 sky130_fd_sc_hd__nor2_1 _1270_ (.A(_0597_),
    .B(_0618_),
    .Y(_0657_));
 sky130_fd_sc_hd__o311ai_0 _1271_ (.A1(_0593_),
    .A2(_0656_),
    .A3(_0657_),
    .B1(net18),
    .C1(_0622_),
    .Y(_0658_));
 sky130_fd_sc_hd__o311ai_0 _1272_ (.A1(_0593_),
    .A2(_0652_),
    .A3(_0653_),
    .B1(_0655_),
    .C1(_0658_),
    .Y(_0251_));
 sky130_fd_sc_hd__o21ai_0 _1273_ (.A1(_0632_),
    .A2(_0636_),
    .B1(_0639_),
    .Y(_0659_));
 sky130_fd_sc_hd__nand3_1 _1274_ (.A(_0124_),
    .B(net77),
    .C(_0638_),
    .Y(_0660_));
 sky130_fd_sc_hd__and2_1 _1275_ (.A(_0133_),
    .B(_0112_),
    .X(_0661_));
 sky130_fd_sc_hd__nor3_1 _1276_ (.A(_0637_),
    .B(_0654_),
    .C(_0661_),
    .Y(_0662_));
 sky130_fd_sc_hd__nor3_1 _1277_ (.A(_0124_),
    .B(_0654_),
    .C(_0638_),
    .Y(_0663_));
 sky130_fd_sc_hd__a221oi_1 _1278_ (.A1(_0654_),
    .A2(net41),
    .B1(_0638_),
    .B2(_0662_),
    .C1(_0663_),
    .Y(_0664_));
 sky130_fd_sc_hd__nand4_1 _1279_ (.A(_0637_),
    .B(net77),
    .C(_0661_),
    .D(_0659_),
    .Y(_0665_));
 sky130_fd_sc_hd__o211ai_1 _1280_ (.A1(_0659_),
    .A2(_0660_),
    .B1(_0664_),
    .C1(_0665_),
    .Y(_0252_));
 sky130_fd_sc_hd__a211oi_1 _1281_ (.A1(_0597_),
    .A2(_0617_),
    .B1(_0133_),
    .C1(_0654_),
    .Y(_0666_));
 sky130_fd_sc_hd__and4_1 _1282_ (.A(_0133_),
    .B(net77),
    .C(_0597_),
    .D(_0617_),
    .X(_0667_));
 sky130_fd_sc_hd__a211o_1 _1283_ (.A1(_0654_),
    .A2(net40),
    .B1(_0666_),
    .C1(_0667_),
    .X(_0253_));
 sky130_fd_sc_hd__xor2_1 _1284_ (.A(_0112_),
    .B(_0659_),
    .X(_0668_));
 sky130_fd_sc_hd__mux2_2 _1285_ (.A0(net39),
    .A1(_0668_),
    .S(net18),
    .X(_0254_));
 sky130_fd_sc_hd__and2_1 _1286_ (.A(_0606_),
    .B(_0615_),
    .X(_0669_));
 sky130_fd_sc_hd__xnor2_1 _1287_ (.A(_0038_),
    .B(_0669_),
    .Y(_0670_));
 sky130_fd_sc_hd__mux2_2 _1288_ (.A0(net38),
    .A1(_0670_),
    .S(net18),
    .X(_0255_));
 sky130_fd_sc_hd__nand2_1 _1289_ (.A(_0625_),
    .B(_0630_),
    .Y(_0671_));
 sky130_fd_sc_hd__and2_1 _1290_ (.A(_0131_),
    .B(_0100_),
    .X(_0672_));
 sky130_fd_sc_hd__nand3_1 _1291_ (.A(_0128_),
    .B(_0070_),
    .C(_0672_),
    .Y(_0673_));
 sky130_fd_sc_hd__a21o_1 _1292_ (.A1(_0131_),
    .A2(_0099_),
    .B1(_0130_),
    .X(_0674_));
 sky130_fd_sc_hd__a31oi_1 _1293_ (.A1(_0128_),
    .A2(_0070_),
    .A3(_0674_),
    .B1(_0631_),
    .Y(_0675_));
 sky130_fd_sc_hd__o21ai_0 _1294_ (.A1(_0671_),
    .A2(_0673_),
    .B1(_0675_),
    .Y(_0676_));
 sky130_fd_sc_hd__xor2_1 _1295_ (.A(_0122_),
    .B(_0676_),
    .X(_0677_));
 sky130_fd_sc_hd__mux2_2 _1296_ (.A0(net37),
    .A1(_0677_),
    .S(net18),
    .X(_0256_));
 sky130_fd_sc_hd__a21oi_1 _1297_ (.A1(_0608_),
    .A2(_0610_),
    .B1(_0612_),
    .Y(_0678_));
 sky130_fd_sc_hd__nand2_1 _1298_ (.A(_0600_),
    .B(_0601_),
    .Y(_0679_));
 sky130_fd_sc_hd__a21oi_1 _1299_ (.A1(_0613_),
    .A2(_0678_),
    .B1(_0679_),
    .Y(_0680_));
 sky130_fd_sc_hd__xnor2_1 _1300_ (.A(_0128_),
    .B(_0680_),
    .Y(_0681_));
 sky130_fd_sc_hd__mux2_2 _1301_ (.A0(net36),
    .A1(_0681_),
    .S(net77),
    .X(_0257_));
 sky130_fd_sc_hd__a31oi_1 _1302_ (.A1(_0672_),
    .A2(_0625_),
    .A3(_0630_),
    .B1(_0674_),
    .Y(_0682_));
 sky130_fd_sc_hd__xnor2_1 _1303_ (.A(_0070_),
    .B(_0682_),
    .Y(_0683_));
 sky130_fd_sc_hd__mux2_2 _1304_ (.A0(net35),
    .A1(_0683_),
    .S(net77),
    .X(_0258_));
 sky130_fd_sc_hd__a31oi_1 _1305_ (.A1(_0100_),
    .A2(_0126_),
    .A3(_0678_),
    .B1(_0599_),
    .Y(_0684_));
 sky130_fd_sc_hd__xnor2_1 _1306_ (.A(_0131_),
    .B(_0684_),
    .Y(_0685_));
 sky130_fd_sc_hd__mux2_2 _1307_ (.A0(net34),
    .A1(_0685_),
    .S(net77),
    .X(_0259_));
 sky130_fd_sc_hd__xor2_1 _1308_ (.A(_0100_),
    .B(_0671_),
    .X(_0686_));
 sky130_fd_sc_hd__nor2_1 _1309_ (.A(net77),
    .B(net66),
    .Y(_0687_));
 sky130_fd_sc_hd__a21oi_1 _1310_ (.A1(net77),
    .A2(_0686_),
    .B1(_0687_),
    .Y(_0260_));
 sky130_fd_sc_hd__xnor2_1 _1311_ (.A(_0126_),
    .B(_0678_),
    .Y(_0688_));
 sky130_fd_sc_hd__nor2_1 _1312_ (.A(net77),
    .B(net65),
    .Y(_0689_));
 sky130_fd_sc_hd__a21oi_1 _1313_ (.A1(net77),
    .A2(_0688_),
    .B1(_0689_),
    .Y(_0261_));
 sky130_fd_sc_hd__o21ai_0 _1314_ (.A1(_0626_),
    .A2(_0627_),
    .B1(_0628_),
    .Y(_0690_));
 sky130_fd_sc_hd__xor2_1 _1315_ (.A(_0042_),
    .B(_0690_),
    .X(_0691_));
 sky130_fd_sc_hd__mux2_2 _1316_ (.A0(net64),
    .A1(_0691_),
    .S(net77),
    .X(_0262_));
 sky130_fd_sc_hd__nand2b_1 _1317_ (.A_N(_0118_),
    .B(_0608_),
    .Y(_0692_));
 sky130_fd_sc_hd__a21oi_1 _1318_ (.A1(_0055_),
    .A2(_0692_),
    .B1(_0054_),
    .Y(_0693_));
 sky130_fd_sc_hd__xnor2_1 _1319_ (.A(_0046_),
    .B(_0693_),
    .Y(_0694_));
 sky130_fd_sc_hd__mux2_2 _1320_ (.A0(net63),
    .A1(_0694_),
    .S(net77),
    .X(_0263_));
 sky130_fd_sc_hd__a21o_1 _1321_ (.A1(_0145_),
    .A2(_0003_),
    .B1(_0144_),
    .X(_0695_));
 sky130_fd_sc_hd__a21oi_1 _1322_ (.A1(_0119_),
    .A2(_0695_),
    .B1(_0118_),
    .Y(_0696_));
 sky130_fd_sc_hd__xnor2_1 _1323_ (.A(_0055_),
    .B(_0696_),
    .Y(_0697_));
 sky130_fd_sc_hd__mux2_2 _1324_ (.A0(net62),
    .A1(_0697_),
    .S(net77),
    .X(_0264_));
 sky130_fd_sc_hd__a21o_1 _1325_ (.A1(_0068_),
    .A2(_0002_),
    .B1(_0113_),
    .X(_0698_));
 sky130_fd_sc_hd__a211oi_1 _1326_ (.A1(_0145_),
    .A2(_0698_),
    .B1(_0144_),
    .C1(_0119_),
    .Y(_0699_));
 sky130_fd_sc_hd__nand2_1 _1327_ (.A(net77),
    .B(_0608_),
    .Y(_0700_));
 sky130_fd_sc_hd__o2bb2ai_1 _1328_ (.A1_N(_0654_),
    .A2_N(net61),
    .B1(_0699_),
    .B2(_0700_),
    .Y(_0265_));
 sky130_fd_sc_hd__xnor2_1 _1329_ (.A(_0145_),
    .B(_0003_),
    .Y(_0287_));
 sky130_fd_sc_hd__nor2_1 _1330_ (.A(net77),
    .B(net60),
    .Y(_0288_));
 sky130_fd_sc_hd__a21oi_1 _1331_ (.A1(net77),
    .A2(_0287_),
    .B1(_0288_),
    .Y(_0266_));
 sky130_fd_sc_hd__mux2_2 _1332_ (.A0(net55),
    .A1(_0004_),
    .S(net77),
    .X(_0267_));
 sky130_fd_sc_hd__mux2_2 _1333_ (.A0(net44),
    .A1(_0120_),
    .S(net77),
    .X(_0268_));
 sky130_fd_sc_hd__mux2_2 _1334_ (.A0(net33),
    .A1(_0129_),
    .S(net77),
    .X(_0269_));
 sky130_fd_sc_hd__mux2_2 _1335_ (.A0(\u_fir.delay_q[2][15] ),
    .A1(\u_fir.delay_q[1][15] ),
    .S(net18),
    .X(_0270_));
 sky130_fd_sc_hd__a31oi_1 _1336_ (.A1(\u_workload_monitor.idle_count_q[2] ),
    .A2(\u_workload_monitor.idle_count_q[1] ),
    .A3(\u_workload_monitor.idle_count_q[0] ),
    .B1(\u_workload_monitor.idle_count_q[3] ),
    .Y(_0289_));
 sky130_fd_sc_hd__nor2_1 _1337_ (.A(net77),
    .B(_0289_),
    .Y(_0271_));
 sky130_fd_sc_hd__o21ai_0 _1338_ (.A1(_0438_),
    .A2(_0451_),
    .B1(net26),
    .Y(_0290_));
 sky130_fd_sc_hd__or3_1 _1339_ (.A(net26),
    .B(_0438_),
    .C(_0451_),
    .X(_0291_));
 sky130_fd_sc_hd__a21oi_1 _1340_ (.A1(_0290_),
    .A2(_0291_),
    .B1(_0418_),
    .Y(_0272_));
 sky130_fd_sc_hd__nor2_1 _1341_ (.A(net30),
    .B(_0418_),
    .Y(_0292_));
 sky130_fd_sc_hd__nor2_1 _1342_ (.A(_0467_),
    .B(_0292_),
    .Y(_0273_));
 sky130_fd_sc_hd__nor2_1 _1343_ (.A(\u_workload_monitor.idle_count_q[3] ),
    .B(net31),
    .Y(_0293_));
 sky130_fd_sc_hd__nor2_1 _1344_ (.A(net77),
    .B(_0293_),
    .Y(_0274_));
 sky130_fd_sc_hd__mux2_2 _1345_ (.A0(\u_fir.delay_q[0][15] ),
    .A1(net8),
    .S(net18),
    .X(_0275_));
 sky130_fd_sc_hd__mux2_2 _1347_ (.A0(\u_fir.delay_q[1][15] ),
    .A1(\u_fir.delay_q[0][15] ),
    .S(net18),
    .X(_0277_));
 sky130_fd_sc_hd__mux2_2 _1348_ (.A0(net28),
    .A1(\u_vreg_fir.target_level_q[1] ),
    .S(_0491_),
    .X(_0278_));
 sky130_fd_sc_hd__o211ai_1 _1349_ (.A1(net76),
    .A2(_0507_),
    .B1(_0510_),
    .C1(_0484_),
    .Y(_0294_));
 sky130_fd_sc_hd__xor2_1 _1350_ (.A(\u_vreg_fir.timer_q[31] ),
    .B(_0294_),
    .X(_0295_));
 sky130_fd_sc_hd__nor2_1 _1351_ (.A(net76),
    .B(_0295_),
    .Y(_0279_));
 sky130_fd_sc_hd__o21a_1 _1352_ (.A1(net77),
    .A2(net59),
    .B1(_0643_),
    .X(_0280_));
 sky130_fd_sc_hd__and2_1 _1353_ (.A(clknet_1_0__leaf_clk_i),
    .B(\u_fir_icg.clk_en_latch ),
    .X(net32));
 sky130_fd_sc_hd__and2_1 _1354_ (.A(clknet_1_1__leaf_clk_i),
    .B(net88),
    .X(_0282_));
 sky130_fd_sc_hd__nand3_1 _1355_ (.A(_0654_),
    .B(net31),
    .C(net1),
    .Y(_0281_));
 sky130_fd_sc_hd__nor2_1 _1356_ (.A(net76),
    .B(net74),
    .Y(_0283_));
 sky130_fd_sc_hd__nand2b_1 _1357_ (.A_N(_0088_),
    .B(\u_workload_monitor.window_q[2] ),
    .Y(_0296_));
 sky130_fd_sc_hd__mux2i_1 _1358_ (.A0(_0296_),
    .A1(\u_workload_monitor.window_q[2] ),
    .S(_0090_),
    .Y(_0286_));
 sky130_fd_sc_hd__fa_1 _1359_ (.A(_0000_),
    .B(\u_fir.delay_q[2][15] ),
    .CIN(_0001_),
    .COUT(_0701_),
    .SUM(_0702_));
 sky130_fd_sc_hd__fa_1 _1360_ (.A(_0703_),
    .B(_0704_),
    .CIN(_0002_),
    .COUT(_0003_),
    .SUM(_0004_));
 sky130_fd_sc_hd__fa_1 _1361_ (.A(net10),
    .B(_0005_),
    .CIN(\u_fir.delay_q[0][1] ),
    .COUT(_0006_),
    .SUM(_0705_));
 sky130_fd_sc_hd__fa_1 _1362_ (.A(_0706_),
    .B(_0707_),
    .CIN(_0007_),
    .COUT(_0008_),
    .SUM(_0708_));
 sky130_fd_sc_hd__fa_1 _1363_ (.A(_0000_),
    .B(\u_fir.delay_q[2][15] ),
    .CIN(_0009_),
    .COUT(_0709_),
    .SUM(_0710_));
 sky130_fd_sc_hd__fa_1 _1364_ (.A(_0010_),
    .B(\u_fir.delay_q[2][14] ),
    .CIN(_0011_),
    .COUT(_0711_),
    .SUM(_0712_));
 sky130_fd_sc_hd__fa_1 _1365_ (.A(_0012_),
    .B(\u_fir.delay_q[2][13] ),
    .CIN(_0013_),
    .COUT(_0713_),
    .SUM(_0714_));
 sky130_fd_sc_hd__fa_1 _1366_ (.A(_0014_),
    .B(\u_fir.delay_q[2][12] ),
    .CIN(_0015_),
    .COUT(_0715_),
    .SUM(_0716_));
 sky130_fd_sc_hd__fa_1 _1367_ (.A(_0016_),
    .B(\u_fir.delay_q[2][11] ),
    .CIN(_0017_),
    .COUT(_0717_),
    .SUM(_0718_));
 sky130_fd_sc_hd__fa_1 _1368_ (.A(_0018_),
    .B(\u_fir.delay_q[2][10] ),
    .CIN(_0019_),
    .COUT(_0719_),
    .SUM(_0720_));
 sky130_fd_sc_hd__fa_1 _1369_ (.A(_0020_),
    .B(\u_fir.delay_q[2][9] ),
    .CIN(_0021_),
    .COUT(_0721_),
    .SUM(_0722_));
 sky130_fd_sc_hd__fa_1 _1370_ (.A(_0022_),
    .B(\u_fir.delay_q[2][8] ),
    .CIN(_0023_),
    .COUT(_0723_),
    .SUM(_0724_));
 sky130_fd_sc_hd__fa_1 _1371_ (.A(_0024_),
    .B(\u_fir.delay_q[2][7] ),
    .CIN(_0025_),
    .COUT(_0725_),
    .SUM(_0726_));
 sky130_fd_sc_hd__fa_1 _1372_ (.A(_0026_),
    .B(\u_fir.delay_q[2][6] ),
    .CIN(_0027_),
    .COUT(_0727_),
    .SUM(_0728_));
 sky130_fd_sc_hd__fa_1 _1373_ (.A(_0028_),
    .B(\u_fir.delay_q[2][5] ),
    .CIN(_0029_),
    .COUT(_0729_),
    .SUM(_0730_));
 sky130_fd_sc_hd__fa_1 _1374_ (.A(_0030_),
    .B(\u_fir.delay_q[2][4] ),
    .CIN(_0031_),
    .COUT(_0731_),
    .SUM(_0732_));
 sky130_fd_sc_hd__fa_1 _1375_ (.A(_0032_),
    .B(\u_fir.delay_q[2][3] ),
    .CIN(_0033_),
    .COUT(_0733_),
    .SUM(_0734_));
 sky130_fd_sc_hd__fa_1 _1376_ (.A(_0034_),
    .B(\u_fir.delay_q[2][2] ),
    .CIN(_0035_),
    .COUT(_0735_),
    .SUM(_0736_));
 sky130_fd_sc_hd__fa_1 _1377_ (.A(_0036_),
    .B(\u_fir.delay_q[2][1] ),
    .CIN(_0708_),
    .COUT(_0737_),
    .SUM(_0738_));
 sky130_fd_sc_hd__fa_1 _1378_ (.A(_0705_),
    .B(\u_fir.delay_q[2][0] ),
    .CIN(_0739_),
    .COUT(_0740_),
    .SUM(_0703_));
 sky130_fd_sc_hd__ha_1 _1379_ (.A(_0716_),
    .B(_0717_),
    .COUT(_0037_),
    .SUM(_0038_));
 sky130_fd_sc_hd__ha_1 _1380_ (.A(_0741_),
    .B(_0742_),
    .COUT(_0039_),
    .SUM(_0040_));
 sky130_fd_sc_hd__ha_1 _1381_ (.A(_0730_),
    .B(_0731_),
    .COUT(_0041_),
    .SUM(_0042_));
 sky130_fd_sc_hd__ha_1 _1382_ (.A(_0706_),
    .B(_0707_),
    .COUT(_0043_),
    .SUM(_0044_));
 sky130_fd_sc_hd__ha_1 _1383_ (.A(_0732_),
    .B(_0733_),
    .COUT(_0045_),
    .SUM(_0046_));
 sky130_fd_sc_hd__ha_1 _1384_ (.A(\u_fir.delay_q[1][14] ),
    .B(\u_fir.delay_q[1][15] ),
    .COUT(_0047_),
    .SUM(_0743_));
 sky130_fd_sc_hd__ha_1 _1385_ (.A(\u_fir.delay_q[1][13] ),
    .B(\u_fir.delay_q[1][14] ),
    .COUT(_0744_),
    .SUM(_0745_));
 sky130_fd_sc_hd__ha_1 _1386_ (.A(\u_fir.delay_q[1][12] ),
    .B(\u_fir.delay_q[1][13] ),
    .COUT(_0746_),
    .SUM(_0747_));
 sky130_fd_sc_hd__ha_1 _1387_ (.A(\u_fir.delay_q[1][11] ),
    .B(\u_fir.delay_q[1][12] ),
    .COUT(_0748_),
    .SUM(_0741_));
 sky130_fd_sc_hd__ha_1 _1388_ (.A(\u_fir.delay_q[1][10] ),
    .B(\u_fir.delay_q[1][11] ),
    .COUT(_0742_),
    .SUM(_0749_));
 sky130_fd_sc_hd__ha_1 _1389_ (.A(\u_fir.delay_q[1][9] ),
    .B(\u_fir.delay_q[1][10] ),
    .COUT(_0750_),
    .SUM(_0751_));
 sky130_fd_sc_hd__ha_1 _1390_ (.A(\u_fir.delay_q[1][8] ),
    .B(\u_fir.delay_q[1][9] ),
    .COUT(_0752_),
    .SUM(_0753_));
 sky130_fd_sc_hd__ha_1 _1391_ (.A(\u_fir.delay_q[1][7] ),
    .B(\u_fir.delay_q[1][8] ),
    .COUT(_0754_),
    .SUM(_0755_));
 sky130_fd_sc_hd__ha_1 _1392_ (.A(\u_fir.delay_q[1][6] ),
    .B(\u_fir.delay_q[1][7] ),
    .COUT(_0756_),
    .SUM(_0757_));
 sky130_fd_sc_hd__ha_1 _1393_ (.A(\u_fir.delay_q[1][5] ),
    .B(\u_fir.delay_q[1][6] ),
    .COUT(_0758_),
    .SUM(_0759_));
 sky130_fd_sc_hd__ha_1 _1394_ (.A(\u_fir.delay_q[1][4] ),
    .B(\u_fir.delay_q[1][5] ),
    .COUT(_0760_),
    .SUM(_0761_));
 sky130_fd_sc_hd__ha_1 _1395_ (.A(\u_fir.delay_q[1][3] ),
    .B(\u_fir.delay_q[1][4] ),
    .COUT(_0762_),
    .SUM(_0763_));
 sky130_fd_sc_hd__ha_1 _1396_ (.A(\u_fir.delay_q[1][2] ),
    .B(\u_fir.delay_q[1][3] ),
    .COUT(_0764_),
    .SUM(_0706_));
 sky130_fd_sc_hd__ha_1 _1397_ (.A(\u_fir.delay_q[1][1] ),
    .B(\u_fir.delay_q[1][2] ),
    .COUT(_0707_),
    .SUM(_0765_));
 sky130_fd_sc_hd__ha_1 _1398_ (.A(\u_fir.delay_q[1][0] ),
    .B(\u_fir.delay_q[1][1] ),
    .COUT(_0766_),
    .SUM(_0767_));
 sky130_fd_sc_hd__ha_1 _1399_ (.A(_0755_),
    .B(_0756_),
    .COUT(_0048_),
    .SUM(_0049_));
 sky130_fd_sc_hd__ha_1 _1400_ (.A(_0743_),
    .B(_0744_),
    .COUT(_0050_),
    .SUM(_0051_));
 sky130_fd_sc_hd__ha_1 _1401_ (.A(_0749_),
    .B(_0750_),
    .COUT(_0052_),
    .SUM(_0053_));
 sky130_fd_sc_hd__ha_1 _1402_ (.A(_0734_),
    .B(_0735_),
    .COUT(_0054_),
    .SUM(_0055_));
 sky130_fd_sc_hd__ha_1 _1403_ (.A(net4),
    .B(\u_fir.delay_q[0][10] ),
    .COUT(_0056_),
    .SUM(_0057_));
 sky130_fd_sc_hd__ha_1 _1404_ (.A(_0763_),
    .B(_0764_),
    .COUT(_0058_),
    .SUM(_0059_));
 sky130_fd_sc_hd__ha_1 _1405_ (.A(net5),
    .B(\u_fir.delay_q[0][11] ),
    .COUT(_0060_),
    .SUM(_0061_));
 sky130_fd_sc_hd__ha_1 _1406_ (.A(net9),
    .B(\u_fir.delay_q[0][0] ),
    .COUT(_0005_),
    .SUM(_0768_));
 sky130_fd_sc_hd__ha_1 _1407_ (.A(net6),
    .B(\u_fir.delay_q[0][12] ),
    .COUT(_0062_),
    .SUM(_0063_));
 sky130_fd_sc_hd__ha_1 _1408_ (.A(net10),
    .B(\u_fir.delay_q[0][1] ),
    .COUT(_0064_),
    .SUM(_0065_));
 sky130_fd_sc_hd__ha_1 _1409_ (.A(net7),
    .B(\u_fir.delay_q[0][13] ),
    .COUT(_0066_),
    .SUM(_0067_));
 sky130_fd_sc_hd__ha_1 _1410_ (.A(_0722_),
    .B(_0723_),
    .COUT(_0069_),
    .SUM(_0070_));
 sky130_fd_sc_hd__ha_1 _1411_ (.A(_0071_),
    .B(_0072_),
    .COUT(_0073_),
    .SUM(_0074_));
 sky130_fd_sc_hd__ha_1 _1412_ (.A(_0071_),
    .B(_0072_),
    .COUT(_0075_),
    .SUM(_0769_));
 sky130_fd_sc_hd__ha_1 _1413_ (.A(_0753_),
    .B(_0754_),
    .COUT(_0076_),
    .SUM(_0077_));
 sky130_fd_sc_hd__ha_1 _1414_ (.A(_0757_),
    .B(_0758_),
    .COUT(_0078_),
    .SUM(_0079_));
 sky130_fd_sc_hd__ha_1 _1415_ (.A(_0765_),
    .B(_0766_),
    .COUT(_0007_),
    .SUM(_0739_));
 sky130_fd_sc_hd__ha_1 _1416_ (.A(net17),
    .B(\u_fir.delay_q[0][8] ),
    .COUT(_0080_),
    .SUM(_0081_));
 sky130_fd_sc_hd__ha_1 _1417_ (.A(net16),
    .B(\u_fir.delay_q[0][7] ),
    .COUT(_0082_),
    .SUM(_0083_));
 sky130_fd_sc_hd__ha_1 _1418_ (.A(net19),
    .B(net20),
    .COUT(_0084_),
    .SUM(_0085_));
 sky130_fd_sc_hd__ha_1 _1419_ (.A(net19),
    .B(net18),
    .COUT(_0086_),
    .SUM(_0087_));
 sky130_fd_sc_hd__ha_1 _1420_ (.A(\u_workload_monitor.window_q[0] ),
    .B(\u_workload_monitor.window_q[1] ),
    .COUT(_0088_),
    .SUM(_0089_));
 sky130_fd_sc_hd__ha_1 _1421_ (.A(\u_workload_monitor.window_q[0] ),
    .B(\u_workload_monitor.window_q[1] ),
    .COUT(_0090_),
    .SUM(_0770_));
 sky130_fd_sc_hd__ha_1 _1422_ (.A(_0702_),
    .B(_0701_),
    .COUT(_0091_),
    .SUM(_0092_));
 sky130_fd_sc_hd__ha_1 _1423_ (.A(net20),
    .B(_0086_),
    .COUT(_0093_),
    .SUM(_0094_));
 sky130_fd_sc_hd__ha_1 _1424_ (.A(net8),
    .B(\u_fir.delay_q[0][15] ),
    .COUT(_0095_),
    .SUM(_0096_));
 sky130_fd_sc_hd__ha_1 _1425_ (.A(_0759_),
    .B(_0760_),
    .COUT(_0097_),
    .SUM(_0098_));
 sky130_fd_sc_hd__ha_1 _1426_ (.A(_0726_),
    .B(_0727_),
    .COUT(_0099_),
    .SUM(_0100_));
 sky130_fd_sc_hd__ha_1 _1427_ (.A(_0761_),
    .B(_0762_),
    .COUT(_0101_),
    .SUM(_0102_));
 sky130_fd_sc_hd__ha_1 _1428_ (.A(net15),
    .B(\u_fir.delay_q[0][6] ),
    .COUT(_0103_),
    .SUM(_0104_));
 sky130_fd_sc_hd__ha_1 _1429_ (.A(net8),
    .B(\u_fir.delay_q[0][14] ),
    .COUT(_0105_),
    .SUM(_0106_));
 sky130_fd_sc_hd__ha_1 _1430_ (.A(_0745_),
    .B(_0746_),
    .COUT(_0107_),
    .SUM(_0108_));
 sky130_fd_sc_hd__ha_1 _1431_ (.A(\u_workload_monitor.idle_count_q[0] ),
    .B(\u_workload_monitor.idle_count_q[1] ),
    .COUT(_0109_),
    .SUM(_0110_));
 sky130_fd_sc_hd__ha_1 _1432_ (.A(_0714_),
    .B(_0715_),
    .COUT(_0111_),
    .SUM(_0112_));
 sky130_fd_sc_hd__ha_1 _1433_ (.A(_0703_),
    .B(_0704_),
    .COUT(_0113_),
    .SUM(_0068_));
 sky130_fd_sc_hd__ha_1 _1434_ (.A(_0747_),
    .B(_0748_),
    .COUT(_0114_),
    .SUM(_0115_));
 sky130_fd_sc_hd__ha_1 _1435_ (.A(_0702_),
    .B(_0709_),
    .COUT(_0116_),
    .SUM(_0117_));
 sky130_fd_sc_hd__ha_1 _1436_ (.A(_0736_),
    .B(_0737_),
    .COUT(_0118_),
    .SUM(_0119_));
 sky130_fd_sc_hd__ha_1 _1437_ (.A(_0771_),
    .B(_0772_),
    .COUT(_0002_),
    .SUM(_0120_));
 sky130_fd_sc_hd__ha_1 _1438_ (.A(_0718_),
    .B(_0719_),
    .COUT(_0121_),
    .SUM(_0122_));
 sky130_fd_sc_hd__ha_1 _1439_ (.A(_0710_),
    .B(_0711_),
    .COUT(_0123_),
    .SUM(_0124_));
 sky130_fd_sc_hd__ha_1 _1440_ (.A(_0728_),
    .B(_0729_),
    .COUT(_0125_),
    .SUM(_0126_));
 sky130_fd_sc_hd__ha_1 _1441_ (.A(_0720_),
    .B(_0721_),
    .COUT(_0127_),
    .SUM(_0128_));
 sky130_fd_sc_hd__ha_1 _1442_ (.A(_0768_),
    .B(_0767_),
    .COUT(_0704_),
    .SUM(_0771_));
 sky130_fd_sc_hd__ha_1 _1443_ (.A(net2),
    .B(\u_fir.delay_q[1][0] ),
    .COUT(_0772_),
    .SUM(_0129_));
 sky130_fd_sc_hd__ha_1 _1444_ (.A(_0724_),
    .B(_0725_),
    .COUT(_0130_),
    .SUM(_0131_));
 sky130_fd_sc_hd__ha_1 _1445_ (.A(_0712_),
    .B(_0713_),
    .COUT(_0132_),
    .SUM(_0133_));
 sky130_fd_sc_hd__ha_1 _1446_ (.A(net12),
    .B(\u_fir.delay_q[0][3] ),
    .COUT(_0134_),
    .SUM(_0135_));
 sky130_fd_sc_hd__ha_1 _1447_ (.A(net14),
    .B(\u_fir.delay_q[0][5] ),
    .COUT(_0136_),
    .SUM(_0137_));
 sky130_fd_sc_hd__ha_1 _1448_ (.A(net3),
    .B(\u_fir.delay_q[0][9] ),
    .COUT(_0138_),
    .SUM(_0139_));
 sky130_fd_sc_hd__ha_1 _1449_ (.A(_0751_),
    .B(_0752_),
    .COUT(_0140_),
    .SUM(_0141_));
 sky130_fd_sc_hd__ha_1 _1450_ (.A(net11),
    .B(\u_fir.delay_q[0][2] ),
    .COUT(_0142_),
    .SUM(_0143_));
 sky130_fd_sc_hd__ha_1 _1451_ (.A(_0738_),
    .B(_0740_),
    .COUT(_0144_),
    .SUM(_0145_));
 sky130_fd_sc_hd__ha_1 _1452_ (.A(net13),
    .B(\u_fir.delay_q[0][4] ),
    .COUT(_0146_),
    .SUM(_0147_));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_clk_i (.A(clk_i),
    .X(clknet_0_clk_i));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_clk_i_regs (.A(clk_i_regs),
    .X(clknet_0_clk_i_regs));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_net32 (.A(net32),
    .X(clknet_0_net32));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_net32_regs (.A(net32_regs),
    .X(clknet_0_net32_regs));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_0__f_clk_i (.A(clknet_0_clk_i),
    .X(clknet_1_0__leaf_clk_i));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_0__f_net32 (.A(clknet_0_net32),
    .X(clknet_1_0__leaf_net32));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_1__f_clk_i (.A(delaynet_6_core_clock),
    .X(clknet_1_1__leaf_clk_i));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_2_0__f_clk_i_regs (.A(clknet_0_clk_i_regs),
    .X(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_2_1__f_clk_i_regs (.A(clknet_0_clk_i_regs),
    .X(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_2_2__f_clk_i_regs (.A(clknet_0_clk_i_regs),
    .X(clknet_2_2__leaf_clk_i_regs));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_2_3__f_clk_i_regs (.A(clknet_0_clk_i_regs),
    .X(clknet_2_3__leaf_clk_i_regs));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_0__f_net32_regs (.A(clknet_0_net32_regs),
    .X(clknet_3_0__leaf_net32_regs));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_1__f_net32_regs (.A(clknet_0_net32_regs),
    .X(clknet_3_1__leaf_net32_regs));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_2__f_net32_regs (.A(clknet_0_net32_regs),
    .X(clknet_3_2__leaf_net32_regs));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_3__f_net32_regs (.A(clknet_0_net32_regs),
    .X(clknet_3_3__leaf_net32_regs));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_4__f_net32_regs (.A(clknet_0_net32_regs),
    .X(clknet_3_4__leaf_net32_regs));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_5__f_net32_regs (.A(clknet_0_net32_regs),
    .X(clknet_3_5__leaf_net32_regs));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_6__f_net32_regs (.A(clknet_0_net32_regs),
    .X(clknet_3_6__leaf_net32_regs));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_7__f_net32_regs (.A(clknet_0_net32_regs),
    .X(clknet_3_7__leaf_net32_regs));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_regs_0_core_clock (.A(delaynet_12_core_clock),
    .X(clk_i_regs));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_regs_1_core_clock (.A(net32),
    .X(net32_regs));
 sky130_fd_sc_hd__clkbuf_8 clkload0 (.A(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__clkinvlp_4 clkload1 (.A(clknet_2_2__leaf_clk_i_regs));
 sky130_fd_sc_hd__clkinv_4 clkload2 (.A(clknet_2_3__leaf_clk_i_regs));
 sky130_fd_sc_hd__clkbuf_1 clkload3 (.A(clknet_3_0__leaf_net32_regs));
 sky130_fd_sc_hd__clkbuf_1 clkload4 (.A(clknet_3_1__leaf_net32_regs));
 sky130_fd_sc_hd__bufinv_16 clkload5 (.A(clknet_3_2__leaf_net32_regs));
 sky130_fd_sc_hd__clkinv_4 clkload6 (.A(clknet_3_3__leaf_net32_regs));
 sky130_fd_sc_hd__bufinv_16 clkload7 (.A(clknet_3_4__leaf_net32_regs));
 sky130_fd_sc_hd__clkinv_2 clkload8 (.A(clknet_3_6__leaf_net32_regs));
 sky130_fd_sc_hd__clkbuf_8 clkload9 (.A(clknet_3_7__leaf_net32_regs));
 sky130_fd_sc_hd__clkbuf_16 delaybuf_0_core_clock (.A(clknet_0_clk_i),
    .X(delaynet_0_core_clock));
 sky130_fd_sc_hd__clkbuf_16 delaybuf_10_core_clock (.A(delaynet_9_core_clock),
    .X(delaynet_10_core_clock));
 sky130_fd_sc_hd__clkbuf_16 delaybuf_11_core_clock (.A(delaynet_10_core_clock),
    .X(delaynet_11_core_clock));
 sky130_fd_sc_hd__clkbuf_16 delaybuf_12_core_clock (.A(delaynet_11_core_clock),
    .X(delaynet_12_core_clock));
 sky130_fd_sc_hd__clkbuf_16 delaybuf_1_core_clock (.A(delaynet_0_core_clock),
    .X(delaynet_1_core_clock));
 sky130_fd_sc_hd__clkbuf_16 delaybuf_2_core_clock (.A(delaynet_1_core_clock),
    .X(delaynet_2_core_clock));
 sky130_fd_sc_hd__clkbuf_16 delaybuf_3_core_clock (.A(delaynet_2_core_clock),
    .X(delaynet_3_core_clock));
 sky130_fd_sc_hd__clkbuf_16 delaybuf_4_core_clock (.A(delaynet_3_core_clock),
    .X(delaynet_4_core_clock));
 sky130_fd_sc_hd__clkbuf_16 delaybuf_5_core_clock (.A(delaynet_4_core_clock),
    .X(delaynet_5_core_clock));
 sky130_fd_sc_hd__clkbuf_16 delaybuf_6_core_clock (.A(delaynet_5_core_clock),
    .X(delaynet_6_core_clock));
 sky130_fd_sc_hd__clkbuf_16 delaybuf_7_core_clock (.A(clk_i),
    .X(delaynet_7_core_clock));
 sky130_fd_sc_hd__clkbuf_16 delaybuf_8_core_clock (.A(delaynet_7_core_clock),
    .X(delaynet_8_core_clock));
 sky130_fd_sc_hd__clkbuf_16 delaybuf_9_core_clock (.A(delaynet_8_core_clock),
    .X(delaynet_9_core_clock));
 sky130_fd_sc_hd__dlygate4sd3_1 hold82 (.A(net90),
    .X(net80));
 sky130_fd_sc_hd__dlygate4sd3_1 hold83 (.A(net85),
    .X(net81));
 sky130_fd_sc_hd__dlygate4sd3_1 hold84 (.A(net87),
    .X(net82));
 sky130_fd_sc_hd__dlygate4sd3_1 hold85 (.A(net89),
    .X(net83));
 sky130_fd_sc_hd__dlygate4sd3_1 hold86 (.A(net91),
    .X(net84));
 sky130_fd_sc_hd__dlygate4sd3_1 hold87 (.A(net1),
    .X(net85));
 sky130_fd_sc_hd__dlygate4sd3_1 hold88 (.A(net81),
    .X(net86));
 sky130_fd_sc_hd__dlygate4sd3_1 hold89 (.A(net79),
    .X(net87));
 sky130_fd_sc_hd__dlygate4sd3_1 hold90 (.A(net82),
    .X(net88));
 sky130_fd_sc_hd__dlygate4sd3_1 hold91 (.A(rst_ni),
    .X(net89));
 sky130_fd_sc_hd__dlygate4sd3_1 hold92 (.A(net83),
    .X(net90));
 sky130_fd_sc_hd__dlygate4sd3_1 hold93 (.A(net80),
    .X(net91));
 sky130_fd_sc_hd__buf_6 input1 (.A(net84),
    .X(net1));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input10 (.A(sample_i[2]),
    .X(net10));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input11 (.A(sample_i[3]),
    .X(net11));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input12 (.A(sample_i[4]),
    .X(net12));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input13 (.A(sample_i[5]),
    .X(net13));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input14 (.A(sample_i[6]),
    .X(net14));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input15 (.A(sample_i[7]),
    .X(net15));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input16 (.A(sample_i[8]),
    .X(net16));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input17 (.A(sample_i[9]),
    .X(net17));
 sky130_fd_sc_hd__buf_4 input18 (.A(sample_valid_i),
    .X(net18));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input2 (.A(sample_i[0]),
    .X(net2));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input3 (.A(sample_i[10]),
    .X(net3));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input4 (.A(sample_i[11]),
    .X(net4));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input5 (.A(sample_i[12]),
    .X(net5));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input6 (.A(sample_i[13]),
    .X(net6));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input7 (.A(sample_i[14]),
    .X(net7));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input8 (.A(sample_i[15]),
    .X(net8));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input9 (.A(sample_i[1]),
    .X(net9));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output19 (.A(net19),
    .X(activity_count_o[0]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output20 (.A(net20),
    .X(activity_count_o[1]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output21 (.A(net21),
    .X(activity_count_o[2]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output22 (.A(net22),
    .X(activity_count_o[3]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output23 (.A(net23),
    .X(activity_count_o[4]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output24 (.A(net24),
    .X(activity_count_o[5]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output25 (.A(net25),
    .X(activity_count_o[6]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output26 (.A(net26),
    .X(activity_count_o[7]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output27 (.A(net27),
    .X(actual_voltage_o[0]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output28 (.A(net28),
    .X(actual_voltage_o[1]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output29 (.A(net29),
    .X(adaptive_perf_level_o[0]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output30 (.A(net30),
    .X(adaptive_perf_level_o[1]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output31 (.A(net31),
    .X(auto_sleep_o));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output32 (.A(clknet_1_0__leaf_net32),
    .X(gated_clk_o));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output33 (.A(net29),
    .X(requested_voltage_o[0]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output34 (.A(net30),
    .X(requested_voltage_o[1]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output35 (.A(net33),
    .X(result_o[0]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output36 (.A(net34),
    .X(result_o[10]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output37 (.A(net35),
    .X(result_o[11]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output38 (.A(net36),
    .X(result_o[12]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output39 (.A(net37),
    .X(result_o[13]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output40 (.A(net38),
    .X(result_o[14]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output41 (.A(net39),
    .X(result_o[15]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output42 (.A(net40),
    .X(result_o[16]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output43 (.A(net41),
    .X(result_o[17]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output44 (.A(net42),
    .X(result_o[18]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output45 (.A(net43),
    .X(result_o[19]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output46 (.A(net44),
    .X(result_o[1]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output47 (.A(net45),
    .X(result_o[20]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output48 (.A(net46),
    .X(result_o[21]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output49 (.A(net47),
    .X(result_o[22]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output50 (.A(net48),
    .X(result_o[23]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output51 (.A(net49),
    .X(result_o[24]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output52 (.A(net50),
    .X(result_o[25]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output53 (.A(net51),
    .X(result_o[26]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output54 (.A(net52),
    .X(result_o[27]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output55 (.A(net53),
    .X(result_o[28]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output56 (.A(net54),
    .X(result_o[29]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output57 (.A(net55),
    .X(result_o[2]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output58 (.A(net56),
    .X(result_o[30]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output59 (.A(net57),
    .X(result_o[31]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output60 (.A(net58),
    .X(result_o[32]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output61 (.A(net59),
    .X(result_o[33]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output62 (.A(net60),
    .X(result_o[3]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output63 (.A(net61),
    .X(result_o[4]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output64 (.A(net62),
    .X(result_o[5]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output65 (.A(net63),
    .X(result_o[6]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output66 (.A(net64),
    .X(result_o[7]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output67 (.A(net65),
    .X(result_o[8]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output68 (.A(net66),
    .X(result_o[9]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output69 (.A(net67),
    .X(result_valid_o));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output70 (.A(net68),
    .X(voltage_stable_o));
 sky130_fd_sc_hd__buf_4 place76 (.A(_0522_),
    .X(net74));
 sky130_fd_sc_hd__buf_4 place77 (.A(_0521_),
    .X(net75));
 sky130_fd_sc_hd__buf_4 place78 (.A(_0476_),
    .X(net76));
 sky130_fd_sc_hd__buf_4 place79 (.A(net18),
    .X(net77));
 sky130_fd_sc_hd__buf_4 place80 (.A(net1),
    .X(net78));
 sky130_fd_sc_hd__buf_4 place81 (.A(net86),
    .X(net79));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[0][0]$_DFFE_PN0P_  (.D(_0188_),
    .Q(\u_fir.delay_q[0][0] ),
    .RESET_B(net78),
    .CLK(clknet_3_0__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[0][10]$_DFFE_PN0P_  (.D(_0178_),
    .Q(\u_fir.delay_q[0][10] ),
    .RESET_B(net78),
    .CLK(clknet_3_4__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[0][11]$_DFFE_PN0P_  (.D(_0177_),
    .Q(\u_fir.delay_q[0][11] ),
    .RESET_B(net78),
    .CLK(clknet_3_4__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[0][12]$_DFFE_PN0P_  (.D(_0176_),
    .Q(\u_fir.delay_q[0][12] ),
    .RESET_B(net78),
    .CLK(clknet_3_5__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[0][13]$_DFFE_PN0P_  (.D(_0175_),
    .Q(\u_fir.delay_q[0][13] ),
    .RESET_B(net79),
    .CLK(clknet_3_5__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[0][14]$_DFFE_PN0P_  (.D(_0174_),
    .Q(\u_fir.delay_q[0][14] ),
    .RESET_B(net79),
    .CLK(clknet_3_5__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[0][15]$_DFFE_PN0P_  (.D(_0275_),
    .Q(\u_fir.delay_q[0][15] ),
    .RESET_B(net79),
    .CLK(clknet_3_5__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[0][1]$_DFFE_PN0P_  (.D(_0187_),
    .Q(\u_fir.delay_q[0][1] ),
    .RESET_B(net78),
    .CLK(clknet_3_0__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[0][2]$_DFFE_PN0P_  (.D(_0186_),
    .Q(\u_fir.delay_q[0][2] ),
    .RESET_B(net78),
    .CLK(clknet_3_0__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[0][3]$_DFFE_PN0P_  (.D(_0185_),
    .Q(\u_fir.delay_q[0][3] ),
    .RESET_B(net78),
    .CLK(clknet_3_0__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[0][4]$_DFFE_PN0P_  (.D(_0184_),
    .Q(\u_fir.delay_q[0][4] ),
    .RESET_B(net78),
    .CLK(clknet_3_0__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[0][5]$_DFFE_PN0P_  (.D(_0183_),
    .Q(\u_fir.delay_q[0][5] ),
    .RESET_B(net78),
    .CLK(clknet_3_0__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[0][6]$_DFFE_PN0P_  (.D(_0182_),
    .Q(\u_fir.delay_q[0][6] ),
    .RESET_B(net78),
    .CLK(clknet_3_1__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[0][7]$_DFFE_PN0P_  (.D(_0181_),
    .Q(\u_fir.delay_q[0][7] ),
    .RESET_B(net78),
    .CLK(clknet_3_1__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[0][8]$_DFFE_PN0P_  (.D(_0180_),
    .Q(\u_fir.delay_q[0][8] ),
    .RESET_B(net78),
    .CLK(clknet_3_1__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[0][9]$_DFFE_PN0P_  (.D(_0179_),
    .Q(\u_fir.delay_q[0][9] ),
    .RESET_B(net78),
    .CLK(clknet_3_4__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[1][0]$_DFFE_PN0P_  (.D(_0204_),
    .Q(\u_fir.delay_q[1][0] ),
    .RESET_B(net78),
    .CLK(clknet_3_0__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[1][10]$_DFFE_PN0P_  (.D(_0194_),
    .Q(\u_fir.delay_q[1][10] ),
    .RESET_B(net78),
    .CLK(clknet_3_4__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[1][11]$_DFFE_PN0P_  (.D(_0193_),
    .Q(\u_fir.delay_q[1][11] ),
    .RESET_B(net78),
    .CLK(clknet_3_4__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[1][12]$_DFFE_PN0P_  (.D(_0192_),
    .Q(\u_fir.delay_q[1][12] ),
    .RESET_B(net78),
    .CLK(clknet_3_5__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[1][13]$_DFFE_PN0P_  (.D(_0191_),
    .Q(\u_fir.delay_q[1][13] ),
    .RESET_B(net79),
    .CLK(clknet_3_5__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[1][14]$_DFFE_PN0P_  (.D(_0190_),
    .Q(\u_fir.delay_q[1][14] ),
    .RESET_B(net79),
    .CLK(clknet_3_5__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[1][15]$_DFFE_PN0P_  (.D(_0277_),
    .Q(\u_fir.delay_q[1][15] ),
    .RESET_B(net79),
    .CLK(clknet_3_5__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[1][1]$_DFFE_PN0P_  (.D(_0203_),
    .Q(\u_fir.delay_q[1][1] ),
    .RESET_B(net78),
    .CLK(clknet_3_0__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[1][2]$_DFFE_PN0P_  (.D(_0202_),
    .Q(\u_fir.delay_q[1][2] ),
    .RESET_B(net78),
    .CLK(clknet_3_0__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[1][3]$_DFFE_PN0P_  (.D(_0201_),
    .Q(\u_fir.delay_q[1][3] ),
    .RESET_B(net78),
    .CLK(clknet_3_2__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[1][4]$_DFFE_PN0P_  (.D(_0200_),
    .Q(\u_fir.delay_q[1][4] ),
    .RESET_B(net78),
    .CLK(clknet_3_0__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[1][5]$_DFFE_PN0P_  (.D(_0199_),
    .Q(\u_fir.delay_q[1][5] ),
    .RESET_B(net78),
    .CLK(clknet_3_1__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[1][6]$_DFFE_PN0P_  (.D(_0198_),
    .Q(\u_fir.delay_q[1][6] ),
    .RESET_B(net78),
    .CLK(clknet_3_1__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[1][7]$_DFFE_PN0P_  (.D(_0197_),
    .Q(\u_fir.delay_q[1][7] ),
    .RESET_B(net78),
    .CLK(clknet_3_1__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[1][8]$_DFFE_PN0P_  (.D(_0196_),
    .Q(\u_fir.delay_q[1][8] ),
    .RESET_B(net78),
    .CLK(clknet_3_1__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[1][9]$_DFFE_PN0P_  (.D(_0195_),
    .Q(\u_fir.delay_q[1][9] ),
    .RESET_B(net78),
    .CLK(clknet_3_1__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[2][0]$_DFFE_PN0P_  (.D(_0162_),
    .Q(\u_fir.delay_q[2][0] ),
    .RESET_B(net78),
    .CLK(clknet_3_2__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[2][10]$_DFFE_PN0P_  (.D(_0152_),
    .Q(\u_fir.delay_q[2][10] ),
    .RESET_B(net78),
    .CLK(clknet_3_4__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[2][11]$_DFFE_PN0P_  (.D(_0151_),
    .Q(\u_fir.delay_q[2][11] ),
    .RESET_B(net78),
    .CLK(clknet_3_4__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[2][12]$_DFFE_PN0P_  (.D(_0150_),
    .Q(\u_fir.delay_q[2][12] ),
    .RESET_B(net78),
    .CLK(clknet_3_4__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[2][13]$_DFFE_PN0P_  (.D(_0149_),
    .Q(\u_fir.delay_q[2][13] ),
    .RESET_B(net79),
    .CLK(clknet_3_5__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[2][14]$_DFFE_PN0P_  (.D(_0148_),
    .Q(\u_fir.delay_q[2][14] ),
    .RESET_B(net79),
    .CLK(clknet_3_5__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[2][15]$_DFFE_PN0P_  (.D(_0270_),
    .Q(\u_fir.delay_q[2][15] ),
    .RESET_B(net79),
    .CLK(clknet_3_5__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[2][1]$_DFFE_PN0P_  (.D(_0161_),
    .Q(\u_fir.delay_q[2][1] ),
    .RESET_B(net78),
    .CLK(clknet_3_0__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[2][2]$_DFFE_PN0P_  (.D(_0160_),
    .Q(\u_fir.delay_q[2][2] ),
    .RESET_B(net78),
    .CLK(clknet_3_2__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[2][3]$_DFFE_PN0P_  (.D(_0159_),
    .Q(\u_fir.delay_q[2][3] ),
    .RESET_B(net78),
    .CLK(clknet_3_3__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[2][4]$_DFFE_PN0P_  (.D(_0158_),
    .Q(\u_fir.delay_q[2][4] ),
    .RESET_B(net1),
    .CLK(clknet_3_3__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[2][5]$_DFFE_PN0P_  (.D(_0157_),
    .Q(\u_fir.delay_q[2][5] ),
    .RESET_B(net78),
    .CLK(clknet_3_1__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[2][6]$_DFFE_PN0P_  (.D(_0156_),
    .Q(\u_fir.delay_q[2][6] ),
    .RESET_B(net78),
    .CLK(clknet_3_1__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[2][7]$_DFFE_PN0P_  (.D(_0155_),
    .Q(\u_fir.delay_q[2][7] ),
    .RESET_B(net78),
    .CLK(clknet_3_1__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[2][8]$_DFFE_PN0P_  (.D(_0154_),
    .Q(\u_fir.delay_q[2][8] ),
    .RESET_B(net78),
    .CLK(clknet_3_1__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.delay_q[2][9]$_DFFE_PN0P_  (.D(_0153_),
    .Q(\u_fir.delay_q[2][9] ),
    .RESET_B(net78),
    .CLK(clknet_3_4__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[0]$_DFFE_PN0P_  (.D(_0269_),
    .Q(net33),
    .RESET_B(net78),
    .CLK(clknet_3_0__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[10]$_DFFE_PN0P_  (.D(_0259_),
    .Q(net34),
    .RESET_B(net1),
    .CLK(clknet_3_3__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[11]$_DFFE_PN0P_  (.D(_0258_),
    .Q(net35),
    .RESET_B(net1),
    .CLK(clknet_3_3__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[12]$_DFFE_PN0P_  (.D(_0257_),
    .Q(net36),
    .RESET_B(net79),
    .CLK(clknet_3_6__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[13]$_DFFE_PN0P_  (.D(_0256_),
    .Q(net37),
    .RESET_B(net79),
    .CLK(clknet_3_7__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[14]$_DFFE_PN0P_  (.D(_0255_),
    .Q(net38),
    .RESET_B(net79),
    .CLK(clknet_3_5__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[15]$_DFFE_PN0P_  (.D(_0254_),
    .Q(net39),
    .RESET_B(net79),
    .CLK(clknet_3_7__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[16]$_DFFE_PN0P_  (.D(_0253_),
    .Q(net40),
    .RESET_B(net79),
    .CLK(clknet_3_6__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[17]$_DFFE_PN0P_  (.D(_0252_),
    .Q(net41),
    .RESET_B(net79),
    .CLK(clknet_3_6__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[18]$_DFFE_PN0P_  (.D(_0251_),
    .Q(net42),
    .RESET_B(net79),
    .CLK(clknet_3_7__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[19]$_DFFE_PN0P_  (.D(_0250_),
    .Q(net43),
    .RESET_B(net79),
    .CLK(clknet_3_5__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[1]$_DFFE_PN0P_  (.D(_0268_),
    .Q(net44),
    .RESET_B(net78),
    .CLK(clknet_3_2__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[20]$_DFFE_PN0P_  (.D(_0249_),
    .Q(net45),
    .RESET_B(net79),
    .CLK(clknet_3_7__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[21]$_DFFE_PN0P_  (.D(_0248_),
    .Q(net46),
    .RESET_B(net79),
    .CLK(clknet_3_6__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[22]$_DFFE_PN0P_  (.D(_0247_),
    .Q(net47),
    .RESET_B(net79),
    .CLK(clknet_3_7__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[23]$_DFFE_PN0P_  (.D(_0246_),
    .Q(net48),
    .RESET_B(net79),
    .CLK(clknet_3_6__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[24]$_DFFE_PN0P_  (.D(_0245_),
    .Q(net49),
    .RESET_B(net79),
    .CLK(clknet_3_7__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[25]$_DFFE_PN0P_  (.D(_0244_),
    .Q(net50),
    .RESET_B(net79),
    .CLK(clknet_3_6__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[26]$_DFFE_PN0P_  (.D(_0243_),
    .Q(net51),
    .RESET_B(net79),
    .CLK(clknet_3_7__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[27]$_DFFE_PN0P_  (.D(_0242_),
    .Q(net52),
    .RESET_B(net79),
    .CLK(clknet_3_6__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[28]$_DFFE_PN0P_  (.D(_0241_),
    .Q(net53),
    .RESET_B(net79),
    .CLK(clknet_3_7__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[29]$_DFFE_PN0P_  (.D(_0240_),
    .Q(net54),
    .RESET_B(net79),
    .CLK(clknet_3_6__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[2]$_DFFE_PN0P_  (.D(_0267_),
    .Q(net55),
    .RESET_B(net78),
    .CLK(clknet_3_2__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[30]$_DFFE_PN0P_  (.D(_0239_),
    .Q(net56),
    .RESET_B(net79),
    .CLK(clknet_3_7__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[31]$_DFFE_PN0P_  (.D(_0238_),
    .Q(net57),
    .RESET_B(net79),
    .CLK(clknet_3_3__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[32]$_DFFE_PN0P_  (.D(_0237_),
    .Q(net58),
    .RESET_B(net79),
    .CLK(clknet_3_7__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[33]$_DFFE_PN0P_  (.D(_0280_),
    .Q(net59),
    .RESET_B(net79),
    .CLK(clknet_3_3__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[3]$_DFFE_PN0P_  (.D(_0266_),
    .Q(net60),
    .RESET_B(net78),
    .CLK(clknet_3_2__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[4]$_DFFE_PN0P_  (.D(_0265_),
    .Q(net61),
    .RESET_B(net79),
    .CLK(clknet_3_6__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[5]$_DFFE_PN0P_  (.D(_0264_),
    .Q(net62),
    .RESET_B(net78),
    .CLK(clknet_3_2__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[6]$_DFFE_PN0P_  (.D(_0263_),
    .Q(net63),
    .RESET_B(net78),
    .CLK(clknet_3_2__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[7]$_DFFE_PN0P_  (.D(_0262_),
    .Q(net64),
    .RESET_B(net1),
    .CLK(clknet_3_2__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[8]$_DFFE_PN0P_  (.D(_0261_),
    .Q(net65),
    .RESET_B(net1),
    .CLK(clknet_3_3__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_o[9]$_DFFE_PN0P_  (.D(_0260_),
    .Q(net66),
    .RESET_B(net1),
    .CLK(clknet_3_6__leaf_net32_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_fir.result_valid_o$_DFF_PN0_  (.D(net18),
    .Q(net67),
    .RESET_B(net79),
    .CLK(clknet_3_7__leaf_net32_regs));
 sky130_fd_sc_hd__dlxtn_1 \u_fir_icg.clk_en_latch$_DLATCH_N_  (.D(_0281_),
    .Q(\u_fir_icg.clk_en_latch ),
    .GATE_N(_0282_));
 sky130_fd_sc_hd__dfstp_2 \u_vreg_fir.current_level_q[0]$_DFFE_PN1P_  (.D(_0205_),
    .Q(net27),
    .SET_B(net79),
    .CLK(clknet_2_3__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.current_level_q[1]$_DFFE_PN0P_  (.D(_0278_),
    .Q(net28),
    .RESET_B(net79),
    .CLK(clknet_2_3__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfstp_2 \u_vreg_fir.stable_q$_DFF_PN1_  (.D(_0283_),
    .Q(net68),
    .SET_B(net79),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfstp_2 \u_vreg_fir.target_level_q[0]$_DFFE_PN1P_  (.D(net29),
    .Q(\u_vreg_fir.target_level_q[0] ),
    .SET_B(net79),
    .CLK(clknet_2_3__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.target_level_q[1]$_DFFE_PN0P_  (.D(net30),
    .Q(\u_vreg_fir.target_level_q[1] ),
    .RESET_B(net79),
    .CLK(clknet_2_3__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[0]$_DFFE_PN0P_  (.D(_0236_),
    .Q(\u_vreg_fir.timer_q[0] ),
    .RESET_B(net1),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[10]$_DFFE_PN0P_  (.D(_0226_),
    .Q(\u_vreg_fir.timer_q[10] ),
    .RESET_B(net79),
    .CLK(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[11]$_DFFE_PN0P_  (.D(_0225_),
    .Q(\u_vreg_fir.timer_q[11] ),
    .RESET_B(net79),
    .CLK(clknet_2_2__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[12]$_DFFE_PN0P_  (.D(_0224_),
    .Q(\u_vreg_fir.timer_q[12] ),
    .RESET_B(net1),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[13]$_DFFE_PN0P_  (.D(_0223_),
    .Q(\u_vreg_fir.timer_q[13] ),
    .RESET_B(net1),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[14]$_DFFE_PN0P_  (.D(_0222_),
    .Q(\u_vreg_fir.timer_q[14] ),
    .RESET_B(net1),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[15]$_DFFE_PN0P_  (.D(_0221_),
    .Q(\u_vreg_fir.timer_q[15] ),
    .RESET_B(net1),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[16]$_DFFE_PN0P_  (.D(_0220_),
    .Q(\u_vreg_fir.timer_q[16] ),
    .RESET_B(net1),
    .CLK(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[17]$_DFFE_PN0P_  (.D(_0219_),
    .Q(\u_vreg_fir.timer_q[17] ),
    .RESET_B(net1),
    .CLK(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[18]$_DFFE_PN0P_  (.D(_0218_),
    .Q(\u_vreg_fir.timer_q[18] ),
    .RESET_B(net1),
    .CLK(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[19]$_DFFE_PN0P_  (.D(_0217_),
    .Q(\u_vreg_fir.timer_q[19] ),
    .RESET_B(net79),
    .CLK(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[1]$_DFFE_PN0P_  (.D(_0235_),
    .Q(\u_vreg_fir.timer_q[1] ),
    .RESET_B(net1),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[20]$_DFFE_PN0P_  (.D(_0216_),
    .Q(\u_vreg_fir.timer_q[20] ),
    .RESET_B(net79),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[21]$_DFFE_PN0P_  (.D(_0215_),
    .Q(\u_vreg_fir.timer_q[21] ),
    .RESET_B(net79),
    .CLK(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[22]$_DFFE_PN0P_  (.D(_0214_),
    .Q(\u_vreg_fir.timer_q[22] ),
    .RESET_B(net1),
    .CLK(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[23]$_DFFE_PN0P_  (.D(_0213_),
    .Q(\u_vreg_fir.timer_q[23] ),
    .RESET_B(net1),
    .CLK(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[24]$_DFFE_PN0P_  (.D(_0212_),
    .Q(\u_vreg_fir.timer_q[24] ),
    .RESET_B(net1),
    .CLK(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[25]$_DFFE_PN0P_  (.D(_0211_),
    .Q(\u_vreg_fir.timer_q[25] ),
    .RESET_B(net1),
    .CLK(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[26]$_DFFE_PN0P_  (.D(_0210_),
    .Q(\u_vreg_fir.timer_q[26] ),
    .RESET_B(net1),
    .CLK(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[27]$_DFFE_PN0P_  (.D(_0209_),
    .Q(\u_vreg_fir.timer_q[27] ),
    .RESET_B(net1),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[28]$_DFFE_PN0P_  (.D(_0208_),
    .Q(\u_vreg_fir.timer_q[28] ),
    .RESET_B(net1),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[29]$_DFFE_PN0P_  (.D(_0207_),
    .Q(\u_vreg_fir.timer_q[29] ),
    .RESET_B(net1),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[2]$_DFFE_PN0P_  (.D(_0234_),
    .Q(\u_vreg_fir.timer_q[2] ),
    .RESET_B(net1),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[30]$_DFFE_PN0P_  (.D(_0206_),
    .Q(\u_vreg_fir.timer_q[30] ),
    .RESET_B(net1),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[31]$_DFFE_PN0P_  (.D(_0279_),
    .Q(\u_vreg_fir.timer_q[31] ),
    .RESET_B(net79),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[3]$_DFFE_PN0P_  (.D(_0233_),
    .Q(\u_vreg_fir.timer_q[3] ),
    .RESET_B(net1),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[4]$_DFFE_PN0P_  (.D(_0232_),
    .Q(\u_vreg_fir.timer_q[4] ),
    .RESET_B(net1),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[5]$_DFFE_PN0P_  (.D(_0231_),
    .Q(\u_vreg_fir.timer_q[5] ),
    .RESET_B(net1),
    .CLK(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[6]$_DFFE_PN0P_  (.D(_0230_),
    .Q(\u_vreg_fir.timer_q[6] ),
    .RESET_B(net1),
    .CLK(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[7]$_DFFE_PN0P_  (.D(_0229_),
    .Q(\u_vreg_fir.timer_q[7] ),
    .RESET_B(net1),
    .CLK(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[8]$_DFFE_PN0P_  (.D(_0228_),
    .Q(\u_vreg_fir.timer_q[8] ),
    .RESET_B(net1),
    .CLK(clknet_2_0__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_vreg_fir.timer_q[9]$_DFFE_PN0P_  (.D(_0227_),
    .Q(\u_vreg_fir.timer_q[9] ),
    .RESET_B(net79),
    .CLK(clknet_2_1__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.activity_count_q[0]$_DFFE_PN0P_  (.D(_0172_),
    .Q(net19),
    .RESET_B(net79),
    .CLK(clknet_2_2__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.activity_count_q[1]$_DFFE_PN0P_  (.D(_0171_),
    .Q(net20),
    .RESET_B(net79),
    .CLK(clknet_2_2__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.activity_count_q[2]$_DFFE_PN0P_  (.D(_0170_),
    .Q(net21),
    .RESET_B(net79),
    .CLK(clknet_2_3__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.activity_count_q[3]$_DFFE_PN0P_  (.D(_0169_),
    .Q(net22),
    .RESET_B(net79),
    .CLK(clknet_2_3__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.activity_count_q[4]$_DFFE_PN0P_  (.D(_0168_),
    .Q(net23),
    .RESET_B(net79),
    .CLK(clknet_2_2__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.activity_count_q[5]$_DFFE_PN0P_  (.D(_0167_),
    .Q(net24),
    .RESET_B(net79),
    .CLK(clknet_2_3__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.activity_count_q[6]$_DFFE_PN0P_  (.D(_0166_),
    .Q(net25),
    .RESET_B(net79),
    .CLK(clknet_2_3__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.activity_count_q[7]$_DFFE_PN0P_  (.D(_0272_),
    .Q(net26),
    .RESET_B(net79),
    .CLK(clknet_2_3__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.idle_count_q[0]$_DFFE_PN0P_  (.D(_0165_),
    .Q(\u_workload_monitor.idle_count_q[0] ),
    .RESET_B(net79),
    .CLK(clknet_2_2__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.idle_count_q[1]$_DFFE_PN0P_  (.D(_0164_),
    .Q(\u_workload_monitor.idle_count_q[1] ),
    .RESET_B(net79),
    .CLK(clknet_2_2__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.idle_count_q[2]$_DFFE_PN0P_  (.D(_0163_),
    .Q(\u_workload_monitor.idle_count_q[2] ),
    .RESET_B(net79),
    .CLK(clknet_2_2__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.idle_count_q[3]$_DFFE_PN0P_  (.D(_0271_),
    .Q(\u_workload_monitor.idle_count_q[3] ),
    .RESET_B(net79),
    .CLK(clknet_2_2__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfstp_2 \u_workload_monitor.perf_level_q[0]$_DFFE_PN1N_  (.D(_0173_),
    .Q(net29),
    .SET_B(net79),
    .CLK(clknet_2_3__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.perf_level_q[1]$_DFFE_PN0N_  (.D(_0273_),
    .Q(net30),
    .RESET_B(net79),
    .CLK(clknet_2_3__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.sleep_req_q$_DFFE_PN0P_  (.D(_0274_),
    .Q(net31),
    .RESET_B(net79),
    .CLK(clknet_2_2__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.window_q[0]$_DFF_PN0_  (.D(_0284_),
    .Q(\u_workload_monitor.window_q[0] ),
    .RESET_B(net79),
    .CLK(clknet_2_2__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.window_q[1]$_DFF_PN0_  (.D(_0285_),
    .Q(\u_workload_monitor.window_q[1] ),
    .RESET_B(net79),
    .CLK(clknet_2_2__leaf_clk_i_regs));
 sky130_fd_sc_hd__dfrtp_1 \u_workload_monitor.window_q[2]$_DFF_PN0_  (.D(_0286_),
    .Q(\u_workload_monitor.window_q[2] ),
    .RESET_B(net79),
    .CLK(clknet_2_2__leaf_clk_i_regs));
endmodule
