%% Quaternion to DCM Script
%%Converts quaternions into direction cosine matrices

function R_IB = quat_to_dcm(Q_IB)
    
    %Input Quaternion, Q_IB = [q0;q1;q2;q3]

    q = Q_IB(:);

    if norm(q) == 0
        error('Normalized value of quaternion must be nonzero')
    end

    R_IB = [1-2*(q(3)^2+q(4)^2), 2*(q(2)*q(3)-q(1)*q(4)), 2*(q(2)*q(4)+q(1)*q(3));
            2*(q(2)*q(3)+q(1)*q(4)), 1-2*(q(2)^2+q(4)^2), 2*(q(3)*q(4)-q(1)*q(2));
            2*(q(2)*q(4)-q(1)*q(3)), 2*(q(3)*q(4)+q(1)*q(2)), 1-2*(q(2)^2+q(3)^2)];

end