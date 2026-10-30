within WalkingInWorldOfThermoFluid.Easy;

model FlowWithHeatingAndDistro_ex01
  extends Modelica.Icons.Example;
  //----------
  replaceable package fluid1 = Modelica.Media.Air.DryAirNasa;
  //----------
  inner Modelica.Fluid.System system(T_ambient(displayUnit = "K") = 15 + 273.15, p_ambient(displayUnit = "kPa") = 1e5, p_start(displayUnit = "kPa") = 1e5, T_start = 288.15) annotation(
    Placement(transformation(origin = {14, 90}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Ramp ramp_boundary_p(duration = 0.1, height = 300*1000, offset = 200*1000, startTime = 20) annotation(
    Placement(transformation(origin = {37, 178}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Fluid.Pipes.StaticPipe pipe(redeclare package Medium = fluid1, diameter = 0.05, length = 0.5) annotation(
    Placement(transformation(origin = {114, 170}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Components.Convection convection[pipe1.nNodes] annotation(
    Placement(transformation(origin = {222, 224}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Sources.Ramp ramp_convection_Gc(duration = 0.1, height = 0, offset = 100, startTime = 10) annotation(
    Placement(transformation(origin = {263, 224}, extent = {{5, -5}, {-5, 5}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe1(redeclare package Medium = fluid1, diameter = 0.05, flowModel(show_Res = true), length = 5.0, modelStructure = Modelica.Fluid.Types.ModelStructure.a_vb, nNodes = 5, use_HeatTransfer = true) annotation(
    Placement(transformation(origin = {222, 170}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Ramp ramp_heat(duration = 10, height = 100*1000, offset = 0, startTime = 50) annotation(
    Placement(transformation(origin = {76, 292}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow prescribedHeatFlow1[pipe1.nNodes] annotation(
    Placement(transformation(origin = {222, 276}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Math.Gain gain1(k = 1/pipe1.nNodes) annotation(
    Placement(transformation(origin = {106, 292}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Routing.Replicator replicator1(nout = pipe1.nNodes) annotation(
    Placement(transformation(origin = {136, 292}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Routing.Replicator replicator2(nout = pipe1.nNodes) annotation(
    Placement(transformation(origin = {245, 224}, extent = {{5, -5}, {-5, 5}})));
  Modelica.Fluid.Sensors.MassFlowRate m_flow(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {135, 170}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Fluid.Sensors.MassFlowRate m_flow1(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {241, 170}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Fluid.Sensors.MassFlowRate m_flow2(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {363, 170}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue(significantDigits = 4) annotation(
    Placement(transformation(origin = {153, 153}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue1(significantDigits = 4) annotation(
    Placement(transformation(origin = {261, 153}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue2(significantDigits = 4) annotation(
    Placement(transformation(origin = {381, 153}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort T(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {89, 170}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue3(significantDigits = 4) annotation(
    Placement(transformation(origin = {107, 129}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Fluid.Sensors.Pressure p(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {97, 143}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue4(significantDigits = 4) annotation(
    Placement(transformation(origin = {121, 143}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort T1(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {151, 170}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Fluid.Sensors.Pressure p1(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {167, 143}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue5(significantDigits = 4) annotation(
    Placement(transformation(origin = {191, 143}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue6(significantDigits = 4) annotation(
    Placement(transformation(origin = {169, 129}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Fluid.Sources.Boundary_pT boundary(redeclare package Medium = fluid1, use_p_in = true, T = 288.15, nPorts = 1) annotation(
    Placement(transformation(origin = {66, 170}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Sources.Boundary_pT boundary1(redeclare package Medium = fluid1, T = 288.15, use_p_in = false, p(displayUnit = "kPa") = 1e5, nPorts = 1) annotation(
    Placement(transformation(origin = {438, 170}, extent = {{10, -10}, {-10, 10}})));
  Modelica.Fluid.Vessels.ClosedVolume volume(redeclare package Medium = fluid1, V = 0.01, nPorts = 2, use_portsData = false, p_start(displayUnit = "kPa") = 1e5) annotation(
    Placement(transformation(origin = {190, 176}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Fluid.Vessels.ClosedVolume volume1(redeclare package Medium = fluid1, V = 0.01, nPorts = 3, use_portsData = false, p_start(displayUnit = "kPa") = 1e5) annotation(
    Placement(transformation(origin = {286, 176}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort T2(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {255, 170}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Fluid.Sensors.Pressure p2(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {265, 143}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort T3(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {398, 170}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Fluid.Sensors.Pressure p3(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {407, 143}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue7(significantDigits = 4) annotation(
    Placement(transformation(origin = {289, 143}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue8(significantDigits = 4) annotation(
    Placement(transformation(origin = {275, 130}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue9(significantDigits = 4) annotation(
    Placement(transformation(origin = {417, 130}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue10(significantDigits = 4) annotation(
    Placement(transformation(origin = {431, 143}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor T_solid[pipe1.nNodes] annotation(
    Placement(transformation(origin = {208, 263}, extent = {{-4, -4}, {4, 4}}, rotation = 180)));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid(significantDigits = 4) annotation(
    Placement(transformation(origin = {196, 252}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid1(significantDigits = 4) annotation(
    Placement(transformation(origin = {208, 249}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid2(significantDigits = 4) annotation(
    Placement(transformation(origin = {216, 246}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid3(significantDigits = 4) annotation(
    Placement(transformation(origin = {234, 244}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid4(significantDigits = 4) annotation(
    Placement(transformation(origin = {246, 241}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor T_solid1[pipe1.nNodes] annotation(
    Placement(transformation(origin = {208, 210}, extent = {{-4, -4}, {4, 4}}, rotation = 180)));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid5(significantDigits = 4) annotation(
    Placement(transformation(origin = {196, 200}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid6(significantDigits = 4) annotation(
    Placement(transformation(origin = {207, 197}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid7(significantDigits = 4) annotation(
    Placement(transformation(origin = {216, 194}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid8(significantDigits = 4) annotation(
    Placement(transformation(origin = {234, 192}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid9(significantDigits = 4) annotation(
    Placement(transformation(origin = {246, 189}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Fluid.Sensors.MassFlowRate m_flow3(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {383, 80}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue21(significantDigits = 4) annotation(
    Placement(transformation(origin = {401, 63}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Fluid.Sources.Boundary_pT boundary11(redeclare package Medium = fluid1, T = 288.15, nPorts = 1, p(displayUnit = "kPa") = 1e5, use_p_in = false) annotation(
    Placement(transformation(origin = {442, 80}, extent = {{10, -10}, {-10, 10}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort T4(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {410, 80}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Fluid.Sensors.Pressure p4(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {419, 53}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue91(significantDigits = 4) annotation(
    Placement(transformation(origin = {429, 40}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue101(significantDigits = 4) annotation(
    Placement(transformation(origin = {443, 53}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Fluid.Valves.ValveCompressible valve(redeclare package Medium = fluid1, dp_nominal = 5e4, m_flow_nominal = 1) annotation(
    Placement(transformation(origin = {332, 170}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Ramp ramp_valve(duration = 1, height = -0.5, offset = 1, startTime = 110) annotation(
    Placement(transformation(origin = {303, 212}, extent = {{-5, -5}, {5, 5}}, rotation = -0)));
  Modelica.Fluid.Valves.ValveCompressible valve1(redeclare package Medium = fluid1, dp_nominal = 5e4, m_flow_nominal = 1) annotation(
    Placement(transformation(origin = {358, 80}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Ramp ramp_valve1(duration = 1, height = -0.9, offset = 1, startTime = 120) annotation(
    Placement(transformation(origin = {331, 117}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Continuous.FirstOrder firstOrder(T = 0.1) annotation(
    Placement(transformation(origin = {332, 198}, extent = {{-6, -6}, {6, 6}}, rotation = -90)));
  Modelica.Blocks.Continuous.FirstOrder firstOrder1(T = 0.1) annotation(
    Placement(transformation(origin = {358, 105}, extent = {{-6, -6}, {6, 6}}, rotation = -90)));
  Modelica.Blocks.Interaction.Show.RealValue realValue_valve(significantDigits = 4) annotation(
    Placement(transformation(origin = {348, 209}, extent = {{-8, -5}, {8, 5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_valve1(significantDigits = 4) annotation(
    Placement(transformation(origin = {350, 189}, extent = {{-8, -5}, {8, 5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_valve2(significantDigits = 4) annotation(
    Placement(transformation(origin = {374, 115}, extent = {{-8, -5}, {8, 5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_valve3(significantDigits = 4) annotation(
    Placement(transformation(origin = {375, 96}, extent = {{-8, -5}, {8, 5}})));
equation
  connect(ramp_heat.y, gain1.u) annotation(
    Line(points = {{87, 292}, {94, 292}}, color = {0, 0, 127}));
  connect(gain1.y, replicator1.u) annotation(
    Line(points = {{117, 292}, {124, 292}}, color = {0, 0, 127}));
  connect(replicator1.y, prescribedHeatFlow1.Q_flow) annotation(
    Line(points = {{147, 292}, {222, 292}, {222, 286}}, color = {0, 0, 127}, thickness = 0.5));
  connect(pipe1.heatPorts, convection.fluid) annotation(
    Line(points = {{222.1, 174.4}, {222.1, 214.4}}, color = {191, 0, 0}, thickness = 2));
  connect(replicator2.u, ramp_convection_Gc.y) annotation(
    Line(points = {{251, 224}, {257.5, 224}}, color = {0, 0, 127}));
  connect(replicator2.y, convection.Gc) annotation(
    Line(points = {{239.5, 224}, {232, 224}}, color = {0, 0, 127}, thickness = 0.5));
  connect(prescribedHeatFlow1.port, convection.solid) annotation(
    Line(points = {{222, 266}, {222, 234}}, color = {191, 0, 0}, thickness = 2));
  connect(pipe.port_b, m_flow.port_a) annotation(
    Line(points = {{124, 170}, {130, 170}}, color = {0, 127, 255}, thickness = 2));
  connect(pipe1.port_b, m_flow1.port_a) annotation(
    Line(points = {{232, 170}, {236, 170}}, color = {0, 127, 255}, thickness = 2));
  connect(realValue.numberPort, m_flow.m_flow) annotation(
    Line(points = {{140.35, 153}, {135.35, 153}, {135.35, 164.5}}, color = {0, 0, 127}));
  connect(realValue2.numberPort, m_flow2.m_flow) annotation(
    Line(points = {{368.35, 153}, {363.35, 153}, {363.35, 164.5}}, color = {0, 0, 127}));
  connect(T.port_b, pipe.port_a) annotation(
    Line(points = {{94, 170}, {104, 170}}, color = {0, 127, 255}, thickness = 2));
  connect(realValue3.numberPort, T.T) annotation(
    Line(points = {{94.35, 129}, {89.35, 129}, {89.35, 164.5}}, color = {0, 0, 127}));
  connect(pipe.port_a, p.port) annotation(
    Line(points = {{104, 170}, {97, 170}, {97, 148}}, color = {0, 127, 255}));
  connect(realValue4.numberPort, p.p) annotation(
    Line(points = {{108.35, 143}, {102.85, 143}}, color = {0, 0, 127}));
  connect(m_flow.port_b, T1.port_a) annotation(
    Line(points = {{140, 170}, {146, 170}}, color = {0, 127, 255}, thickness = 2));
  connect(realValue6.numberPort, T1.T) annotation(
    Line(points = {{156.35, 129}, {151.35, 129}, {151.35, 164.5}}, color = {0, 0, 127}));
  connect(realValue5.numberPort, p1.p) annotation(
    Line(points = {{178.35, 143}, {172.85, 143}}, color = {0, 0, 127}));
  connect(T.port_a, boundary.ports[1]) annotation(
    Line(points = {{84, 170}, {76, 170}}, color = {0, 127, 255}, thickness = 2));
  connect(ramp_boundary_p.y, boundary.p_in) annotation(
    Line(points = {{44.7, 178}, {53.7, 178}}, color = {0, 0, 127}));
  connect(T1.port_b, p1.port) annotation(
    Line(points = {{156, 170}, {167, 170}, {167, 148}}, color = {0, 127, 255}));
  connect(volume.ports[1], T1.port_b) annotation(
    Line(points = {{190, 170}, {156, 170}}, color = {0, 127, 255}, thickness = 2));
  connect(volume.ports[2], pipe1.port_a) annotation(
    Line(points = {{190, 170}, {212, 170}}, color = {0, 127, 255}, thickness = 2));
  connect(m_flow1.port_b, T2.port_a) annotation(
    Line(points = {{246, 170}, {250, 170}}, color = {0, 127, 255}, thickness = 2));
  connect(T2.port_b, volume1.ports[1]) annotation(
    Line(points = {{260, 170}, {286, 170}}, color = {0, 127, 255}, thickness = 2));
  connect(T2.port_b, p2.port) annotation(
    Line(points = {{260, 170}, {265, 170}, {265, 148}}, color = {0, 127, 255}));
  connect(T3.port_a, m_flow2.port_b) annotation(
    Line(points = {{393, 170}, {368, 170}}, color = {0, 127, 255}, thickness = 2));
  connect(T3.port_b, boundary1.ports[1]) annotation(
    Line(points = {{403, 170}, {428, 170}}, color = {0, 127, 255}, thickness = 2));
  connect(T3.port_b, p3.port) annotation(
    Line(points = {{403, 170}, {407, 170}, {407, 148}}, color = {0, 127, 255}));
  connect(realValue8.numberPort, T2.T) annotation(
    Line(points = {{262.35, 130}, {255.35, 130}, {255.35, 164.5}}, color = {0, 0, 127}));
  connect(p2.p, realValue7.numberPort) annotation(
    Line(points = {{270.5, 143}, {276, 143}}, color = {0, 0, 127}));
  connect(realValue1.numberPort, m_flow1.m_flow) annotation(
    Line(points = {{248.35, 153}, {241.35, 153}, {241.35, 164.5}}, color = {0, 0, 127}));
  connect(realValue9.numberPort, T3.T) annotation(
    Line(points = {{404.35, 130}, {398.35, 130}, {398.35, 164.5}}, color = {0, 0, 127}));
  connect(realValue10.numberPort, p3.p) annotation(
    Line(points = {{418.35, 143}, {412.85, 143}}, color = {0, 0, 127}));
  connect(T_solid.port, prescribedHeatFlow1.port) annotation(
    Line(points = {{212, 263}, {222, 263}, {222, 266}}, color = {191, 0, 0}, thickness = 0.5));
  connect(T_solid[1].T, realValue_T_solid.numberPort) annotation(
    Line(points = {{203.6, 263}, {185.6, 263}, {185.6, 252}}, color = {0, 0, 127}));
  connect(T_solid[2].T, realValue_T_solid1.numberPort) annotation(
    Line(points = {{203.6, 263}, {197.6, 263}, {197.6, 250}}, color = {0, 0, 127}));
  connect(T_solid[3].T, realValue_T_solid2.numberPort) annotation(
    Line(points = {{203.6, 263}, {203.6, 246}, {206.6, 246}}, color = {0, 0, 127}));
  connect(T_solid[4].T, realValue_T_solid3.numberPort) annotation(
    Line(points = {{203.6, 263}, {203.6, 243}, {224.6, 243}}, color = {0, 0, 127}));
  connect(T_solid[5].T, realValue_T_solid4.numberPort) annotation(
    Line(points = {{203.6, 263}, {203.6, 240}, {236.6, 240}}, color = {0, 0, 127}));
  connect(T_solid1.port, convection.fluid) annotation(
    Line(points = {{212, 210}, {222, 210}, {222, 214}}, color = {191, 0, 0}, thickness = 0.5));
  connect(T_solid1[1].T, realValue_T_solid5.numberPort) annotation(
    Line(points = {{203.6, 210}, {186.6, 210}, {186.6, 200}}, color = {0, 0, 127}));
  connect(T_solid1[2].T, realValue_T_solid6.numberPort) annotation(
    Line(points = {{203.6, 210}, {197.6, 210}, {197.6, 197}}, color = {0, 0, 127}));
  connect(T_solid1[3].T, realValue_T_solid7.numberPort) annotation(
    Line(points = {{203.6, 210}, {203.6, 194}, {205.6, 194}}, color = {0, 0, 127}));
  connect(T_solid1[4].T, realValue_T_solid8.numberPort) annotation(
    Line(points = {{203.6, 210}, {203.6, 192}, {223.6, 192}}, color = {0, 0, 127}));
  connect(T_solid1[5].T, realValue_T_solid9.numberPort) annotation(
    Line(points = {{203.6, 210}, {203.6, 189}, {236.6, 189}}, color = {0, 0, 127}));
  connect(realValue21.numberPort, m_flow3.m_flow) annotation(
    Line(points = {{388.35, 63}, {383.35, 63}, {383.35, 74.5}}, color = {0, 0, 127}));
  connect(T4.port_a, m_flow3.port_b) annotation(
    Line(points = {{405, 80}, {388, 80}}, color = {0, 127, 255}, thickness = 2));
  connect(T4.port_b, boundary11.ports[1]) annotation(
    Line(points = {{415, 80}, {432, 80}}, color = {0, 127, 255}, thickness = 2));
  connect(T4.port_b, p4.port) annotation(
    Line(points = {{415, 80}, {419, 80}, {419, 58}}, color = {0, 127, 255}));
  connect(realValue91.numberPort, T4.T) annotation(
    Line(points = {{416.35, 40}, {410.35, 40}, {410.35, 74.5}}, color = {0, 0, 127}));
  connect(realValue101.numberPort, p4.p) annotation(
    Line(points = {{430.35, 53}, {424.85, 53}}, color = {0, 0, 127}));
  connect(volume1.ports[2], valve.port_a) annotation(
    Line(points = {{286, 170}, {322, 170}}, color = {0, 127, 255}, thickness = 2));
  connect(valve.port_b, m_flow2.port_a) annotation(
    Line(points = {{342, 170}, {358, 170}}, color = {0, 127, 255}, thickness = 2));
  connect(volume1.ports[3], valve1.port_a) annotation(
    Line(points = {{286, 170}, {312, 170}, {312, 80}, {348, 80}}, color = {0, 127, 255}, thickness = 2));
  connect(valve1.port_b, m_flow3.port_a) annotation(
    Line(points = {{368, 80}, {378, 80}}, color = {0, 127, 255}, thickness = 2));
  connect(ramp_valve.y, firstOrder.u) annotation(
    Line(points = {{308, 212}, {332, 212}, {332, 206}}, color = {0, 0, 127}));
  connect(firstOrder.y, valve.opening) annotation(
    Line(points = {{332, 192}, {332, 178}}, color = {0, 0, 127}));
  connect(ramp_valve1.y, firstOrder1.u) annotation(
    Line(points = {{336.5, 117}, {358, 117}, {358, 112}}, color = {0, 0, 127}));
  connect(firstOrder1.y, valve1.opening) annotation(
    Line(points = {{358, 98}, {358, 87.4}}, color = {0, 0, 127}));
  connect(realValue_valve.numberPort, firstOrder.u) annotation(
    Line(points = {{339, 209}, {332, 209}, {332, 206}}, color = {0, 0, 127}));
  connect(realValue_valve1.numberPort, firstOrder.y) annotation(
    Line(points = {{341, 189}, {332, 189}, {332, 192}}, color = {0, 0, 127}));
  connect(realValue_valve3.numberPort, firstOrder1.y) annotation(
    Line(points = {{366, 96}, {358.5, 96}, {358.5, 98}, {358, 98}}, color = {0, 0, 127}));
  connect(realValue_valve2.numberPort, firstOrder1.u) annotation(
    Line(points = {{365, 115}, {358, 115}, {358, 112}}, color = {0, 0, 127}));
  annotation(
    experiment(StartTime = 0, StopTime = 200, Tolerance = 1e-06, Interval = 0.1),
    __OpenModelica_simulationFlags(lv = "LOG_STDOUT,LOG_ASSERT,LOG_STATS", s = "dassl", variableFilter = ".*"),
    Diagram(coordinateSystem(extent = {{0, 0}, {460, 340}})));
end FlowWithHeatingAndDistro_ex01;
