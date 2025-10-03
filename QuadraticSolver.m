clear % clears memory
clc   % clears the command window
clf   % Clears the figure

% --- Quadratic Equation Solver V1.0 ---
% Developer: Konrad Zajac, 20556199


disp('Quadratic Equation solver')   % Displays the title & description of the program
fprintf('A quadratic equation is an equation that can be rearranged into the form of: \nax^2 + bx + c  \n')
disp('Solving a quadratic equation means finding the points where the graph of the equation crosses the x-axis  ')

aSTR = input('Enter the value of a: ', 's');    % User input for 'a'        
a = str2double(aSTR);                           % Converts the value from a string to double datatype

while a==0 || isnan(a) || ~isreal(a) || isinf(a)        % while loop for error handling, displays appropriate error messages
    if a == 0                                           % if the value is zero
        disp('a must not be zero!');
    elseif isnan(a)                                     % if anything other than a number is entered, e.g. letter, Enter key etc.
        disp('a must be a number!');
    elseif ~isreal(a)                                   % if the number is complex with the imaginary part
        disp('a must be real!');
    elseif isinf(a)                                     % if the value is inf (infinity)
        disp('a must be finite!');
    end

    aSTR = input('Enter the value of a: ', 's');    % Repeats asking the user for the input until data is valid
    a = str2double(aSTR);                           % Converts the value from a string to double datatype
end

bSTR = input('Enter the value of b: ', 's');        % User input for 'b'
b = str2double(bSTR);                               % Converts the value from a string to double datatype                              

while isnan(b) || ~isreal(b) || isinf(b)            % while loop for error handling, displays appropriate error messages
    if isnan(b)                                     % if anything other than a number is entered, e.g. letter, Enter key etc.
        disp('b must be a number!');
    elseif ~isreal(b)                               % if the number is complex with the imaginary part
        disp('b must be real!');
    elseif isinf(b)                                 % if the value is inf (infinity)
        disp('b must be finite!');
    end

    bStr = input('Enter the value of b: ', 's');    % Repeats asking the user for the input until data is valid
    b = str2double(bStr);                           % Converts the value from a string to double datatype
end

cSTR = input('Enter the value of c: ', 's');        % User input for 'c'
c = str2double(cSTR);                               % Converts the value from a string to double datatype  

while isnan(c) || ~isreal(c) || isinf(c)
    if isnan(c)                                     % if anything other than a number is entered, e.g. letter, Enter key etc.
        disp('c must be a number!');
    elseif ~isreal(c)                               % if the number is complex with the imaginary part
        disp('c must be real!');
    elseif isinf(c)                                 % if the value is inf (infinity)
        disp('c must be finite!');
    end

    cSTR = input('Enter the value of c: ', 's');    % Repeats asking the user for the input until data is valid
    c = str2double(cSTR);                           % Converts the value from a string to double datatype
end

discriminant = b^2 - 4*a*c;                 % Discriminant to find the amount of roots 
% Discriminant > 0: Two real roots
% Discriminant == 0: One real root
% Discriminant < 0: No real roots

if discriminant > 0                         % Two real roots
    Leg = {};                               % initialising empty cell vector
    X1 = (-b +sqrt(discriminant))/(2*a);    % Calculating root 1 using quadratic formula
    X2 = (-b -sqrt(discriminant))/(2*a);    % Calculating root 2 using quadratic formula

    Xrange = X2 - X1;                       % Calculating the range of the roots 
    FullRange = Xrange/60 * 100;            % Calculating the full range to be displayed
    Xmin = X1 - (FullRange * 0.30);         % Minimum X value 
    Xmax = X2 + (FullRange * 0.30);         % Maximum X value

    N = 200;                                % Number of plotted points                                
    x = linspace(Xmin,Xmax,N);              % Calculating X values 
    y = a*x.^2 + b*x + c;                   % Calculating Y values 
        
    plot(x,y,'b-', 'LineWidth', 1);         % plotting the graph
    Leg{end+1} = 'Quadratic';               % adding legend informating to cell vector
    hold on
    grid on
    plot(X1, 0, 'kx', 'MarkerSize', 7, 'LineWidth', 1)  % plotting roots 
    plot(X2, 0, 'kx',  'MarkerSize', 7, 'LineWidth', 1)
    Leg{end+1} = sprintf('Root 1: %.2f', X1);           % adding root information to legend
    Leg{end+1} = sprintf('Root 2: %.2f', X2);
    
    ax = gca;                               % gets current axis information
    ax.XAxisLocation = "origin";            % Sets the X axis to the origin
    ax.YAxisLocation = "origin";            % Sets the Y axis to the origin

    title(sprintf('Quadratic with 2 roots'))    % Graph title & label
    legend(Leg)                                 % sets the legend to items in the cell vector
    xlabel('x axis')
    ylabel('y axis')    
    
    disp('There are 2 real and distinct roots')         % displays root type & amount  
    fprintf('The roots are: %5.2f %5.2f\n', X1, X2)

elseif discriminant == 0                    % One real root 
    Leg = {};                               % initialising empty cell vector
    X = (-b +sqrt(discriminant))/(2*a);     % Calculating 1 root

    Xmin = X - 10;                          % Minimum X value
    Xmax = X + 10;                          % Maximum X value
    
    N = 200;                                % Number of plotted points
    x = linspace(Xmin,Xmax,N);              % Calculating X values 
    y = a*x.^2 + b*x + c;                   % Calculating Y values 

    plot(x,y,'b-', 'LineWidth', 1);         % plotting the graph
    xlim([Xmin Xmax]);                      % Sets axis limits to centre on the quadratic
    Leg{end+1} = 'Quadratic';                % adding legend informating to cell vector
    hold on
    grid on
    plot(X, 0, 'kx', 'MarkerSize', 7, 'LineWidth', 1)   % Plots the 1 root/turning point   
    Leg{end+1} = sprintf('Root 1: %.2f', X);            % adding root information to legend

    ax = gca;                               % gets current axis information
    ax.XAxisLocation = "origin";            % Sets the X axis to the origin
    ax.YAxisLocation = "origin";            % Sets the Y axis to the origin

    title(sprintf('Quadratic with 1 root')) % Graph title & axis labels
    legend(Leg)                             % sets the legend to items in the cell vector
    xlabel('x axis')
    ylabel('y axis')

    disp('There is 1 equal root')           % displays root type & amount
    fprintf('The root is: %.2f', X);
else    
    Leg = {};                               % initialising empty cell vector
    Xvertex = -b/(2*a);                     % Calculating the X Coordinate of the turning point
    Yvertex = a*Xvertex^2 + b*Xvertex + c;  % Calculating the Y Coordinate of the turning point

    Xmin = Xvertex - 10;                    % Minimum X value
    Xmax = Xvertex + 10;                    % Maximum X value

    N = 200;                                % Number of plotted points
    x = linspace(Xmin,Xmax,N);              % Calculating X values 
    y = a*x.^2 + b*x + c;                   % Calculating Y values 

    plot(x,y,'b-', 'LineWidth', 1);         % plotting the graph
    xlim([Xmin Xmax]);                      % Sets axis limits to centre on the quadratic
    Leg{end+1} = 'Quadratic';               % adding legend informating to cell vector
    hold on
    grid on
    plot(Xvertex, Yvertex, 'kx', 'MarkerSize', 7, 'LineWidth', 1)           %plots the turning point   
    Leg{end+1} = sprintf('Turning point: %.2f, %.2f ', Xvertex, Yvertex);   % adding turning point information to legend

    ax = gca;                               % gets current axis information
    ax.XAxisLocation = "origin";            % Sets the X axis to the origin
    ax.YAxisLocation = "origin";            % Sets the Y axis to the origin

    title(sprintf('Quadratic with 0 roots')) % Graph title & axis labels
    legend(Leg)                              % sets the legend to items in the cell vector
    xlabel('x axis')
    ylabel('y axis')
    
    disp('No real roots')                   % displays root type & amount
    fprintf('The turning point is : %.2f, %.2f' , Xvertex, Yvertex);
end








