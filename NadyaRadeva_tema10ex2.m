function NadyaRadeva_tema10ex2

[T1,Z1] = ode45(@ff, [3,5], [2,-2]);
[T2,Z2] = ode45(@ff, [3,1], [2,-2]);

plot(T1, Z1(:,1), 'b', T1, Z1(:,2), 'r')
hold on;
plot(T2, Z2(:,1), 'b', T2, Z2(:,2), 'r')
hold on;
grid on;

xlabel('t')
ylabel('y_1(t), y_2(t)')

title('Graphs of y_1(t) and y_2(t)')

legend('y1(t)', 'y2(t)')

    function u = ff(t,y)

        u = [y(2); -(3/2)*y(1) - (7/2)*y(2)];

    end
end
