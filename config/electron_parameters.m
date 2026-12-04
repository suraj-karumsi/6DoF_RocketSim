
%% Electron Rocket Parameters
%Body Frame: +X Pointing Forward towards nose
%Inertial Frame: +Z points upwards, +X points downrange (into screen), +Y points crossrange (rightwards) 

%All units follow SI system

function params = electron_parameters()
    
    g0 = 9.80665;           %m/s^2 

   %% Electron Launch Vehicle Propertries
   vehicle = struct( ...
        'InitialMass', 13000,...
        'length', 18, ...
        'diameter', 1.2);

   radius = vehicle.diameter/2;
   vehicle.radius = radius;
    
   refArea = (pi()*vehicle.diameter^2)/4;
   vehicle.refArea = refArea; 

%% Electron Stage 1 Properties
    stage1 = struct( ...
        'EngineCount', 9, ...
        'NominalThrust', 190000, ...
        'SpecificImpulse', 311);

    mdot1 = stage1.NominalThrust/(stage1.SpecificImpulse*g0);
    stage1.mdot = mdot1;

%% Electron Stage 2 Properties

    stage2 = struct( ...
        'EngineCount', 1, ...
        'NominalThrust', 25800, ...
        'SpecificImpulse', 343);

    mdot2 = stage2.NominalThrust/(stage2.SpecificImpulse*g0);
    stage2.mdot = mdot2;

    aero = struct( ...
        'cd', 0.5);


    params.vehicle   = vehicle;
    params.stage1   = stage1;
    params.stage2   = stage2; 
    params.aero     = aero;

end 
