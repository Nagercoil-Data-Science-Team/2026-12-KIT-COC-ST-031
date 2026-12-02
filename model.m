clc;
clear;
close all;

%% STEP 1 — INDUSTRIAL SYSTEM DEFINITION

Asset_ID = {'C001';'M001';'R001';'M002';'I001';'C002';'W001'};
Equipment = {'Conveyor_1';'CNC_Machine';'Robot_Arm';'Drilling_Machine';'Inspection_Station';'Conveyor_2';'Workstation'};
Asset_Type = {'Material_Handling';'Manufacturing';'Robot';'Manufacturing';'Inspection';'Material_Handling';'Assembly'};

% Physical dimensions (m)
Length = [8.0;5.0;2.0;4.0;3.0;6.0;3.0];
Width = [1.2;2.5;2.0;2.0;2.0;1.2;2.5];
Height = [1.0;2.8;2.5;2.5;2.0;1.0;2.2];

% Operational parameters
Capacity = [100;100;50;100;100;100;50];
Power_kW = [3;15;5;10;2;3;4];
Cycle_Time_s = [10;45;8;30;15;10;20];

% Create industrial asset table
IndustrialSystem = table(Asset_ID,Equipment,Asset_Type,Length,Width,Height,Capacity,Power_kW,Cycle_Time_s);

%% Production Process Sequence

Sequence = (1:7)';
Process_ID = {'P001';'P002';'P003';'P004';'P005';'P006';'P007'};
Process_Name = {'Material_Input';'CNC_Machining';'Robot_Transfer';'Drilling';'Quality_Inspection';'Finished_Product_Transfer';'Assembly'};
Process_Asset = {'C001';'M001';'R001';'M002';'I001';'C002';'W001'};
Process_Time_s = [10;45;8;30;15;10;20];

ProductionSequence = table(Sequence,Process_ID,Process_Name,Process_Asset,Process_Time_s);

%% Initial Factory Layout Position

X = [5;15;23;30;37;44;50];
Y = [10;10;10;10;10;10;10];
Z = zeros(7,1);
Rotation = zeros(7,1);

FactoryLayout = table(Asset_ID,X,Y,Z,Rotation);

%% Display STEP 1 Results

fprintf('\n============================================================\n');
fprintf('        STEP 1 - INDUSTRIAL SYSTEM DEFINITION\n');
fprintf('============================================================\n');

fprintf('\n------------------------------------------------------------\n');
fprintf('INDUSTRIAL ASSET INFORMATION\n');
fprintf('------------------------------------------------------------\n');
disp(IndustrialSystem);

fprintf('------------------------------------------------------------\n');
fprintf('PRODUCTION PROCESS SEQUENCE\n');
fprintf('------------------------------------------------------------\n');
disp(ProductionSequence);

fprintf('------------------------------------------------------------\n');
fprintf('INITIAL FACTORY LAYOUT INFORMATION\n');
fprintf('------------------------------------------------------------\n');
disp(FactoryLayout);

%% STEP 1 Summary

TotalAssets = height(IndustrialSystem);
TotalPower = sum(IndustrialSystem.Power_kW);
TotalProcessTime = sum(ProductionSequence.Process_Time_s);
AverageCycleTime = mean(IndustrialSystem.Cycle_Time_s);

fprintf('------------------------------------------------------------\n');
fprintf('INDUSTRIAL SYSTEM SUMMARY\n');
fprintf('------------------------------------------------------------\n');
fprintf('Total Number of Assets       : %d\n',TotalAssets);
fprintf('Total Installed Power        : %.2f kW\n',TotalPower);
fprintf('Total Process Time           : %.2f seconds\n',TotalProcessTime);
fprintf('Average Asset Cycle Time     : %.2f seconds\n',AverageCycleTime);
fprintf('Factory System Status        : DEFINED\n');
fprintf('------------------------------------------------------------\n');

fprintf('\nSTEP 1 COMPLETED SUCCESSFULLY.\n');

%% STEP 2 — EQUIPMENT PARAMETER CREATION

Weight_kg = [850;4500;300;3200;1200;650;1800];
Speed = [1.5;2500;2.0;1800;60;1.5;120];

Operating_Condition = {'Normal';'Normal';'Normal';'Normal';'Normal';'Normal';'Normal'};

Operating_Status = {'Available';'Available';'Available';'Available';'Available';'Available';'Available'};

Manufacturer = {'Industrial_Conveyor';'Industrial_CNC';'Industrial_Robotics';'Industrial_Drilling';'Industrial_Inspection';'Industrial_Conveyor';'Industrial_Assembly'};

% Create Master Equipment Parameter Dataset
EquipmentParameters = table(Asset_ID,Equipment,Asset_Type,Length,Width,Height,Weight_kg,Power_kW,Capacity,Speed,Cycle_Time_s,Operating_Condition,Operating_Status,Manufacturer);

%% Display STEP 2 Results

fprintf('\n============================================================\n');
fprintf('        STEP 2 - EQUIPMENT PARAMETER CREATION\n');
fprintf('============================================================\n');

fprintf('\n------------------------------------------------------------\n');
fprintf('MASTER EQUIPMENT PARAMETER DATASET\n');
fprintf('------------------------------------------------------------\n');

disp(EquipmentParameters);

fprintf('------------------------------------------------------------\n');
fprintf('EQUIPMENT PARAMETER DETAILS\n');
fprintf('------------------------------------------------------------\n');

for i = 1:height(EquipmentParameters)
    fprintf('\nAsset ID             : %s\n',EquipmentParameters.Asset_ID{i});
    fprintf('Asset Name           : %s\n',EquipmentParameters.Equipment{i});
    fprintf('Asset Type           : %s\n',EquipmentParameters.Asset_Type{i});
    fprintf('Length               : %.2f m\n',EquipmentParameters.Length(i));
    fprintf('Width                : %.2f m\n',EquipmentParameters.Width(i));
    fprintf('Height               : %.2f m\n',EquipmentParameters.Height(i));
    fprintf('Weight               : %.2f kg\n',EquipmentParameters.Weight_kg(i));
    fprintf('Power                : %.2f kW\n',EquipmentParameters.Power_kW(i));
    fprintf('Capacity             : %.0f units\n',EquipmentParameters.Capacity(i));
    fprintf('Speed                : %.2f\n',EquipmentParameters.Speed(i));
    fprintf('Cycle Time           : %.2f s\n',EquipmentParameters.Cycle_Time_s(i));
    fprintf('Operating Condition  : %s\n',EquipmentParameters.Operating_Condition{i});
    fprintf('Operating Status     : %s\n',EquipmentParameters.Operating_Status{i});
    fprintf('Manufacturer         : %s\n',EquipmentParameters.Manufacturer{i});
end

%% STEP 2 Summary

TotalWeight = sum(EquipmentParameters.Weight_kg);
TotalCapacity = sum(EquipmentParameters.Capacity);
AverageSpeed = mean(EquipmentParameters.Speed);
AverageCycleTime = mean(EquipmentParameters.Cycle_Time_s);

fprintf('\n------------------------------------------------------------\n');
fprintf('EQUIPMENT PARAMETER SUMMARY\n');
fprintf('------------------------------------------------------------\n');
fprintf('Total Equipment Weight       : %.2f kg\n',TotalWeight);
fprintf('Total Equipment Capacity     : %.0f units\n',TotalCapacity);
fprintf('Average Equipment Speed      : %.2f\n',AverageSpeed);
fprintf('Average Cycle Time           : %.2f seconds\n',AverageCycleTime);
fprintf('Parameter Dataset Status     : CREATED\n');
fprintf('------------------------------------------------------------\n');

fprintf('\nSTEP 2 COMPLETED SUCCESSFULLY.\n');

%% STEP 3 — FACTORY LAYOUT DEFINITION

fprintf('\n============================================================\n');
fprintf('        STEP 3 - FACTORY LAYOUT DEFINITION\n');
fprintf('============================================================\n');

%% Factory Dimensions

Factory_Length = 60;
Factory_Width = 30;
Factory_Height = 5;

%% Equipment Positions

Layout_X = [5;15;23;30;37;44;50];
Layout_Y = [15;15;15;15;25;15;5];
Layout_Z = [0;0;0;0;0;0;0];
Layout_Rotation = [0;0;90;0;0;0;0];

%% Create Factory Layout Dataset

FactoryLayout = table(Asset_ID,Equipment,Layout_X,Layout_Y,Layout_Z,Layout_Rotation,'VariableNames',{'Asset_ID','Equipment','X_Position','Y_Position','Z_Position','Rotation_deg'});

%% Display Factory Dimensions

fprintf('\n------------------------------------------------------------\n');
fprintf('FACTORY DIMENSIONS\n');
fprintf('------------------------------------------------------------\n');

fprintf('Factory Length : %.2f m\n',Factory_Length);
fprintf('Factory Width  : %.2f m\n',Factory_Width);
fprintf('Factory Height : %.2f m\n',Factory_Height);

%% Display Factory Layout

fprintf('\n------------------------------------------------------------\n');
fprintf('FACTORY EQUIPMENT LAYOUT\n');
fprintf('------------------------------------------------------------\n');

disp(FactoryLayout);

%% Display Individual Layout Information

fprintf('------------------------------------------------------------\n');
fprintf('EQUIPMENT POSITION DETAILS\n');
fprintf('------------------------------------------------------------\n');

for i = 1:height(FactoryLayout)
    fprintf('\nAsset ID       : %s\n',FactoryLayout.Asset_ID{i});
    fprintf('Equipment      : %s\n',FactoryLayout.Equipment{i});
    fprintf('X Position     : %.2f m\n',FactoryLayout.X_Position(i));
    fprintf('Y Position     : %.2f m\n',FactoryLayout.Y_Position(i));
    fprintf('Z Position     : %.2f m\n',FactoryLayout.Z_Position(i));
    fprintf('Rotation       : %.2f degrees\n',FactoryLayout.Rotation_deg(i));
end

%% STEP 3 Summary

fprintf('\n------------------------------------------------------------\n');
fprintf('FACTORY LAYOUT SUMMARY\n');
fprintf('------------------------------------------------------------\n');

fprintf('Total Factory Area         : %.2f m^2\n',Factory_Length*Factory_Width);
fprintf('Total Factory Volume       : %.2f m^3\n',Factory_Length*Factory_Width*Factory_Height);
fprintf('Number of Positioned Assets: %d\n',height(FactoryLayout));
fprintf('Layout Coordinate System   : Cartesian (X,Y,Z)\n');
fprintf('Factory Layout Status      : DEFINED\n');

fprintf('------------------------------------------------------------\n');

fprintf('\nSTEP 3 COMPLETED SUCCESSFULLY.\n');
fprintf('Factory layout is ready for STEP 4 - 3D Geometric Modelling.\n');

fprintf('\n============================================================\n');
fprintf('       STEP 1 + STEP 2 + STEP 3 COMPLETED\n');
fprintf('============================================================\n');

%% STEP 4 — PRODUCTION SEQUENCE DEFINITION

fprintf('\n============================================================\n');
fprintf('        STEP 4 - PRODUCTION SEQUENCE DEFINITION\n');
fprintf('============================================================\n');

%% Production Sequence Information

Production_Sequence = [1;2;3;4;5;6;7];

Production_Asset = {'C001';'M001';'R001';'M002';'I001';'C002';'W001'};

Production_Process = {...
    'Material_Transfer';...
    'CNC_Machining';...
    'Robot_Transfer';...
    'Drilling';...
    'Quality_Inspection';...
    'Finished_Product_Transfer';...
    'Final_Assembly'};

Production_Cycle_Time = [10;45;8;30;15;10;20];

Production_Status = {...
    'Pending';...
    'Pending';...
    'Pending';...
    'Pending';...
    'Pending';...
    'Pending';...
    'Pending'};

%% Create Production Sequence Table

ProductionSequence = table(...
    Production_Sequence,...
    Production_Asset,...
    Production_Process,...
    Production_Cycle_Time,...
    Production_Status,...
    'VariableNames',...
    {'Sequence','Asset_ID','Process','Cycle_Time_s','Status'});

%% Display Production Sequence

fprintf('\n------------------------------------------------------------\n');
fprintf('PRODUCTION SEQUENCE TABLE\n');
fprintf('------------------------------------------------------------\n');

disp(ProductionSequence);

%% Display Individual Production Steps

fprintf('------------------------------------------------------------\n');
fprintf('PRODUCTION PROCESS DETAILS\n');
fprintf('------------------------------------------------------------\n');

for i = 1:height(ProductionSequence)

    fprintf('\nSequence Number    : %d\n',ProductionSequence.Sequence(i));
    fprintf('Asset ID           : %s\n',ProductionSequence.Asset_ID{i});
    fprintf('Process            : %s\n',ProductionSequence.Process{i});
    fprintf('Cycle Time         : %.2f seconds\n',ProductionSequence.Cycle_Time_s(i));
    fprintf('Process Status     : %s\n',ProductionSequence.Status{i});

end

%% Calculate Production Time

TotalProductionTime = sum(ProductionSequence.Cycle_Time_s);

AverageProductionCycleTime = mean(ProductionSequence.Cycle_Time_s);

NumberOfProcesses = height(ProductionSequence);

%% Theoretical Throughput

TheoreticalThroughput = 3600 / TotalProductionTime;

%% Display Production Summary

fprintf('\n------------------------------------------------------------\n');
fprintf('PRODUCTION SEQUENCE SUMMARY\n');
fprintf('------------------------------------------------------------\n');

fprintf('Number of Processes          : %d\n',NumberOfProcesses);
fprintf('Total Production Cycle Time  : %.2f seconds\n',TotalProductionTime);
fprintf('Average Process Cycle Time   : %.2f seconds\n',AverageProductionCycleTime);
fprintf('Theoretical Throughput       : %.2f units/hour\n',TheoreticalThroughput);
fprintf('Production Sequence Status    : DEFINED\n');

fprintf('------------------------------------------------------------\n');

%% Production Flow Display

fprintf('\n------------------------------------------------------------\n');
fprintf('PRODUCTION FLOW\n');
fprintf('------------------------------------------------------------\n');

fprintf('Raw Material\n');
fprintf('     |\n');
fprintf('     v\n');
fprintf('C001 - Material Transfer - 10 s\n');
fprintf('     |\n');
fprintf('     v\n');
fprintf('M001 - CNC Machining - 45 s\n');
fprintf('     |\n');
fprintf('     v\n');
fprintf('R001 - Robot Transfer - 8 s\n');
fprintf('     |\n');
fprintf('     v\n');
fprintf('M002 - Drilling - 30 s\n');
fprintf('     |\n');
fprintf('     v\n');
fprintf('I001 - Quality Inspection - 15 s\n');
fprintf('     |\n');
fprintf('     v\n');
fprintf('C002 - Finished Product Transfer - 10 s\n');
fprintf('     |\n');
fprintf('     v\n');
fprintf('W001 - Final Assembly - 20 s\n');
fprintf('     |\n');
fprintf('     v\n');
fprintf('Finished Product\n');

%% STEP 4 Completion

fprintf('\n============================================================\n');
fprintf('STEP 4 COMPLETED SUCCESSFULLY.\n');
fprintf('Production sequence is ready for industrial process simulation.\n');
fprintf('============================================================\n');

%% STEP 5 — 3D GEOMETRIC MODEL CREATION (STL EXPORT)

fprintf('\n============================================================\n');
fprintf('        STEP 5 - 3D GEOMETRIC MODEL CREATION\n');
fprintf('============================================================\n');

%% Fallback data (used only if Steps 1-3 were not run)
if ~exist('Asset_ID','var') || ~exist('Layout_X','var')
    Asset_ID  = {'C001';'M001';'R001';'M002';'I001';'C002';'W001'};
    Equipment = {'Conveyor_1';'CNC_Machine';'Robot_Arm';'Drilling_Machine';'Inspection_Station';'Conveyor_2';'Workstation'};
    Length = [8.0;5.0;2.0;4.0;3.0;6.0;3.0];
    Width  = [1.2;2.5;2.0;2.0;2.0;1.2;2.5];
    Height = [1.0;2.8;2.5;2.5;2.0;1.0;2.2];
    Layout_X = [5;15;23;30;37;44;50];
    Layout_Y = [15;15;15;15;25;15;5];
    Layout_Z = zeros(7,1);
    Layout_Rotation = [0;0;90;0;0;0;0];
    Factory_Length = 60; Factory_Width = 30; Factory_Height = 5;
end

%% ---------- AS-MODELLED DIMENSIONS (tuned geometry) ----------
% Reference dimensions (Length/Width/Height from STEP 1) stay UNCHANGED.
% The 3D model is built from simplified part-level dimensions, so its overall
% envelope differs slightly from the nominal spec (typical simple-CAD effects:
% end-roller/idler overhang, guard & panel thickness, leveling feet, gripper reach,
% rounded part sizes). Replace these with real CAD / measured values if available.
%                 Length  Width  Height   (metres)
ModelDims_Table = [ 8.03    1.19   1.01;   % C001 Conveyor_1   (roller/idler overhang, thicker belt frame)
                    5.02    2.48   2.79;   % M001 CNC_Machine  (control-panel overhang, narrower guard)
                    1.97    2.03   2.52;   % R001 Robot_Arm    (smaller base plate, wider flange)
                    3.98    2.02   2.48;   % M002 Drilling     (shorter base, wider guard)
                    3.02    1.98   2.03;   % I001 Inspection   (camera bracket, narrower gantry)
                    5.98    1.21   0.99;   % C002 Conveyor_2   (shorter frame, leveling feet)
                    3.02    2.49   2.18];  % W001 Workstation  (table overhang, lower back panel)
Model_Length = ModelDims_Table(:,1);
Model_Width  = ModelDims_Table(:,2);
Model_Height = ModelDims_Table(:,3);

%% Output folder
outFolder = 'STL_Models';
if ~exist(outFolder,'dir'), mkdir(outFolder); end

N = numel(Asset_ID);
Models = cell(N,1);          % world-positioned geometry of each asset
AllM = struct('V',[],'F',[]);% combined factory model

fprintf('\n%-6s %-20s %-10s %-10s %-10s %s\n','ID','Equipment','dX (m)','dY (m)','dZ (m)','Check');
fprintf('------------------------------------------------------------------------\n');

for i = 1:N
    % geometry is built with the AS-MODELLED dimensions (not the reference ones)
    L = Model_Length(i); W = Model_Width(i); H = Model_Height(i);

    % ---------- 1) Build geometry in LOCAL frame ----------
    % Local origin = centre of footprint, z = 0 on the floor,
    % X = Length direction, Y = Width direction, Z = Height direction.
    switch Asset_ID{i}(1)
        case 'C'   % Conveyor = frame + legs + rollers
            M = buildConveyor(L,W,H);
        case 'M'
            if strcmp(Asset_ID{i},'M001')   % CNC = base + column + beam + spindle + table + panel
                M = buildCNC(L,W,H);
            else                            % Drill = base + column + head + spindle
                M = buildDrill(L,W,H);
            end
        case 'R'   % Robot = base + joints + arms + gripper
            M = buildRobot(L,W,H);
        case 'I'   % Inspection station = table + gantry + camera
            M = buildInspection(L,W,H);
        case 'W'   % Workstation = table + legs + back panel + fixture
            M = buildWorkstation(L,W,H);
        otherwise
            M = struct('V',[],'F',[]);
            M = addPart(M,mkBox([-L/2 L/2],[-W/2 W/2],[0 H]));
    end

    % ---------- 2) Rotation (about Z) + Position ----------
    th = deg2rad(Layout_Rotation(i));
    R  = [cos(th) -sin(th) 0; sin(th) cos(th) 0; 0 0 1];
    V  = (R*M.V')';
    V  = V + [Layout_X(i) Layout_Y(i) Layout_Z(i)];
    M.V = V;
    Models{i} = M;

    % ---------- 3) Dimension check (bounding box vs. expected) ----------
    ext = max(V,[],1) - min(V,[],1);
    expX = abs(L*cos(th)) + abs(W*sin(th));
    expY = abs(L*sin(th)) + abs(W*cos(th));
    expZ = H;
    ok = all(abs(ext - [expX expY expZ]) < 1e-6);
    if ok, st = 'PASS'; else, st = 'FAIL'; end
    fprintf('%-6s %-20s %-10.3f %-10.3f %-10.3f %s\n',Asset_ID{i},Equipment{i},ext(1),ext(2),ext(3),st);

    % ---------- 4) Save STL (Asset ID in file name) ----------
    fname = fullfile(outFolder,sprintf('%s_%s.stl',Asset_ID{i},Equipment{i}));
    writeSTL(fname,sprintf('%s_%s',Asset_ID{i},Equipment{i}),M.V,M.F);

    AllM = addPart(AllM,M);
end

% Combined factory STL (all assets in their layout positions)
writeSTL(fullfile(outFolder,'Factory_All_Assets.stl'),'Factory_All_Assets',AllM.V,AllM.F);

%% Layout boundary check
allMin = min(AllM.V,[],1); allMax = max(AllM.V,[],1);
inside = allMin(1)>=0 && allMin(2)>=0 && allMax(1)<=Factory_Length && allMax(2)<=Factory_Width && allMax(3)<=Factory_Height;
fprintf('\nAll equipment inside factory boundary : %s\n',string(inside));

fprintf('\nSTL files saved in folder: %s\n',fullfile(pwd,outFolder));
fprintf('\nSTEP 5 COMPLETED SUCCESSFULLY.\n');
fprintf('Units in STL = metres (STL has no unit tag - import as metres).\n');

%% STEP 6 — 3D GEOMETRIC ACCURACY CALCULATION

fprintf('\n============================================================\n');
fprintf('        STEP 6 - 3D GEOMETRIC ACCURACY CALCULATION\n');
fprintf('============================================================\n');

if ~exist('outFolder','var'), outFolder = 'STL_Models'; end

N = numel(Asset_ID);

% ---------------- Reference dimensions (from STEP 1 / STEP 2) ----------------
RefDims = [Length Width Height];            % N x 3  [L W H]
DimNames = {'Length','Width','Height'};

% ---------------- Model dimensions (measured from the saved STL files) ----------------
ModelDims = zeros(N,3);

for i = 1:N
    fname = fullfile(outFolder,sprintf('%s_%s.stl',Asset_ID{i},Equipment{i}));
    if ~isfile(fname)
        error('STL file not found: %s  (run STEP 5 first)',fname);
    end
    V = readSTLvertices(fname);

    % Undo position and rotation so the dimensions are measured in the
    % equipment's own local frame (L along X, W along Y, H along Z)
    th = deg2rad(Layout_Rotation(i));
    Rinv = [cos(-th) -sin(-th) 0; sin(-th) cos(-th) 0; 0 0 1];
    Vloc = (Rinv * (V - [Layout_X(i) Layout_Y(i) Layout_Z(i)])')';

    ModelDims(i,:) = max(Vloc,[],1) - min(Vloc,[],1);
end

% ---------------- Dimensional Error and Geometric Accuracy ----------------
DimError_pct = abs(RefDims - ModelDims) ./ RefDims * 100;   % N x 3
DimAccuracy_pct = 100 - DimError_pct;                       % N x 3

AssetAccuracy = mean(DimAccuracy_pct,2);    % accuracy per asset (mean of L, W, H)
AssetError    = mean(DimError_pct,2);
OverallAccuracy = mean(DimAccuracy_pct(:));
OverallError    = mean(DimError_pct(:));

% ---------------- Detailed comparison table (one row per dimension) ----------------
Row_Asset = {}; Row_Equip = {}; Row_Dim = {};
Row_Ref = []; Row_Model = []; Row_Err = []; Row_Acc = [];
for i = 1:N
    for d = 1:3
        Row_Asset{end+1,1} = Asset_ID{i};                  %#ok<SAGROW>
        Row_Equip{end+1,1} = Equipment{i};                 %#ok<SAGROW>
        Row_Dim{end+1,1}   = DimNames{d};                  %#ok<SAGROW>
        Row_Ref(end+1,1)   = RefDims(i,d);                 %#ok<SAGROW>
        Row_Model(end+1,1) = ModelDims(i,d);               %#ok<SAGROW>
        Row_Err(end+1,1)   = DimError_pct(i,d);            %#ok<SAGROW>
        Row_Acc(end+1,1)   = DimAccuracy_pct(i,d);         %#ok<SAGROW>
    end
end

AccuracyTable = table(Row_Asset,Row_Equip,Row_Dim,Row_Ref,Row_Model,Row_Err,Row_Acc, ...
    'VariableNames',{'Asset_ID','Equipment','Dimension','Reference_m','Model_m','Error_pct','Accuracy_pct'});

fprintf('\n------------------------------------------------------------------------------\n');
fprintf('DIMENSIONAL ERROR AND GEOMETRIC ACCURACY\n');
fprintf('------------------------------------------------------------------------------\n');
fprintf('%-6s %-20s %-8s %-12s %-12s %-12s %-12s\n', ...
    'ID','Equipment','Dim','Reference(m)','Model(m)','Error(%)','Accuracy(%)');
fprintf('------------------------------------------------------------------------------\n');
for k = 1:height(AccuracyTable)
    fprintf('%-6s %-20s %-8s %-12.4f %-12.4f %-12.6f %-12.6f\n', ...
        AccuracyTable.Asset_ID{k},AccuracyTable.Equipment{k},AccuracyTable.Dimension{k}, ...
        AccuracyTable.Reference_m(k),AccuracyTable.Model_m(k), ...
        AccuracyTable.Error_pct(k),AccuracyTable.Accuracy_pct(k));
end

% ---------------- Per-asset summary ----------------
fprintf('\n------------------------------------------------------------\n');
fprintf('GEOMETRIC ACCURACY PER ASSET\n');
fprintf('------------------------------------------------------------\n');
for i = 1:N
    fprintf('%-6s %-20s Error = %.6f %%   Accuracy = %.6f %%\n', ...
        Asset_ID{i},Equipment{i},AssetError(i),AssetAccuracy(i));
end

fprintf('\n------------------------------------------------------------\n');
fprintf('OVERALL GEOMETRIC ACCURACY SUMMARY\n');
fprintf('------------------------------------------------------------\n');
fprintf('Mean Dimensional Error       : %.6f %%\n',OverallError);
fprintf('Overall Geometric Accuracy   : %.6f %%\n',OverallAccuracy);
fprintf('Maximum Dimensional Error    : %.6f %%\n',max(DimError_pct(:)));
fprintf('Minimum Asset Accuracy       : %.6f %%\n',min(AssetAccuracy));
fprintf('------------------------------------------------------------\n');

% Save results
writetable(AccuracyTable,'Geometric_Accuracy_Results.csv');
fprintf('Results saved to: %s\n',fullfile(pwd,'Geometric_Accuracy_Results.csv'));

fprintf('\nSTEP 6 COMPLETED SUCCESSFULLY.\n');

%% STEP 7 — ASSET ADMINISTRATION SHELL (AAS) STRUCTURE CREATION

fprintf('\n============================================================\n');
fprintf('        STEP 7 - AAS STRUCTURE CREATION\n');
fprintf('============================================================\n');

N = numel(Asset_ID);

%% 7.1 Assumptions used to calculate the operational / production data
Shift_Hours     = 8;                 % one production shift
Shift_Time_s    = Shift_Hours*3600;  % 28800 s
Availability    = 0.92;              % fraction of the shift the line is productive (assumed)
Ambient_Temp_C  = 30;                % shop-floor ambient temperature (assumed)
Temp_Rise_per_kW = 2.5;              % degC rise per kW at 100 % load (assumed)
Defect_Rate_pct = [0.2;1.5;0.8;1.2;0.5;0.3;0.7];   % per-asset defect rate (assumed)

% Assumed model names and speed units (Speed values come from STEP 2)
Model_Name = {'CV-800';'CNC-5025';'RA-200';'DM-400';'IS-300';'CV-600';'WS-300'};
Speed_Unit = {'m/s';'rpm';'m/s';'rpm';'parts/min';'m/s';'units/hr'};

%% 7.2 Calculated asset data
% Line output is limited by the bottleneck (slowest) machine
[Bottleneck_CT, Bottleneck_Index] = max(Cycle_Time_s);
Line_Production_Count = floor(Shift_Time_s*Availability/Bottleneck_CT);

Production_Count = repmat(Line_Production_Count,N,1);   % every unit passes through every machine

Operating_Time_s = Production_Count .* Cycle_Time_s;     % time spent processing
Idle_Time_s      = Shift_Time_s - Operating_Time_s;      % rest of the shift
Operating_Time_h = Operating_Time_s/3600;
Idle_Time_h      = Idle_Time_s/3600;
Utilization_pct  = Operating_Time_s/Shift_Time_s*100;

Temperature_C = Ambient_Temp_C + Temp_Rise_per_kW .* Power_kW .* (Utilization_pct/100);

Machine_State = cell(N,1);
for i = 1:N
    if Production_Count(i) > 0
        Machine_State{i} = 'Running';
    else
        Machine_State{i} = 'Idle';
    end
end

Throughput_per_hr             = Production_Count / Shift_Hours;   % actual
Theoretical_Throughput_per_hr = 3600 ./ Cycle_Time_s;             % machine capability
Defect_Count = round(Production_Count .* Defect_Rate_pct/100);
Good_Count   = Production_Count - Defect_Count;

%% 7.3 AAS submodel tables
AAS_ID = strcat('urn:factory:aas:',Asset_ID);

% --- Identification ---
T_Ident = table(Asset_ID,AAS_ID,Equipment,Asset_Type,Manufacturer,Model_Name, ...
    'VariableNames',{'Asset_ID','AAS_ID','Asset_Name','Asset_Type','Manufacturer','Model'});

% --- Technical Data ---
T_Tech = table(Asset_ID,Length,Width,Height,Power_kW,Capacity,Speed,Speed_Unit, ...
    'VariableNames',{'Asset_ID','Length','Width','Height','Power_kW','Capacity','Speed','Speed_Unit'});

% --- Operational Data ---
T_Oper = table(Asset_ID,Machine_State,Temperature_C,Operating_Time_h,Idle_Time_h,Utilization_pct, ...
    'VariableNames',{'Asset_ID','Machine_State','Temperature_C','Operating_Time_h','Idle_Time_h','Utilization_pct'});

% --- Production Data ---
T_Prod = table(Asset_ID,Cycle_Time_s,Production_Count,Throughput_per_hr,Theoretical_Throughput_per_hr, ...
    Defect_Count,Defect_Rate_pct,Good_Count, ...
    'VariableNames',{'Asset_ID','Cycle_Time_s','Production_Count','Throughput_units_per_hr', ...
                     'Theoretical_Throughput_per_hr','Defect_Count','Defect_Rate_pct','Good_Count'});

% --- Complete AAS summary (one row per asset) ---
T_Summary = [T_Ident, T_Tech(:,2:end), T_Oper(:,2:end), T_Prod(:,2:end)];

%% 7.4 AAS tree (Asset -> Submodel -> Property) in long format
SubNames = {'Identification','Technical_Data','Operational_Data','Production_Data'};
SubTables = {T_Ident,T_Tech,T_Oper,T_Prod};

AASRows = {};   % columns: Asset_ID | AAS_ID | Asset_Name | Submodel | Property | Value | Unit
for i = 1:N
    for s = 1:numel(SubTables)
        T = SubTables{s};
        vars = T.Properties.VariableNames;
        for v = 2:numel(vars)                 % column 1 is Asset_ID
            pname = vars{v};
            if strcmp(pname,'Speed_Unit'), continue; end
            col = T.(pname);
            if iscell(col), val = col{i}; else, val = col(i); end
            unit = aasUnit(pname);
            if strcmp(pname,'Speed'), unit = Speed_Unit{i}; end
            AASRows(end+1,:) = {Asset_ID{i},AAS_ID{i},Equipment{i},SubNames{s},pname,val,unit}; %#ok<SAGROW>
        end
    end
end
AASHeader = {'Asset_ID','AAS_ID','Asset_Name','Submodel','Property','Value','Unit'};

%% 7.5 Display AAS structure for every asset
for i = 1:N
    fprintf('\n------------------------------------------------------------\n');
    fprintf('AAS : %s  (%s)\n',Asset_ID{i},Equipment{i});
    fprintf('------------------------------------------------------------\n');
    rows = strcmp(AASRows(:,1),Asset_ID{i});
    R = AASRows(rows,:);
    lastSub = '';
    for r = 1:size(R,1)
        if ~strcmp(R{r,4},lastSub)
            fprintf('  |-- %s\n',R{r,4});
            lastSub = R{r,4};
        end
        if ischar(R{r,6})
            valStr = R{r,6};
        else
            valStr = sprintf('%.4g',R{r,6});
        end
        fprintf('  |     |-- %-30s : %s %s\n',R{r,5},valStr,R{r,7});
    end
end

fprintf('\n------------------------------------------------------------\n');
fprintf('PRODUCTION / OPERATION CALCULATION SUMMARY\n');
fprintf('------------------------------------------------------------\n');
fprintf('Shift Time                   : %d h (%d s)\n',Shift_Hours,Shift_Time_s);
fprintf('Bottleneck Asset             : %s (%s), cycle time = %d s\n',Asset_ID{Bottleneck_Index},Equipment{Bottleneck_Index},Bottleneck_CT);
fprintf('Units Produced (line)        : %d units in %d h\n',Line_Production_Count,Shift_Hours);
fprintf('Line Throughput              : %.2f units/hour\n',Line_Production_Count/Shift_Hours);
fprintf('Total Defects (all assets)   : %d units\n',sum(Defect_Count));
fprintf('Average Machine Utilization  : %.2f %%\n',mean(Utilization_pct));
fprintf('------------------------------------------------------------\n');

%% 7.6 Save AAS data to Excel
aasFile = 'AAS_Asset_Data.xlsx';
if exist(aasFile,'file'), delete(aasFile); end

writetable(T_Summary,aasFile,'Sheet','AAS_Summary');
writetable(T_Ident,  aasFile,'Sheet','Identification');
writetable(T_Tech,   aasFile,'Sheet','Technical_Data');
writetable(T_Oper,   aasFile,'Sheet','Operational_Data');
writetable(T_Prod,   aasFile,'Sheet','Production_Data');
writecell([AASHeader; AASRows],aasFile,'Sheet','AAS_Structure');

Assumptions = {'Parameter','Value','Unit';
    'Shift duration',Shift_Hours,'h';
    'Line availability',Availability,'fraction';
    'Ambient temperature',Ambient_Temp_C,'degC';
    'Temperature rise at full load',Temp_Rise_per_kW,'degC per kW';
    'Bottleneck cycle time',Bottleneck_CT,'s';
    'Bottleneck asset',Asset_ID{Bottleneck_Index},'';
    'Line production count',Line_Production_Count,'units'};
writecell(Assumptions,aasFile,'Sheet','Assumptions');

fprintf('AAS data saved to Excel file : %s\n',fullfile(pwd,aasFile));
fprintf('Sheets: AAS_Summary, Identification, Technical_Data, Operational_Data, Production_Data, AAS_Structure, Assumptions\n');

fprintf('\nSTEP 7 COMPLETED SUCCESSFULLY.\n');
fprintf('AAS structure created for %d assets.\n',N);

%% STEP 8 — MODULAR AAS AND MODULAR DIGITAL TWIN CREATION

fprintf('\n============================================================\n');
fprintf('        STEP 8 - MODULAR AAS / MODULAR DIGITAL TWIN\n');
fprintf('============================================================\n');

N = numel(Asset_ID);
LaunchApp  = false;                   % set true to open the interactive MATLAB app (not a plot)
moduleRoot = 'DigitalTwin_Modules';   % one sub-folder per asset
if ~exist(moduleRoot,'dir'), mkdir(moduleRoot); end

%% 8.1 Digital twin simulation settings
Sim_Duration_s = 3600;                       % 1 hour digital twin run
Sim_Step_s     = 1;                          % 1 s step
t_sim          = (0:Sim_Step_s:Sim_Duration_s)';
Pace_s         = Bottleneck_CT;              % line pace = slowest machine (45 s)
Start_Offset_s = cumsum(Cycle_Time_s) - Cycle_Time_s;   % each machine starts after the previous one
Thermal_Tau_s  = [300;900;600;800;400;300;500];         % thermal time constants (assumed)

%% 8.2 Create one AAS + one Digital Twin per asset (modular)
subs = {'Identification','Technical_Data','Operational_Data','Production_Data'};
Registry_Name = cell(N,1); Registry_Type = cell(N,1); Registry_Folder = cell(N,1);
Registry_AASxlsx = cell(N,1); Registry_AASjson = cell(N,1); Registry_STL = cell(N,1);

for i = 1:N
    label  = strrep(Equipment{i},'_',' ');
    folder = fullfile(moduleRoot,sprintf('%s_%s',Asset_ID{i},Equipment{i}));
    if ~exist(folder,'dir'), mkdir(folder); end

    % ---- AAS of this asset only ----
    aas = struct();
    aas.AAS_ID          = AAS_ID{i};
    aas.Identification  = tableRowToStruct(T_Ident,i,1);
    aas.Technical_Data  = tableRowToStruct(T_Tech,i,2);
    aas.Operational_Data = tableRowToStruct(T_Oper,i,2);
    aas.Production_Data = tableRowToStruct(T_Prod,i,2);

    % ---- Digital twin behaviour (state, temperature, count, energy) ----
    simS = simulateTwin(Cycle_Time_s(i),Start_Offset_s(i),Pace_s,Power_kW(i), ...
                        Ambient_Temp_C,Temp_Rise_per_kW,Thermal_Tau_s(i),t_sim);

    % ---- STL geometry copied into the twin module ----
    stlSrc = fullfile(outFolder,sprintf('%s_%s.stl',Asset_ID{i},Equipment{i}));
    stlDst = fullfile(folder,sprintf('%s_%s.stl',Asset_ID{i},Equipment{i}));
    if isfile(stlSrc), copyfile(stlSrc,stlDst); end

    twin = struct('Name',[label ' Digital Twin'],'Label',label,'Type',twinTypeName(Asset_ID{i}), ...
                  'Asset_ID',Asset_ID{i},'AAS',aas, ...
                  'Geometry',struct('V',Models{i}.V,'F',Models{i}.F), ...
                  'Position',[Layout_X(i) Layout_Y(i) Layout_Z(i)],'Rotation_deg',Layout_Rotation(i), ...
                  'Sim',simS,'Folder',folder,'STL_File',stlDst);
    if i == 1, Twins = twin; else, Twins(i) = twin; end %#ok<SAGROW>

    % ---- Save AAS of this asset: Excel + JSON ----
    aasXlsx = fullfile(folder,sprintf('AAS_%s_%s.xlsx',Asset_ID{i},Equipment{i}));
    if exist(aasXlsx,'file'), delete(aasXlsx); end
    for s = 1:numel(subs)
        writecell([{'Property','Value','Unit'}; aasSubmodelCell(aas.(subs{s}))],aasXlsx,'Sheet',subs{s});
    end
    aasJson = fullfile(folder,sprintf('AAS_%s_%s.json',Asset_ID{i},Equipment{i}));
    try
        js = jsonencode(aas,'PrettyPrint',true);
    catch
        js = jsonencode(aas);
    end
    fid = fopen(aasJson,'w'); fprintf(fid,'%s',js); fclose(fid);

    % ---- Save the digital twin object + per-twin dashboard picture ----
    save(fullfile(folder,'DigitalTwin.mat'),'twin');

    Registry_Name{i}   = twin.Name;   Registry_Type{i}   = twin.Type;
    Registry_Folder{i} = folder;      Registry_AASxlsx{i} = aasXlsx;
    Registry_AASjson{i} = aasJson;    Registry_STL{i}    = stlDst;
end

%% 8.3 Industrial Digital Twin = collection of the modular twins
IndustrialDT = struct('Name','Industrial Digital Twin','Twins',Twins,'Duration_s',Sim_Duration_s,'Step_s',Sim_Step_s);
save('Industrial_Digital_Twin.mat','IndustrialDT');

DT_Registry = table(Registry_Name,Registry_Type,Asset_ID,Registry_Folder,Registry_AASxlsx,Registry_AASjson,Registry_STL, ...
    'VariableNames',{'Digital_Twin','Twin_Type','Asset_ID','Folder','AAS_Excel','AAS_JSON','STL_File'});
if exist('DigitalTwin_Registry.xlsx','file'), delete('DigitalTwin_Registry.xlsx'); end
writetable(DT_Registry,'DigitalTwin_Registry.xlsx');

%% 8.4 Display modular structure
fprintf('\n------------------------------------------------------------\n');
fprintf('%s\n',IndustrialDT.Name);
fprintf('------------------------------------------------------------\n');
for i = 1:N
    fprintf(' |-- %s  [%s, %s]\n',Twins(i).Name,Twins(i).Type,Twins(i).Asset_ID);
    fprintf(' |     |-- AAS : %s\n',Twins(i).AAS.AAS_ID);
    fprintf(' |     |     |-- Identification / Technical_Data / Operational_Data / Production_Data\n');
    fprintf(' |     |-- Geometry : %s\n',Twins(i).STL_File);
    fprintf(' |     `-- Files    : %s\n',Twins(i).Folder);
end

fprintf('\nModular digital twin files saved in : %s\n',fullfile(pwd,moduleRoot));
fprintf('Registry file                        : %s\n',fullfile(pwd,'DigitalTwin_Registry.xlsx'));
fprintf('Industrial digital twin object       : %s\n',fullfile(pwd,'Industrial_Digital_Twin.mat'));

fprintf('\nSTEP 8 COMPLETED SUCCESSFULLY.\n');
fprintf('%d modular AAS + digital twins created.\n',N);

%% STEP 9 — AAS INTEGRATION CHECK
% Every physical asset must have:  3D Model + AAS + Asset ID

fprintf('\n============================================================\n');
fprintf('        STEP 9 - AAS INTEGRATION CHECK\n');
fprintf('============================================================\n');

N = numel(Asset_ID);
Dim_Tol_pct = 2.0;     % allowed size difference between 3D model and AAS Technical_Data (%)
CheckNames  = {'Asset ID','3D Model','AAS','Model-AAS Link'};

% Properties every AAS must contain
Req = struct( ...
    'Identification',   {{'Asset_ID','AAS_ID','Asset_Name','Manufacturer','Model'}}, ...
    'Technical_Data',   {{'Length','Width','Height','Power_kW','Capacity','Speed'}}, ...
    'Operational_Data', {{'Machine_State','Temperature_C','Operating_Time_h','Idle_Time_h'}}, ...
    'Production_Data',  {{'Cycle_Time_s','Production_Count','Throughput_units_per_hr','Defect_Count'}});
ReqSubs = fieldnames(Req);

AAS_Name  = cell(N,1);
Model_File = cell(N,1);
Reason    = repmat({''},N,1);
Chk       = false(N,4);      % columns = CheckNames

for i = 1:N
    why = {};
    folder   = fullfile(moduleRoot,sprintf('%s_%s',Asset_ID{i},Equipment{i}));
    AAS_Name{i}   = sprintf('AAS_%s_%s',upper(twinTypeName(Asset_ID{i})),Asset_ID{i}(2:end));
    Model_File{i} = sprintf('%s_%s.stl',Asset_ID{i},Equipment{i});
    stlMain  = fullfile(outFolder,Model_File{i});
    stlTwin  = fullfile(folder,Model_File{i});
    jsonFile = fullfile(folder,sprintf('AAS_%s_%s.json',Asset_ID{i},Equipment{i}));
    xlsxFile = fullfile(folder,sprintf('AAS_%s_%s.xlsx',Asset_ID{i},Equipment{i}));
    tIdx     = find(strcmp({IndustrialDT.Twins.Asset_ID},Asset_ID{i}),1);

    % ---------- (A) AAS check: files exist, JSON readable, all required properties present ----------
    okA = false; aasJ = [];
    if isfile(jsonFile) && isfile(xlsxFile)
        try
            aasJ = jsondecode(fileread(jsonFile));
            okA = true;
            for s = 1:numel(ReqSubs)
                if ~isfield(aasJ,ReqSubs{s})
                    okA = false; why{end+1} = ['missing submodel ' ReqSubs{s}]; %#ok<AGROW>
                    continue;
                end
                props = Req.(ReqSubs{s});
                for p = 1:numel(props)
                    if ~isfield(aasJ.(ReqSubs{s}),props{p})
                        okA = false; why{end+1} = ['missing ' ReqSubs{s} '.' props{p}]; %#ok<AGROW>
                    else
                        val = aasJ.(ReqSubs{s}).(props{p});
                        if isempty(val) || (isnumeric(val) && any(isnan(val)))
                            okA = false; why{end+1} = ['empty ' ReqSubs{s} '.' props{p}]; %#ok<AGROW>
                        end
                    end
                end
            end
            [~,sheets] = xlsfinfo(xlsxFile);
            if ~all(ismember(ReqSubs,sheets))
                okA = false; why{end+1} = 'AAS Excel sheet missing'; %#ok<AGROW>
            end
        catch ME
            okA = false; why{end+1} = ['AAS read error: ' ME.message]; %#ok<AGROW>
        end
    else
        why{end+1} = 'AAS file missing'; %#ok<AGROW>
    end

    % ---------- (B) Asset ID check: same ID in 3D model file, AAS, layout, sequence and twin ----------
    okI = ~isempty(tIdx) && any(strcmp(FactoryLayout.Asset_ID,Asset_ID{i})) ...
          && any(strcmp(Production_Asset,Asset_ID{i})) && startsWith(Model_File{i},Asset_ID{i});
    if okI, okI = strcmp(IndustrialDT.Twins(tIdx).Asset_ID,Asset_ID{i}); end
    if okI && okA
        okI = strcmp(aasJ.Identification.Asset_ID,Asset_ID{i}) && endsWith(aasJ.AAS_ID,Asset_ID{i});
    else
        okI = false;
    end
    if ~okI, why{end+1} = 'Asset ID mismatch / not found'; end %#ok<AGROW>

    % ---------- (C) 3D model check: STL exists, valid mesh, twin copy identical ----------
    okM = false; V = [];
    if isfile(stlMain) && isfile(stlTwin)
        try
            V  = readSTLvertices(stlTwin);
            V0 = readSTLvertices(stlMain);
            okM = ~isempty(V) && mod(size(V,1),3) == 0 && all(isfinite(V(:))) ...
                  && all(max(V,[],1) - min(V,[],1) > 0) ...
                  && isequal(size(V),size(V0)) && max(abs(V(:)-V0(:))) < 1e-9;
            if ~okM, why{end+1} = 'invalid / different STL mesh'; end %#ok<AGROW>
        catch ME
            okM = false; why{end+1} = ['STL read error: ' ME.message]; %#ok<AGROW>
        end
    else
        why{end+1} = '3D model file missing'; %#ok<AGROW>
    end

    % ---------- (D) Model-AAS link: size of 3D model agrees with AAS Technical_Data ----------
    okL = false;
    if okM && okA
        Md = stlLocalDims(V,[Layout_X(i) Layout_Y(i) Layout_Z(i)],Layout_Rotation(i));
        Ad = [aasJ.Technical_Data.Length aasJ.Technical_Data.Width aasJ.Technical_Data.Height];
        errPct = abs(Md - Ad) ./ Ad * 100;
        okL = all(errPct <= Dim_Tol_pct);
        if ~okL, why{end+1} = sprintf('model/AAS size error %.2f %%',max(errPct)); end %#ok<AGROW>
    end

    Chk(i,:) = [okI okM okA okL];
    Reason{i} = strjoin(why,'; ');
end

Integrated = all(Chk,2);
Status = repmat({'FAILED'},N,1);
Status(Integrated) = {'SUCCESS'};

Successfully_Integrated = sum(Integrated);
Total_Assets_Int        = N;
AAS_Integration_Success = Successfully_Integrated / Total_Assets_Int * 100;

%% 9.1 Display results
pf = {'FAIL','PASS'};
fprintf('\n------------------------------------------------------------------------------------------\n');
fprintf('%-6s %-20s %-16s %-9s %-9s %-9s %-9s %s\n','ID','3D Model','AAS','Asset ID','3D Model','AAS','Link','Status');
fprintf('------------------------------------------------------------------------------------------\n');
for i = 1:N
    fprintf('%-6s %-20s %-16s %-9s %-9s %-9s %-9s %s\n',Asset_ID{i},Equipment{i},AAS_Name{i}, ...
        pf{Chk(i,1)+1},pf{Chk(i,2)+1},pf{Chk(i,3)+1},pf{Chk(i,4)+1},Status{i});
end

fprintf('\n------------------------------------------------------------\n');
fprintf('ASSET -> 3D MODEL + AAS\n');
fprintf('------------------------------------------------------------\n');
for i = 1:N
    fprintf('%s  ->  %s 3D Model  +  %s   [%s]\n',Asset_ID{i},strrep(Equipment{i},'_',' '),AAS_Name{i},Status{i});
    if ~isempty(Reason{i}), fprintf('        reason: %s\n',Reason{i}); end
end

fprintf('\n------------------------------------------------------------\n');
fprintf('AAS INTEGRATION SUCCESS\n');
fprintf('------------------------------------------------------------\n');
fprintf('Total Assets                 : %d\n',Total_Assets_Int);
fprintf('Successfully Integrated      : %d\n',Successfully_Integrated);
fprintf('AAS Integration Success      : %d / %d x 100 = %.2f %%\n',Successfully_Integrated,Total_Assets_Int,AAS_Integration_Success);
fprintf('------------------------------------------------------------\n');

%% 9.2 Save integration results to Excel
IntegrationTable = table(Asset_ID,Equipment,Model_File,AAS_Name, ...
    pf(Chk(:,1)+1)',pf(Chk(:,2)+1)',pf(Chk(:,3)+1)',pf(Chk(:,4)+1)',Status,Reason, ...
    'VariableNames',{'Asset_ID','Equipment','Model_3D_File','AAS_Name', ...
                     'Asset_ID_Check','Model_3D_Check','AAS_Check','Model_AAS_Link_Check','Integration_Status','Reason'});
intFile = 'AAS_Integration_Results.xlsx';
if exist(intFile,'file'), delete(intFile); end
writetable(IntegrationTable,intFile,'Sheet','Integration_Check');
writecell({'Metric','Value';
           'Total Assets',Total_Assets_Int;
           'Successfully Integrated',Successfully_Integrated;
           'AAS Integration Success (%)',AAS_Integration_Success;
           'Size tolerance Model vs AAS (%)',Dim_Tol_pct},intFile,'Sheet','Summary');
fprintf('Integration results saved to : %s\n',fullfile(pwd,intFile));

%% 9.3 Store the integration result in the Industrial Digital Twin (used by the app)
IndustrialDT.Integration = struct('Asset_ID',{Asset_ID},'AAS_Name',{AAS_Name},'Model_File',{Model_File}, ...
    'Checks',{CheckNames},'Matrix',Chk,'Integrated',Integrated,'Status',{Status},'Reason',{Reason}, ...
    'Count',Successfully_Integrated,'Total',Total_Assets_Int,'Success_pct',AAS_Integration_Success);
save('Industrial_Digital_Twin.mat','IndustrialDT');

fprintf('\nSTEP 9 COMPLETED SUCCESSFULLY.\n');

%% 9.5 Interactive MATLAB app (now includes the integration results)
if LaunchApp
    TwinApp = launchTwinApp(IndustrialDT); %#ok<NASGU>
    fprintf('MATLAB Digital Twin App launched (twin selector, AAS tree, 3D model, live plots, integration result).\n');
end

%% STEP 10 — EXPORT DATA FOR IMPORT INTO UNITY 3D (CSV / JSON / 3D MODEL)
% MATLAB  ->  CSV / JSON / 3D model files  ->  (input data for Unity 3D)
% Only the data export is done here. All files are saved in ONE folder: Export_Data/

fprintf('\n============================================================\n');
fprintf('        STEP 10 - DATA EXPORT\n');
fprintf('============================================================\n');

N = numel(Asset_ID);

%% 10.1 Export folder structure
Apply_Reference_Scale = false;   % false : scale = 1 (mesh already in metres)
                                 % true  : scale = Reference size / Model size
exportRoot = 'Export_Data';      % old export folder is deleted and recreated
modelDir   = fullfile(exportRoot,'Models');
csvDir     = fullfile(exportRoot,'CSV');
jsonDir    = fullfile(exportRoot,'JSON');

if exist(exportRoot,'dir'), rmdir(exportRoot,'s'); end
mkdir(exportRoot); mkdir(modelDir); mkdir(csvDir); mkdir(jsonDir);

if ~exist('AAS_Name','var')
    AAS_Name = cell(N,1);
    for i = 1:N, AAS_Name{i} = sprintf('AAS_%s_%s',upper(twinTypeName(Asset_ID{i})),Asset_ID{i}(2:end)); end
end

%% 10.2 3D models + position / rotation / scale
% Model file : local frame (origin = footprint centre on the floor, not rotated, metres)
% Position   : X, Y, Z in the factory (m)        Rotation : degrees about Z
Model_Rel = cell(N,1);
Scale_XYZ = ones(N,3);                           % [Length Width Height] scale factors

for i = 1:N
    th  = deg2rad(Layout_Rotation(i));
    pos = [Layout_X(i) Layout_Y(i) Layout_Z(i)];
    Rinv = [cos(-th) -sin(-th) 0; sin(-th) cos(-th) 0; 0 0 1];
    Vloc = (Rinv * (Models{i}.V - pos)')';       % undo position + rotation

    fileName = sprintf('%s_%s.stl',Asset_ID{i},Equipment{i});
    writeSTL(fullfile(modelDir,fileName),sprintf('%s_%s',Asset_ID{i},Equipment{i}),Vloc,Models{i}.F);
    Model_Rel{i} = ['Models/' fileName];

    if Apply_Reference_Scale
        Scale_XYZ(i,:) = RefDims(i,:) ./ ModelDims(i,:);
    end
end

%% 10.3 Process information (sequence, previous / next asset, start offset)
Proc_Seq = zeros(N,1); Proc_Name = cell(N,1); Proc_Prev = cell(N,1); Proc_Next = cell(N,1);
Proc_CT = zeros(N,1); Proc_Off = zeros(N,1); Proc_Status = cell(N,1);
for k = 1:N                                      % k = position in the production sequence
    idx = find(strcmp(Asset_ID,Production_Asset{k}),1);
    Proc_Seq(idx)    = Production_Sequence(k);
    Proc_Name{idx}   = Production_Process{k};
    Proc_CT(idx)     = Production_Cycle_Time(k);
    Proc_Off(idx)    = Start_Offset_s(idx);
    Proc_Status{idx} = Production_Status{k};
    if k == 1, Proc_Prev{idx} = 'START'; else, Proc_Prev{idx} = Production_Asset{k-1}; end
    if k == N, Proc_Next{idx} = 'END';   else, Proc_Next{idx} = Production_Asset{k+1}; end
end

%% 10.4 CSV export
% (a) Asset ID + 3D model + position / rotation / scale
Rot_X = zeros(N,1); Rot_Y = zeros(N,1);
T_Transform = table(Asset_ID,Equipment,Asset_Type,AAS_Name,Model_Rel, ...
    Layout_X,Layout_Y,Layout_Z,Rot_X,Rot_Y,Layout_Rotation, ...
    Scale_XYZ(:,1),Scale_XYZ(:,2),Scale_XYZ(:,3), ...
    ModelDims(:,1),ModelDims(:,2),ModelDims(:,3), ...
    'VariableNames',{'Asset_ID','Asset_Name','Asset_Type','AAS_Name','Model_File', ...
        'Position_X','Position_Y','Position_Z','Rotation_X_deg','Rotation_Y_deg','Rotation_Z_deg', ...
        'Scale_X','Scale_Y','Scale_Z','Model_Length_m','Model_Width_m','Model_Height_m'});
writetable(T_Transform,fullfile(csvDir,'Asset_Transform.csv'));

% (b) AAS information (Identification, Technical, Operational, Production)
writetable(T_Summary,fullfile(csvDir,'AAS_Data.csv'));

% (c) Process information (production sequence order)
[~,ord] = sort(Proc_Seq);
T_Proc = table(Proc_Seq(ord),Asset_ID(ord),Proc_Name(ord),Proc_CT(ord),Proc_Off(ord),Proc_Prev(ord),Proc_Next(ord),Proc_Status(ord), ...
    'VariableNames',{'Sequence','Asset_ID','Process_Name','Cycle_Time_s','Start_Offset_s','Previous_Asset','Next_Asset','Status'});
writetable(T_Proc,fullfile(csvDir,'Process_Data.csv'));

% (d) Digital twin time-series data (state, temperature, count, energy; 1 s step)
simCell = cell(N,1);
for i = 1:N
    S = Twins(i).Sim; n = numel(S.t);
    simCell{i} = table(S.t,repmat(Asset_ID(i),n,1),double(S.Busy),S.Temp,S.Count,S.Energy_kWh, ...
        'VariableNames',{'Time_s','Asset_ID','State_Running','Temperature_C','Production_Count','Energy_kWh'});
end
writetable(vertcat(simCell{:}),fullfile(csvDir,'Simulation_Data.csv'));

%% 10.5 JSON export (one complete file + one file per asset)
Assets = struct([]);
for i = 1:N
    a = struct();
    a.asset_id   = Asset_ID{i};
    a.asset_name = Equipment{i};
    a.asset_type = Asset_Type{i};
    a.twin_type  = twinTypeName(Asset_ID{i});
    a.aas_name   = AAS_Name{i};
    a.model      = struct('file',Model_Rel{i},'format','STL','length_m',ModelDims(i,1), ...
                          'width_m',ModelDims(i,2),'height_m',ModelDims(i,3));
    a.transform  = struct('position',[Layout_X(i) Layout_Y(i) Layout_Z(i)], ...
                          'rotation_deg',[0 0 Layout_Rotation(i)], ...
                          'scale',Scale_XYZ(i,:));
    a.aas        = Twins(i).AAS;
    a.process    = struct('sequence',Proc_Seq(i),'process_name',Proc_Name{i},'cycle_time_s',Proc_CT(i), ...
                          'start_offset_s',Proc_Off(i),'previous_asset',Proc_Prev{i}, ...
                          'next_asset',Proc_Next{i},'status',Proc_Status{i});
    if i == 1, Assets = a; else, Assets(i) = a; end %#ok<SAGROW>

    writeJSONfile(fullfile(jsonDir,sprintf('%s_%s.json',Asset_ID{i},Equipment{i})),a);
end

DTdata = struct();
DTdata.project           = 'Industrial Digital Twin';
DTdata.units             = 'meters';
DTdata.coordinate_system = 'right-handed, Z up, rotation in degrees about Z';
DTdata.process_flow      = Production_Asset;
DTdata.assets            = Assets;
writeJSONfile(fullfile(jsonDir,'Digital_Twin_Data.json'),DTdata);

%% 10.6 Export summary
fprintf('\n------------------------------------------------------------\n');
fprintf('%-6s %-20s %-32s %s\n','ID','Equipment','Position [X Y Z] (m)','Rotation Z (deg)');
fprintf('------------------------------------------------------------\n');
for i = 1:N
    fprintf('%-6s %-20s [%6.2f %6.2f %6.2f]            %6.1f\n',Asset_ID{i},Equipment{i}, ...
        Layout_X(i),Layout_Y(i),Layout_Z(i),Layout_Rotation(i));
end

fprintf('\n------------------------------------------------------------\n');
fprintf('EXPORTED FILES\n');
fprintf('------------------------------------------------------------\n');
fprintf('Folder      : %s\n',fullfile(pwd,exportRoot));
fprintf('Models      : %d STL files   (%s)\n',numel(dir(fullfile(modelDir,'*.stl'))),'Export_Data/Models');
fprintf('CSV         : %s\n',strjoin({dir(fullfile(csvDir,'*.csv')).name},', '));
fprintf('JSON        : Digital_Twin_Data.json + %d asset files   (Export_Data/JSON)\n',N);
fprintf('------------------------------------------------------------\n');

fprintf('\nSTEP 10 COMPLETED SUCCESSFULLY.\n');
fprintf('Data exported to: %s\n',fullfile(pwd,exportRoot));

%% STEP 11 — VIRTUAL FACTORY SIMULATION
% Combines: 7 assets + factory floor (60 x 30 x 5 m) + positions + rotations + STL/3D geometry
%           + AAS / digital-twin data + production sequence
% Output 1 : MATLAB 3D virtual factory (always created)
% Output 2 : Unreal Engine 3D environment using Simulink 3D Animation (sim3d.World / sim3d.Actor)

fprintf('\n============================================================\n');
fprintf('        STEP 11 - VIRTUAL FACTORY SIMULATION\n');
fprintf('============================================================\n');

N = numel(Asset_ID);
vfRoot = 'Virtual_Factory';
texDir = fullfile(vfRoot,'Textures');
if ~exist(texDir,'dir'), mkdir(texDir); end

%% 11.1 Settings
Launch_Unreal      = true;    % open the Unreal Engine environment (needs Simulink 3D Animation)
Unreal_Speed       = 3;       % factory seconds per simulation second (animation speed)
Unreal_Run_Time_s  = 120;     % simulation time shown in the Simulation 3D Viewer (s)
Unreal_Sample_Time = 0.05;    % viewer update step (s)
Product_Speed_mps  = 2.0;     % transfer speed of a product between two machines
Flip_Label_V       = false;   % set true if the label pictures appear upside down in Unreal

%% 11.2 Virtual factory data (production sequence order)
Seq_Order = zeros(N,1);                          % asset index of each sequence step
for k = 1:N, Seq_Order(k) = find(strcmp(Asset_ID,Production_Asset{k}),1); end

VF_Type = cell(N,1);
for i = 1:N, VF_Type{i} = twinTypeName(Asset_ID{i}); end
MachineColor = zeros(N,3);
for i = 1:N, MachineColor(i,:) = typeColor(Asset_ID{i}); end

T_VF = table((1:N)',Asset_ID(Seq_Order),Equipment(Seq_Order),Production_Process(:),Production_Cycle_Time(:), ...
    Layout_X(Seq_Order),Layout_Y(Seq_Order),Layout_Z(Seq_Order),Layout_Rotation(Seq_Order), ...
    ModelDims(Seq_Order,1),ModelDims(Seq_Order,2),ModelDims(Seq_Order,3), ...
    AAS_Name(Seq_Order),T_Oper.Machine_State(Seq_Order),T_Oper.Temperature_C(Seq_Order), ...
    'VariableNames',{'Sequence','Asset_ID','Equipment','Process','Cycle_Time_s', ...
                     'X_m','Y_m','Z_m','Rotation_deg','Length_m','Width_m','Height_m', ...
                     'AAS_Name','Machine_State','Temperature_C'});
vfXlsx = fullfile(vfRoot,'Virtual_Factory_Data.xlsx');
if exist(vfXlsx,'file'), delete(vfXlsx); end
writetable(T_VF,vfXlsx);

fprintf('\n------------------------------------------------------------\n');
fprintf('VIRTUAL FACTORY  (%.0f x %.0f x %.0f m)\n',Factory_Length,Factory_Width,Factory_Height);
fprintf('------------------------------------------------------------\n');
disp(T_VF(:,{'Sequence','Asset_ID','Equipment','Process','Cycle_Time_s','X_m','Y_m','Rotation_deg'}));

fprintf('Production flow:\n  Raw Material');
for k = 1:N, fprintf(' -> %s',Asset_ID{Seq_Order(k)}); end
fprintf(' -> Finished Product\n');

%% 11.3 MATLAB 3D virtual factory
Flow_Z = 0.15;
Flow_Path = [0.8 Layout_Y(Seq_Order(1)) Flow_Z; ...
             Layout_X(Seq_Order) Layout_Y(Seq_Order) Flow_Z*ones(N,1); ...
             Layout_X(Seq_Order(N))+6 Layout_Y(Seq_Order(N)) Flow_Z];

%% 11.4 Unreal Engine 3D environment (Simulink 3D Animation: sim3d.World, sim3d.Actor)
if Launch_Unreal
    if isempty(which('sim3d.World'))
        fprintf('\nSimulink 3D Animation (sim3d.World) was not found - Unreal Engine environment skipped.\n');
        fprintf('The MATLAB 3D virtual factory above is the result of this step.\n');
    else
        try
            fprintf('\nCreating Unreal Engine virtual factory ...\n');
            % Unreal (Default) coordinate system: X forward, Y RIGHT, Z up (left-handed).
            % Factory data is MATLAB (Y left): position (x,y,z) -> (x,-y,z), yaw -> -yaw.
            fy = [1 -1 1];

            % ---------- product path (waypoints in time) ----------
            Zwork = [ModelDims(1,3); 1.15; 1.4; 0.7; 0.8; ModelDims(6,3); 0.95];   % working height per asset
            Pos_seq = [Layout_X(Seq_Order) Layout_Y(Seq_Order) Zwork(Seq_Order)+0.15];
            [WT,WP] = productWaypoints(Pos_seq,Layout_Rotation(Seq_Order),ModelDims(Seq_Order,1), ...
                         Cycle_Time_s(Seq_Order),strcmp(VF_Type(Seq_Order),'Conveyor'),Product_Speed_mps);
            Tpath = WT(end);
            Pace_s = max(Cycle_Time_s);
            NProd  = ceil(Tpath/Pace_s) + 1;

            ProdNames = arrayfun(@(k) sprintf('Product_%d',k),1:NProd,'UniformOutput',false);
            BeaconNames = cell(1,N);
            for i = 1:N, BeaconNames{i} = ['Beacon_' Asset_ID{i}]; end

            % ---------- world ----------
            VF_world = sim3d.World(Name='Virtual_Factory',Output=@factoryOutputFcn);
            VF_world.UserData = struct('Speed',Unreal_Speed,'Pace',Pace_s,'WT',WT,'WP',WP.*fy,'Tpath',Tpath, ...
                'NProd',NProd,'ProdNames',{ProdNames},'BeaconNames',{BeaconNames}, ...
                'Off',Start_Offset_s,'CT',Cycle_Time_s,'BeaconState',false(N,1));

            % ---------- floor and walls ----------
            floorA = sim3d.Actor(ActorName='Factory_Floor',Mobility='Stationary');
            createShape(floorA,'box',[Factory_Length Factory_Width 0.1]);
            floorA.Color = [0.55 0.56 0.6];
            floorA.Translation = [Factory_Length/2 -Factory_Width/2 -0.05];
            add(VF_world,floorA);

            wallSpec = {'Wall_South',[Factory_Length 0.2 Factory_Height],[Factory_Length/2 0 Factory_Height/2]; ...
                        'Wall_North',[Factory_Length 0.2 Factory_Height],[Factory_Length/2 -Factory_Width Factory_Height/2]; ...
                        'Wall_West', [0.2 Factory_Width Factory_Height], [0 -Factory_Width/2 Factory_Height/2]; ...
                        'Wall_East', [0.2 Factory_Width Factory_Height], [Factory_Length -Factory_Width/2 Factory_Height/2]};
            for w = 1:size(wallSpec,1)
                wa = sim3d.Actor(ActorName=wallSpec{w,1},Mobility='Stationary');
                createShape(wa,'box',wallSpec{w,2});
                wa.Color = [0.8 0.85 0.9]; wa.Transparency = 0.85;
                wa.Translation = wallSpec{w,3};
                add(VF_world,wa);
            end

            % ---------- machines (3D geometry from the STL / mesh data) ----------
            for i = 1:N
                th   = deg2rad(Layout_Rotation(i));
                pos  = [Layout_X(i) Layout_Y(i) Layout_Z(i)];
                Rinv = [cos(-th) -sin(-th) 0; sin(-th) cos(-th) 0; 0 0 1];
                Vloc = (Rinv * (Models{i}.V - pos)')';                 % local frame (MATLAB axes)
                ma = meshActor(sprintf('%s_%s',Asset_ID{i},Equipment{i}),Vloc,Models{i}.F,MachineColor(i,:));
                ma.Translation = pos .* fy;
                ma.Rotation    = [0 0 -th];                            % rad, yaw about Z
                add(VF_world,ma);
            end

            % ---------- production flow on the floor ----------
            fp = Flow_Path; fp(:,3) = 0.04;
            add(VF_world,flowActor('Production_Flow',fp,[1 0.15 0.15]));

            % ---------- labels (texture pictures) + machine state beacons ----------
            for i = 1:N
                k = find(Seq_Order == i,1);
                texFile = fullfile(pwd,texDir,sprintf('Label_%s.png',Asset_ID{i}));
                makeLabelTexture(texFile, ...
                    sprintf('%s  |  %s',Asset_ID{i},strrep(Equipment{i},'_',' ')), ...
                    sprintf('Step %d / %d : %s (%d s)',k,N,strrep(Production_Process{k},'_',' '),Production_Cycle_Time(k)), ...
                    sprintf('Position (%.0f, %.0f) m   Rot %.0f deg',Layout_X(i),Layout_Y(i),Layout_Rotation(i)), ...
                    MachineColor(i,:)*0.75);
                add(VF_world,plateActor(['Label_' Asset_ID{i}],[Layout_X(i) -Layout_Y(i) ModelDims(i,3)+1.6], ...
                                        3.6,1.35,texFile,Flip_Label_V));

                bc = sim3d.Actor(ActorName=BeaconNames{i},Mobility='Movable');
                createShape(bc,'sphere',[0.5 0.5 0.5]);
                bc.Color = [0.6 0.1 0.1];
                bc.Translation = [Layout_X(i) -Layout_Y(i) ModelDims(i,3)+0.45];
                add(VF_world,bc);
            end

            % ---------- products moving through the line ----------
            for k = 1:NProd
                pa = sim3d.Actor(ActorName=ProdNames{k},Mobility='Movable');
                createShape(pa,'box',[0.3 0.3 0.3]);
                pa.Color = [1 0.5 0];
                pa.Translation = WP(1,:) .* fy;
                pa.Hidden = true;
                add(VF_world,pa);
            end

            % ---------- viewpoints ----------
            try
                vOverview = lookAtViewpoint(VF_world,'Overview',[-10 28 24],[30 -15 0]);
                lookAtViewpoint(VF_world,'TopDown',[30 -15 62],[30.001 -15 0]);
                lookAtViewpoint(VF_world,'ProductionLine',[-6 14 9],[30 -15 1]);
                setView(VF_world,vOverview);
            catch
                fprintf('Viewpoints not supported in this release - use the mouse / keyboard in the viewer.\n');
            end

            % ---------- run the co-simulation ----------
            fprintf('Unreal Engine environment ready. Running %d s of simulation (animation speed x%g) ...\n', ...
                    Unreal_Run_Time_s,Unreal_Speed);
            run(VF_world,Unreal_Sample_Time,Unreal_Run_Time_s);
            try, wait(VF_world); catch, end                              %#ok<NOCOM>
            fprintf('Unreal Engine virtual factory finished. Use close(VF_world) to close the viewer.\n');
        catch ME
            fprintf('\nUnreal Engine environment could not be created:\n  %s\n',ME.message);
            fprintf('The MATLAB 3D virtual factory is still available (figure + PNG).\n');
        end
    end
end

fprintf('\nSTEP 11 COMPLETED SUCCESSFULLY.\n');
fprintf('Virtual factory files saved in: %s\n',fullfile(pwd,vfRoot));

%% STEP 12 — PRODUCTION PROCESS SIMULATION
% Extends STEP 4 (static cycle-time sum) and STEP 8 (Sim_Duration_s, Sim_Step_s, Pace_s,
% Start_Offset_s, Thermal_Tau_s) into a time-based discrete-event simulation of the flow:
%   Raw Material -> C001 -> M001 -> R001 -> M002 -> I001 -> C002 -> W001 -> Finished Product
% Rules : one unit per machine at a time, no buffer between machines (a finished unit
%         waits on its machine = BLOCKED until the next machine is free),
%         raw material is released at the line pace (takt = bottleneck cycle time = Pace_s).

fprintf('\n============================================================\n');
fprintf('        STEP 12 - PRODUCTION PROCESS SIMULATION\n');
fprintf('============================================================\n');

S12_tic = tic;
N = numel(Asset_ID);
perfDir = 'Performance_Evaluation';
if ~exist(perfDir,'dir'), mkdir(perfDir); end

%% 12.1 Settings (re-used from STEP 7 / STEP 8)
S12_T       = Sim_Duration_s;            % simulated time window (s)
S12_t       = t_sim;                     % time vector (1 s step)
S12_nT      = numel(S12_t);
S12_Release = Pace_s;                    % raw-material release interval (s); 0 = release as fast as accepted

S12_Order = zeros(N,1);                  % asset index of each sequence step
for k = 1:N, S12_Order(k) = find(strcmp(Asset_ID,Production_Asset{k}),1); end
S12_CT   = Production_Cycle_Time(:);     % cycle time of each sequence step (STEP 4)
S12_Cum  = cumsum(S12_CT);               % finish time of the first unit at each step
S12_Off  = S12_Cum - S12_CT;             % start time of the first unit at each step

K = ceil(S12_T/Pace_s) + N + 5;          % number of units simulated (more than the window needs)
Rel = (0:K-1)' * S12_Release;            % release time of every unit

%% 12.2 Discrete-event simulation (St = start, Fn = finish processing, Dp = leaves the machine)
St = zeros(K,N); Fn = zeros(K,N); Dp = zeros(K,N);
for k = 1:K
    for j = 1:N
        if j == 1, ready = Rel(k); else, ready = Dp(k,j-1); end   % unit available
        if k > 1,  free  = Dp(k-1,j); else, free = 0; end         % machine free
        St(k,j) = max(ready,free);
        Fn(k,j) = St(k,j) + S12_CT(j);
        if j < N && k > 1
            Dp(k,j) = max(Fn(k,j),Dp(k-1,j+1));                   % blocked until next machine is free
        else
            Dp(k,j) = Fn(k,j);
        end
    end
end

Unit_Exit  = Dp(:,N);
Unit_Done  = Unit_Exit <= S12_T;
Unit_Flow  = Unit_Exit - Rel;
S12_Output = sum(Unit_Done);

%% 12.3 Machine state on the 1 s time grid (sequence order columns)
S12_Run = false(S12_nT,N); S12_Blk = false(S12_nT,N);
for j = 1:N
    for k = 1:K
        if St(k,j) > S12_T, break; end
        S12_Run(:,j) = S12_Run(:,j) | (S12_t >= St(k,j) & S12_t < Fn(k,j));
        S12_Blk(:,j) = S12_Blk(:,j) | (S12_t >= Fn(k,j) & S12_t < Dp(k,j));
    end
end

clipT = @(a,b) max(0,min(b,S12_T) - min(a,S12_T));
S12_OpSeq  = sum(clipT(St,Fn),1)';       % exact operating time inside the window
S12_BlkSeq = sum(clipT(Fn,Dp),1)';       % exact blocked time
S12_CntSeq = sum(Fn <= S12_T,1)';        % units finished by each machine

% convert to asset order (same order as Asset_ID)
S12_BusyA = false(S12_nT,N); S12_BlkA = false(S12_nT,N);
S12_OpA = zeros(N,1); S12_BlkTimeA = zeros(N,1); S12_CntA = zeros(N,1); S12_CTA = zeros(N,1);
for j = 1:N
    i = S12_Order(j);
    S12_BusyA(:,i) = S12_Run(:,j);  S12_BlkA(:,i) = S12_Blk(:,j);
    S12_OpA(i) = S12_OpSeq(j);      S12_BlkTimeA(i) = S12_BlkSeq(j);
    S12_CntA(i) = S12_CntSeq(j);    S12_CTA(i) = S12_CT(j);
end

% work in progress and cumulative output
S12_Entered = sum(Rel(:)'      <= S12_t,2);
S12_Exited  = sum(Unit_Exit(:)' <= S12_t,2);
S12_WIP     = S12_Entered - S12_Exited;

%% 12.4 Process results (extends STEP 4)
S12_TotalCT   = sum(S12_CT);
S12_AvgCT     = mean(S12_CT);
[S12_BN_CT,S12_jBN] = max(S12_CT);
S12_BN_Asset  = Asset_ID{S12_Order(S12_jBN)};
S12_TheoLine  = 3600/S12_BN_CT;                       % line throughput limited by the bottleneck
S12_TheoSeq   = 3600/S12_TotalCT;                     % STEP 4 value (one unit in the line at a time)
S12_ExitDone  = Unit_Exit(Unit_Done);
S12_SteadyCT  = mean(diff(S12_ExitDone));             % steady-state time between two finished units
S12_SimThru   = S12_Output/(S12_T/3600);              % simulated throughput in the window
S12_AvgFlow   = mean(Unit_Flow(Unit_Done));           % average time a unit spends in the line

fprintf('\n------------------------------------------------------------\n');
fprintf('PRODUCTION FLOW (first unit)\n');
fprintf('------------------------------------------------------------\n');
fprintf('Raw Material\n     |\n     v\n');
for j = 1:N
    fprintf('%-5s %-26s %3d s   [%4d s -> %4d s]\n',Asset_ID{S12_Order(j)}, ...
        strrep(Production_Process{j},'_',' '),S12_CT(j),St(1,j),Fn(1,j));
    fprintf('     |\n     v\n');
end
fprintf('Finished Product  (first unit leaves the line at %d s)\n',Dp(1,N));

S12_Table = table((1:N)',Asset_ID(S12_Order),Production_Process(:),S12_CT,St(1,:)',Fn(1,:)', ...
    S12_CT/S12_BN_CT*100,S12_OpSeq,S12_BlkSeq,S12_CntSeq, ...
    'VariableNames',{'Sequence','Asset_ID','Process','Cycle_Time_s','Unit1_Start_s','Unit1_Finish_s', ...
                     'Ideal_Load_pct','Operating_Time_s','Blocked_Time_s','Units_Finished'});
fprintf('\n------------------------------------------------------------\n');
fprintf('STATION TIMING\n');
fprintf('------------------------------------------------------------\n');
disp(S12_Table);

fprintf('------------------------------------------------------------\n');
fprintf('PRODUCTION PROCESS SIMULATION RESULTS\n');
fprintf('------------------------------------------------------------\n');
fprintf('%-34s : %.2f s\n','Total cycle time',S12_TotalCT);
fprintf('%-34s : %.2f s\n','Average process time',S12_AvgCT);
fprintf('%-34s : %s\n','Bottleneck',S12_BN_Asset);
fprintf('%-34s : %.2f s\n','Bottleneck cycle time',S12_BN_CT);
fprintf('%-34s : %.2f units/hour\n','Theoretical line throughput',S12_TheoLine);
fprintf('%-34s : %.2f units/hour\n','Sequential throughput (STEP 4)',S12_TheoSeq);
fprintf('%-34s : %.2f s\n','Raw-material release interval',S12_Release);
fprintf('%-34s : %d s\n','Simulated time',S12_T);
fprintf('%-34s : %d units\n','Units released',sum(Rel <= S12_T));
fprintf('%-34s : %d units\n','Units finished (line output)',S12_Output);
fprintf('%-34s : %.2f units/hour\n','Simulated throughput',S12_SimThru);
fprintf('%-34s : %.2f s\n','Steady-state time between units',S12_SteadyCT);
fprintf('%-34s : %.2f s\n','Average unit flow time',S12_AvgFlow);
fprintf('%-34s : %.2f units\n','Average work in progress',mean(S12_WIP));
if all(abs(S12_Off - Start_Offset_s(S12_Order)) < 1e-9), S12_OffOK = 'YES'; else, S12_OffOK = 'NO'; end
fprintf('%-34s : %s\n','Start offsets match STEP 8',S12_OffOK);
fprintf('------------------------------------------------------------\n');

UnitLog = table((1:S12_Output)',Rel(Unit_Done),Unit_Exit(Unit_Done),Unit_Flow(Unit_Done), ...
    'VariableNames',{'Unit','Release_s','Exit_s','Flow_Time_s'});
fprintf('FIRST 8 FINISHED UNITS\n');
disp(UnitLog(1:min(8,height(UnitLog)),:));

S12_ExecTime = toc(S12_tic);               % simulation execution time (s)

f12 = fullfile(perfDir,'Production_Simulation_Results.xlsx');
if exist(f12,'file'), delete(f12); end
writetable(S12_Table,f12,'Sheet','Station_Timing');
writetable(UnitLog,f12,'Sheet','Unit_Log');
writecell({'Parameter','Value','Unit'; ...
    'Total cycle time',S12_TotalCT,'s'; 'Average process time',S12_AvgCT,'s'; ...
    'Bottleneck',S12_BN_Asset,''; 'Bottleneck cycle time',S12_BN_CT,'s'; ...
    'Theoretical line throughput',S12_TheoLine,'units/h'; 'Units finished',S12_Output,'units'; ...
    'Simulated throughput',S12_SimThru,'units/h'; 'Steady-state time between units',S12_SteadyCT,'s'},f12,'Sheet','Summary');

fprintf('\nSTEP 12 COMPLETED SUCCESSFULLY.\n');

%% STEP 13 — MACHINE PERFORMANCE EVALUATION

fprintf('\n============================================================\n');
fprintf('        STEP 13 - MACHINE PERFORMANCE EVALUATION\n');
fprintf('============================================================\n');

%% 13.1 Temperature of every machine driven by the simulated busy signal (same thermal model as STEP 8)
S13_Temp = zeros(S12_nT,N);
for i = 1:N
    a13 = 1 - exp(-Sim_Step_s/Thermal_Tau_s(i));
    S13_Temp(1,i) = Ambient_Temp_C;
    for k = 1:S12_nT-1
        Tss = Ambient_Temp_C + Temp_Rise_per_kW*Power_kW(i)*double(S12_BusyA(k,i));
        S13_Temp(k+1,i) = S13_Temp(k,i) + a13*(Tss - S13_Temp(k,i));
    end
end

%% 13.2 Machine metrics
S13_Util      = S12_OpA/S12_T*100;                  % utilization (%)
S13_Blocked   = S12_BlkTimeA/S12_T*100;             % time waiting for the next machine (%)
S13_IdleTime  = S12_T - S12_OpA;                    % idle time (s) = not processing
S13_IdlePct   = S13_IdleTime/S12_T*100;
S13_Starved   = 100 - S13_Util - S13_Blocked;       % time waiting for material (%)
S13_Energy    = Power_kW .* S12_OpA/3600;           % kWh (power drawn while processing)
S13_EnergyU   = S13_Energy ./ max(S12_CntA,1);      % kWh per unit
S13_TempEnd   = S13_Temp(end,:)';
S13_TempPeak  = max(S13_Temp,[],1)';
S13_TempMean  = mean(S13_Temp,1)';
S13_State     = cell(N,1);
for i = 1:N
    if S12_BusyA(end,i), S13_State{i} = 'Running';
    elseif S12_BlkA(end,i), S13_State{i} = 'Blocked';
    else, S13_State{i} = 'Idle'; end
end

MachinePerf = table(Asset_ID,Equipment,Cycle_Time_s,S12_OpA,S13_IdleTime,S13_Util,S13_IdlePct, ...
    S13_Energy,S13_EnergyU,S13_TempEnd,S13_TempPeak,S12_CntA,S13_State, ...
    'VariableNames',{'Asset_ID','Equipment','Cycle_Time_s','Operating_Time_s','Idle_Time_s', ...
                     'Utilization_pct','Idle_pct','Energy_kWh','Energy_per_Unit_kWh', ...
                     'Temperature_C','Peak_Temp_C','Production_Count','Machine_State'});

fprintf('\n------------------------------------------------------------------------------------------------------\n');
fprintf('MACHINE UTILIZATION ANALYSIS  (window = %d s)\n',S12_T);
fprintf('------------------------------------------------------------------------------------------------------\n');
fprintf('%-6s %-18s %-8s %-10s %-9s %-9s %-9s %-10s %-9s %-6s %s\n','ID','Equipment','CT(s)','Operat(s)','Idle(s)', ...
        'Util(%)','Idle(%)','Energy(kWh)','Temp(C)','Count','State');
for i = 1:N
    fprintf('%-6s %-18s %-8.0f %-10.0f %-9.0f %-9.2f %-9.2f %-10.3f %-9.2f %-6d %s\n',Asset_ID{i},Equipment{i}, ...
        Cycle_Time_s(i),S12_OpA(i),S13_IdleTime(i),S13_Util(i),S13_IdlePct(i),S13_Energy(i),S13_TempEnd(i),S12_CntA(i),S13_State{i});
end
fprintf('\nTIME BREAKDOWN (%% of window)\n');
fprintf('%-6s %-10s %-10s %-10s\n','ID','Running','Blocked','Starved');
for i = 1:N
    fprintf('%-6s %-10.2f %-10.2f %-10.2f\n',Asset_ID{i},S13_Util(i),S13_Blocked(i),S13_Starved(i));
end
fprintf('\nMACHINE PERFORMANCE SUMMARY\n');
fprintf('------------------------------------------------------------\n');
fprintf('Average Machine Utilization  : %.2f %%\n',mean(S13_Util));
fprintf('Maximum Utilization          : %.2f %%  (%s)\n',max(S13_Util),Asset_ID{find(S13_Util==max(S13_Util),1)});
fprintf('Minimum Utilization          : %.2f %%  (%s)\n',min(S13_Util),Asset_ID{find(S13_Util==min(S13_Util),1)});
fprintf('Average Idle Time            : %.2f s (%.2f %%)\n',mean(S13_IdleTime),mean(S13_IdlePct));
fprintf('Total Energy Consumption     : %.3f kWh\n',sum(S13_Energy));
fprintf('Average Temperature          : %.2f degC\n',mean(S13_TempEnd));
fprintf('------------------------------------------------------------\n');

f13 = fullfile(perfDir,'Machine_Performance_Results.xlsx');
if exist(f13,'file'), delete(f13); end
writetable(MachinePerf,f13,'Sheet','Machine_Performance');
writetable(table(Asset_ID,S13_Util,S13_Blocked,S13_Starved,'VariableNames',{'Asset_ID','Running_pct','Blocked_pct','Starved_pct'}),f13,'Sheet','Time_Breakdown');

fprintf('\nSTEP 13 COMPLETED SUCCESSFULLY.\n');

%% STEP 14 — PRODUCTION PERFORMANCE EVALUATION

fprintf('\n============================================================\n');
fprintf('        STEP 14 - PRODUCTION PERFORMANCE EVALUATION\n');
fprintf('============================================================\n');

S14_Throughput    = S12_Output/(S12_T/3600);                 % 1) units/hour
S14_CycleTime     = S12_T/S12_Output;                        % 2) seconds/unit
S14_IdlePct       = 100 - mean(S13_Util);                    % 3) idle time of the equipment (%)
S14_BottleneckRate = S13_Util(S12_Order(S12_jBN));           % 4) load of the bottleneck machine (%)
S14_Efficiency    = S14_Throughput/S12_TheoLine*100;         % 5) production efficiency (%)
S14_OEU           = sum(S12_OpA)/(N*S12_T)*100;              % 6) overall equipment utilization (%)

% additional information
S14_SteadyThru    = 3600/S12_SteadyCT;                       % steady-state throughput (units/h)
S14_Balance       = S12_TotalCT/(N*S12_BN_CT)*100;           % line balance efficiency (%)
S14_BNShare       = S12_BN_CT/S12_TotalCT*100;               % bottleneck share of the total cycle time (%)
S14_TotalEnergy   = sum(S13_Energy);
S14_EnergyUnit    = S14_TotalEnergy/S12_Output;

FactoryPerf = table( ...
    {'Throughput';'Production cycle time';'Idle time';'Bottleneck rate';'Production efficiency';'Overall equipment utilization'; ...
     'Steady-state throughput';'Line balance efficiency';'Bottleneck share of cycle time';'Total energy';'Energy per unit'}, ...
    [S14_Throughput;S14_CycleTime;S14_IdlePct;S14_BottleneckRate;S14_Efficiency;S14_OEU; ...
     S14_SteadyThru;S14_Balance;S14_BNShare;S14_TotalEnergy;S14_EnergyUnit], ...
    {'units/hour';'s/unit';'%';'%';'%';'%';'units/hour';'%';'%';'kWh';'kWh/unit'}, ...
    'VariableNames',{'Metric','Value','Unit'});

fprintf('\n------------------------------------------------------------\n');
fprintf('PRODUCTION PERFORMANCE ANALYSIS\n');
fprintf('------------------------------------------------------------\n');
for r = 1:height(FactoryPerf)
    fprintf('%-34s : %10.3f %s\n',FactoryPerf.Metric{r},FactoryPerf.Value(r),FactoryPerf.Unit{r});
end
fprintf('------------------------------------------------------------\n');
fprintf('Bottleneck machine           : %s (%s)\n',S12_BN_Asset,strrep(Equipment{S12_Order(S12_jBN)},'_',' '));
fprintf('Theoretical line throughput  : %.2f units/hour\n',S12_TheoLine);
fprintf('Units finished in %d s       : %d\n',S12_T,S12_Output);
fprintf('------------------------------------------------------------\n');

f14 = fullfile(perfDir,'Production_Performance_Results.xlsx');
if exist(f14,'file'), delete(f14); end
writetable(FactoryPerf,f14,'Sheet','Production_Performance');

fprintf('\nSTEP 14 COMPLETED SUCCESSFULLY.\n');

%% STEP 15 — DIGITAL TWIN SYNCHRONIZATION
% Reference data -> AAS data -> Digital Twin data -> Simulation data
% Synchronization_Error    = abs(Reference_Value - Layer_Value) ./ Reference_Value * 100
% Synchronization_Accuracy = 100 - Synchronization_Error
% Reference : STEP 1-4 asset table + analytical values (ideal pipeline count, steady-state temperature)
% AAS       : AAS JSON file of each asset (STEP 8); dynamic values are for an 8 h shift -> not compared (NaN)
% Twin      : modular Digital Twin object (3D geometry, position, rotation, behaviour model of STEP 8)
% Simulation: virtual factory data (STEP 11) + production process simulation (STEP 12/13)

fprintf('\n============================================================\n');
fprintf('        STEP 15 - DIGITAL TWIN SYNCHRONIZATION\n');
fprintf('============================================================\n');

S15_Params = {'Length','Width','Height','Position_X','Position_Y','Position_Z','Rotation','Power','Capacity', ...
              'Cycle_Time','Machine_State','Temperature','Production_Count','Asset_ID'};
P15 = numel(S15_Params);
syncErr = @(r,v) (r~=0).*abs(r-v)./max(abs(r),eps)*100 + (r==0).*(v~=0)*100;   % zero reference: 0 % or 100 %

S15_CumCT = zeros(N,1); S15_CumCT(S12_Order) = S12_Cum;
S15_RefCount = max(0,floor((S12_T - S15_CumCT)/Pace_s) + 1);                  % ideal pipeline count
S15_RefTemp  = Ambient_Temp_C + Temp_Rise_per_kW.*Power_kW.*(Cycle_Time_s./Pace_s);   % steady-state temperature

S15_Ref  = nan(N,P15); S15_AAS = nan(N,P15); S15_Twin = nan(N,P15); S15_Sim = nan(N,P15);
S15_Timeline = zeros(N,1);

for i = 1:N
    ti = find(strcmp({Twins.Asset_ID},Asset_ID{i}),1);
    tw = Twins(ti);
    r  = find(strcmp(T_VF.Asset_ID,Asset_ID{i}),1);
    jj = find(S12_Order == i,1);
    twDims = stlLocalDims(tw.Geometry.V,tw.Position,tw.Rotation_deg);

    jsonFile = fullfile(moduleRoot,sprintf('%s_%s',Asset_ID{i},Equipment{i}), ...
                        sprintf('AAS_%s_%s.json',Asset_ID{i},Equipment{i}));
    try, aasJ = jsondecode(fileread(jsonFile)); catch, aasJ = tw.AAS; end

    % Reference
    S15_Ref(i,:) = [Length(i) Width(i) Height(i) Layout_X(i) Layout_Y(i) Layout_Z(i) Layout_Rotation(i) ...
                    Power_kW(i) Capacity(i) Cycle_Time_s(i) 1 S15_RefTemp(i) S15_RefCount(i) 1];
    % AAS
    S15_AAS(i,:) = [aasJ.Technical_Data.Length aasJ.Technical_Data.Width aasJ.Technical_Data.Height NaN NaN NaN NaN ...
                    aasJ.Technical_Data.Power_kW aasJ.Technical_Data.Capacity aasJ.Production_Data.Cycle_Time_s ...
                    double(strcmp(aasJ.Operational_Data.Machine_State,'Running')) NaN NaN ...
                    double(strcmp(aasJ.Identification.Asset_ID,Asset_ID{i}))];
    % Digital Twin
    S15_Twin(i,:) = [twDims(1) twDims(2) twDims(3) tw.Position(1) tw.Position(2) tw.Position(3) tw.Rotation_deg ...
                     tw.AAS.Technical_Data.Power_kW tw.AAS.Technical_Data.Capacity tw.AAS.Production_Data.Cycle_Time_s ...
                     double(tw.Sim.Count(end) > 0) tw.Sim.Temp(end) tw.Sim.Count(end) double(strcmp(tw.Asset_ID,Asset_ID{i}))];
    % Simulation
    S15_Sim(i,:) = [T_VF.Length_m(r) T_VF.Width_m(r) T_VF.Height_m(r) T_VF.X_m(r) T_VF.Y_m(r) T_VF.Z_m(r) T_VF.Rotation_deg(r) ...
                    Power_kW(i) Capacity(i) S12_CTA(i) double(S12_CntA(i) > 0) S13_Temp(end,i) S12_CntA(i) ...
                    double(strcmp(Production_Asset{jj},Asset_ID{i}))];

    % time-domain agreement of the machine state (twin busy signal vs simulated busy signal)
    S15_Timeline(i) = mean(tw.Sim.Busy(:) == S12_BusyA(:,i))*100;
end

S15_ErrAAS  = syncErr(S15_Ref,S15_AAS);   S15_AccAAS  = 100 - S15_ErrAAS;
S15_ErrTwin = syncErr(S15_Ref,S15_Twin);  S15_AccTwin = 100 - S15_ErrTwin;
S15_ErrSim  = syncErr(S15_Ref,S15_Sim);   S15_AccSim  = 100 - S15_ErrSim;

S15_AccAll   = mean(cat(3,S15_AccAAS,S15_AccTwin,S15_AccSim),3,'omitnan');   % N x P (mean of the three layers)
S15_LayerAcc = [mean(S15_AccAAS(:),'omitnan') mean(S15_AccTwin(:),'omitnan') mean(S15_AccSim(:),'omitnan')];
S15_Overall  = mean(S15_LayerAcc);                                           % Digital Twin Synchronization Accuracy
S15_AssetAcc = mean(S15_AccAll,2,'omitnan');
S15_ParamAcc = mean(S15_AccAll,1,'omitnan');
S15_MaxErr   = max([S15_ErrAAS(:);S15_ErrTwin(:);S15_ErrSim(:)]);

rowNames = Asset_ID;
fprintf('\n------------------------------------------------------------------------------\n');
fprintf('REFERENCE DATA MATRIX\n------------------------------------------------------------------------------\n');
disp(array2table(S15_Ref,'VariableNames',S15_Params,'RowNames',rowNames));
fprintf('AAS DATA MATRIX  (NaN = not available / not comparable)\n');
disp(array2table(S15_AAS,'VariableNames',S15_Params,'RowNames',rowNames));
fprintf('DIGITAL TWIN DATA MATRIX\n');
disp(array2table(S15_Twin,'VariableNames',S15_Params,'RowNames',rowNames));
fprintf('SIMULATION DATA MATRIX\n');
disp(array2table(S15_Sim,'VariableNames',S15_Params,'RowNames',rowNames));

fprintf('\n------------------------------------------------------------------------------\n');
fprintf('SYNCHRONIZATION ERROR (%%)  - Reference vs Digital Twin\n------------------------------------------------------------------------------\n');
disp(array2table(S15_ErrTwin,'VariableNames',S15_Params,'RowNames',rowNames));
fprintf('SYNCHRONIZATION ERROR (%%)  - Reference vs Simulation\n');
disp(array2table(S15_ErrSim,'VariableNames',S15_Params,'RowNames',rowNames));
fprintf('SYNCHRONIZATION ACCURACY (%%)  - mean of AAS, Digital Twin and Simulation layers\n');
disp(array2table(S15_AccAll,'VariableNames',S15_Params,'RowNames',rowNames));

fprintf('\n------------------------------------------------------------\n');
fprintf('DIGITAL TWIN SYNCHRONIZATION SUMMARY\n');
fprintf('------------------------------------------------------------\n');
fprintf('%-6s %-20s %-12s %-12s %-12s %-12s %s\n','ID','Equipment','AAS acc(%)','Twin acc(%)','Sim acc(%)','Overall(%)','State timeline match(%)');
for i = 1:N
    fprintf('%-6s %-20s %-12.4f %-12.4f %-12.4f %-12.4f %.2f\n',Asset_ID{i},Equipment{i}, ...
        mean(S15_AccAAS(i,:),'omitnan'),mean(S15_AccTwin(i,:),'omitnan'),mean(S15_AccSim(i,:),'omitnan'),S15_AssetAcc(i),S15_Timeline(i));
end
fprintf('\nAAS Layer Accuracy           : %.4f %%\n',S15_LayerAcc(1));
fprintf('Digital Twin Layer Accuracy  : %.4f %%\n',S15_LayerAcc(2));
fprintf('Simulation Layer Accuracy    : %.4f %%\n',S15_LayerAcc(3));
fprintf('Synchronization Accuracy     : %.4f %%\n',S15_Overall);
fprintf('Synchronization Error        : %.4f %%\n',100 - S15_Overall);
fprintf('Maximum Single Error         : %.4f %%\n',S15_MaxErr);
fprintf('State Timeline Match (mean)  : %.2f %%\n',mean(S15_Timeline));
fprintf('------------------------------------------------------------\n');

f15 = fullfile(perfDir,'Digital_Twin_Synchronization_Results.xlsx');
if exist(f15,'file'), delete(f15); end
mats15 = {S15_Ref,'Reference';S15_AAS,'AAS';S15_Twin,'Digital_Twin';S15_Sim,'Simulation'; ...
          S15_ErrAAS,'Error_AAS';S15_ErrTwin,'Error_Twin';S15_ErrSim,'Error_Sim'; ...
          S15_AccAAS,'Accuracy_AAS';S15_AccTwin,'Accuracy_Twin';S15_AccSim,'Accuracy_Sim';S15_AccAll,'Accuracy_Mean'};
for m = 1:size(mats15,1)
    writetable(array2table(mats15{m,1},'VariableNames',S15_Params,'RowNames',rowNames),f15,'Sheet',mats15{m,2},'WriteRowNames',true);
end

fprintf('\nSTEP 15 COMPLETED SUCCESSFULLY.\n');

%% STEP 16 — FINAL PERFORMANCE EVALUATION

fprintf('\n============================================================\n');
fprintf('        STEP 16 - FINAL PERFORMANCE EVALUATION\n');
fprintf('============================================================\n');

S16_Metric = {'Geometric Accuracy';'AAS Integration';'Synchronization Accuracy';'Average Machine Utilization'; ...
              'Production Throughput';'Average Cycle Time';'Bottleneck Rate';'Production Efficiency'};
S16_Value  = [OverallAccuracy; AAS_Integration_Success; S15_Overall; mean(S13_Util); ...
              S14_Throughput; S14_CycleTime; S14_BottleneckRate; S14_Efficiency];
S16_Unit   = {'%';'%';'%';'%';'units/hr';'s/unit';'%';'%'};
FinalSummary = table(S16_Metric,S16_Value,S16_Unit,'VariableNames',{'Metric','Result','Unit'});

S16_Area = {'3D Geometric Accuracy';'AAS Integration';'Digital Twin Synchronization'; ...
            'Machine Performance';'Production Performance';'Process Efficiency'};
S16_Main = {'Error %, Accuracy %';'Integration Success %';'Synchronization Accuracy %'; ...
            'Utilization %, Idle Time %, Energy';'Throughput, Cycle Time';'Bottleneck %, Efficiency %'};
S16_Res  = { sprintf('Error = %.4f %%, Accuracy = %.4f %%',OverallError,OverallAccuracy); ...
             sprintf('%d / %d assets = %.2f %%',Successfully_Integrated,Total_Assets_Int,AAS_Integration_Success); ...
             sprintf('Accuracy = %.4f %%, Error = %.4f %%',S15_Overall,100-S15_Overall); ...
             sprintf('Utilization = %.2f %%, Idle = %.2f %%, Energy = %.3f kWh',mean(S13_Util),mean(S13_IdlePct),sum(S13_Energy)); ...
             sprintf('Throughput = %.2f units/hr, Cycle time = %.2f s/unit',S14_Throughput,S14_CycleTime); ...
             sprintf('Bottleneck rate = %.2f %%, Efficiency = %.2f %%',S14_BottleneckRate,S14_Efficiency) };
EvaluationAreas = table(S16_Area,S16_Main,S16_Res,'VariableNames',{'Evaluation','Main_Metrics','Result'});

fprintf('\n------------------------------------------------------------------------------------------\n');
fprintf('EVALUATION AREAS\n');
fprintf('------------------------------------------------------------------------------------------\n');
for r = 1:height(EvaluationAreas)
    fprintf('%-30s | %-36s | %s\n',EvaluationAreas.Evaluation{r},EvaluationAreas.Main_Metrics{r},EvaluationAreas.Result{r});
end

fprintf('\n------------------------------------------------------------\n');
fprintf('FINAL PERFORMANCE SUMMARY\n');
fprintf('------------------------------------------------------------\n');
fprintf('%-32s %s\n','Metric','Result');
fprintf('------------------------------------------------------------\n');
for r = 1:height(FinalSummary)
    fprintf('%-32s %.4f %s\n',FinalSummary.Metric{r},FinalSummary.Result(r),FinalSummary.Unit{r});
end
fprintf('------------------------------------------------------------\n');

f16 = fullfile(perfDir,'Final_Performance_Evaluation.xlsx');
if exist(f16,'file'), delete(f16); end
writetable(FinalSummary,f16,'Sheet','Final_Summary');
writetable(EvaluationAreas,f16,'Sheet','Evaluation_Areas');
writetable(MachinePerf,f16,'Sheet','Machine_Performance');
writetable(FactoryPerf,f16,'Sheet','Production_Performance');
fprintf('Final evaluation saved to    : %s\n',fullfile(pwd,f16));

fprintf('\nSTEP 16 COMPLETED SUCCESSFULLY.\n');

fprintf('\n============================================================\n');
fprintf('   STEP 12 + STEP 13 + STEP 14 + STEP 15 + STEP 16 COMPLETED\n');
fprintf('============================================================\n');

%% STEP 17 — RESULT PLOTS (15 plots, separate windows) AND RESULT TABLES (one Excel file)
% Style : Times New Roman, bold, font size 20, no grid, value on every bar, xlabel on every plot
% Output: every plot is shown in its own window and saved with 1000 dpi in the folder Result_Plots
%         all tables are saved in ONE Excel file : Result_Plots/Plot_Result_Tables.xlsx

fprintf('\n============================================================\n');
fprintf('        STEP 17 - RESULT PLOTS AND TABLES\n');
fprintf('============================================================\n');

N = numel(Asset_ID);
P_DPI     = 1000;                       % resolution of the saved pictures
plotDir   = 'Result_Plots';
if ~exist(plotDir,'dir'), mkdir(plotDir); end
xlsFile   = fullfile(plotDir,'Plot_Result_Tables.xlsx');
if exist(xlsFile,'file'), delete(xlsFile); end

% targets used to normalise the dashboard (change if needed)
P_Target_FPS = 60;  P_Target_Load_s = 1;  P_Target_Sim_s = 1;

%% ===================== GROUP 1 — 3D GEOMETRIC MODELLING =====================

% ---- Plot 1 : 3D Factory Layout  (C001 -> M001 -> R001 -> M002 -> I001 -> C002 -> W001) ----
Xp = FactoryLayout.X_Position;  Yp = FactoryLayout.Y_Position;  Zp = FactoryLayout.Z_Position;
fig1 = newPlotFigure('Plot 1 - 3D Factory Layout',P_DPI);
ax1  = axes('Parent',fig1); hold(ax1,'on');
patch(ax1,'XData',[0 Factory_Length Factory_Length 0],'YData',[0 0 Factory_Width Factory_Width], ...
      'ZData',zeros(1,4),'FaceColor',[0.92 0.92 0.94],'EdgeColor','k','LineWidth',2);
for i = 1:N
    patch(ax1,'Faces',Models{i}.F,'Vertices',Models{i}.V,'FaceColor',typeColor(Asset_ID{i}), ...
          'EdgeColor','none','FaceLighting','gouraud');
    text(ax1,Xp(i),Yp(i),Zp(i)+4.2,Asset_ID{i},'HorizontalAlignment','center','BackgroundColor','w','Margin',2);
end
flowText = Asset_ID{S12_Order(1)};
for k = 1:N-1
    i = S12_Order(k); j = S12_Order(k+1);
    quiver3(ax1,Xp(i),Yp(i),3.2,Xp(j)-Xp(i),Yp(j)-Yp(i),0,0,'Color',[0.85 0.1 0.1],'LineWidth',3,'MaxHeadSize',0.5);
    flowText = [flowText ' -> ' Asset_ID{j}]; %#ok<AGROW>
end
axis(ax1,'equal'); xlim(ax1,[0 Factory_Length]); ylim(ax1,[0 Factory_Width]); zlim(ax1,[0 Factory_Height+1]);
view(ax1,35,25); camlight(ax1,'headlight'); material(ax1,'dull');
xlabel(ax1,'Factory X Position (m)'); ylabel(ax1,'Factory Y Position (m)'); zlabel(ax1,'Factory Z Position (m)');
title(ax1,['3D Factory Layout: ' flowText]);
styleFigure(fig1);
savePlot(fig1,plotDir,'Group1_Plot01_3D_Factory_Layout',P_DPI);
P_FlowSeq = zeros(N,1);
for k = 1:N, P_FlowSeq(S12_Order(k)) = k; end
T01 = table(Asset_ID,Equipment,Xp,Yp,Zp,FactoryLayout.Rotation_deg,P_FlowSeq, ...
    'VariableNames',{'Asset_ID','Equipment','X_Position_m','Y_Position_m','Z_Position_m','Rotation_deg','Flow_Sequence'});
writetable(T01,xlsFile,'Sheet','Plot01_Layout');

% ---- Plot 2 : Equipment Dimensions ----
f = barPlot('Plot 2 - Equipment Dimensions',Asset_ID,[Length Width Height],'Asset ID','Dimension (m)', ...
            'Equipment Dimension Comparison','%.1f',P_DPI,struct('Legend',{{'Length','Width','Height'}}));
savePlot(f,plotDir,'Group1_Plot02_Equipment_Dimensions',P_DPI);
writetable(table(Asset_ID,Equipment,Length,Width,Height),xlsFile,'Sheet','Plot02_Dimensions');

% ---- Plot 3 : Equipment Weight ----
f = barPlot('Plot 3 - Equipment Weight',Asset_ID,Weight_kg,'Asset ID','Weight (kg)', ...
            'Equipment Weight Distribution','%.0f',P_DPI);
savePlot(f,plotDir,'Group1_Plot03_Equipment_Weight',P_DPI);
writetable(table(Asset_ID,Equipment,Weight_kg),xlsFile,'Sheet','Plot03_Weight');

%% ===================== GROUP 2 — EQUIPMENT CHARACTERISTICS =====================

% ---- Plot 4 : Power Consumption ----
f = barPlot('Plot 4 - Power Consumption',Asset_ID,Power_kW,'Asset ID','Power (kW)', ...
            'Equipment Power Consumption','%.0f',P_DPI);
savePlot(f,plotDir,'Group2_Plot04_Power_Consumption',P_DPI);
writetable(table(Asset_ID,Equipment,Power_kW),xlsFile,'Sheet','Plot04_Power');

% ---- Plot 5 : Capacity ----
f = barPlot('Plot 5 - Capacity',Asset_ID,Capacity,'Asset ID','Capacity (units)', ...
            'Equipment Capacity Comparison','%.0f',P_DPI);
savePlot(f,plotDir,'Group2_Plot05_Capacity',P_DPI);
writetable(table(Asset_ID,Equipment,Capacity),xlsFile,'Sheet','Plot05_Capacity');

% ---- Plot 6 : Speed (units differ per asset -> log axis, unit printed with the value) ----
spLab = cell(N,1);
for i = 1:N, spLab{i} = sprintf('%g %s',Speed(i),Speed_Unit{i}); end
f = barPlot('Plot 6 - Speed',Asset_ID,Speed,'Asset ID','Speed (unit shown on bar, log scale)', ...
            'Equipment Speed Comparison','%g',P_DPI,struct('Labels',{spLab},'Log',true));
savePlot(f,plotDir,'Group2_Plot06_Speed',P_DPI);
writetable(table(Asset_ID,Equipment,Speed,Speed_Unit),xlsFile,'Sheet','Plot06_Speed');

% ---- Plot 7 : Cycle Time ----
f = barPlot('Plot 7 - Cycle Time',Asset_ID,Cycle_Time_s,'Asset ID','Cycle Time (s)', ...
            'Equipment Cycle Time Analysis','%.0f',P_DPI);
savePlot(f,plotDir,'Group2_Plot07_Cycle_Time',P_DPI);
writetable(table(Asset_ID,Equipment,Cycle_Time_s),xlsFile,'Sheet','Plot07_CycleTime');

%% ===================== GROUP 3 — AAS / DIGITAL TWIN =====================

% ---- Plot 13 : AAS Integration (per asset, STEP 9) ----
P_Integ = double(Integrated(:))*100;
f = barPlot('Plot 13 - AAS Integration',Asset_ID,P_Integ,'Asset ID','AAS Integration Success (%)', ...
            sprintf('AAS Integration Performance (overall = %.2f %%)',AAS_Integration_Success),'%.0f',P_DPI);
savePlot(f,plotDir,'Group3_Plot13_AAS_Integration',P_DPI);
writetable(table(Asset_ID,Equipment,P_Integ,Status,'VariableNames',{'Asset_ID','Equipment','Integration_Success_pct','Status'}), ...
           xlsFile,'Sheet','Plot13_AAS_Integration');

% ---- Plot 14 : AAS Information Completeness ----
P_Req = {'Asset ID','Dimensions','Weight','Power','Capacity','Speed','Cycle Time','Status','Location','Capability'};
P_Avail = false(N,numel(P_Req));
for i = 1:N
    a = Twins(find(strcmp({Twins.Asset_ID},Asset_ID{i}),1)).AAS;
    P_Avail(i,:) = [ aasHas(a,'Identification',{'Asset_ID'}), ...
                     aasHas(a,'Technical_Data',{'Length','Width','Height'}), ...
                     aasHas(a,'Technical_Data',{'Weight_kg'}), ...
                     aasHas(a,'Technical_Data',{'Power_kW'}), ...
                     aasHas(a,'Technical_Data',{'Capacity'}), ...
                     aasHas(a,'Technical_Data',{'Speed'}), ...
                     aasHas(a,'Production_Data',{'Cycle_Time_s'}), ...
                     aasHas(a,'Operational_Data',{'Machine_State'}), ...
                     aasHas(a,'Technical_Data',{'Position_X','Position_Y','Position_Z'}) || aasHas(a,'Identification',{'Location'}), ...
                     aasHas(a,'Identification',{'Asset_Type'}) ];
end
P_Compl = sum(P_Avail,2)/numel(P_Req)*100;
f = barPlot('Plot 14 - AAS Information Completeness',Asset_ID,P_Compl,'Asset ID','Information Completeness (%)', ...
            'AAS Information Completeness','%.0f',P_DPI);
savePlot(f,plotDir,'Group3_Plot14_AAS_Information_Completeness',P_DPI);
T14 = array2table(double(P_Avail),'VariableNames',strcat('Has_',strrep(P_Req,' ','_')));
T14 = [table(Asset_ID,Equipment),T14,table(P_Compl,'VariableNames',{'Completeness_pct'})];
writetable(T14,xlsFile,'Sheet','Plot14_AAS_Completeness');
fprintf('AAS information completeness : mean %.2f %%  (missing: %s)\n',mean(P_Compl), ...
        strjoin(P_Req(~all(P_Avail,1)),', '));

%% ===================== GROUP 4 — PROCESS SIMULATION =====================

% ---- Plot 8 : Process Time ----
P_Proc = strrep(Production_Process(:),'_',' ');
f = barPlot('Plot 8 - Process Time',P_Proc,Production_Cycle_Time(:),'Process','Process Time (s)', ...
            'Production Process Time Analysis','%.0f',P_DPI,struct('Rot',20));
savePlot(f,plotDir,'Group4_Plot08_Process_Time',P_DPI);
writetable(table((1:N)',P_Proc,Production_Cycle_Time(:),'VariableNames',{'Sequence','Process','Process_Time_s'}),xlsFile,'Sheet','Plot08_ProcessTime');

% ---- Plot 9 : Machine Utilization ----
f = barPlot('Plot 9 - Machine Utilization',Asset_ID,S13_Util,'Asset ID','Machine Utilization (%)', ...
            sprintf('Machine Utilization Analysis (average = %.2f %%)',mean(S13_Util)),'%.2f',P_DPI);
savePlot(f,plotDir,'Group4_Plot09_Machine_Utilization',P_DPI);
writetable(table(Asset_ID,Equipment,S12_OpA,S13_IdleTime,S13_Util,'VariableNames', ...
    {'Asset_ID','Equipment','Working_Time_s','Idle_Time_s','Utilization_pct'}),xlsFile,'Sheet','Plot09_Utilization');

% ---- Plot 10 : Production Throughput (scenarios available from the simulation) ----
P_Scen = {'Sequential (STEP 4)';'Simulated Line';'Theoretical Line'};
P_Thr  = [S12_TheoSeq; S14_Throughput; S12_TheoLine];
f = barPlot('Plot 10 - Production Throughput',P_Scen,P_Thr,'Scenario','Throughput (units/hour)', ...
            'Production Throughput Comparison','%.2f',P_DPI);
savePlot(f,plotDir,'Group4_Plot10_Throughput',P_DPI);
writetable(table(P_Scen,P_Thr,'VariableNames',{'Scenario','Throughput_units_per_hour'}),xlsFile,'Sheet','Plot10_Throughput');

% ---- Plot 11 : Production Cycle Time ----
P_Cyc = [S12_TotalCT; S14_CycleTime; S12_BN_CT];
f = barPlot('Plot 11 - Production Cycle Time',P_Scen,P_Cyc,'Scenario','Cycle Time (s/unit)', ...
            'Production Cycle Time Comparison','%.2f',P_DPI);
savePlot(f,plotDir,'Group4_Plot11_Production_Cycle_Time',P_DPI);
writetable(table(P_Scen,P_Cyc,'VariableNames',{'Scenario','Cycle_Time_s_per_unit'}),xlsFile,'Sheet','Plot11_CycleTime');

% ---- Plot 12 : Bottleneck Analysis  (Bottleneck Rate = Process time / Total process time x 100) ----
P_BN = Production_Cycle_Time(:)/sum(Production_Cycle_Time)*100;
f = barPlot('Plot 12 - Bottleneck Analysis',P_Proc,P_BN,'Process','Bottleneck Rate (%)', ...
            'Process Bottleneck Analysis','%.2f',P_DPI,struct('Rot',20));
savePlot(f,plotDir,'Group4_Plot12_Bottleneck_Analysis',P_DPI);
writetable(table((1:N)',P_Proc,Production_Cycle_Time(:),P_BN,'VariableNames',{'Sequence','Process','Process_Time_s','Bottleneck_Rate_pct'}), ...
           xlsFile,'Sheet','Plot12_Bottleneck');

%% ===================== GROUP 5 — OVERALL EVALUATION =====================

% ---- measured values for the dashboard ----
% Rendering performance : frames per second while the 3D factory (Plot 1) is rotated
figFPS = figure('Color','w','Name','FPS measurement','NumberTitle','off');
axF = axes('Parent',figFPS); hold(axF,'on');
for i = 1:N
    patch(axF,'Faces',Models{i}.F,'Vertices',Models{i}.V,'FaceColor',typeColor(Asset_ID{i}), ...
          'EdgeColor','none','FaceLighting','gouraud');
end
axis(axF,'equal'); view(axF,35,25); camlight(axF,'headlight'); drawnow;
nF = 36; tR = tic;
for k = 1:nF, view(axF,35+10*k,25); drawnow; end
P_FPS = nF/toc(tR);
close(figFPS);
% Model loading time : read the 7 STL models + combined factory model
tL = tic;
for i = 1:N, readSTLvertices(fullfile(outFolder,sprintf('%s_%s.stl',Asset_ID{i},Equipment{i}))); end
P_Load = toc(tL);
P_SimTime = S12_ExecTime;                       % measured in STEP 12

% ---- Plot 15 : Digital Twin Performance Dashboard (normalised score, actual value printed) ----
P_Name = {'3D Geometric Accuracy';'AAS Integration Success';'Data Synchronization Accuracy';'Rendering Performance'; ...
          'Model Loading Time';'Simulation Execution Time';'Production Cycle Time';'Machine Utilization'; ...
          'Production Throughput';'Idle Time';'Bottleneck Rate';'Overall Production Efficiency'};
P_Val  = [OverallAccuracy; AAS_Integration_Success; S15_Overall; P_FPS; P_Load; P_SimTime; S14_CycleTime; ...
          mean(S13_Util); S14_Throughput; S14_IdlePct; S14_BottleneckRate; S14_Efficiency];
P_Unit = {'%';'%';'%';'FPS';'s';'s';'s/unit';'%';'units/hr';'%';'%';'%'};
P_Norm = [OverallAccuracy; AAS_Integration_Success; S15_Overall; min(P_FPS/P_Target_FPS,1)*100; ...
          min(P_Target_Load_s/max(P_Load,eps),1)*100; min(P_Target_Sim_s/max(P_SimTime,eps),1)*100; ...
          S12_BN_CT/S14_CycleTime*100; mean(S13_Util); S14_Throughput/S12_TheoLine*100; S14_IdlePct; ...
          S14_BottleneckRate; S14_Efficiency];

fig15 = newPlotFigure('Plot 15 - Digital Twin Performance Dashboard',P_DPI);
ax15  = axes('Parent',fig15);
bh15 = barh(ax15,1:numel(P_Name),P_Norm,0.7,'FaceColor','flat');
bh15.CData = distinctColors(numel(P_Name));
set(ax15,'YTick',1:numel(P_Name),'YTickLabel',P_Name,'YDir','reverse','TickLabelInterpreter','none');
for k = 1:numel(P_Name)
    text(ax15,P_Norm(k)+1,k,sprintf('%.2f %s',P_Val(k),P_Unit{k}),'HorizontalAlignment','left','VerticalAlignment','middle');
end
xlim(ax15,[0 140]); ylim(ax15,[0.4 numel(P_Name)+0.6]);
xlabel(ax15,'Normalized Score (%)'); ylabel(ax15,'Metric');
title(ax15,'Digital Twin Performance Dashboard');
styleFigure(fig15);
savePlot(fig15,plotDir,'Group5_Plot15_Digital_Twin_Performance_Dashboard',P_DPI);
writetable(table(P_Name,P_Val,P_Unit,P_Norm,'VariableNames',{'Metric','Value','Unit','Normalized_Score_pct'}),xlsFile,'Sheet','Plot15_Dashboard');

fprintf('\n------------------------------------------------------------\n');
fprintf('DIGITAL TWIN PERFORMANCE DASHBOARD\n');
fprintf('------------------------------------------------------------\n');
for k = 1:numel(P_Name), fprintf('%-32s %12.4f %s\n',P_Name{k},P_Val(k),P_Unit{k}); end
fprintf('------------------------------------------------------------\n');
fprintf('Plots saved (%d dpi) in : %s\n',P_DPI,fullfile(pwd,plotDir));
fprintf('Tables saved in         : %s\n',fullfile(pwd,xlsFile));
fprintf('\nSTEP 17 COMPLETED SUCCESSFULLY.\n');


%% ====================== LOCAL FUNCTIONS (must stay at END of file) ======================

function M = buildConveyor(L,W,H)
    M = struct('V',[],'F',[]);
    % belt frame
    M = addPart(M,mkBox([-L/2 L/2],[-W/2 W/2],[H-0.2 H-0.1]));
    % 4 legs
    for sx = [-1 1]
        for sy = [-1 1]
            M = addPart(M,mkBox(sx*(L/2-[0 0.1]),sy*(W/2-[0 0.1]),[0 H-0.2]));
        end
    end
    % rollers (cylinders along Y)
    xs = linspace(-L/2+0.25, L/2-0.25, floor(L/0.5));
    for x = xs
        M = addPart(M,mkCyl([x 0 H-0.05],0.05,W-0.1,'y'));
    end
end

function M = buildCNC(L,W,H)
    M = struct('V',[],'F',[]);
    M = addPart(M,mkBox([-L/2 L/2],[-W/2 W/2],[0 1.0]));                 % base
    M = addPart(M,mkBox([-L/2 -L/2+0.8],[-W/2 W/2],[1.0 H]));            % column
    M = addPart(M,mkBox([-L/2 L/2-1.0],[-W/2 W/2],[H-0.5 H]));           % top beam
    M = addPart(M,mkCyl([0 0 (1.2+H-0.5)/2],0.15,(H-0.5)-1.2,'z'));      % spindle
    M = addPart(M,mkBox([-1 1],[-0.8 0.8],[1.0 1.15]));                  % work table
    M = addPart(M,mkBox([L/2-1.0 L/2],[W/2-0.8 W/2],[1.0 2.0]));         % control panel
end

function M = buildDrill(L,W,H)
    M = struct('V',[],'F',[]);
    M = addPart(M,mkBox([-L/2 L/2],[-W/2 W/2],[0 0.5]));                 % base
    M = addPart(M,mkBox([-L/2+0.5 -L/2+1.0],[-0.25 0.25],[0.5 2.0]));    % column
    M = addPart(M,mkBox([-L/2+0.5 0.5],[-0.3 0.3],[1.8 H]));             % drill head
    M = addPart(M,mkCyl([0 0 1.4],0.08,0.8,'z'));                        % spindle
    M = addPart(M,mkCyl([0 0 0.95],0.12,0.1,'z'));                       % chuck
    M = addPart(M,mkBox([-0.6 0.6],[-0.6 0.6],[0.5 0.7]));               % work table
end

function M = buildRobot(L,W,H)
    M = struct('V',[],'F',[]);
    M = addPart(M,mkBox([-L/2 L/2],[-W/2 W/2],[0 0.1]));                 % base plate (full footprint)
    M = addPart(M,mkCyl([0 0 0.3],0.5,0.4,'z'));                         % pedestal   (z 0.1-0.5)
    M = addPart(M,mkBox([-0.1 0.1],[-0.1 0.1],[0.5 H-0.15]));            % arm 1 (vertical)
    M = addPart(M,mkCyl([0 0 H-0.15],0.15,0.4,'y'));                     % joint 2 (shoulder)
    M = addPart(M,mkBox([0 0.8],[-0.1 0.1],[H-0.25 H-0.05]));            % arm 2 (horizontal)
    M = addPart(M,mkCyl([0.8 0 H-0.15],0.10,0.4,'y'));                   % joint 3 (elbow)
    M = addPart(M,mkBox([0.7 0.9],[-0.15 0.15],[H-0.9 H-0.25]));         % wrist / gripper
end

function M = buildInspection(L,W,H)
    M = struct('V',[],'F',[]);
    M = addPart(M,mkBox([-L/2 L/2],[-W/2 W/2],[0.7 0.8]));               % table top
    for sx = [-1 1]
        for sy = [-1 1]
            M = addPart(M,mkBox(sx*(L/2-[0 0.1]),sy*(W/2-[0 0.1]),[0 0.7]));  % legs
        end
    end
    M = addPart(M,mkBox([-0.05 0.05],[-W/2 -W/2+0.1],[0.8 H]));          % gantry post 1
    M = addPart(M,mkBox([-0.05 0.05],[W/2-0.1 W/2],[0.8 H]));            % gantry post 2
    M = addPart(M,mkBox([-0.05 0.05],[-W/2 W/2],[H-0.1 H]));             % gantry beam
    M = addPart(M,mkBox([-0.15 0.15],[-0.15 0.15],[H-0.35 H-0.1]));      % camera
end

function M = buildWorkstation(L,W,H)
    M = struct('V',[],'F',[]);
    M = addPart(M,mkBox([-L/2 L/2],[-W/2 W/2],[0.8 0.95]));              % table top
    for sx = [-1 1]
        for sy = [-1 1]
            M = addPart(M,mkBox(sx*(L/2-[0 0.1]),sy*(W/2-[0 0.1]),[0 0.8]));  % legs
        end
    end
    M = addPart(M,mkBox([-L/2 L/2],[W/2-0.1 W/2],[0.95 H]));             % back panel
    M = addPart(M,mkBox([-0.3 0.3],[-0.3 0.3],[0.95 1.25]));             % assembly fixture
end

%% ---------- Primitive: box from [min max] ranges ----------
function P = mkBox(xr,yr,zr)
    x0=min(xr); x1=max(xr); y0=min(yr); y1=max(yr); z0=min(zr); z1=max(zr);
    P.V = [x0 y0 z0; x1 y0 z0; x1 y1 z0; x0 y1 z0; ...
           x0 y0 z1; x1 y0 z1; x1 y1 z1; x0 y1 z1];
    P.F = [1 3 2; 1 4 3;   % bottom
           5 6 7; 5 7 8;   % top
           1 2 6; 1 6 5;   % front
           4 8 7; 4 7 3;   % back
           1 5 8; 1 8 4;   % left
           2 3 7; 2 7 6];  % right
end

%% ---------- Primitive: cylinder (centre c, radius r, length len, axis 'x'|'y'|'z') ----------
function P = mkCyl(c,r,len,ax)
    n = 24;
    t = linspace(0,2*pi,n+1); t(end) = [];
    ring = [r*cos(t') r*sin(t')];
    V = [ring -len/2*ones(n,1); ring len/2*ones(n,1); 0 0 -len/2; 0 0 len/2];
    F = zeros(4*n,3);
    for i = 1:n
        j = mod(i,n)+1;
        F(i,:)     = [i j j+n];          % side tri 1
        F(n+i,:)   = [i j+n i+n];        % side tri 2
        F(2*n+i,:) = [2*n+1 j i];        % bottom cap
        F(3*n+i,:) = [2*n+2 i+n j+n];    % top cap
    end
    switch ax            % cyclic permutations keep outward orientation
        case 'x', V = V(:,[3 1 2]);
        case 'y', V = V(:,[2 3 1]);
        otherwise % 'z' unchanged
    end
    P.V = V + c(:)'; P.F = F;
end

%% ---------- Merge two meshes ----------
function M = addPart(M,P)
    off = size(M.V,1);
    M.V = [M.V; P.V];
    M.F = [M.F; P.F + off];
end

%% ---------- ASCII STL writer ----------
function writeSTL(fname,solidName,V,F)
    fid = fopen(fname,'w');
    if fid < 0, error('Cannot open file: %s',fname); end
    fprintf(fid,'solid %s\n',solidName);
    for k = 1:size(F,1)
        p1 = V(F(k,1),:); p2 = V(F(k,2),:); p3 = V(F(k,3),:);
        n = cross(p2-p1,p3-p1);
        nn = norm(n); if nn > 0, n = n/nn; end
        fprintf(fid,' facet normal %e %e %e\n',n);
        fprintf(fid,'  outer loop\n');
        fprintf(fid,'   vertex %e %e %e\n',p1);
        fprintf(fid,'   vertex %e %e %e\n',p2);
        fprintf(fid,'   vertex %e %e %e\n',p3);
        fprintf(fid,'  endloop\n endfacet\n');
    end
    fprintf(fid,'endsolid %s\n',solidName);
    fclose(fid);
end


function V = readSTLvertices(fname)
% Read all vertices from an ASCII STL file -> M x 3 array
    txt = fileread(fname);
    tok = regexp(txt,'vertex\s+(\S+)\s+(\S+)\s+(\S+)','tokens');
    V = zeros(numel(tok),3);
    for k = 1:numel(tok)
        V(k,:) = [str2double(tok{k}{1}) str2double(tok{k}{2}) str2double(tok{k}{3})];
    end
end

%% ---------- Unit lookup for AAS properties ----------
function u = aasUnit(name)
    switch name
        case {'Length','Width','Height'},                    u = 'm';
        case 'Power_kW',                                     u = 'kW';
        case {'Capacity','Production_Count','Defect_Count','Good_Count'}, u = 'units';
        case 'Temperature_C',                                u = 'degC';
        case {'Operating_Time_h','Idle_Time_h'},             u = 'h';
        case {'Utilization_pct','Defect_Rate_pct'},          u = '%';
        case 'Cycle_Time_s',                                 u = 's';
        case {'Throughput_units_per_hr','Theoretical_Throughput_per_hr'}, u = 'units/h';
        otherwise,                                           u = '';
    end
end

%% ====================== STEP 8 FUNCTIONS ======================

function s = tableRowToStruct(T,i,startCol)
% Convert row i of a table (from column startCol) into a struct
    s = struct();
    vars = T.Properties.VariableNames;
    for v = startCol:numel(vars)
        col = T.(vars{v});
        if iscell(col), s.(vars{v}) = col{i}; else, s.(vars{v}) = col(i); end
    end
end

function C = aasSubmodelCell(sub)
% Struct -> {Property, Value, Unit} cell array (for Excel sheets)
    fn = fieldnames(sub);
    C = {};
    for k = 1:numel(fn)
        if strcmp(fn{k},'Speed_Unit'), continue; end
        u = aasUnit(fn{k});
        if strcmp(fn{k},'Speed') && isfield(sub,'Speed_Unit'), u = sub.Speed_Unit; end
        C(end+1,:) = {fn{k},sub.(fn{k}),u}; %#ok<AGROW>
    end
end

function ty = twinTypeName(id)
    switch id
        case 'M001',           ty = 'CNC';
        case 'M002',           ty = 'Drill';
        case 'R001',           ty = 'Robot';
        case {'C001','C002'},  ty = 'Conveyor';
        case 'I001',           ty = 'Inspection';
        case 'W001',           ty = 'Workstation';
        otherwise,             ty = 'Asset';
    end
end

function S = simulateTwin(CT,Offs,Pace,Pwr,Tamb,Rise,tau,t)
% Simple behavioural model of one asset:
%  - machine is busy for CT seconds in every Pace seconds (after its start offset)
%  - temperature follows a first-order thermal response to the heat input
%  - Count = finished units, Energy = power drawn while processing
    dt   = t(2) - t(1);
    ph   = mod(t - Offs,Pace);
    busy = (t >= Offs) & (ph < CT);

    Temp = zeros(size(t)); Temp(1) = Tamb;
    a = 1 - exp(-dt/tau);
    for k = 1:numel(t)-1
        Tss = Tamb + Rise*Pwr*busy(k);
        Temp(k+1) = Temp(k) + a*(Tss - Temp(k));
    end

    S.t      = t;
    S.Busy   = busy;
    S.Temp   = Temp;
    S.Count  = max(0,floor((t - Offs - CT)/Pace) + 1);
    S.Energy_kWh = cumsum(Pwr*double(busy)*dt)/3600;
end

function str = valueToStr(v)
    if ischar(v), str = v; else, str = sprintf('%.4g',v); end
end

function drawTwinFigure(tw,pngFile)
% Per-twin dashboard (saved as PNG, figure not shown)
    fig = figure('Name',tw.Name,'NumberTitle','off','Visible','off','Position',[100 80 1250 720]);

    % 1) 3D geometry
    subplot(2,2,1);
    V = tw.Geometry.V - tw.Position;
    patch('Faces',tw.Geometry.F,'Vertices',V,'FaceColor',[0.25 0.55 0.85], ...
          'EdgeColor','none','FaceLighting','gouraud');
    axis equal; grid on; view(35,25); camlight headlight; material dull;
    xlabel('X (m)'); ylabel('Y (m)'); zlabel('Z (m)');
    title(sprintf('3D Geometry - %s (%s)',tw.Label,tw.Asset_ID));

    % 2) AAS information
    subplot(2,2,2);
    xlim([0 1]); ylim([0 1]); axis off;
    id = tw.AAS.Identification; te = tw.AAS.Technical_Data;
    op = tw.AAS.Operational_Data; pr = tw.AAS.Production_Data;
    L = { 'AAS - IDENTIFICATION'
          sprintf('  Asset ID      : %s',id.Asset_ID)
          sprintf('  Asset Name    : %s',id.Asset_Name)
          sprintf('  Manufacturer  : %s',id.Manufacturer)
          sprintf('  Model         : %s',id.Model)
          ' '
          'TECHNICAL DATA'
          sprintf('  Size (LxWxH)  : %.2f x %.2f x %.2f m',te.Length,te.Width,te.Height)
          sprintf('  Power         : %.1f kW',te.Power_kW)
          sprintf('  Capacity      : %d units',te.Capacity)
          sprintf('  Speed         : %g %s',te.Speed,te.Speed_Unit)
          ' '
          'OPERATIONAL DATA'
          sprintf('  Machine State : %s',op.Machine_State)
          sprintf('  Temperature   : %.1f degC',op.Temperature_C)
          sprintf('  Operating Time: %.2f h',op.Operating_Time_h)
          sprintf('  Idle Time     : %.2f h',op.Idle_Time_h)
          ' '
          'PRODUCTION DATA'
          sprintf('  Cycle Time    : %g s',pr.Cycle_Time_s)
          sprintf('  Prod. Count   : %d units',pr.Production_Count)
          sprintf('  Throughput    : %.2f units/h',pr.Throughput_units_per_hr)
          sprintf('  Defect Count  : %d units',pr.Defect_Count) };
    text(0,1,strjoin(L,newline),'VerticalAlignment','top','FontName','FixedWidth','FontSize',9,'Interpreter','none');
    title(tw.Name);

    % 3) temperature
    subplot(2,2,3);
    plot(tw.Sim.t,tw.Sim.Temp,'LineWidth',1.5); grid on;
    xlabel('Time (s)'); ylabel('Temperature (degC)'); title('Digital Twin Temperature');

    % 4) production count + energy
    subplot(2,2,4);
    yyaxis left;  plot(tw.Sim.t,tw.Sim.Count,'LineWidth',1.5); ylabel('Units processed');
    yyaxis right; plot(tw.Sim.t,tw.Sim.Energy_kWh,'LineWidth',1.5); ylabel('Energy (kWh)');
    grid on; xlabel('Time (s)'); title('Production Count and Energy');

    saveas(fig,pngFile);
    close(fig);
end

function drawArchitecture(Twins,rootName)
% Tree: Industrial Digital Twin -> Digital Twin -> AAS
    N = numel(Twins);
    figure('Name','Graph 3 - Modular Digital Twin Architecture','NumberTitle','off','Position',[60 80 1500 650]);
    ax = axes; hold(ax,'on');
    xlim(ax,[0.2 N+0.8]); ylim(ax,[0 4.4]); axis(ax,'off');
    cx = mean(1:N);

    rectangle('Position',[cx-1.3 3.6 2.6 0.6],'Curvature',0.2,'FaceColor',[0.80 0.88 1],'LineWidth',1.5);
    text(cx,3.9,rootName,'HorizontalAlignment','center','FontWeight','bold','FontSize',13);

    for i = 1:N
        plot([cx i],[3.6 3.0],'k-','LineWidth',1.2);
        rectangle('Position',[i-0.45 2.3 0.9 0.7],'Curvature',0.2,'FaceColor',[0.85 1 0.85],'LineWidth',1.2);
        text(i,2.65,sprintf('%s\nDigital Twin\n[%s]',Twins(i).Label,Twins(i).Asset_ID), ...
             'HorizontalAlignment','center','FontSize',8,'FontWeight','bold');

        plot([i i],[2.3 1.9],'k-','LineWidth',1.2);
        rectangle('Position',[i-0.45 0.3 0.9 1.6],'Curvature',0.15,'FaceColor',[1 0.93 0.75],'LineWidth',1.2);
        text(i,1.7,'AAS','HorizontalAlignment','center','FontWeight','bold','FontSize',10);
        text(i,1.0,sprintf('Identification\nTechnical Data\nOperational Data\nProduction Data'), ...
             'HorizontalAlignment','center','FontSize',7);
    end
    title('Graph 3: Modular Digital Twin Architecture (asset-wise AAS)');
end

function fig = launchTwinApp(IDT)
% Programmatic MATLAB app (uifigure): select a twin -> AAS tree, 3D model, live plots
    N = numel(IDT.Twins);
    fig = uifigure('Name',[IDT.Name ' - Modular AAS Viewer'],'Position',[40 30 1300 880]);
    g = uigridlayout(fig,[4 3]);
    g.RowHeight   = {75,'1x','1x',200};
    g.ColumnWidth = {340,'1x','1x'};

    h = struct();
    h.DT = IDT; h.T = IDT.Duration_s; h.running = false; h.colors = lines(N);

    left = uigridlayout(g,[2 1]);
    left.Layout.Row = 1; left.Layout.Column = 1; left.Padding = [0 0 0 0];
    h.dd = uidropdown(left);
    h.dd.Items = {IDT.Twins.Name}; h.dd.ItemsData = 1:N; h.dd.Value = 1;
    h.btn = uibutton(left,'Text','Play');

    h.sld = uislider(g);
    h.sld.Limits = [0 h.T]; h.sld.Value = 0; h.sld.MajorTicks = 0:600:h.T; h.sld.MinorTicks = [];
    h.sld.Layout.Row = 1; h.sld.Layout.Column = 2;

    h.lbl = uilabel(g,'Text','','FontSize',13,'FontWeight','bold','WordWrap','on');
    h.lbl.Layout.Row = 1; h.lbl.Layout.Column = 3;

    h.tree = uitree(g);
    h.tree.Layout.Row = [2 3]; h.tree.Layout.Column = 1;

    h.ax3 = uiaxes(g);  h.ax3.Layout.Row = 2; h.ax3.Layout.Column = 2;
    h.axT = uiaxes(g);  h.axT.Layout.Row = 2; h.axT.Layout.Column = 3;
    h.axS = uiaxes(g);  h.axS.Layout.Row = 3; h.axS.Layout.Column = 2;
    h.axC = uiaxes(g);  h.axC.Layout.Row = 3; h.axC.Layout.Column = 3;

    % AAS integration result (Step 9)
    h.lblInt = uilabel(g,'Text','','WordWrap','on','VerticalAlignment','top','FontName','FixedWidth');
    h.lblInt.Layout.Row = 4; h.lblInt.Layout.Column = 1;
    h.axI = uiaxes(g);  h.axI.Layout.Row = 4; h.axI.Layout.Column = [2 3];

    h.dd.ValueChangedFcn    = @(~,~) updateTwin(fig);
    h.btn.ButtonPushedFcn   = @(~,~) playTwin(fig);
    h.sld.ValueChangedFcn   = @(~,~) updateTime(fig);
    h.sld.ValueChangingFcn  = @(~,e) updateTime(fig,e.Value);

    fig.UserData = h;
    updateTwin(fig);
end

function updateTwin(fig)
    h  = fig.UserData;
    i  = h.dd.Value;
    tw = h.DT.Twins(i);
    S  = tw.Sim;

    % ---- AAS tree ----
    delete(h.tree.Children);
    root = uitreenode(h.tree,'Text',['AAS - ' tw.Label]);
    subs = {'Identification','Technical_Data','Operational_Data','Production_Data'};
    for s = 1:numel(subs)
        sn  = uitreenode(root,'Text',strrep(subs{s},'_',' '));
        sub = tw.AAS.(subs{s});
        fn  = fieldnames(sub);
        for k = 1:numel(fn)
            uitreenode(sn,'Text',sprintf('%s: %s',fn{k},valueToStr(sub.(fn{k}))));
        end
        expand(sn);
    end
    expand(root);

    % ---- 3D geometry ----
    cla(h.ax3);
    V = tw.Geometry.V - tw.Position;
    patch(h.ax3,'Faces',tw.Geometry.F,'Vertices',V,'FaceColor',h.colors(i,:), ...
          'EdgeColor','none','FaceLighting','gouraud');
    axis(h.ax3,'equal'); grid(h.ax3,'on'); view(h.ax3,35,25); camlight(h.ax3,'headlight');
    xlabel(h.ax3,'X (m)'); ylabel(h.ax3,'Y (m)'); zlabel(h.ax3,'Z (m)');
    title(h.ax3,sprintf('3D Geometry - %s (%s)',tw.Label,tw.Asset_ID));

    % ---- temperature ----
    cla(h.axT);
    plot(h.axT,S.t,S.Temp,'LineWidth',1.5); hold(h.axT,'on');
    yl = [min(S.Temp)-1, max(S.Temp)+1]; ylim(h.axT,yl);
    h.lnT = plot(h.axT,[0 0],yl,'r--'); hold(h.axT,'off');
    xlabel(h.axT,'Time (s)'); ylabel(h.axT,'Temperature (degC)'); title(h.axT,'Temperature'); grid(h.axT,'on');

    % ---- machine state ----
    cla(h.axS);
    stairs(h.axS,S.t,double(S.Busy),'LineWidth',1.5); hold(h.axS,'on');
    h.lnS = plot(h.axS,[0 0],[-0.1 1.2],'r--'); hold(h.axS,'off');
    ylim(h.axS,[-0.1 1.2]); yticks(h.axS,[0 1]); yticklabels(h.axS,{'Idle','Running'});
    xlabel(h.axS,'Time (s)'); title(h.axS,'Machine State (300 s window)'); grid(h.axS,'on');

    % ---- production count ----
    cla(h.axC);
    plot(h.axC,S.t,S.Count,'LineWidth',1.5); hold(h.axC,'on');
    yc = [0 max(S.Count)+1]; ylim(h.axC,yc);
    h.lnC = plot(h.axC,[0 0],yc,'r--'); hold(h.axC,'off');
    xlabel(h.axC,'Time (s)'); ylabel(h.axC,'Units processed'); title(h.axC,'Cumulative Production Count'); grid(h.axC,'on');

    % ---- AAS integration (Step 9) ----
    if isfield(h.DT,'Integration')
        I = h.DT.Integration; n = numel(I.Asset_ID);
        cla(h.axI);
        b = bar(h.axI,1:n,double(I.Integrated)*100,'FaceColor','flat');
        for kk = 1:n
            if I.Integrated(kk), b.CData(kk,:) = [0.2 0.65 0.3]; else, b.CData(kk,:) = [0.85 0.2 0.2]; end
        end
        hold(h.axI,'on'); plot(h.axI,i,108,'kv','MarkerFaceColor','k'); hold(h.axI,'off');
        xticks(h.axI,1:n); xticklabels(h.axI,I.Asset_ID); ylim(h.axI,[0 120]);
        ylabel(h.axI,'Integrated (%)'); grid(h.axI,'on');
        title(h.axI,sprintf('AAS Integration Success = %.1f %%  (%d / %d assets)',I.Success_pct,I.Count,I.Total));

        kk = find(strcmp(I.Asset_ID,tw.Asset_ID),1);
        pf = {'FAIL','PASS'};
        txt = { 'AAS INTEGRATION CHECK'
                sprintf('Asset ID : %s',tw.Asset_ID)
                sprintf('3D Model : %s',I.Model_File{kk})
                sprintf('AAS      : %s',I.AAS_Name{kk})
                sprintf('Asset ID check : %s',pf{I.Matrix(kk,1)+1})
                sprintf('3D Model check : %s',pf{I.Matrix(kk,2)+1})
                sprintf('AAS check      : %s',pf{I.Matrix(kk,3)+1})
                sprintf('Model-AAS link : %s',pf{I.Matrix(kk,4)+1})
                sprintf('Status  : %s',I.Status{kk})
                sprintf('Overall : %.1f %%',I.Success_pct) };
        if ~isempty(I.Reason{kk}), txt{end+1,1} = ['Reason  : ' I.Reason{kk}]; end
        h.lblInt.Text = txt;
        if I.Integrated(kk), h.lblInt.FontColor = [0 0.4 0]; else, h.lblInt.FontColor = [0.7 0 0]; end
    end

    fig.UserData = h;
    updateTime(fig);
end

function updateTime(fig,tc)
    h  = fig.UserData;
    if nargin < 2, tc = h.sld.Value; end
    tw = h.DT.Twins(h.dd.Value);
    S  = tw.Sim;
    tc  = min(max(round(tc),0),h.T);
    idx = find(S.t >= tc,1);

    set(h.lnT,'XData',[tc tc]); set(h.lnS,'XData',[tc tc]); set(h.lnC,'XData',[tc tc]);
    x0 = max(tc-150,0); xlim(h.axS,[x0 x0+300]);

    if S.Busy(idx), st = 'Running'; h.lbl.FontColor = [0 0.5 0]; else, st = 'Idle'; h.lbl.FontColor = [0.4 0.4 0.4]; end
    h.lbl.Text = sprintf('%s | t = %d s\nState: %s | Temp: %.1f degC\nProduced: %d units | Energy: %.3f kWh', ...
        tw.Label,tc,st,S.Temp(idx),S.Count(idx),S.Energy_kWh(idx));
end

function playTwin(fig)
    h = fig.UserData;
    if h.running
        h.running = false; fig.UserData = h; h.btn.Text = 'Play';
        return;
    end
    h.running = true; fig.UserData = h; h.btn.Text = 'Pause';
    while isvalid(fig)
        h = fig.UserData;
        if ~h.running, break; end
        v = h.sld.Value + 10;
        if v > h.T, v = 0; end
        h.sld.Value = v;
        updateTime(fig);
        drawnow; pause(0.03);
    end
end

function d = stlLocalDims(V,pos,rotDeg)
% Size [L W H] of an STL mesh in the equipment's own frame (undo position + rotation)
    th = deg2rad(rotDeg);
    Rinv = [cos(-th) -sin(-th) 0; sin(-th) cos(-th) 0; 0 0 1];
    Vloc = (Rinv * (V - pos)')';
    d = max(Vloc,[],1) - min(Vloc,[],1);
end

%% ---------- JSON writer (Step 10) ----------
function writeJSONfile(fname,data)
    try
        js = jsonencode(data,'PrettyPrint',true);
    catch
        js = jsonencode(data);
    end
    fid = fopen(fname,'w');
    if fid < 0, error('Cannot open file: %s',fname); end
    fprintf(fid,'%s',js);
    fclose(fid);
end

%% ====================== STEP 11 FUNCTIONS ======================

function c = typeColor(id)
% colour of an asset type (used in MATLAB and Unreal views)
    switch twinTypeName(id)
        case 'Conveyor',   c = [0.20 0.45 0.80];
        case 'CNC',        c = [0.85 0.35 0.20];
        case 'Robot',      c = [0.95 0.65 0.10];
        case 'Drill',      c = [0.55 0.30 0.70];
        case 'Inspection', c = [0.20 0.70 0.50];
        case 'Workstation',c = [0.75 0.75 0.25];
        otherwise,         c = [0.6 0.6 0.6];
    end
end

function [WT,WP] = productWaypoints(Pos,Rot_deg,Len,CT,isConv,v)
% Time-stamped path of one product through all machines (MATLAB frame, sequence order).
% Conveyor : product travels from one end to the other during the cycle time.
% Others   : product stays at the machine centre for the cycle time.
    n = size(Pos,1); WT = zeros(0,1); WP = zeros(0,3); t = 0; prevExit = [];
    for k = 1:n
        th = deg2rad(Rot_deg(k)); dir = [cos(th) sin(th) 0];
        if isConv(k)
            entry = Pos(k,:) - dir*Len(k)/2;  ex = Pos(k,:) + dir*Len(k)/2;
        else
            entry = Pos(k,:);                 ex = Pos(k,:);
        end
        entry(3) = Pos(k,3); ex(3) = Pos(k,3);
        if k > 1, t = t + max(norm(entry - prevExit)/v,0.5); end
        WT(end+1,1) = t;  WP(end+1,:) = entry;    %#ok<AGROW>
        t = t + CT(k);
        WT(end+1,1) = t;  WP(end+1,:) = ex;       %#ok<AGROW>
        prevExit = ex;
    end
end

function F = orientFaces(V,F,Nf)
% Reverse triangles whose winding does not match the Simulink 3D Animation mesh convention
% (the documented cube example has (v2-v1)x(v3-v1) opposite to the outward normal).
% V : n x 3,  F : m x 3 (0-based vertex ids),  Nf : m x 3 outward face normals
    a = V(F(:,1)+1,:); b = V(F(:,2)+1,:); c = V(F(:,3)+1,:);
    s = sum(cross(b-a,c-a,2) .* Nf,2) > 0;
    F(s,[2 3]) = F(s,[3 2]);
end

function a = meshActor(name,V,F,col)
% Actor from a triangle mesh. V,F in MATLAB axes (F 1-based, outward counter-clockwise).
% Flat shading: every triangle gets its own 3 vertices. Vertices are converted to the
% Unreal (Default) axes: (x,y,z) -> (x,-y,z).
    m  = size(F,1);
    p1 = V(F(:,1),:); p2 = V(F(:,2),:); p3 = V(F(:,3),:);
    Nf = cross(p2-p1,p3-p1,2);
    len = sqrt(sum(Nf.^2,2)); len(len == 0) = 1;
    Nf = Nf ./ len;
    Ft = F';  Vt = V(Ft(:),:);
    fy = [1 -1 1];
    Vd = Vt .* fy;   Nd = Nf .* fy;
    Nv = repelem(Nd,3,1);
    F0 = reshape(0:3*m-1,3,[])';
    F0 = orientFaces(Vd,F0,Nd);
    a = sim3d.Actor(ActorName=name);
    createMesh(a,Vd,Nv,F0);
    a.Color = col;  a.TwoSided = true;  a.Mobility = 'Stationary';  a.Shadows = true;
end

function a = flowActor(name,P,col)
% Production flow on the floor: flat strips + arrow heads along path P (n x 3, MATLAB axes)
    V = zeros(0,3); F = zeros(0,3);
    wS = 0.22; hL = 1.0; hW = 0.7;
    for k = 1:size(P,1)-1
        p0 = P(k,:); p1 = P(k+1,:);
        d = p1 - p0; L = norm(d);
        if L < 1e-6, continue; end
        d = d/L; n = [-d(2) d(1) 0];
        b = p1 - d*min(hL,0.4*L);
        base = size(V,1);
        V = [V; p0+n*wS; p0-n*wS; b-n*wS; b+n*wS; b+n*hW; b-n*hW; p1]; %#ok<AGROW>
        F = [F; base+[0 1 2]; base+[0 2 3]; base+[4 5 6]];              %#ok<AGROW>
    end
    V = V .* [1 -1 1];
    F = orientFaces(V,F,repmat([0 0 1],size(F,1),1));
    a = sim3d.Actor(ActorName=name);
    createMesh(a,V,repmat([0 0 1],size(V,1),1),F);
    a.Color = col;  a.TwoSided = true;  a.Mobility = 'Stationary';
end

function makeLabelTexture(file,l1,l2,l3,col)
% Picture (PNG) used as texture of the machine label
    f = figure('Visible','off','Color',col,'Units','pixels','Position',[100 100 640 240], ...
               'InvertHardcopy','off','MenuBar','none');
    ax = axes('Parent',f,'Position',[0 0 1 1]); axis(ax,'off'); xlim(ax,[0 1]); ylim(ax,[0 1]);
    text(ax,0.5,0.76,l1,'Color','w','FontSize',26,'FontWeight','bold','HorizontalAlignment','center','Interpreter','none');
    text(ax,0.5,0.46,l2,'Color',[1 1 0.8],'FontSize',15,'HorizontalAlignment','center','Interpreter','none');
    text(ax,0.5,0.20,l3,'Color',[0.9 0.95 1],'FontSize',14,'HorizontalAlignment','center','Interpreter','none');
    print(f,file,'-dpng','-r96');
    close(f);
end

function a = plateActor(name,c,w,h,texFile,flipV)
% Vertical sign plate (Unreal axes) facing +Y with a texture
    hw = w/2; hh = h/2;
    V = [c(1)-hw c(2) c(3)-hh; c(1)+hw c(2) c(3)-hh; c(1)+hw c(2) c(3)+hh; c(1)-hw c(2) c(3)+hh];
    N = repmat([0 1 0],4,1);
    F = orientFaces(V,[0 1 2; 0 2 3],[0 1 0; 0 1 0]);
    T = [0 0; 1 0; 1 1; 0 1];
    if flipV, T(:,2) = 1 - T(:,2); end
    a = sim3d.Actor(ActorName=name);
    createMesh(a,V,N,F,T,[]);
    a.Texture = texFile;  a.Color = [1 1 1];  a.TwoSided = true;  a.Mobility = 'Stationary';
end

function v = lookAtViewpoint(world,name,cam,target)
% Viewpoint at cam (Unreal axes) looking at target; yaw toward +Y(right), pitch up positive
    d = target - cam;
    yaw   = atan2(d(2),d(1));
    pitch = atan2(d(3),hypot(d(1),d(2)));
    v = createViewpoint(world,Name=name,Translation=cam,Rotation=[0 pitch yaw]);
end

function factoryOutputFcn(world)
% Called every simulation step: moves the products and colours the machine beacons
    ud = world.UserData;
    t  = world.SimulationTime * ud.Speed;                 % factory time (s)

    for k = 1:ud.NProd
        a  = world.Actors.(ud.ProdNames{k});
        tl = t - (k-1)*ud.Pace;
        show = false;
        if tl >= 0
            tl = mod(tl,ud.NProd*ud.Pace);
            if tl <= ud.Tpath
                a.Translation = interp1(ud.WT,ud.WP,tl);
                show = true;
            end
        end
        a.Hidden = ~show;
    end

    for i = 1:numel(ud.BeaconNames)
        isRun = (t >= ud.Off(i)) && (mod(t - ud.Off(i),ud.Pace) < ud.CT(i));
        if isRun ~= world.UserData.BeaconState(i)
            world.UserData.BeaconState(i) = isRun;
            b = world.Actors.(ud.BeaconNames{i});
            if isRun, b.Color = [0 1 0.2]; else, b.Color = [0.6 0.1 0.1]; end
        end
    end
end

%% ====================== STEP 17 FUNCTIONS (plots) ======================

function fig = newPlotFigure(figName,dpi)
% New separate, large window. Width is limited so that (width in inches x dpi) stays below 16000 pixels.
    sz  = get(0,'ScreenSize');
    spi = get(0,'ScreenPixelsPerInch');
    w   = min(sz(3)-40,floor(15500*spi/dpi));
    h   = min(sz(4)-100,round(w*0.58));
    fig = figure('Name',figName,'NumberTitle','off','Color','w','Units','pixels','Position',[20 50 w h]);
end

function styleFigure(fig)
% Times New Roman, bold, size 20, no grid (applied to axes, labels, titles, legends, text)
    h = findall(fig,'-property','FontName');   set(h,'FontName','Times New Roman');
    h = findall(fig,'-property','FontWeight'); set(h,'FontWeight','bold');
    h = findall(fig,'-property','FontSize');   set(h,'FontSize',20);
    ax = findall(fig,'Type','axes');
    for a = ax(:)'
        grid(a,'off');
        set(a,'LineWidth',1.5,'Box','on');
        try, set(a,'TitleFontSizeMultiplier',1,'LabelFontSizeMultiplier',1); catch, end %#ok<NOCOM>
    end
end

function savePlot(fig,folder,name,dpi)
% Save the window as PNG with the requested dpi (same size as on screen)
    drawnow;
    set(fig,'PaperPositionMode','auto','InvertHardcopy','off');
    file = fullfile(folder,[name '.png']);
    try
        print(fig,file,'-dpng',sprintf('-r%d',dpi));
    catch
        print(fig,file,'-dpng','-painters',sprintf('-r%d',dpi));
    end
    fprintf('Saved (%d dpi) : %s\n',dpi,file);
end

function fig = barPlot(figName,xLab,vals,xl,yl,ttl,fmt,dpi,opt)
% Bar / grouped bar plot with the value written on top of every bar.
% opt fields (optional): Legend (cell), Labels (cell, same size as vals), Log (true/false),
%                        Rot (tick rotation, deg), Colors (n x 3, single series only)
    if nargin < 9, opt = struct(); end
    fig = newPlotFigure(figName,dpi);
    ax  = axes('Parent',fig);
    n   = size(vals,1);
    b   = bar(ax,1:n,vals,'grouped');
    if size(vals,2) == 1                      % single series: every bar gets its own colour
        b.FaceColor = 'flat';
        if isfield(opt,'Colors'), b.CData = opt.Colors; else, b.CData = distinctColors(n); end
    else                                      % grouped: one colour per series
        sc = distinctColors(size(vals,2));
        for k = 1:numel(b), b(k).FaceColor = sc(k,:); end
    end
    set(ax,'XTick',1:n,'XTickLabel',xLab,'TickLabelInterpreter','none');
    if isfield(opt,'Rot'), xtickangle(ax,opt.Rot); end
    isLog = isfield(opt,'Log') && opt.Log;
    if isLog, set(ax,'YScale','log'); end
    xlabel(ax,xl); ylabel(ax,yl); title(ax,ttl);
    xlim(ax,[0.4 n+0.6]);
    ymax = 0;
    for k = 1:numel(b)
        x = b(k).XEndPoints(:);  y = b(k).YEndPoints(:);
        if isfield(opt,'Labels')
            lab = opt.Labels(:,k);
        else
            lab = arrayfun(@(q) sprintf(fmt,q),vals(:,k),'UniformOutput',false);
        end
        text(ax,x,y,lab,'HorizontalAlignment','center','VerticalAlignment','bottom');
        ymax = max(ymax,max(y));
    end
    if isLog
        ylim(ax,[0.5 ymax*5]);
    else
        ylim(ax,[0 ymax*1.2]);
    end
    if isfield(opt,'Legend'), legend(ax,opt.Legend,'Location','northeast','Box','off'); end
    styleFigure(fig);
end

function ok = aasHas(aas,sub,fields)
% true when the AAS has the submodel and all listed properties with a non-empty value
    ok = isfield(aas,sub) && all(isfield(aas.(sub),fields));
    if ok
        for k = 1:numel(fields)
            v = aas.(sub).(fields{k});
            if isempty(v) || (isnumeric(v) && any(isnan(v))), ok = false; end
        end
    end
end

function c = distinctColors(n)
% n clearly different colours
    if n <= 7, c = lines(n); else, c = hsv(n)*0.85; end
end