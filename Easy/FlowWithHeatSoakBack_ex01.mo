within WalkingInWorldOfThermoFluid.Easy;

model FlowWithHeatSoakBack_ex01
  extends Modelica.Icons.Example;
  //----------
  replaceable package fluid1 = Modelica.Media.Air.DryAirNasa;
  //----------
  inner Modelica.Fluid.System system(T_ambient(displayUnit = "K") = 15 + 273.15, p_ambient(displayUnit = "Pa") = 101.325*1000, T_start(displayUnit = "K")) annotation(
    Placement(transformation(origin = {12, 136}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Sources.Boundary_pT boundary1(redeclare package Medium = fluid1, T = 15 + 273.15, nPorts = 1, p = 100*1000) annotation(
    Placement(transformation(origin = {202, 20}, extent = {{10, -10}, {-10, 10}})));
  Modelica.Blocks.Sources.Ramp ramp_boundary_p(duration = 1, height = -1*(500 - 120)*1000, offset = 500*1000, startTime = 100) annotation(
    Placement(transformation(origin = {18, 46}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Vessels.ClosedVolume volume(redeclare package Medium = fluid1, V = 0.001, nPorts = 2, use_portsData = false) annotation(
    Placement(transformation(origin = {112, 30}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Pipes.StaticPipe pipe(redeclare package Medium = fluid1, diameter = 0.01, length = 0.5) annotation(
    Placement(transformation(origin = {92, 20}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Pipes.StaticPipe pipe1(redeclare package Medium = fluid1, diameter = 0.01, flowModel(show_Res = true), length = 0.5) annotation(
    Placement(transformation(origin = {132, 20}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Vessels.ClosedVolume volume1(redeclare package Medium = fluid1, V = 0.001, nPorts = 2, use_portsData = false, use_HeatTransfer = true) annotation(
    Placement(transformation(origin = {152, 30}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Sources.Boundary_pT boundary(redeclare package Medium = fluid1, T = 15 + 273.15, nPorts = 1, p = 100*1000, use_p_in = true, use_T_in = false) annotation(
    Placement(transformation(origin = {62, 20}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Components.Convection convection annotation(
    Placement(transformation(origin = {142, 60}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Sources.Ramp ramp_convection_Gc(duration = 0.1, height = 0, offset = 100, startTime = 100) annotation(
    Placement(transformation(origin = {169, 60}, extent = {{5, -5}, {-5, 5}})));
  Modelica.Fluid.Pipes.StaticPipe pipe2(redeclare package Medium = fluid1, diameter = 0.01, flowModel(show_Res = true), length = 0.5) annotation(
    Placement(transformation(origin = {172, 20}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Components.HeatCapacitor heatCapacitor(C = 1e3, T(start = 500, fixed = true, displayUnit = "K"))  annotation(
    Placement(transformation(origin = {142, 92}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow prescribedHeatFlow annotation(
    Placement(transformation(origin = {112, 116}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Ramp ramp_boundary_Q(duration = 0.1, height = -1e4, offset = 1e4, startTime = 100) annotation(
    Placement(transformation(origin = {78, 116}, extent = {{-10, -10}, {10, 10}})));
equation
  connect(pipe.port_b, volume.ports[1]) annotation(
    Line(points = {{102, 20}, {112, 20}}, color = {0, 127, 255}));
  connect(volume.ports[2], pipe1.port_a) annotation(
    Line(points = {{112, 20}, {122, 20}}, color = {0, 127, 255}));
  connect(pipe1.port_b, volume1.ports[1]) annotation(
    Line(points = {{142, 20}, {152, 20}}, color = {0, 127, 255}));
  connect(boundary.ports[1], pipe.port_a) annotation(
    Line(points = {{72, 20}, {82, 20}}, color = {0, 127, 255}));
  connect(ramp_boundary_p.y, boundary.p_in) annotation(
    Line(points = {{29, 46}, {41.5, 46}, {41.5, 28}, {50, 28}}, color = {0, 0, 127}));
  connect(convection.fluid, volume1.heatPort) annotation(
    Line(points = {{142, 50}, {142, 30}}, color = {191, 0, 0}));
  connect(convection.Gc, ramp_convection_Gc.y) annotation(
    Line(points = {{152, 60}, {163.5, 60}}, color = {0, 0, 127}));
  connect(volume1.ports[2], pipe2.port_a) annotation(
    Line(points = {{152, 20}, {162, 20}}, color = {0, 127, 255}));
  connect(pipe2.port_b, boundary1.ports[1]) annotation(
    Line(points = {{182, 20}, {192, 20}}, color = {0, 127, 255}));
  connect(heatCapacitor.port, convection.solid) annotation(
    Line(points = {{142, 82}, {142, 70}}, color = {191, 0, 0}));
  connect(prescribedHeatFlow.port, heatCapacitor.port) annotation(
    Line(points = {{122, 116}, {142, 116}, {142, 82}}, color = {191, 0, 0}));
  connect(ramp_boundary_Q.y, prescribedHeatFlow.Q_flow) annotation(
    Line(points = {{89, 116}, {101, 116}}, color = {0, 0, 127}));
  annotation(
    experiment(StartTime = 0, StopTime = 200, Tolerance = 1e-06, Interval = 0.1),
    __OpenModelica_simulationFlags(lv = "LOG_STATS", s = "dassl"),
    Diagram(coordinateSystem(extent = {{0, 160}, {220, 0}})),
    __OpenModelica_commandLineOptions = "",
    uses(Modelica(version = "4.1.0")));
end FlowWithHeatSoakBack_ex01;
