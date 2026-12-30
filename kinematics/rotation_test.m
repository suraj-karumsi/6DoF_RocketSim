
%% Quaternion Validation Script
% Tests Euler-to-Quaternion and Quaternion-to-DCM conversions
% Compares quaternion DCM against Euler DCM

clc;
clear;
close all;

%% Test Angles (Degrees)

test_angles = [
    0,   0,   0;
    90,  0,   0;
    0,  90,  0;
    0,   0,  90;
    30, 45,  60;
    180, 0,   0
];

num_tests = size(test_angles,1);

%% Initialize Results

DCM_Error = zeros(num_tests,1);
Quat_Norm = zeros(num_tests,1);
Orthogonality_Error = zeros(num_tests,1);
Determinant = zeros(num_tests,1);

%% Run Tests

for i = 1:num_tests

    % Convert angles to radians
    phi = deg2rad(test_angles(i,1));
    theta = deg2rad(test_angles(i,2));
    psi = deg2rad(test_angles(i,3));

    % Euler to DCM
    R_Euler = euler_to_dcm(phi,theta,psi);

    % Euler to Quaternion
    Q_IB = euler_to_quat(phi,theta,psi);

    % Quaternion to DCM
    R_Quaternion = quat_to_dcm(Q_IB);

    % Calculate Errors
    DCM_Error(i) = norm(R_Euler-R_Quaternion,'fro');

    Quat_Norm(i) = norm(Q_IB);

    Orthogonality_Error(i) = ...
        norm(R_Quaternion'*R_Quaternion-eye(3),'fro');

    Determinant(i) = det(R_Quaternion);

end

%% Display Results

Results = table(test_angles(:,1), ...
                test_angles(:,2), ...
                test_angles(:,3), ...
                DCM_Error, ...
                Quat_Norm, ...
                Orthogonality_Error, ...
                Determinant, ...
                'VariableNames', ...
                {'Roll_deg','Pitch_deg','Yaw_deg', ...
                'DCM_Error','Quat_Norm', ...
                'Orthogonality_Error','Determinant'});

disp(Results);

%% Validation Criteria

tolerance = 1e-12;

assert(all(DCM_Error < tolerance), ...
    'Euler and Quaternion DCMs do not match.');

assert(all(abs(Quat_Norm-1) < tolerance), ...
    'Quaternion normalization failed.');

assert(all(Orthogonality_Error < tolerance), ...
    'DCM orthogonality check failed.');

assert(all(abs(Determinant-1) < tolerance), ...
    'DCM determinant check failed.');

disp('All quaternion validation tests passed!');
