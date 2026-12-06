%% Electron Rocket Mass Properties 
%Body Frame: +X Pointing Forward towards nose. All dimensions in this
%script taken from origin of Body Frame


params = electron_parameters();

function massProps = mass_properties(params)
    
    mass = params.vehicle.InitialMass;

    cg = [params.vehicle.length/2;0;0];

    Ixx = params.vehicle.InitialMass*((params.vehicle.radius^2)/2);

    I_transverse = params.vehicle.InitialMass.*(((params.vehicle.radius^2)/4)+((params.vehicle.length^2)/12));

    Iyy = I_transverse;

    Izz = I_transverse;

    I = [Ixx Iyy Izz];

    InertiaTensor_CG = diag(I);

    
    massProps = struct('mass', mass, 'cg', cg, 'inertia', InertiaTensor_CG, 'Ixx',  Ixx, 'Iyy', Iyy, 'Izz', Izz);


end
    
