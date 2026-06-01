function NadyaRadeva_tema10ex3

y1min = -4; y1max = 4;
y2min = -2; y2max = 2;

h = 0.25;

[Y1, Y2] = meshgrid(y1min:h:y1max, y2min:h:y2max);

DY1 = Y2;
DY2 = -(3/2)*Y1 - (7/2)*Y2;
L = sqrt(DY1.^2 + DY2.^2 + 1e-12);

DY1n = DY1 ./ L;
DY2n = DY2 ./ L;

figure;

quiver(Y1, Y2, DY1n, DY2n, 0.6, 'k')

hold on;
grid on;

xlabel('y_1')
ylabel('y_2')

plot(1,1,'bo','MarkerSize',8,'LineWidth',2)
xlabel('y_1')
ylabel('y_2')
title('Vector field of the system')
axis equal tight
set(gca,'FontSize',12)

end
