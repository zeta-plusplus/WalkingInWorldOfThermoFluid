within WalkingInWorldOfThermoFluid.Temp;

model HeatPipe_temp01
  extends Modelica.Icons.Example;
  //----------
  //replaceable package fluid1 = Modelica.Media.Air.DryAirNasa;
  replaceable package fluid1 = Modelica.Media.Water.StandardWater;
  //----------
  inner Modelica.Fluid.System system(p_ambient = 1e5, T_ambient = 288.15, energyDynamics = Modelica.Fluid.Types.Dynamics.FixedInitial, massDynamics = Modelica.Fluid.Types.Dynamics.FixedInitial) annotation(
    Placement(transformation(origin = {16, 14}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature prescribedTemperature1[pipe1.nNodes] annotation(
    Placement(transformation(origin = {240, 48}, extent = {{-10, 10}, {10, -10}}, rotation = 90)));
  Modelica.Thermal.HeatTransfer.Components.Convection convection1[pipe1.nNodes] annotation(
    Placement(transformation(origin = {240, 78}, extent = {{10, 10}, {-10, -10}}, rotation = -90)));
  Modelica.Blocks.Sources.Ramp ramp_convection_Gc1(duration = 0.1, height = 0, offset = 1000, startTime = 10) annotation(
    Placement(transformation(origin = {193, 64}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Sources.Ramp ramp_prescT1(duration = 10, height = 90 - 15, offset = 15 + 273.15, startTime = 20) annotation(
    Placement(transformation(origin = {206, 26}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {159, 110}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature1(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {270, 110}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {149, 110}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate1(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {261, 110}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort density(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {168, 110}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort density1(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {279, 110}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe1(redeclare package Medium = fluid1, length = 0.1, diameter = 0.01, modelStructure = Modelica.Fluid.Types.ModelStructure.av_b, use_HeatTransfer = true, nNodes = 2) annotation(
    Placement(transformation(origin = {240, 110}, extent = {{-10, 10}, {10, -10}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe2(redeclare package Medium = fluid1, diameter = 0.01, length = 0.1, modelStructure = Modelica.Fluid.Types.ModelStructure.av_b, nNodes = 4, use_HeatTransfer = true) annotation(
    Placement(transformation(origin = {316, 110}, extent = {{-10, 10}, {10, -10}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature2(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {345, 110}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate2(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {335, 110}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort density2(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {355, 110}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature prescribedTemperature2[pipe2.nNodes] annotation(
    Placement(transformation(origin = {316, 48}, extent = {{-10, 10}, {10, -10}}, rotation = 90)));
  Modelica.Thermal.HeatTransfer.Components.Convection convection2[pipe2.nNodes] annotation(
    Placement(transformation(origin = {316, 78}, extent = {{10, 10}, {-10, -10}}, rotation = -90)));
  Modelica.Blocks.Sources.Ramp ramp_prescT2(duration = 10, height = 90 - 15, offset = 15 + 273.15, startTime = 20) annotation(
    Placement(transformation(origin = {286, 26}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Routing.Replicator replicator_Gc1(nout = pipe1.nNodes) annotation(
    Placement(transformation(origin = {218, 78}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Routing.Replicator replicator_prescT1(nout = pipe1.nNodes) annotation(
    Placement(transformation(origin = {225, 26}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Routing.Replicator replicator_Gc2(nout = pipe2.nNodes) annotation(
    Placement(transformation(origin = {296, 78}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Routing.Replicator replicator_prescT2(nout = pipe2.nNodes) annotation(
    Placement(transformation(origin = {303, 26}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe(redeclare package Medium = fluid1, diameter = 0.01, length = 0.1, modelStructure = Modelica.Fluid.Types.ModelStructure.a_v_b, nNodes = 1, use_HeatTransfer = false) annotation(
    Placement(transformation(origin = {126, 110}, extent = {{-10, 10}, {10, -10}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe3(redeclare package Medium = fluid1, diameter = 0.01, length = 2, modelStructure = Modelica.Fluid.Types.ModelStructure.av_b, nNodes = 1, use_HeatTransfer = false, height_ab = pipe3.length) annotation(
    Placement(transformation(origin = {370, 156}, extent = {{-10, 10}, {10, -10}}, rotation = 90)));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature3(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {349, 202}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate3(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {339, 202}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort density3(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {358, 202}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe5(redeclare package Medium = fluid1, diameter = 0.01, length = 0.1, modelStructure = Modelica.Fluid.Types.ModelStructure.av_b, nNodes = 4, use_HeatTransfer = true) annotation(
    Placement(transformation(origin = {220, 202}, extent = {{10, -10}, {-10, 10}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe4(redeclare package Medium = fluid1, diameter = 0.01, length = 0.1, modelStructure = Modelica.Fluid.Types.ModelStructure.av_b, nNodes = 3, use_HeatTransfer = true) annotation(
    Placement(transformation(origin = {298, 202}, extent = {{10, -10}, {-10, 10}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature4(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {271, 202}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate4(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {261, 202}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort density4(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {280, 202}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature5(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {191, 202}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate5(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {181, 202}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort density5(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {200, 202}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe6(redeclare package Medium = fluid1, diameter = 0.01, length = pipe3.length, modelStructure = Modelica.Fluid.Types.ModelStructure.a_v_b, nNodes = 1, use_HeatTransfer = false, height_ab = -1*pipe3.height_ab) annotation(
    Placement(transformation(origin = {75, 186}, extent = {{10, 10}, {-10, -10}}, rotation = 90)));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature6(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {75, 158}, extent = {{3, -3}, {-3, 3}}, rotation = 90)));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate6(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {75, 149}, extent = {{3, -3}, {-3, 3}}, rotation = 90)));
  Modelica.Fluid.Sensors.DensityTwoPort density6(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {75, 167}, extent = {{3, -3}, {-3, 3}}, rotation = 90)));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature prescribedTemperature5[pipe5.nNodes] annotation(
    Placement(transformation(origin = {220, 259}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Thermal.HeatTransfer.Components.Convection convection5[pipe5.nNodes] annotation(
    Placement(transformation(origin = {220, 226}, extent = {{10, -10}, {-10, 10}}, rotation = 90)));
  Modelica.Blocks.Sources.Ramp ramp_convection_Gc5(duration = 0.1, height = 0, offset = 1000, startTime = 10) annotation(
    Placement(transformation(origin = {173, 240}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Sources.Ramp ramp_prescT5(duration = 10, height = 0, offset = 15 + 273.15, startTime = 20) annotation(
    Placement(transformation(origin = {186, 290}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature prescribedTemperature4[pipe4.nNodes] annotation(
    Placement(transformation(origin = {298, 258}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Thermal.HeatTransfer.Components.Convection convection4[pipe4.nNodes] annotation(
    Placement(transformation(origin = {298, 224}, extent = {{10, -10}, {-10, 10}}, rotation = 90)));
  Modelica.Blocks.Sources.Ramp ramp_prescT4(duration = 10, height = 0, offset = 15 + 273.15, startTime = 20) annotation(
    Placement(transformation(origin = {266, 290}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Routing.Replicator replicator_Gc5(nout = pipe5.nNodes) annotation(
    Placement(transformation(origin = {198, 226}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Routing.Replicator replicator_prescT5(nout = pipe5.nNodes) annotation(
    Placement(transformation(origin = {205, 290}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Routing.Replicator replicator_Gc4(nout = pipe4.nNodes) annotation(
    Placement(transformation(origin = {276, 224}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Routing.Replicator replicator_prescT4(nout = pipe4.nNodes) annotation(
    Placement(transformation(origin = {283, 290}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Fluid.Sensors.SpecificEnthalpyTwoPort specificEnthalpy6(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {66, 140}, extent = {{-5, -5}, {5, 5}}, rotation = -180)));
  Modelica.Fluid.Sources.Boundary_ph boundary(nPorts = 1, redeclare package Medium = fluid1, use_p_in = true, use_h_in = true) annotation(
    Placement(transformation(origin = {90, 110}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Sources.Boundary_ph boundary1(redeclare package Medium = fluid1, nPorts = 1, use_p_in = true) annotation(
    Placement(transformation(origin = {44, 140}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Constant const_boundary1_p(k = 100*1000)  annotation(
    Placement(transformation(origin = {10, 148}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Trapezoid trapezoid_p_boundary(amplitude = 100*1000, rising = 0.1, width = 5, falling = 0.1, period = 50, nperiod = 1, offset = 100*1000, startTime = 20)  annotation(
    Placement(transformation(origin = {20, 118}, extent = {{-10, -10}, {10, 10}})));
equation
  connect(temperature.port_b, density.port_a) annotation(
    Line(points = {{162, 110}, {165, 110}}, color = {0, 127, 255}));
  connect(temperature1.port_b, density1.port_a) annotation(
    Line(points = {{273, 110}, {276, 110}}, color = {0, 127, 255}));
  connect(pipe1.port_a, density.port_b) annotation(
    Line(points = {{230, 110}, {171, 110}}, color = {0, 127, 255}));
  connect(massFlowRate1.port_a, pipe1.port_b) annotation(
    Line(points = {{258, 110}, {250, 110}}, color = {0, 127, 255}));
  connect(massFlowRate1.port_b, temperature1.port_a) annotation(
    Line(points = {{264, 110}, {267, 110}}, color = {0, 127, 255}));
  connect(density1.port_b, pipe2.port_a) annotation(
    Line(points = {{282, 110}, {306, 110}}, color = {0, 127, 255}));
  connect(massFlowRate.port_b, temperature.port_a) annotation(
    Line(points = {{152, 110}, {156, 110}}, color = {0, 127, 255}));
  connect(massFlowRate2.port_a, pipe2.port_b) annotation(
    Line(points = {{332, 110}, {326, 110}}, color = {0, 127, 255}));
  connect(massFlowRate2.port_b, temperature2.port_a) annotation(
    Line(points = {{338, 110}, {342, 110}}, color = {0, 127, 255}));
  connect(temperature2.port_b, density2.port_a) annotation(
    Line(points = {{348, 110}, {352, 110}}, color = {0, 127, 255}));
  connect(convection1.Gc, replicator_Gc1.y) annotation(
    Line(points = {{230, 78}, {222, 78}}, color = {0, 0, 127}, thickness = 0.5));
  connect(ramp_prescT1.y, replicator_prescT1.u) annotation(
    Line(points = {{212.6, 26}, {220.6, 26}}, color = {0, 0, 127}));
  connect(replicator_prescT1.y, prescribedTemperature1.T) annotation(
    Line(points = {{230.5, 26}, {240.5, 26}, {240.5, 36}}, color = {0, 0, 127}, thickness = 0.5));
  connect(ramp_convection_Gc1.y, replicator_Gc1.u) annotation(
    Line(points = {{198.5, 64}, {206, 64}, {206, 78}, {214, 78}}, color = {0, 0, 127}));
  connect(prescribedTemperature1.port, convection1.solid) annotation(
    Line(points = {{240, 58}, {240, 68}}, color = {191, 0, 0}, thickness = 0.5));
  connect(convection1.fluid, pipe1.heatPorts) annotation(
    Line(points = {{240, 88}, {240, 106}}, color = {191, 0, 0}, thickness = 0.5));
  connect(convection2.fluid, pipe2.heatPorts) annotation(
    Line(points = {{316, 88}, {316, 106}}, color = {191, 0, 0}, thickness = 0.5));
  connect(convection2.solid, prescribedTemperature2.port) annotation(
    Line(points = {{316, 68}, {316, 58}}, color = {191, 0, 0}, thickness = 0.5));
  connect(ramp_prescT2.y, replicator_prescT2.u) annotation(
    Line(points = {{292.6, 26}, {298.6, 26}}, color = {0, 0, 127}));
  connect(replicator_prescT2.y, prescribedTemperature2.T) annotation(
    Line(points = {{308.5, 26}, {316.5, 26}, {316.5, 36}}, color = {0, 0, 127}, thickness = 0.5));
  connect(replicator_Gc2.y, convection2.Gc) annotation(
    Line(points = {{300.4, 78}, {306.4, 78}}, color = {0, 0, 127}, thickness = 0.5));
  connect(ramp_convection_Gc1.y, replicator_Gc2.u) annotation(
    Line(points = {{198.5, 64}, {284.5, 64}, {284.5, 78}, {292.5, 78}}, color = {0, 0, 127}));
  connect(pipe.port_b, massFlowRate.port_a) annotation(
    Line(points = {{136, 110}, {146, 110}}, color = {0, 127, 255}));
  connect(density2.port_b, pipe3.port_a) annotation(
    Line(points = {{358, 110}, {370, 110}, {370, 146}}, color = {0, 127, 255}));
  connect(density3.port_a, pipe3.port_b) annotation(
    Line(points = {{361, 202}, {370, 202}, {370, 166}}, color = {0, 127, 255}));
  connect(temperature3.port_a, density3.port_b) annotation(
    Line(points = {{352, 202}, {356, 202}}, color = {0, 127, 255}));
  connect(temperature3.port_b, massFlowRate3.port_a) annotation(
    Line(points = {{346, 202}, {342, 202}}, color = {0, 127, 255}));
  connect(massFlowRate3.port_b, pipe4.port_a) annotation(
    Line(points = {{336, 202}, {308, 202}}, color = {0, 127, 255}));
  connect(massFlowRate4.port_a, temperature4.port_b) annotation(
    Line(points = {{264, 202}, {268, 202}}, color = {0, 127, 255}));
  connect(temperature4.port_a, density4.port_b) annotation(
    Line(points = {{274, 202}, {277, 202}}, color = {0, 127, 255}));
  connect(density4.port_a, pipe4.port_b) annotation(
    Line(points = {{283, 202}, {288, 202}}, color = {0, 127, 255}));
  connect(massFlowRate4.port_b, pipe5.port_a) annotation(
    Line(points = {{258, 202}, {230, 202}}, color = {0, 127, 255}));
  connect(massFlowRate5.port_a, temperature5.port_b) annotation(
    Line(points = {{184, 202}, {188, 202}}, color = {0, 127, 255}));
  connect(temperature5.port_a, density5.port_b) annotation(
    Line(points = {{194, 202}, {197, 202}}, color = {0, 127, 255}));
  connect(density5.port_a, pipe5.port_b) annotation(
    Line(points = {{203, 202}, {209, 202}}, color = {0, 127, 255}));
  connect(massFlowRate5.port_b, pipe6.port_a) annotation(
    Line(points = {{178, 202}, {75, 202}, {75, 196}}, color = {0, 127, 255}));
  connect(massFlowRate6.port_a, temperature6.port_b) annotation(
    Line(points = {{75, 152}, {75, 155}}, color = {0, 127, 255}));
  connect(temperature6.port_a, density6.port_b) annotation(
    Line(points = {{75, 161}, {75, 164}}, color = {0, 127, 255}));
  connect(pipe6.port_b, density6.port_a) annotation(
    Line(points = {{75, 176}, {75, 170}}, color = {0, 127, 255}));
  connect(convection5.Gc, replicator_Gc5.y) annotation(
    Line(points = {{210, 226}, {202, 226}}, color = {0, 0, 127}, thickness = 0.5));
  connect(ramp_prescT5.y, replicator_prescT5.u) annotation(
    Line(points = {{192.6, 290}, {200.6, 290}}, color = {0, 0, 127}));
  connect(ramp_convection_Gc5.y, replicator_Gc5.u) annotation(
    Line(points = {{178.5, 240}, {186.25, 240}, {186.25, 226}, {194, 226}}, color = {0, 0, 127}));
  connect(prescribedTemperature5.port, convection5.solid) annotation(
    Line(points = {{220, 249}, {220, 236}}, color = {191, 0, 0}, thickness = 0.5));
  connect(convection4.solid, prescribedTemperature4.port) annotation(
    Line(points = {{298, 234}, {298, 248}}, color = {191, 0, 0}, thickness = 0.5));
  connect(ramp_prescT4.y, replicator_prescT4.u) annotation(
    Line(points = {{272.6, 290}, {278.6, 290}}, color = {0, 0, 127}));
  connect(replicator_Gc4.y, convection4.Gc) annotation(
    Line(points = {{280.4, 224}, {288, 224}}, color = {0, 0, 127}, thickness = 0.5));
  connect(ramp_convection_Gc5.y, replicator_Gc4.u) annotation(
    Line(points = {{178.5, 240}, {261.5, 240}, {261.5, 224}, {272.5, 224}}, color = {0, 0, 127}));
  connect(replicator_prescT5.y, prescribedTemperature5.T) annotation(
    Line(points = {{210.5, 290}, {220, 290}, {220, 272}}, color = {0, 0, 127}, thickness = 0.5));
  connect(replicator_prescT4.y, prescribedTemperature4.T) annotation(
    Line(points = {{288.5, 290}, {298.5, 290}, {298.5, 270}}, color = {0, 0, 127}, thickness = 0.5));
  connect(convection5.fluid, pipe5.heatPorts) annotation(
    Line(points = {{220, 216}, {220, 206}}, color = {191, 0, 0}, thickness = 0.5));
  connect(convection4.fluid, pipe4.heatPorts) annotation(
    Line(points = {{298, 214}, {298, 206}}, color = {191, 0, 0}, thickness = 0.5));
  connect(boundary.ports[1], pipe.port_a) annotation(
    Line(points = {{100, 110}, {116, 110}}, color = {0, 127, 255}));
  connect(boundary1.ports[1], specificEnthalpy6.port_b) annotation(
    Line(points = {{54, 140}, {61, 140}}, color = {0, 127, 255}));
  connect(specificEnthalpy6.port_a, massFlowRate6.port_b) annotation(
    Line(points = {{71, 140}, {75, 140}, {75, 146}}, color = {0, 127, 255}));
  connect(boundary.h_in, specificEnthalpy6.h_out) annotation(
    Line(points = {{78, 114}, {66, 114}, {66, 134.5}}, color = {0, 0, 127}));
  connect(const_boundary1_p.y, boundary1.p_in) annotation(
    Line(points = {{21, 148}, {31, 148}}, color = {0, 0, 127}));
  connect(trapezoid_p_boundary.y, boundary.p_in) annotation(
    Line(points = {{32, 118}, {78, 118}}, color = {0, 0, 127}));
  annotation(
    Diagram(coordinateSystem(extent = {{0, 0}, {400, 400}})),
    experiment(StartTime = 0, StopTime = 200, Tolerance = 1e-06, Interval = 0.1));
end HeatPipe_temp01;