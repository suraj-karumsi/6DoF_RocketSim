%% Direction Cosine Matrix (DCM) Script
% Using a 3-2-1 Euler rotation sequence (yaw, pitch, roll)

%% Inputs
% Phi = Roll Angle (rad)
%Theta = Pitch Angle (rad)
%Psi = Yaw Angle (rad)

%% Body to Inertial Rotation Matrix

function R_IB = euler_to_dcm(phi,theta,psi)

    %Standard Rotation Matrix about X,Y,Z

    Rx = rotation_matrix('x', phi)
   
    Ry = rotation_matrix('y', theta);

    Rz = rotation_matrix('z', psi);

    %Create Combined Matrix

    R_IB = Rz*Ry*Rx;

end 

