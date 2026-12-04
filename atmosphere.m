%%Atmospheric Density Script
%Atmosphere model based on US Standard Atmosphere Model 1976

function [T,p,rho,alpha] = atmosphere(alt)
    
    % Constants
    

    g = 9.80665;        % Gravity (m/s^2)
    R = 287.05;         % Specific gas constant (J/kg*K)
    L0 = 0.0065;         % Temperature lapse rate (K/m)
    Re= 6356766;        % Radius of Earth
    gamma = 1.4; 

    % Check valid altitude range
    if alt < 0
        error('Altitude must be positive.');
    end

    %Convert Relative Altitude from Earth Surface to Geopotential Altitude

    H = (Re*alt)/(Re+alt);  %m

%% Troposphere, Layer 0 
    if H >= 0 && H <= 11000
       T0   = 288.15;        % Sea-level temperature (K)
       p0   = 101325;        % Sea-level pressure (Pa)
       rho0 = 1.225;         % Sea-level density (kg/m^3)
       L0   = -0.0065;       %K/m

       T = T0 + L0*H;             %Temp, K
       p = p0*(T/T0)^(-g/(R*L0)); %Static Pressure, pa
%% Tropopause, Layer 1, Isothermal
    elseif H > 11000 && H <= 20000
       T1 = 216.65;          %Base Temp
       p1 = 22632;           %Base Static Pressure
       L1 = 0;               %Isothermal layer, no lapse rate
       
       T = T1; 
       p = p1*exp((-g*(H-11000))/(R*T1));
 %% Lower Stratosphere, Layer 2
    elseif H > 20000 && H <= 32000
       T2 = 216.65;         
       p2 = 5474.89; 
       L2 = 0.0010; 
       H2 = 20000;
       
       T = T2 + L2*(H-H2);             %Temp, K
       p = p2*(T/T2)^(-g/(R*L2)); %Static Pressure, pa
  %% Upper Stratosphere, Layer 3
    elseif H > 32000 &&  H <= 47000
        T3 = 228.65; 
        p3 =  868.02; 
        L3  = 0.0028;
        H3 = 32000; 

        T = T3 + L3*(H-H3);             %Temp, K
        p = p3*(T/T3)^(-g/(R*L3)); %Static Pressure, pa
    
   %% Stratopause, Layer 4, Isothermal
    elseif H > 47000 && H <= 51000
         T4 = 270.65;
         p4 = 110.91; 
         L4 = 0; 

         T = T4; 
         p = p4*exp((-g*(H-47000))/(R*T4));

   %% Lower Mesosphere, Layer 5
    elseif H > 51000 && H <= 71000
         T5 = 270.65; 
         p5 = 66.94; 
         L5 = -0.0028; 
         H5 = 51000;
         
         T = T5 + L5*(H-H5);             %Temp, K
         p = p5*(T/T5)^(-g/(R*L5)); %Static Pressure, pa 
   
   %% Upper Mesosphere, Layer 6
    elseif H > 71000
        T6 = 214.65; 
        p6 = 3.9564; 
        L6 = -0.0020; 
        H6 = 71000;

        T = T6 + L6*(H-71000);             %Temp, K
        p = p6*(T/T6)^(-g/(R*L6)); %Static Pressure, pa  
    end 


%% Density and Speed of Sound Calculations
    rho   = p/(R*T);
    alpha = sqrt(gamma*R*T);

end 