%% Euler to Quaternion Script

%Quaternion Parameters
%Scalar First, Hamilton Quaternion. 3-2-1 rotation. 
%Roll (phi), about body X
%Pitch (theta), about intermediate Y
%Yaw (psi), about inertial Z

%%Convert Euler Rotations to Quaternions, angles in radians

function Q_IB = euler_to_quat(phi,theta,psi)
    
    qx = [cos(phi/2); sin(phi/2);0;0];

    qy = [cos(theta/2);0;sin(theta/2);0];

    qz = [cos(psi/2);0;0;sin(psi/2)];

     % Combined Quaternion
    q_temp = quat_multiply(qz,qy);

    Q_IB = quat_multiply(q_temp,qx);

    % Normalize Quaternion
    Q_IB = Q_IB / norm(Q_IB);
end
