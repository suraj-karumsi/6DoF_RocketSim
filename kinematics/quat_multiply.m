
%% Hamilton Quaternion Multiplication
% Scalar-first Hamilton convention
% Inputs: p, q (4x1 quaternions)
% Output: r (4x1 quaternion)

function r = quat_multiply(p,q)

    % Validate input dimensions
    if numel(p) ~= 4 || numel(q) ~= 4
        error('Both inputs must contain 4 quaternion components.');
    end

    % Ensure column vectors
    p = p(:);
    q = q(:);

    % Hamilton Quaternion Multiplication
    r = [
        p(1)*q(1) - p(2)*q(2) - p(3)*q(3) - p(4)*q(4);

        p(1)*q(2) + p(2)*q(1) + p(3)*q(4) - p(4)*q(3);

        p(1)*q(3) - p(2)*q(4) + p(3)*q(1) + p(4)*q(2);

        p(1)*q(4) + p(2)*q(3) - p(3)*q(2) + p(4)*q(1)
    ];

end
