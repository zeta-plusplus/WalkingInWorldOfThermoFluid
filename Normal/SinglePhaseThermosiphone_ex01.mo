within WalkingInWorldOfThermoFluid.Normal;

model SinglePhaseThermosiphone_ex01
  extends Modelica.Icons.Example;
  //----------
  //replaceable package fluid1 = Modelica.Media.Air.DryAirNasa;
  replaceable package fluid1 = Modelica.Media.Water.StandardWater;
  //----------
  inner Modelica.Fluid.System system(p_ambient = 1e5, T_ambient = 288.15, energyDynamics = Modelica.Fluid.Types.Dynamics.FixedInitial, massDynamics = Modelica.Fluid.Types.Dynamics.FixedInitial, p_start = 500*1000) annotation(
    Placement(transformation(origin = {20, 18}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature prescribedTemperature1[pipe1.nNodes] annotation(
    Placement(transformation(origin = {248, 80}, extent = {{-10, 10}, {10, -10}}, rotation = 90)));
  Modelica.Thermal.HeatTransfer.Components.Convection convection1[pipe1.nNodes] annotation(
    Placement(transformation(origin = {248, 110}, extent = {{10, 10}, {-10, -10}}, rotation = -90)));
  Modelica.Blocks.Sources.Ramp ramp_convection_Gc1(duration = 0.1, height = 0, offset = 1000, startTime = 10) annotation(
    Placement(transformation(origin = {201, 96}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Sources.Ramp ramp_prescT1(duration = 10, height = 90 - 15, offset = 15 + 273.15, startTime = 20) annotation(
    Placement(transformation(origin = {214, 58}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {167, 142}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature1(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {278, 142}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {157, 142}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate1(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {269, 142}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort density(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {176, 142}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort density1(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {287, 142}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe1(redeclare package Medium = fluid1, length = 0.1, diameter = 0.01, modelStructure = Modelica.Fluid.Types.ModelStructure.av_b, use_HeatTransfer = true, nNodes = 2) annotation(
    Placement(transformation(origin = {248, 142}, extent = {{-10, 10}, {10, -10}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe2(redeclare package Medium = fluid1, diameter = 0.01, length = 0.1, modelStructure = Modelica.Fluid.Types.ModelStructure.av_b, nNodes = 4, use_HeatTransfer = true) annotation(
    Placement(transformation(origin = {324, 142}, extent = {{-10, 10}, {10, -10}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature2(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {353, 142}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate2(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {343, 142}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort density2(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {363, 142}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature prescribedTemperature2[pipe2.nNodes] annotation(
    Placement(transformation(origin = {324, 80}, extent = {{-10, 10}, {10, -10}}, rotation = 90)));
  Modelica.Thermal.HeatTransfer.Components.Convection convection2[pipe2.nNodes] annotation(
    Placement(transformation(origin = {324, 110}, extent = {{10, 10}, {-10, -10}}, rotation = -90)));
  Modelica.Blocks.Sources.Ramp ramp_prescT2(duration = 10, height = 90 - 15, offset = 15 + 273.15, startTime = 20) annotation(
    Placement(transformation(origin = {294, 58}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Routing.Replicator replicator_Gc1(nout = pipe1.nNodes) annotation(
    Placement(transformation(origin = {226, 110}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Routing.Replicator replicator_prescT1(nout = pipe1.nNodes) annotation(
    Placement(transformation(origin = {233, 58}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Routing.Replicator replicator_Gc2(nout = pipe2.nNodes) annotation(
    Placement(transformation(origin = {304, 110}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Routing.Replicator replicator_prescT2(nout = pipe2.nNodes) annotation(
    Placement(transformation(origin = {311, 58}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe(redeclare package Medium = fluid1, diameter = 0.01, length = 0.1, modelStructure = Modelica.Fluid.Types.ModelStructure.a_v_b, nNodes = 1, use_HeatTransfer = false) annotation(
    Placement(transformation(origin = {134, 142}, extent = {{-10, 10}, {10, -10}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe3(redeclare package Medium = fluid1, diameter = 0.01, length = 2, modelStructure = Modelica.Fluid.Types.ModelStructure.av_b, nNodes = 1, use_HeatTransfer = false, height_ab = pipe3.length) annotation(
    Placement(transformation(origin = {378, 188}, extent = {{-10, 10}, {10, -10}}, rotation = 90)));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature3(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {357, 234}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate3(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {347, 234}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort density3(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {366, 234}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe5(redeclare package Medium = fluid1, diameter = 0.01, length = 0.1, modelStructure = Modelica.Fluid.Types.ModelStructure.av_b, nNodes = 4, use_HeatTransfer = true) annotation(
    Placement(transformation(origin = {228, 234}, extent = {{10, -10}, {-10, 10}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe4(redeclare package Medium = fluid1, diameter = 0.01, length = 0.1, modelStructure = Modelica.Fluid.Types.ModelStructure.av_b, nNodes = 3, use_HeatTransfer = true) annotation(
    Placement(transformation(origin = {306, 234}, extent = {{10, -10}, {-10, 10}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature4(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {279, 234}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate4(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {269, 234}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort density4(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {288, 234}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature5(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {199, 234}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate5(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {189, 234}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort density5(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {208, 234}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe6(redeclare package Medium = fluid1, diameter = 0.01, length = pipe3.length, modelStructure = Modelica.Fluid.Types.ModelStructure.a_v_b, nNodes = 1, use_HeatTransfer = false, height_ab = -1*pipe3.height_ab) annotation(
    Placement(transformation(origin = {83, 218}, extent = {{10, 10}, {-10, -10}}, rotation = 90)));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature6(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {83, 190}, extent = {{3, -3}, {-3, 3}}, rotation = 90)));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate6(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {83, 181}, extent = {{3, -3}, {-3, 3}}, rotation = 90)));
  Modelica.Fluid.Sensors.DensityTwoPort density6(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {83, 199}, extent = {{3, -3}, {-3, 3}}, rotation = 90)));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature prescribedTemperature5[pipe5.nNodes] annotation(
    Placement(transformation(origin = {228, 291}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Thermal.HeatTransfer.Components.Convection convection5[pipe5.nNodes] annotation(
    Placement(transformation(origin = {228, 258}, extent = {{10, -10}, {-10, 10}}, rotation = 90)));
  Modelica.Blocks.Sources.Ramp ramp_convection_Gc5(duration = 0.1, height = 0, offset = 1000, startTime = 10) annotation(
    Placement(transformation(origin = {181, 272}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Sources.Ramp ramp_prescT5(duration = 10, height = 0, offset = 15 + 273.15, startTime = 20) annotation(
    Placement(transformation(origin = {194, 322}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature prescribedTemperature4[pipe4.nNodes] annotation(
    Placement(transformation(origin = {306, 290}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Thermal.HeatTransfer.Components.Convection convection4[pipe4.nNodes] annotation(
    Placement(transformation(origin = {306, 256}, extent = {{10, -10}, {-10, 10}}, rotation = 90)));
  Modelica.Blocks.Sources.Ramp ramp_prescT4(duration = 10, height = 0, offset = 15 + 273.15, startTime = 20) annotation(
    Placement(transformation(origin = {274, 322}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Routing.Replicator replicator_Gc5(nout = pipe5.nNodes) annotation(
    Placement(transformation(origin = {206, 258}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Routing.Replicator replicator_prescT5(nout = pipe5.nNodes) annotation(
    Placement(transformation(origin = {213, 322}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Routing.Replicator replicator_Gc4(nout = pipe4.nNodes) annotation(
    Placement(transformation(origin = {284, 256}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Routing.Replicator replicator_prescT4(nout = pipe4.nNodes) annotation(
    Placement(transformation(origin = {291, 322}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Fluid.Sensors.SpecificEnthalpyTwoPort specificEnthalpy6(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {74, 172}, extent = {{-5, -5}, {5, 5}}, rotation = -180)));
  Modelica.Fluid.Sources.Boundary_ph boundary(nPorts = 1, redeclare package Medium = fluid1, use_p_in = true, use_h_in = true) annotation(
    Placement(transformation(origin = {98, 142}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Sources.Boundary_ph boundary1(redeclare package Medium = fluid1, nPorts = 1, use_p_in = true) annotation(
    Placement(transformation(origin = {52, 172}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Constant const_boundary1_p(k = trapezoid_p_boundary.offset) annotation(
    Placement(transformation(origin = {18, 180}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Trapezoid trapezoid_p_boundary(amplitude = 10*1000, rising = 0.1, width = 5, falling = 0.1, period = 50, nperiod = 1, offset = system.p_start, startTime = 20) annotation(
    Placement(transformation(origin = {28, 150}, extent = {{-10, -10}, {10, 10}})));
equation
  connect(temperature.port_b, density.port_a) annotation(
    Line(points = {{170, 142}, {173, 142}}, color = {0, 127, 255}));
  connect(temperature1.port_b, density1.port_a) annotation(
    Line(points = {{281, 142}, {284, 142}}, color = {0, 127, 255}));
  connect(pipe1.port_a, density.port_b) annotation(
    Line(points = {{238, 142}, {179, 142}}, color = {0, 127, 255}));
  connect(massFlowRate1.port_a, pipe1.port_b) annotation(
    Line(points = {{266, 142}, {258, 142}}, color = {0, 127, 255}));
  connect(massFlowRate1.port_b, temperature1.port_a) annotation(
    Line(points = {{272, 142}, {275, 142}}, color = {0, 127, 255}));
  connect(density1.port_b, pipe2.port_a) annotation(
    Line(points = {{290, 142}, {314, 142}}, color = {0, 127, 255}));
  connect(massFlowRate.port_b, temperature.port_a) annotation(
    Line(points = {{160, 142}, {164, 142}}, color = {0, 127, 255}));
  connect(massFlowRate2.port_a, pipe2.port_b) annotation(
    Line(points = {{340, 142}, {334, 142}}, color = {0, 127, 255}));
  connect(massFlowRate2.port_b, temperature2.port_a) annotation(
    Line(points = {{346, 142}, {350, 142}}, color = {0, 127, 255}));
  connect(temperature2.port_b, density2.port_a) annotation(
    Line(points = {{356, 142}, {360, 142}}, color = {0, 127, 255}));
  connect(convection1.Gc, replicator_Gc1.y) annotation(
    Line(points = {{238, 110}, {230, 110}}, color = {0, 0, 127}, thickness = 0.5));
  connect(ramp_prescT1.y, replicator_prescT1.u) annotation(
    Line(points = {{220.6, 58}, {228.6, 58}}, color = {0, 0, 127}));
  connect(replicator_prescT1.y, prescribedTemperature1.T) annotation(
    Line(points = {{238.5, 58}, {248.5, 58}, {248.5, 68}}, color = {0, 0, 127}, thickness = 0.5));
  connect(ramp_convection_Gc1.y, replicator_Gc1.u) annotation(
    Line(points = {{206.5, 96}, {214, 96}, {214, 110}, {222, 110}}, color = {0, 0, 127}));
  connect(prescribedTemperature1.port, convection1.solid) annotation(
    Line(points = {{248, 90}, {248, 100}}, color = {191, 0, 0}, thickness = 0.5));
  connect(convection1.fluid, pipe1.heatPorts) annotation(
    Line(points = {{248, 120}, {248, 138}}, color = {191, 0, 0}, thickness = 0.5));
  connect(convection2.fluid, pipe2.heatPorts) annotation(
    Line(points = {{324, 120}, {324, 138}}, color = {191, 0, 0}, thickness = 0.5));
  connect(convection2.solid, prescribedTemperature2.port) annotation(
    Line(points = {{324, 100}, {324, 90}}, color = {191, 0, 0}, thickness = 0.5));
  connect(ramp_prescT2.y, replicator_prescT2.u) annotation(
    Line(points = {{300.6, 58}, {306.6, 58}}, color = {0, 0, 127}));
  connect(replicator_prescT2.y, prescribedTemperature2.T) annotation(
    Line(points = {{316.5, 58}, {324.5, 58}, {324.5, 68}}, color = {0, 0, 127}, thickness = 0.5));
  connect(replicator_Gc2.y, convection2.Gc) annotation(
    Line(points = {{308.4, 110}, {314.4, 110}}, color = {0, 0, 127}, thickness = 0.5));
  connect(ramp_convection_Gc1.y, replicator_Gc2.u) annotation(
    Line(points = {{206.5, 96}, {292.5, 96}, {292.5, 110}, {300.5, 110}}, color = {0, 0, 127}));
  connect(pipe.port_b, massFlowRate.port_a) annotation(
    Line(points = {{144, 142}, {154, 142}}, color = {0, 127, 255}));
  connect(density2.port_b, pipe3.port_a) annotation(
    Line(points = {{366, 142}, {378, 142}, {378, 178}}, color = {0, 127, 255}));
  connect(density3.port_a, pipe3.port_b) annotation(
    Line(points = {{369, 234}, {378, 234}, {378, 198}}, color = {0, 127, 255}));
  connect(temperature3.port_a, density3.port_b) annotation(
    Line(points = {{360, 234}, {364, 234}}, color = {0, 127, 255}));
  connect(temperature3.port_b, massFlowRate3.port_a) annotation(
    Line(points = {{354, 234}, {350, 234}}, color = {0, 127, 255}));
  connect(massFlowRate3.port_b, pipe4.port_a) annotation(
    Line(points = {{344, 234}, {316, 234}}, color = {0, 127, 255}));
  connect(massFlowRate4.port_a, temperature4.port_b) annotation(
    Line(points = {{272, 234}, {276, 234}}, color = {0, 127, 255}));
  connect(temperature4.port_a, density4.port_b) annotation(
    Line(points = {{282, 234}, {285, 234}}, color = {0, 127, 255}));
  connect(density4.port_a, pipe4.port_b) annotation(
    Line(points = {{291, 234}, {296, 234}}, color = {0, 127, 255}));
  connect(massFlowRate4.port_b, pipe5.port_a) annotation(
    Line(points = {{266, 234}, {238, 234}}, color = {0, 127, 255}));
  connect(massFlowRate5.port_a, temperature5.port_b) annotation(
    Line(points = {{192, 234}, {196, 234}}, color = {0, 127, 255}));
  connect(temperature5.port_a, density5.port_b) annotation(
    Line(points = {{202, 234}, {205, 234}}, color = {0, 127, 255}));
  connect(density5.port_a, pipe5.port_b) annotation(
    Line(points = {{211, 234}, {217, 234}}, color = {0, 127, 255}));
  connect(massFlowRate5.port_b, pipe6.port_a) annotation(
    Line(points = {{186, 234}, {83, 234}, {83, 228}}, color = {0, 127, 255}));
  connect(massFlowRate6.port_a, temperature6.port_b) annotation(
    Line(points = {{83, 184}, {83, 187}}, color = {0, 127, 255}));
  connect(temperature6.port_a, density6.port_b) annotation(
    Line(points = {{83, 193}, {83, 196}}, color = {0, 127, 255}));
  connect(pipe6.port_b, density6.port_a) annotation(
    Line(points = {{83, 208}, {83, 202}}, color = {0, 127, 255}));
  connect(convection5.Gc, replicator_Gc5.y) annotation(
    Line(points = {{218, 258}, {210, 258}}, color = {0, 0, 127}, thickness = 0.5));
  connect(ramp_prescT5.y, replicator_prescT5.u) annotation(
    Line(points = {{200.6, 322}, {208.6, 322}}, color = {0, 0, 127}));
  connect(ramp_convection_Gc5.y, replicator_Gc5.u) annotation(
    Line(points = {{186.5, 272}, {194.25, 272}, {194.25, 258}, {202, 258}}, color = {0, 0, 127}));
  connect(prescribedTemperature5.port, convection5.solid) annotation(
    Line(points = {{228, 281}, {228, 268}}, color = {191, 0, 0}, thickness = 0.5));
  connect(convection4.solid, prescribedTemperature4.port) annotation(
    Line(points = {{306, 266}, {306, 280}}, color = {191, 0, 0}, thickness = 0.5));
  connect(ramp_prescT4.y, replicator_prescT4.u) annotation(
    Line(points = {{280.6, 322}, {286.6, 322}}, color = {0, 0, 127}));
  connect(replicator_Gc4.y, convection4.Gc) annotation(
    Line(points = {{288.4, 256}, {296, 256}}, color = {0, 0, 127}, thickness = 0.5));
  connect(ramp_convection_Gc5.y, replicator_Gc4.u) annotation(
    Line(points = {{186.5, 272}, {269.5, 272}, {269.5, 256}, {280.5, 256}}, color = {0, 0, 127}));
  connect(replicator_prescT5.y, prescribedTemperature5.T) annotation(
    Line(points = {{218.5, 322}, {228, 322}, {228, 304}}, color = {0, 0, 127}, thickness = 0.5));
  connect(replicator_prescT4.y, prescribedTemperature4.T) annotation(
    Line(points = {{296.5, 322}, {306.5, 322}, {306.5, 302}}, color = {0, 0, 127}, thickness = 0.5));
  connect(convection5.fluid, pipe5.heatPorts) annotation(
    Line(points = {{228, 248}, {228, 238}}, color = {191, 0, 0}, thickness = 0.5));
  connect(convection4.fluid, pipe4.heatPorts) annotation(
    Line(points = {{306, 246}, {306, 238}}, color = {191, 0, 0}, thickness = 0.5));
  connect(boundary.ports[1], pipe.port_a) annotation(
    Line(points = {{108, 142}, {124, 142}}, color = {0, 127, 255}));
  connect(boundary1.ports[1], specificEnthalpy6.port_b) annotation(
    Line(points = {{62, 172}, {69, 172}}, color = {0, 127, 255}));
  connect(specificEnthalpy6.port_a, massFlowRate6.port_b) annotation(
    Line(points = {{79, 172}, {83, 172}, {83, 178}}, color = {0, 127, 255}));
  connect(boundary.h_in, specificEnthalpy6.h_out) annotation(
    Line(points = {{86, 146}, {74, 146}, {74, 166.5}}, color = {0, 0, 127}));
  connect(const_boundary1_p.y, boundary1.p_in) annotation(
    Line(points = {{29, 180}, {39, 180}}, color = {0, 0, 127}));
  connect(trapezoid_p_boundary.y, boundary.p_in) annotation(
    Line(points = {{39, 150}, {85, 150}}, color = {0, 0, 127}));
  annotation(
    Diagram(coordinateSystem(extent = {{0, 0}, {400, 400}})),
    experiment(StartTime = 0, StopTime = 200, Tolerance = 1e-06, Interval = 0.1));
end SinglePhaseThermosiphone_ex01;