%% Data Extraction of duplication 
pH = [1, 2, 4, 5, 6, 8, 10, 12];  % in pH

data = struct();

for i = 1:length(pH)
    c = pH(i);

    s1_name = sprintf('pH %d 1_400 WM - size n1.xlsx', c);
    s2_name = sprintf('pH %d 1_400 WM - size n2.xlsx', c);
    z1_name = sprintf('pH %d 1_400 WM - zeta n1.xlsx', c);
    z2_name = sprintf('pH %d 1_400 WM - zeta n2.xlsx', c);

    cname = sprintf('pH%d', c);
    data.(cname).s1 = readmatrix(s1_name);
    data.(cname).s2 = readmatrix(s2_name);
    data.(cname).z1 = readmatrix(z1_name);
    data.(cname).z2 = readmatrix(z2_name);
end

% to call for struct 
% data.pH1.s1  size 1
% data.pH1.z1  zeta 1 change the number for the second trial 

% Extract size and zeta 
size_all = [];
zeta_all = [];
for i = 1:length(pH)
    c = pH(i);
    cname = sprintf('pH%d', c);
    size_all(i,1) = data.(cname).s1(3,3);
    size_all(i,2) = data.(cname).s2(3,3);
    zeta_all(i,1) = data.(cname).z1(3,3);
    zeta_all(i,2) = data.(cname).z2(3,3);
    elecmobil_all(i,1) = data.(cname).z1(4,3);
    elecmobil_all(i,2) = data.(cname).z2(4,3);
end

%% Phase plot for zeta for trial 1


colors = [
    0 0 1       % blue
    1 0 0       % red
    1 0 1       % magenta
    0 1 0       % green
    0 1 1       % cyan
    0 0 0       % black
    1 1 0       % yellow
    0.49 0.18 0.56  % purple (approx #7E2F8E)
];

legends = {'pH 1','pH 2', 'pH 4','pH 5','pH 6','pH 8', 'pH 10', 'pH 12'};


figure;
hold on

for i = 1:length(pH)
    c = pH(i);
    cname = sprintf('pH%d', c);
    plot(data.(cname).z1(:,9), data.(cname).z1(:,11), 'LineWidth', 2,'Color', colors(i, :));
end

xlabel('Time (s)')
ylabel('Fitted Phase (rad)')
legend(legends, 'Location', 'Best')
% title('Fitted Phase of Various Milk Type: 1:400 Dilution')
set(gca,'Fontsize', 15, 'FontWeight', 'Bold')
set(gcf, 'Units', 'Normalized', 'OuterPosition', [0 0 1 1]);

%% Scatter plot for hydrodynamic size of each trial vs pH
figure;
hold
plot(pH, size_all(:,1), '--r', 'LineWidth', 1.5)
plot(pH,size_all(:,2), '--b', 'LineWidth', 1.5)
scatter(pH, size_all(:,1), 100, 'filled', 'MarkerFaceColor', 'r')
scatter(pH, size_all(:,2), 100, 'filled', 'MarkerFaceColor', 'b')
legend('Trial 1', 'Trial 2')
xlabel('pH')
ylabel('Particle Size (nm)')
title('Hydrodynamic Size of Diluted Milk (1:400) with Varying pH Level')
set(gca, 'YScale', 'log');
set(gca,'Fontsize', 15, 'FontWeight', 'Bold')
set(gcf, 'Units', 'Normalized', 'OuterPosition', [0 0 1 1]);

%% Scatter plot for zeta potential of each trial vs NaCl Concentration
figure;
hold
plot(pH, zeta_all(:,1)*(10^3), '--r', 'LineWidth', 1.5)
plot(pH,zeta_all(:,2)*(10^3), '--b', 'LineWidth', 1.5)
scatter(pH, zeta_all(:,1)*(10^3), 100, 'filled', 'MarkerFaceColor', 'r')
scatter(pH, zeta_all(:,2)*(10^3), 100, 'filled', 'MarkerFaceColor', 'b')
yline(0, 'k', 'LineWidth', 1.5);
legend('Trial 1', 'Trial 2')
xlabel('pH')
ylabel('Zeta Potential (mV)')
title('Zeta Potential of Diluted Milk (1:400) with Varying pH Level')
set(gca,'Fontsize', 15, 'FontWeight', 'Bold')
set(gcf, 'Units', 'Normalized', 'OuterPosition', [0 0 1 1]);

%% Electrophoretic mobility 
figure;
hold
plot(pH, elecmobil_all(:,1), '--r', 'LineWidth', 1.5)
plot(pH,elecmobil_all(:,2), '--b', 'LineWidth', 1.5)
scatter(pH, elecmobil_all(:,1), 100, 'filled', 'MarkerFaceColor', 'r')
scatter(pH, elecmobil_all(:,2), 100, 'filled', 'MarkerFaceColor', 'b')
legend('Trial 1', 'Trial 2')
xlabel('NaCl Concentration (mM)')
ylabel('Electrophoretic mobility (µm*cm/Vs)')
% title('Duplicate Measurement of Diluted Milk Electrophoretic mobility with increasing NaCl concentration')
set(gca,'Fontsize', 15, 'FontWeight', 'Bold')
set(gcf, 'Units', 'Normalized', 'OuterPosition', [0 0 1 1]);

%% Overlay of electrophoretic mobility and hydrodynamic size
figure;
hold on

yyaxis left
plot(pH, elecmobil_all(:,2), '--r', 'LineWidth', 1.5)
scatter(pH, elecmobil_all(:,2), 100, 'filled', 'MarkerFaceColor', 'r')
ylabel('Electrophoretic mobility (µm·cm/V·s)')


yyaxis right
plot(pH, size_all(:,2), '--b', 'LineWidth', 1.5)
scatter(pH, size_all(:,2), 100, 'filled', 'MarkerFaceColor', 'b')
ylabel('Hydrodynamic Size (nm)')
legend('Electrophoretic Mobility','Hydrodynamic size')

xlabel('NaCl Concentration (mM)')
legend('Electrophoretic Mobility')
title('Electrophoretic Mobility & Hydrodynamic Size vs NaCl Concentration')
set(gca, 'FontSize', 15, 'FontWeight', 'Bold')
set(gcf, 'Units', 'Normalized', 'OuterPosition', [0 0 1 1])

%% Size distribution plot trial 1
% column 6 is the hydrodynamic diameter
% column 7 is the size distribution intensity weighted
% (3,3) is the value for hydrodynamic size

colors = [
    0 0 1       % blue
    1 0 0       % red
    1 0 1       % magenta
    0 1 0       % green
    0 1 1       % cyan
    0 0 0       % black
    1 1 0       % yellow
    0.49 0.18 0.56  % purple (approx #7E2F8E)
];

legends = {'pH 1','pH 2', 'pH 4','pH 5','pH 6','pH 8', 'pH 10', 'pH 12'};


figure;
hold on

for i = 1:length(pH)
    c = pH(i);
    cname = sprintf('pH%d', c);
    plot(data.(cname).s1(:,6) * 1e3, data.(cname).s1(:,7), 'LineWidth', 2, 'Color', colors(i, :));
end

xlim([0 0.2e07])
xlabel('Particle Size (nm)')
ylabel('Size Distribution (%)')
% title('Size Distribution of Diluted Milk (1:500) with Varying Final NaCl Concentration')
legend(legends, 'Location', 'Best')
set(gca,'Fontsize', 15, 'FontWeight', 'Bold')
set(gcf, 'Units', 'Normalized', 'OuterPosition', [0 0 1 1]);

%% Zeta potential frequency distribution trial 1


colors = [
    0 0 1       % blue
    1 0 0       % red
    1 0 1       % magenta
    0 1 0       % green
    0 1 1       % cyan
    0 0 0       % black
    1 1 0       % yellow
    0.49 0.18 0.56  % purple (approx #7E2F8E)
];

legends = {'pH 1','pH 2', 'pH 4','pH 5','pH 6','pH 8', 'pH 10', 'pH 12'};


figure;
hold on

for i = 1:length(pH)
    c = pH(i);
    cname = sprintf('pH%d', c);
    plot(data.(cname).z1(:,6) * 1e3, data.(cname).z1(:,7), 'LineWidth', 2,'Color', colors(i, :));
end

xlabel('Zeta Potential (mV)')
ylabel('Relative Frequency (%)')
xlim([-70 90])
legend(legends, 'Location', 'Best')
% title('Zeta Potential Frequency of Diluted Milk with Varying Final NaCl Concentration')
set(gca, 'FontSize', 15, 'FontWeight', 'Bold')
set(gcf, 'Units', 'Normalized', 'OuterPosition', [0 0 1 1]);
