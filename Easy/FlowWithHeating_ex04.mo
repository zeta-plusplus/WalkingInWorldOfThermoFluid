within WalkingInWorldOfThermoFluid.Easy;

model FlowWithHeating_ex04
  extends Modelica.Icons.Example;
  //----------
  replaceable package fluid1 = Modelica.Media.Air.DryAirNasa;
  //----------
  inner Modelica.Fluid.System system(T_ambient(displayUnit = "K") = 15 + 273.15, p_ambient(displayUnit = "kPa") = 1e5, p_start(displayUnit = "kPa") = 1e5, T_start = 288.15) annotation(
    Placement(visible = true, transformation(origin = {-90, 90}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Sources.Ramp ramp_boundary_p(duration = 0.1, height = 300*1000, offset = 200*1000, startTime = 20) annotation(
    Placement(transformation(origin = {-91, -20}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Fluid.Pipes.StaticPipe pipe(redeclare package Medium = fluid1, diameter = 0.05, length = 0.5) annotation(
    Placement(transformation(origin = {-14, -28}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Components.Convection convection[pipe1.nNodes] annotation(
    Placement(transformation(origin = {94, 26}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Sources.Ramp ramp_convection_Gc(duration = 0.1, height = 0, offset = 100, startTime = 10) annotation(
    Placement(transformation(origin = {135, 26}, extent = {{5, -5}, {-5, 5}})));
  Modelica.Fluid.Pipes.StaticPipe pipe2(redeclare package Medium = fluid1, diameter = 0.05, flowModel(show_Res = true), length = 0.5) annotation(
    Placement(transformation(origin = {182, -28}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Pipes.DynamicPipe pipe1(redeclare package Medium = fluid1, diameter = 0.05, flowModel(show_Res = true), length = 5.0, modelStructure = Modelica.Fluid.Types.ModelStructure.a_vb, nNodes = 5, use_HeatTransfer = true) annotation(
    Placement(transformation(origin = {94, -28}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Ramp ramp_heat(duration = 10, height = 100*1000, offset = 0, startTime = 50) annotation(
    Placement(transformation(origin = {-52, 94}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow prescribedHeatFlow1[pipe1.nNodes] annotation(
    Placement(transformation(origin = {94, 78}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Math.Gain gain1(k = 1/pipe1.nNodes) annotation(
    Placement(transformation(origin = {-22, 94}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Routing.Replicator replicator1(nout = pipe1.nNodes) annotation(
    Placement(transformation(origin = {8, 94}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Routing.Replicator replicator2(nout = pipe1.nNodes) annotation(
    Placement(transformation(origin = {117, 26}, extent = {{5, -5}, {-5, 5}})));
  Modelica.Fluid.Sensors.MassFlowRate m_flow(redeclare package Medium = fluid1)  annotation(
    Placement(transformation(origin = {7, -28}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Fluid.Sensors.MassFlowRate m_flow1(redeclare package Medium = fluid1)  annotation(
    Placement(transformation(origin = {113, -28}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Fluid.Sensors.MassFlowRate m_flow2(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {203, -28}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue(significantDigits = 4)  annotation(
    Placement(transformation(origin = {25, -45}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue1(significantDigits = 4) annotation(
    Placement(transformation(origin = {133, -45}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue2(significantDigits = 4) annotation(
    Placement(transformation(origin = {221, -45}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort T(redeclare package Medium = fluid1)  annotation(
    Placement(transformation(origin = {-39, -28}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue3(significantDigits = 4) annotation(
    Placement(transformation(origin = {-21, -69}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Fluid.Sensors.Pressure p(redeclare package Medium = fluid1)  annotation(
    Placement(transformation(origin = {-31, -55}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue4(significantDigits = 4) annotation(
    Placement(transformation(origin = {-7, -55}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort T1(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {23, -28}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Fluid.Sensors.Pressure p1(redeclare package Medium = fluid1)  annotation(
    Placement(transformation(origin = {39, -55}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue5(significantDigits = 4) annotation(
    Placement(transformation(origin = {63, -55}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue6(significantDigits = 4) annotation(
    Placement(transformation(origin = {41, -69}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Fluid.Sources.Boundary_pT boundary(redeclare package Medium = fluid1, use_p_in = true, T = 288.15, nPorts = 1)  annotation(
    Placement(transformation(origin = {-62, -28}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Sources.Boundary_pT boundary1(redeclare package Medium = fluid1, T = 288.15, use_p_in = false, p(displayUnit = "kPa") = 1e5, nPorts = 1) annotation(
    Placement(transformation(origin = {248, -28}, extent = {{10, -10}, {-10, 10}})));
  Modelica.Fluid.Vessels.ClosedVolume volume(redeclare package Medium = fluid1, V = 0.01, nPorts = 2, use_portsData = false, p_start(displayUnit = "kPa") = 1e5)  annotation(
    Placement(transformation(origin = {62, -22}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Fluid.Vessels.ClosedVolume volume1(redeclare package Medium = fluid1, V = 0.01, nPorts = 2, use_portsData = false, p_start(displayUnit = "kPa") = 1e5) annotation(
    Placement(transformation(origin = {158, -22}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort T2(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {127, -28}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Fluid.Sensors.Pressure p2(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {137, -55}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Fluid.Sensors.TemperatureTwoPort T3(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {216, -28}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Fluid.Sensors.Pressure p3(redeclare package Medium = fluid1) annotation(
    Placement(transformation(origin = {225, -55}, extent = {{-5, 5}, {5, -5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue7(significantDigits = 4) annotation(
    Placement(transformation(origin = {161, -55}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue8(significantDigits = 4) annotation(
    Placement(transformation(origin = {147, -68}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue9(significantDigits = 4) annotation(
    Placement(transformation(origin = {235, -68}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue10(significantDigits = 4) annotation(
    Placement(transformation(origin = {249, -55}, extent = {{-11, -7}, {11, 7}})));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor T_solid[pipe1.nNodes] annotation(
    Placement(transformation(origin = {80, 65}, extent = {{-4, -4}, {4, 4}}, rotation = 180)));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid(significantDigits = 4) annotation(
    Placement(transformation(origin = {68, 54}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid1(significantDigits = 4) annotation(
    Placement(transformation(origin = {80, 51}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid2(significantDigits = 4) annotation(
    Placement(transformation(origin = {88, 48}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid3(significantDigits = 4) annotation(
    Placement(transformation(origin = {106, 46}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid4(significantDigits = 4) annotation(
    Placement(transformation(origin = {118, 43}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor T_solid1[pipe1.nNodes] annotation(
    Placement(transformation(origin = {80, 12}, extent = {{-4, -4}, {4, 4}}, rotation = 180)));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid5(significantDigits = 4) annotation(
    Placement(transformation(origin = {68, 2}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid6(significantDigits = 4) annotation(
    Placement(transformation(origin = {79, -1}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid7(significantDigits = 4) annotation(
    Placement(transformation(origin = {88, -4}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid8(significantDigits = 4) annotation(
    Placement(transformation(origin = {106, -6}, extent = {{-8, -4}, {8, 4}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue_T_solid9(significantDigits = 4) annotation(
    Placement(transformation(origin = {118, -9}, extent = {{-8, -4}, {8, 4}})));
equation
  connect(ramp_heat.y, gain1.u) annotation(
    Line(points = {{-41, 94}, {-34, 94}}, color = {0, 0, 127}));
  connect(gain1.y, replicator1.u) annotation(
    Line(points = {{-11, 94}, {-4, 94}}, color = {0, 0, 127}));
  connect(replicator1.y, prescribedHeatFlow1.Q_flow) annotation(
    Line(points = {{19, 94}, {94, 94}, {94, 88}}, color = {0, 0, 127}, thickness = 0.5));
  connect(pipe1.heatPorts, convection.fluid) annotation(
    Line(points = {{94, -24}, {94, 16}}, color = {191, 0, 0}, thickness = 2));
  connect(replicator2.u, ramp_convection_Gc.y) annotation(
    Line(points = {{123, 26}, {129.5, 26}}, color = {0, 0, 127}));
  connect(replicator2.y, convection.Gc) annotation(
    Line(points = {{111.5, 26}, {104, 26}}, color = {0, 0, 127}, thickness = 0.5));
  connect(prescribedHeatFlow1.port, convection.solid) annotation(
    Line(points = {{94, 68}, {94, 36}}, color = {191, 0, 0}, thickness = 2));
  connect(pipe.port_b, m_flow.port_a) annotation(
    Line(points = {{-4, -28}, {2, -28}}, color = {0, 127, 255}, thickness = 2));
  connect(pipe1.port_b, m_flow1.port_a) annotation(
    Line(points = {{104, -28}, {108, -28}}, color = {0, 127, 255}, thickness = 2));
  connect(pipe2.port_b, m_flow2.port_a) annotation(
    Line(points = {{192, -28}, {198, -28}}, color = {0, 127, 255}, thickness = 2));
  connect(realValue.numberPort, m_flow.m_flow) annotation(
    Line(points = {{12.35, -45}, {7.35, -45}, {7.35, -33.5}}, color = {0, 0, 127}));
  connect(realValue2.numberPort, m_flow2.m_flow) annotation(
    Line(points = {{208.35, -45}, {203.35, -45}, {203.35, -33.5}}, color = {0, 0, 127}));
  connect(T.port_b, pipe.port_a) annotation(
    Line(points = {{-34, -28}, {-24, -28}}, color = {0, 127, 255}, thickness = 2));
  connect(realValue3.numberPort, T.T) annotation(
    Line(points = {{-33.65, -69}, {-38.65, -69}, {-38.65, -33.5}}, color = {0, 0, 127}));
  connect(pipe.port_a, p.port) annotation(
    Line(points = {{-24, -28}, {-31, -28}, {-31, -50}}, color = {0, 127, 255}));
  connect(realValue4.numberPort, p.p) annotation(
    Line(points = {{-19.65, -55}, {-25.15, -55}}, color = {0, 0, 127}));
  connect(m_flow.port_b, T1.port_a) annotation(
    Line(points = {{12, -28}, {18, -28}}, color = {0, 127, 255}, thickness = 2));
  connect(realValue6.numberPort, T1.T) annotation(
    Line(points = {{28.35, -69}, {23.35, -69}, {23.35, -33.5}}, color = {0, 0, 127}));
  connect(realValue5.numberPort, p1.p) annotation(
    Line(points = {{50.35, -55}, {44.85, -55}}, color = {0, 0, 127}));
  connect(T.port_a, boundary.ports[1]) annotation(
    Line(points = {{-44, -28}, {-52, -28}}, color = {0, 127, 255}, thickness = 2));
  connect(ramp_boundary_p.y, boundary.p_in) annotation(
    Line(points = {{-83.3, -20}, {-74.3, -20}}, color = {0, 0, 127}));
  connect(T1.port_b, p1.port) annotation(
    Line(points = {{28, -28}, {39, -28}, {39, -50}}, color = {0, 127, 255}));
  connect(volume.ports[1], T1.port_b) annotation(
    Line(points = {{62, -28}, {28, -28}}, color = {0, 127, 255}, thickness = 2));
  connect(volume.ports[2], pipe1.port_a) annotation(
    Line(points = {{62, -28}, {84, -28}}, color = {0, 127, 255}, thickness = 2));
  connect(pipe2.port_a, volume1.ports[1]) annotation(
    Line(points = {{172, -28}, {158, -28}}, color = {0, 127, 255}, thickness = 2));
  connect(m_flow1.port_b, T2.port_a) annotation(
    Line(points = {{118, -28}, {122, -28}}, color = {0, 127, 255}, thickness = 2));
  connect(T2.port_b, volume1.ports[2]) annotation(
    Line(points = {{132, -28}, {158, -28}}, color = {0, 127, 255}, thickness = 2));
  connect(T2.port_b, p2.port) annotation(
    Line(points = {{132, -28}, {137, -28}, {137, -50}}, color = {0, 127, 255}));
  connect(T3.port_a, m_flow2.port_b) annotation(
    Line(points = {{211, -28}, {208, -28}}, color = {0, 127, 255}, thickness = 2));
  connect(T3.port_b, boundary1.ports[1]) annotation(
    Line(points = {{221, -28}, {238, -28}}, color = {0, 127, 255}, thickness = 2));
  connect(T3.port_b, p3.port) annotation(
    Line(points = {{221, -28}, {225, -28}, {225, -50}}, color = {0, 127, 255}));
  connect(realValue8.numberPort, T2.T) annotation(
    Line(points = {{134.35, -68}, {127.35, -68}, {127.35, -33.5}}, color = {0, 0, 127}));
  connect(p2.p, realValue7.numberPort) annotation(
    Line(points = {{142.5, -55}, {148, -55}}, color = {0, 0, 127}));
  connect(realValue1.numberPort, m_flow1.m_flow) annotation(
    Line(points = {{120.35, -45}, {113.35, -45}, {113.35, -33.5}}, color = {0, 0, 127}));
  connect(realValue9.numberPort, T3.T) annotation(
    Line(points = {{222.35, -68}, {216.35, -68}, {216.35, -33.5}}, color = {0, 0, 127}));
  connect(realValue10.numberPort, p3.p) annotation(
    Line(points = {{236.35, -55}, {230.85, -55}}, color = {0, 0, 127}));
  connect(T_solid.port, prescribedHeatFlow1.port) annotation(
    Line(points = {{84, 65}, {94, 65}, {94, 68}}, color = {191, 0, 0}, thickness = 0.5));
  connect(T_solid[1].T, realValue_T_solid.numberPort) annotation(
    Line(points = {{76, 65}, {58, 65}, {58, 54}}, color = {0, 0, 127}));
  connect(T_solid[2].T, realValue_T_solid1.numberPort) annotation(
    Line(points = {{76, 65}, {70, 65}, {70, 52}}, color = {0, 0, 127}));
  connect(T_solid[3].T, realValue_T_solid2.numberPort) annotation(
    Line(points = {{76, 65}, {76, 48}, {79, 48}}, color = {0, 0, 127}));
  connect(T_solid[4].T, realValue_T_solid3.numberPort) annotation(
    Line(points = {{76, 66}, {76, 46}, {97, 46}}, color = {0, 0, 127}));
  connect(T_solid[5].T, realValue_T_solid4.numberPort) annotation(
    Line(points = {{76, 66}, {76, 43}, {109, 43}}, color = {0, 0, 127}));
  connect(T_solid1.port, convection.fluid) annotation(
    Line(points = {{84, 12}, {94, 12}, {94, 16}}, color = {191, 0, 0}, thickness = 0.5));
  connect(T_solid1[1].T, realValue_T_solid5.numberPort) annotation(
    Line(points = {{76, 12}, {59, 12}, {59, 2}}, color = {0, 0, 127}));
  connect(T_solid1[2].T, realValue_T_solid6.numberPort) annotation(
    Line(points = {{76, 12}, {70, 12}, {70, -1}}, color = {0, 0, 127}));
  connect(T_solid1[3].T, realValue_T_solid7.numberPort) annotation(
    Line(points = {{76, 12}, {76, -4}, {78, -4}}, color = {0, 0, 127}));
  connect(T_solid1[4].T, realValue_T_solid8.numberPort) annotation(
    Line(points = {{76, 12}, {76, -6}, {96, -6}}, color = {0, 0, 127}));
  connect(T_solid1[5].T, realValue_T_solid9.numberPort) annotation(
    Line(points = {{76, 12}, {76, -9}, {109, -9}}, color = {0, 0, 127}));
  annotation(
    experiment(StartTime = 0, StopTime = 100, Tolerance = 1e-06, Interval = 0.1),
    __OpenModelica_simulationFlags(lv = "LOG_STDOUT,LOG_ASSERT,LOG_STATS", s = "dassl", variableFilter = ".*"),
    Diagram(coordinateSystem(extent = {{-100, -100}, {260, 140}})));
end FlowWithHeating_ex04;
