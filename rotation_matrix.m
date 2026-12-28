%% Rotation Matrix Script

%% Inertial Coordinate System
% +X = Downrange, +Y = Crossrange, +Z = Up
% Inertial CSYS is fixed relative to launch site and in local Earth
% Reference Frame

%% Body Coordinate System
% +X = Points towards Nose, +Y = Rocket Left Side, +Z = Completes RHR
% Body CSYS attached to rocket and rotates with it

%% Rotation Matrix Function
% Generates 3D Rotation Matrix , angles input as radians


function RotMat = rotation_matrix(axis,angle)
    
    c = cos(angle);
    s = sin(angle);

    switch lower(axis)
        
        %Rotate about X Axis
        case 'x'
            
            RotMat = [1 0 0; 0 c -s; 0 s c];
        
        %Rotate about Y Axis
        case 'y'

            RotMat = [c 0 s; 0 1 0; -s 0 c];

        %Rotate about Z Axis
        case 'z'

            RotMat = [c -s 0; s c 0; 0 0 1];



       
        otherwise
                error('Invalid rotation axis. Use x,y, or z.')
    end
end 
