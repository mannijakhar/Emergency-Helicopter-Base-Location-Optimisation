param F1 := 200;
param F2 := 100;
param F3 := 50;

set EMERGENCIES := 1..10;
param e_x {i in EMERGENCIES};
param e_y {i in EMERGENCIES};

set H1_EMERGENCIES := {1, 4, 5, 8}; # Assuming these are the emergency locations serviced by H1
set H2_EMERGENCIES := {2, 9, 4, 6}; # Assuming these are the emergency locations serviced by H2
set H3_EMERGENCIES := {3, 7, 10, 6}; # Assuming these are the emergency locations serviced by H3

# Variables Section
var h1_x >= 0, <= 10;
var h1_y >= 0, <= 10;

var h2_x >= 10, <= 20;
var h2_y >= 0, <= 10;

var h3_x >= 20, <= 30;
var h3_y >= 0, <= 10;

# New constraints section
subject to DistanceConstraintH1:
    (h1_x - e_x[1])^2 + (h1_y - e_y[1])^2 <= 10;

subject to DistanceConstraintH2:
    (h2_x - e_x[6])^2 + (h2_y - e_y[6])^2 <= 10;

subject to DistanceConstraintH3:
    (h3_x - e_x[6])^2 + (h3_y - e_y[6])^2 <= 10;

# Additional constraints for minimum distance between helicopter bases
subject to MinDistanceBetweenBases12:
    (h1_x - h2_x)^2 + (h1_y - h2_y)^2 >= 40;
    
subject to MinDistanceBetweenBases13:
    (h1_x - h3_x)^2 + (h1_y - h3_y)^2 >= 40;

subject to MinDistanceBetweenBases23:
    (h2_x - h3_x)^2 + (h2_y - h3_y)^2 >= 40;


# Objective Function
minimize TotalWeightedDistance:
    F1 * (sum {j in H1_EMERGENCIES} ((h1_x - e_x[j])^2 + (h1_y - e_y[j])^2)) +
    F2 * (sum {j in H2_EMERGENCIES} ((h2_x - e_x[j])^2 + (h2_y - e_y[j])^2)) +
    F3 * (sum {j in H3_EMERGENCIES} ((h3_x - e_x[j])^2 + (h3_y - e_y[j])^2));

#reset;
#model D:\UOS\SEM_II\ML\LAB\question6.mod;
#data D:\UOS\SEM_II\ML\LAB\Data.dat;

# Solving the problem with different solvers
#option solver baron;
#solve;
#display h1_x, h1_y, h2_x, h2_y, h3_x, h3_y;

#option solver knitro;
#solve;
#display h1_x, h1_y, h2_x, h2_y, h3_x, h3_y;

#option solver minos;
#solve;
#display h1_x, h1_y, h2_x, h2_y, h3_x, h3_y;

#option solver snopt;
#solve;
#display h1_x, h1_y, h2_x, h2_y, h3_x, h3_y;
