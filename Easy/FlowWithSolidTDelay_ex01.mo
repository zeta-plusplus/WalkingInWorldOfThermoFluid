within WalkingInWorldOfThermoFluid.Easy;

model FlowWithSolidTDelay_ex01
  extends Modelica.Icons.Example;
  //----------
  replaceable package fluid1 = Modelica.Media.Air.DryAirNasa;
  //----------
  inner Modelica.Fluid.System system(T_ambient(displayUnit = "K") = 15 + 273.15, p_ambient(displayUnit = "Pa") = 101.325*1000, T_start(displayUnit = "K") = 1000) annotation(
    Placement(transformation(origin = {30, 136}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Sources.Boundary_pT boundary1(redeclare package Medium = fluid1, T = 15 + 273.15, nPorts = 1, p = 100*1000) annotation(
    Placement(transformation(origin = {252, 20}, extent = {{10, -10}, {-10, 10}})));
  Modelica.Fluid.Vessels.ClosedVolume volume(redeclare package Medium = fluid1, V = 0.001, nPorts = 2, use_portsData = false) annotation(
    Placement(transformation(origin = {108, 30}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Pipes.StaticPipe pipe(redeclare package Medium = fluid1, diameter = 0.01, length = 0.5) annotation(
    Placement(transformation(origin = {88, 20}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Pipes.StaticPipe pipe1(redeclare package Medium = fluid1, diameter = 0.01, flowModel(show_Res = true), length = 0.5) annotation(
    Placement(transformation(origin = {128, 20}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Vessels.ClosedVolume volume1(redeclare package Medium = fluid1, V = 0.001, nPorts = 2, use_portsData = false, use_HeatTransfer = true) annotation(
    Placement(transformation(origin = {186, 30}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Sources.Boundary_pT boundary(redeclare package Medium = fluid1, T = 15 + 273.15, nPorts = 1, p = 100*1000, use_p_in = true, use_T_in = true) annotation(
    Placement(transformation(origin = {58, 20}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Components.Convection convection annotation(
    Placement(transformation(origin = {176, 60}, extent = {{10, -10}, {-10, 10}}, rotation = 90)));
  Modelica.Fluid.Pipes.StaticPipe pipe2(redeclare package Medium = fluid1, diameter = 0.01, flowModel(show_Res = true), length = 0.5) annotation(
    Placement(transformation(origin = {222, 20}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Components.HeatCapacitor heatCapacitor(C = 1e3, T(start = 1000, fixed = true, displayUnit = "K")) annotation(
    Placement(transformation(origin = {176, 102}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Trapezoid trapezoid_boundary_p(amplitude = 2000*1000, offset = 500*1000, rising = 0.1, width = 20, falling = 0.1, period = 100, startTime = 50, nperiod = 1) annotation(
    Placement(transformation(origin = {20, 60}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Fluid.Sensors.MassFlowRate massFlowRate(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {162, 20}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Sources.Trapezoid trapezoid_boundary_T(amplitude = 500, offset = 1000, rising = 0.1, width = trapezoid_boundary_p.width, falling = 0.1, period = 100, startTime = 50, nperiod = 1) annotation(
    Placement(transformation(origin = {20, 24}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Math.Gain gain(k = 1000) annotation(
    Placement(transformation(origin = {154, 60}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temperatureSensor annotation(
    Placement(transformation(origin = {190, 86}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature(redeclare package Medium = fluid1)  annotation(
    Placement(transformation(origin = {148, 20}, extent = {{-4, 4}, {4, -4}}, rotation = -0)));
  Modelica.Fluid.Sensors.TemperatureTwoPort temperature1(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {202, 20}, extent = {{-4, 4}, {4, -4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue(significantDigits = 4)  annotation(
    Placement(transformation(origin = {161, 7}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue1(significantDigits = 4) annotation(
    Placement(transformation(origin = {189, 7}, extent = {{7, -7}, {-7, 7}}, rotation = -0)));
  Modelica.Blocks.Interaction.Show.RealValue realValue2(significantDigits = 4) annotation(
    Placement(transformation(origin = {181, 78}, extent = {{7, -7}, {-7, 7}}, rotation = -0)));
equation
  connect(pipe.port_b, volume.ports[1]) annotation(
    Line(points = {{98, 20}, {108, 20}}, color = {0, 127, 255}));
  connect(volume.ports[2], pipe1.port_a) annotation(
    Line(points = {{108, 20}, {118, 20}}, color = {0, 127, 255}));
  connect(boundary.ports[1], pipe.port_a) annotation(
    Line(points = {{68, 20}, {78, 20}}, color = {0, 127, 255}));
  connect(convection.fluid, volume1.heatPort) annotation(
    Line(points = {{176, 50}, {176, 30}}, color = {191, 0, 0}));
  connect(pipe2.port_b, boundary1.ports[1]) annotation(
    Line(points = {{232, 20}, {242, 20}}, color = {0, 127, 255}));
  connect(heatCapacitor.port, convection.solid) annotation(
    Line(points = {{176, 92}, {176, 70}}, color = {191, 0, 0}));
  connect(trapezoid_boundary_p.y, boundary.p_in) annotation(
    Line(points = {{27, 60}, {36, 60}, {36, 28}, {46, 28}}, color = {0, 0, 127}));
  connect(massFlowRate.port_b, volume1.ports[1]) annotation(
    Line(points = {{166, 20}, {186, 20}}, color = {0, 127, 255}));
  connect(convection.Gc, gain.y) annotation(
    Line(points = {{166, 60}, {158, 60}}, color = {0, 0, 127}));
  connect(massFlowRate.m_flow, gain.u) annotation(
    Line(points = {{162, 24}, {162, 46}, {144, 46}, {144, 60}, {149, 60}}, color = {0, 0, 127}));
  connect(trapezoid_boundary_T.y, boundary.T_in) annotation(
    Line(points = {{27, 24}, {46, 24}}, color = {0, 0, 127}));
  connect(temperatureSensor.port, heatCapacitor.port) annotation(
    Line(points = {{186, 86}, {176, 86}, {176, 92}}, color = {191, 0, 0}));
  connect(pipe1.port_b, temperature.port_a) annotation(
    Line(points = {{138, 20}, {144, 20}}, color = {0, 127, 255}));
  connect(temperature.port_b, massFlowRate.port_a) annotation(
    Line(points = {{152, 20}, {158, 20}}, color = {0, 127, 255}));
  connect(temperature1.port_a, volume1.ports[2]) annotation(
    Line(points = {{198, 20}, {186, 20}}, color = {0, 127, 255}));
  connect(temperature1.port_b, pipe2.port_a) annotation(
    Line(points = {{206, 20}, {212, 20}}, color = {0, 127, 255}));
  connect(realValue.numberPort, temperature.T) annotation(
    Line(points = {{153, 7}, {148, 7}, {148, 16}}, color = {0, 0, 127}));
  connect(realValue1.numberPort, temperature1.T) annotation(
    Line(points = {{197, 7}, {202, 7}, {202, 16}}, color = {0, 0, 127}));
  connect(realValue2.numberPort, temperatureSensor.T) annotation(
    Line(points = {{189, 78}, {194, 78}, {194, 86}}, color = {0, 0, 127}));
  annotation(
    experiment(StartTime = 0, StopTime = 200, Tolerance = 1e-06, Interval = 0.1),
    __OpenModelica_simulationFlags(lv = "LOG_STATS", s = "dassl"),
    Diagram(coordinateSystem(extent = {{0, 160}, {240, 0}})),
    __OpenModelica_commandLineOptions = "",
    uses(Modelica(version = "4.1.0")));
end FlowWithSolidTDelay_ex01;
