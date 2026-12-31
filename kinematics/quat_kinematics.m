%% Quaternion Kinematics Script
%Calculates time derivative based off of body to inertial quaternion

%Q_IB = Body to Inertial Quaternion (4x1)
%Omega_B = Body Angular Velocity (roll, pitch, yaw rates) (3x1)

function Qdot_IB = quat_kinematics(Q_IB,omega_B)

    %Extract Scalar Quantities from Vectors
    q = Q_IB(:);
  
    Qdot_IB = 0.5.*[-q(2), -q(3), -q(4); 
                    q(1), -q(4), q(3);
                    q(4), q(1), -q(2);
                    -q(3), q(2), q(1)] * omega_B;


end 

