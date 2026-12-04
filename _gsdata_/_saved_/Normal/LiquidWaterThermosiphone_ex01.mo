within WalkingInWorldOfThermoFluid.Normal;

model LiquidWaterThermosiphone_ex01
  extends Modelica.Icons.Example;
  //----------
  //replaceable package fluid1 = Modelica.Media.Air.DryAirNasa;
  replaceable package fluid1 = Modelica.Media.Water.StandardWater;
  //----------
  inner Modelica.Fluid.System system(p_ambient = 1e5, T_ambient = 288.15, energyDynamics = Modelica.Fluid.Types.Dynamics.FixedInitial, massDynamics = Modelica.Fluid.Types.Dynamics.FixedInitial, p_start = 500*1000) annotation(
    Placement(transformation(origin = {20, 18}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature T_boundary_heater annotation(
    Placement(transformation(origin = {240, 74}, extent = {{-10, 10}, {10, -10}}, rotation = 90)));
  Modelica.Blocks.Sources.Ramp ramp_prescT1(duration = 10, height = 90 - 15, offset = 15 + 273.15, startTime = 20) annotation(
    Placement(transformation(origin = {218, 52}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort T(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {167, 142}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort T_heater_O(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {300, 142}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate m_flow(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {157, 142}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate m_flow_heater_O(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {291, 142}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort rho(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {176, 142}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort rho_heater_O(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {309, 142}, extent = {{-3, -3}, {3, 3}})));
  Modelica.Fluid.Pipes.DynamicPipe heater(redeclare package Medium = fluid1, length = 1, diameter = 0.01, modelStructure = Modelica.Fluid.Types.ModelStructure.a_v_b, use_HeatTransfer = true, nNodes = 5, redeclare model HeatTransfer = Modelica.Fluid.Pipes.BaseClasses.HeatTransfer.LocalPipeFlowHeatTransfer, nParallel = 10) annotation(
    Placement(transformation(origin = {240, 142}, extent = {{-20, 20}, {20, -20}})));
  Modelica.Fluid.Pipes.DynamicPipe raiser(redeclare package Medium = fluid1, diameter = 0.01, length = 1, modelStructure = Modelica.Fluid.Types.ModelStructure.a_v_b, nNodes = 1, use_HeatTransfer = false, height_ab = raiser.length, nParallel = 10) annotation(
    Placement(transformation(origin = {378, 188}, extent = {{-10, 10}, {10, -10}}, rotation = 90)));
  Modelica.Fluid.Sensors.TemperatureTwoPort T_raiser_O(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {335, 248}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate m_flow_raiser_O(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {325, 248}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort rho_raiser_O(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {344, 248}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Pipes.DynamicPipe cooler(redeclare package Medium = fluid1, diameter = 0.01, length = 1, modelStructure = Modelica.Fluid.Types.ModelStructure.a_v_b, nNodes = 5, use_HeatTransfer = true, redeclare model HeatTransfer = Modelica.Fluid.Pipes.BaseClasses.HeatTransfer.LocalPipeFlowHeatTransfer, nParallel = 10) annotation(
    Placement(transformation(origin = {284, 248}, extent = {{19, -19}, {-19, 19}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort T_cooler_O(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {207, 248}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.MassFlowRate m_flow_cooler_O(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {197, 248}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Sensors.DensityTwoPort rho_cooler_O(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {216, 248}, extent = {{3, -3}, {-3, 3}})));
  Modelica.Fluid.Pipes.DynamicPipe downcomer(redeclare package Medium = fluid1, diameter = 0.01, length = raiser.length, modelStructure = Modelica.Fluid.Types.ModelStructure.a_v_b, nNodes = 1, use_HeatTransfer = false, height_ab = -1*raiser.height_ab, nParallel = raiser.nParallel) annotation(
    Placement(transformation(origin = {83, 226}, extent = {{10, 10}, {-10, -10}}, rotation = 90)));
  Modelica.Fluid.Sensors.TemperatureTwoPort T_downcomer_O(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {83, 200}, extent = {{3, -3}, {-3, 3}}, rotation = 90)));
  Modelica.Fluid.Sensors.MassFlowRate m_flow_downcomer_O(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {83, 191}, extent = {{3, -3}, {-3, 3}}, rotation = 90)));
  Modelica.Fluid.Sensors.DensityTwoPort rho_downcomer_O(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {83, 209}, extent = {{3, -3}, {-3, 3}}, rotation = 90)));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature T_boundary_cooler annotation(
    Placement(transformation(origin = {284, 322}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Sources.Ramp ramp_prescT4(duration = 10, height = 0, offset = 15 + 273.15, startTime = 20) annotation(
    Placement(transformation(origin = {264, 344}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Fluid.Sensors.SpecificEnthalpyTwoPort h_downcomer_O(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {74, 172}, extent = {{-5, -5}, {5, 5}}, rotation = -180)));
  Modelica.Fluid.Sources.Boundary_ph boundary(nPorts = 1, redeclare package Medium = fluid1, use_p_in = true, use_h_in = true) annotation(
    Placement(transformation(origin = {98, 142}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Sources.Boundary_ph boundary1(redeclare package Medium = fluid1, nPorts = 1, use_p_in = true) annotation(
    Placement(transformation(origin = {52, 172}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Constant const_boundary1_p(k = 100*1000) annotation(
    Placement(transformation(origin = {18, 180}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Components.ThermalCollector thermalCollector_heater(m = heater.nNodes) annotation(
    Placement(transformation(origin = {240, 114}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Sensors.HeatFlowSensor Q_flow_heater annotation(
    Placement(transformation(origin = {240, 97}, extent = {{-3, -3}, {3, 3}}, rotation = 90)));
  Modelica.Thermal.HeatTransfer.Components.ThermalCollector thermalCollector_cooler(m = cooler.nNodes) annotation(
    Placement(transformation(origin = {284, 276}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  Modelica.Thermal.HeatTransfer.Sensors.HeatFlowSensor Q_flow_cooler annotation(
    Placement(transformation(origin = {284, 297}, extent = {{-3, -3}, {3, 3}}, rotation = 90)));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor T_solid_heater annotation(
    Placement(transformation(origin = {264, 88}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor T_solid_cooler annotation(
    Placement(transformation(origin = {310, 308}, extent = {{-4, -4}, {4, 4}})));
equation
  connect(T.port_b, rho.port_a) annotation(
    Line(points = {{170, 142}, {173, 142}}, color = {0, 127, 255}, thickness = 2));
  connect(T_heater_O.port_b, rho_heater_O.port_a) annotation(
    Line(points = {{303, 142}, {306, 142}}, color = {0, 127, 255}, thickness = 2));
  connect(heater.port_a, rho.port_b) annotation(
    Line(points = {{220, 142}, {179, 142}}, color = {0, 127, 255}, thickness = 2));
  connect(m_flow_heater_O.port_a, heater.port_b) annotation(
    Line(points = {{288, 142}, {260, 142}}, color = {0, 127, 255}, thickness = 2));
  connect(m_flow_heater_O.port_b, T_heater_O.port_a) annotation(
    Line(points = {{294, 142}, {297, 142}}, color = {0, 127, 255}, thickness = 2));
  connect(m_flow.port_b, T.port_a) annotation(
    Line(points = {{160, 142}, {164, 142}}, color = {0, 127, 255}, thickness = 2));
  connect(rho_raiser_O.port_a, raiser.port_b) annotation(
    Line(points = {{347, 248}, {378, 248}, {378, 198}}, color = {0, 127, 255}, thickness = 2));
  connect(T_raiser_O.port_a, rho_raiser_O.port_b) annotation(
    Line(points = {{338, 248}, {342, 248}}, color = {0, 127, 255}, thickness = 2));
  connect(T_raiser_O.port_b, m_flow_raiser_O.port_a) annotation(
    Line(points = {{332, 248}, {328, 248}}, color = {0, 127, 255}, thickness = 2));
  connect(m_flow_raiser_O.port_b, cooler.port_a) annotation(
    Line(points = {{322, 248}, {303, 248}}, color = {0, 127, 255}, thickness = 2));
  connect(m_flow_cooler_O.port_a, T_cooler_O.port_b) annotation(
    Line(points = {{200, 248}, {204, 248}}, color = {0, 127, 255}, thickness = 2));
  connect(T_cooler_O.port_a, rho_cooler_O.port_b) annotation(
    Line(points = {{210, 248}, {213, 248}}, color = {0, 127, 255}, thickness = 2));
  connect(rho_cooler_O.port_a, cooler.port_b) annotation(
    Line(points = {{219, 248}, {265, 248}}, color = {0, 127, 255}, thickness = 2));
  connect(m_flow_downcomer_O.port_a, T_downcomer_O.port_b) annotation(
    Line(points = {{83, 194}, {83, 197}}, color = {0, 127, 255}, thickness = 2));
  connect(T_downcomer_O.port_a, rho_downcomer_O.port_b) annotation(
    Line(points = {{83, 203}, {83, 206}}, color = {0, 127, 255}, thickness = 2));
  connect(downcomer.port_b, rho_downcomer_O.port_a) annotation(
    Line(points = {{83, 216}, {83, 212}}, color = {0, 127, 255}, thickness = 2));
  connect(boundary1.ports[1], h_downcomer_O.port_b) annotation(
    Line(points = {{62, 172}, {69, 172}}, color = {0, 127, 255}, thickness = 2));
  connect(h_downcomer_O.port_a, m_flow_downcomer_O.port_b) annotation(
    Line(points = {{79, 172}, {83, 172}, {83, 188}}, color = {0, 127, 255}, thickness = 2));
  connect(boundary.h_in, h_downcomer_O.h_out) annotation(
    Line(points = {{86, 146}, {74, 146}, {74, 166.5}}, color = {0, 0, 127}, thickness = 1));
  connect(const_boundary1_p.y, boundary1.p_in) annotation(
    Line(points = {{29, 180}, {39, 180}}, color = {0, 0, 127}));
  connect(rho_heater_O.port_b, raiser.port_a) annotation(
    Line(points = {{312, 142}, {378, 142}, {378, 178}}, color = {0, 127, 255}, thickness = 2));
  connect(m_flow_cooler_O.port_b, downcomer.port_a) annotation(
    Line(points = {{194, 248}, {83, 248}, {83, 236}}, color = {0, 127, 255}, thickness = 2));
  connect(m_flow.port_a, boundary.ports[1]) annotation(
    Line(points = {{154, 142}, {108, 142}}, color = {0, 127, 255}, thickness = 2));
  connect(thermalCollector_heater.port_a, heater.heatPorts) annotation(
    Line(points = {{240, 124}, {240, 134}}, color = {191, 0, 0}, thickness = 2));
  connect(thermalCollector_heater.port_b, Q_flow_heater.port_b) annotation(
    Line(points = {{240, 104}, {240, 100}}, color = {191, 0, 0}, thickness = 2));
  connect(Q_flow_heater.port_a, T_boundary_heater.port) annotation(
    Line(points = {{240, 94}, {240, 84}}, color = {191, 0, 0}, thickness = 2));
  connect(ramp_prescT1.y, T_boundary_heater.T) annotation(
    Line(points = {{224, 52}, {240, 52}, {240, 62}}, color = {0, 0, 127}));
  connect(thermalCollector_cooler.port_a, cooler.heatPorts) annotation(
    Line(points = {{284, 266}, {284, 256}}, color = {191, 0, 0}, thickness = 2));
  connect(ramp_prescT4.y, T_boundary_cooler.T) annotation(
    Line(points = {{270.6, 344}, {284.6, 344}, {284.6, 334}}, color = {0, 0, 127}));
  connect(Q_flow_cooler.port_b, T_boundary_cooler.port) annotation(
    Line(points = {{284, 300}, {284, 312}}, color = {191, 0, 0}, thickness = 2));
  connect(Q_flow_cooler.port_a, thermalCollector_cooler.port_b) annotation(
    Line(points = {{284, 294}, {284, 286}}, color = {191, 0, 0}, thickness = 2));
  connect(T_solid_heater.port, T_boundary_heater.port) annotation(
    Line(points = {{260, 88}, {240, 88}, {240, 84}}, color = {191, 0, 0}));
  connect(T_solid_cooler.port, T_boundary_cooler.port) annotation(
    Line(points = {{306, 308}, {284, 308}, {284, 312}}, color = {191, 0, 0}));
  connect(const_boundary1_p.y, boundary.p_in) annotation(
    Line(points = {{30, 180}, {34, 180}, {34, 150}, {86, 150}}, color = {0, 0, 127}));
  annotation(
    Diagram(coordinateSystem(extent = {{0, 360}, {400, 0}})),
    experiment(StartTime = 0, StopTime = 200, Tolerance = 1e-06, Interval = 0.1));
end LiquidWaterThermosiphone_ex01;