function du = slope(u,theta,dx)
%SLOPE 计算输入数据的斜率

    N = length(u);
    du = zeros(N,1);

    for i = 2:N-1
        du(i) = minmod( theta*( u(i)-u(i-1) )/dx, ( u(i+1)-u(i-1) )/(2*dx), theta*( u(i+1)-u(i) )/dx );
    end
    du(1) = 0;
    du(N) = 0;
    
end

