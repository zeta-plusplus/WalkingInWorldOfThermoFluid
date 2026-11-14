within WalkingInWorldOfThermoFluid.Temp;

model HeatPipe_temp01
  extends Modelica.Icons.Example;
  //----------
  //replaceable package fluid1 = Modelica.Media.Air.DryAirNasa;
  replaceable package fluid1 = Modelica.Media.Water.StandardWater;
  //----------
  inner Modelica.Fluid.System system(p_ambient = 1e5, T_ambient = 288.15, energyDynamics = Modelica.Fluid.Types.Dynamics.FixedInitial, massDynamics = Modelica.Fluid.Types.Dynamics.FixedInitial) annotation(
    Placement(transformation(origin = {22, 18}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Sources.Boundary_pT boundary1(redeclare package Medium = fluid1, T = 15 + 273.15, nPorts = 1, p = 100*1000) annotation(
    Placement(transformation(origin = {340, 114}, extent = {{10, -10}, {-10, 10}})));
  Modelica.Blocks.Sources.Ramp ramp_boundary_p(duration = 0.1, height = 0*1000, offset = 500*1000, startTime = 30) annotation(
    Placement(transformation(origin = {26, 122}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Vessels.ClosedVolume volume(redeclare package Medium = fluid1, V = 0.001, nPorts = 2, use_portsData = false) annotation(
    Placement(transformation(origin = {116, 104}, extent = {{-10, 10}, {10, -10}})));
  Modelica.Fluid.Pipes.StaticPipe pipe(redeclare package Medium = fluid1, diameter = 0.01, length = 0.1) annotation(
    Placement(transformation(origin = {86, 114}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Sources.Boundary_pT boundary(redeclare package Medium = fluid1, T = 15 + 273.15, nPorts = 1, p = 100*1000, use_p_in = true) annotation(
    Placement(transformation(origin = {56, 114}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature prescribedTemperature1[pipe1.nNodes] annotation(
    Placement(transformation(origin = {198, 46}, extent = {{-10, 10}, {10, -10}}, rotation = 90)));
  Modelica.Thermal.HeatTransfer.Components.Convection convection1[pipe1.nNodes] annotation(
    Placement(transformation(origin = {198, 76}, extent = {{10, 10}, {-10, -10}}, rotation = -90)));
  Modelica.Blocks.Sources.Ramp ramp_convection_Gc1(duration = 0.1, height = 0, offset = 5000, startTime = 10) annotation(
    Placement(transformation(origin = {151, 62}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Sources.Ramp ramp_prescT1(duration = 10, height = 80, offset = 15 + 273.15, startTime = 50) annotation(
    Placement(transformation(origin = {164, 24}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature(redeclare package Medium = fluid1)  annotation(
    Placement(transformation(origin = {141, 114}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature1(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {228, 114}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate(redeclare package Medium = fluid1)  annotation(
    Placement(transformation(origin = {131, 114}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate1(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {219, 114}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort density(redeclare package Medium = fluid1)  annotation(
    Placement(transformation(origin = {150, 114}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort density1(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {237, 114}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe1(redeclare package Medium = fluid1, length = 0.1, diameter = 0.01, modelStructure = Modelica.Fluid.Types.ModelStructure.av_b, use_HeatTransfer = true, nNodes = 2)  annotation(
    Placement(transformation(origin = {198, 114}, extent = {{-10, 10}, {10, -10}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe2(redeclare package Medium = fluid1, diameter = 0.01, length = 0.1, modelStructure = Modelica.Fluid.Types.ModelStructure.av_b, nNodes = 3, use_HeatTransfer = true) annotation(
    Placement(transformation(origin = {274, 114}, extent = {{-10, 10}, {10, -10}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature2(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {303, 114}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate2(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {293, 114}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort density2(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {313, 114}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature prescribedTemperature2[pipe2.nNodes] annotation(
    Placement(transformation(origin = {274, 46}, extent = {{-10, 10}, {10, -10}}, rotation = 90)));
  Modelica.Thermal.HeatTransfer.Components.Convection convection2[pipe2.nNodes] annotation(
    Placement(transformation(origin = {274, 76}, extent = {{10, 10}, {-10, -10}}, rotation = -90)));
  Modelica.Blocks.Sources.Ramp ramp_prescT2(duration = 10, height = 155, offset = 15 + 273.15, startTime = 50) annotation(
    Placement(transformation(origin = {244, 24}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Routing.Replicator replicator_Gc1(nout = pipe1.nNodes)  annotation(
    Placement(transformation(origin = {176, 76}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Routing.Replicator replicator_prescT1(nout = pipe1.nNodes) annotation(
    Placement(transformation(origin = {183, 24}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Routing.Replicator replicator_Gc2(nout = pipe2.nNodes) annotation(
    Placement(transformation(origin = {254, 76}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Routing.Replicator replicator_prescT11(nout = pipe2.nNodes) annotation(
    Placement(transformation(origin = {261, 24}, extent = {{-5, -5}, {5, 5}})));
equation
  connect(boundary.ports[1], pipe.port_a) annotation(
    Line(points = {{66, 114}, {76, 114}}, color = {0, 127, 255}));
  connect(ramp_boundary_p.y, boundary.p_in) annotation(
    Line(points = {{37, 122}, {44, 122}}, color = {0, 0, 127}));
  connect(temperature.port_b, density.port_a) annotation(
    Line(points = {{144, 114}, {147, 114}}, color = {0, 127, 255}));
  connect(temperature1.port_b, density1.port_a) annotation(
    Line(points = {{231, 114}, {234, 114}}, color = {0, 127, 255}));
  connect(pipe1.port_a, density.port_b) annotation(
    Line(points = {{188, 114}, {153, 114}}, color = {0, 127, 255}));
  connect(massFlowRate1.port_a, pipe1.port_b) annotation(
    Line(points = {{216, 114}, {208, 114}}, color = {0, 127, 255}));
  connect(massFlowRate1.port_b, temperature1.port_a) annotation(
    Line(points = {{222, 114}, {225, 114}}, color = {0, 127, 255}));
  connect(density1.port_b, pipe2.port_a) annotation(
    Line(points = {{240, 114}, {264, 114}}, color = {0, 127, 255}));
  connect(pipe.port_b, volume.ports[1]) annotation(
    Line(points = {{96, 114}, {116, 114}}, color = {0, 127, 255}));
  connect(massFlowRate.port_a, volume.ports[2]) annotation(
    Line(points = {{128, 114}, {116, 114}}, color = {0, 127, 255}));
  connect(massFlowRate.port_b, temperature.port_a) annotation(
    Line(points = {{134, 114}, {138, 114}}, color = {0, 127, 255}));
  connect(massFlowRate2.port_a, pipe2.port_b) annotation(
    Line(points = {{290, 114}, {284, 114}}, color = {0, 127, 255}));
  connect(massFlowRate2.port_b, temperature2.port_a) annotation(
    Line(points = {{296, 114}, {300, 114}}, color = {0, 127, 255}));
  connect(temperature2.port_b, density2.port_a) annotation(
    Line(points = {{306, 114}, {310, 114}}, color = {0, 127, 255}));
  connect(density2.port_b, boundary1.ports[1]) annotation(
    Line(points = {{316, 114}, {330, 114}}, color = {0, 127, 255}));
  connect(convection1.Gc, replicator_Gc1.y) annotation(
    Line(points = {{188, 76}, {180, 76}}, color = {0, 0, 127}, thickness = 0.5));
  connect(ramp_prescT1.y, replicator_prescT1.u) annotation(
    Line(points = {{170, 24}, {178, 24}}, color = {0, 0, 127}));
  connect(replicator_prescT1.y, prescribedTemperature1.T) annotation(
    Line(points = {{188, 24}, {198, 24}, {198, 34}}, color = {0, 0, 127}, thickness = 0.5));
  connect(ramp_convection_Gc1.y, replicator_Gc1.u) annotation(
    Line(points = {{156.5, 62}, {164, 62}, {164, 76}, {172, 76}}, color = {0, 0, 127}));
  connect(prescribedTemperature1.port, convection1.solid) annotation(
    Line(points = {{198, 56}, {198, 66}}, color = {191, 0, 0}, thickness = 0.5));
  connect(convection1.fluid, pipe1.heatPorts) annotation(
    Line(points = {{198, 86}, {198, 110}}, color = {191, 0, 0}, thickness = 0.5));
  connect(convection2.fluid, pipe2.heatPorts) annotation(
    Line(points = {{274, 86}, {274, 110}}, color = {191, 0, 0}, thickness = 0.5));
  connect(convection2.solid, prescribedTemperature2.port) annotation(
    Line(points = {{274, 66}, {274, 56}}, color = {191, 0, 0}, thickness = 0.5));
  connect(ramp_prescT2.y, replicator_prescT11.u) annotation(
    Line(points = {{250, 24}, {256, 24}}, color = {0, 0, 127}));
  connect(replicator_prescT11.y, prescribedTemperature2.T) annotation(
    Line(points = {{266, 24}, {274, 24}, {274, 34}}, color = {0, 0, 127}, thickness = 0.5));
  connect(replicator_Gc2.y, convection2.Gc) annotation(
    Line(points = {{258, 76}, {264, 76}}, color = {0, 0, 127}, thickness = 0.5));
  connect(ramp_convection_Gc1.y, replicator_Gc2.u) annotation(
    Line(points = {{156, 62}, {242, 62}, {242, 76}, {250, 76}}, color = {0, 0, 127}));
  annotation(
    Diagram(coordinateSystem(extent = {{0, 0}, {400, 400}})),
  experiment(StartTime = 0, StopTime = 100, Tolerance = 1e-06, Interval = 0.1));
end HeatPipe_temp01;
