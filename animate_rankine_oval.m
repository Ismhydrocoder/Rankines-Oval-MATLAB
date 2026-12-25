% Animation: uniform flow + source + sink (Rankine oval) with tracer particles
clear; clc; close all;

U = 1; m = 5; a = 1;          % source at (-a,0), sink at (+a,0)
dt = 0.03; N = 150; L = 4;

xs = sqrt(a^2 + m*a/(pi*U));                               % stagnation points at (+/-xs, 0)
ho = fzero(@(y) y - m/(2*pi*U)*(pi - 2*atan(y/a)), [0 m/(2*U)]);  % half height
fprintf('Half length = %.4f m, half height = %.4f m\n', xs, ho);

[X, Y] = meshgrid(linspace(-L, L, 500), linspace(-3, 3, 400));
psi = U*Y + (m/(2*pi))*(atan2(Y, X + a) - atan2(Y, X - a));

figure('Color', 'k'); hold on;
contour(X, Y, psi, linspace(-3, 3, 41), 'c');
plot([-a a], [0 0], 'wo', 'MarkerFaceColor', 'w');
axis equal; axis([-L L -3 3]);
set(gca, 'Color', 'k', 'XColor', 'w', 'YColor', 'w');
title('Rankine Oval', 'Color', 'w');

xp = -L + 2*L*rand(1, N);
yp = -3 + 6*rand(1, N);
h = plot(xp, yp, 'wo', 'MarkerFaceColor', 'w', 'MarkerSize', 3);

for k = 1:200
    r1 = max((xp + a).^2 + yp.^2, 0.01);
    r2 = max((xp - a).^2 + yp.^2, 0.01);
    u = U + m/(2*pi)*((xp + a)./r1 - (xp - a)./r2);
    v = m/(2*pi)*(yp./r1 - yp./r2);
    xp = xp + u*dt;
    yp = yp + v*dt;

    % re-inject particles at the inlet
    out = abs(xp) > L | abs(yp) > 3 | (xp - a).^2 + yp.^2 < 0.02;
    xp(out) = -L;
    yp(out) = -3 + 6*rand(1, nnz(out));

    set(h, 'XData', xp, 'YData', yp);
    drawnow;

    if mod(k, 3) == 0
        [A, map] = rgb2ind(frame2im(getframe(gcf)), 64);
        if k == 3
            imwrite(A, map, 'rankine_oval.gif', 'gif', 'LoopCount', Inf, 'DelayTime', 0.08);
        else
            imwrite(A, map, 'rankine_oval.gif', 'gif', 'WriteMode', 'append', 'DelayTime', 0.08);
        end
    end
end
