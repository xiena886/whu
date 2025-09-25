function[uc, wc, hc, Bc, huc] = preset(uc, wc, hc, Bc, huc)
%初始条件-稳态解
        global N  xc  
  % Well-balanced test
    for i = 1:N
        huc(i) = 0;
    if xc(i) >= 300 && xc(i) <= 500
        Bc(i) = (sin(pi*(xc(i)-300)/200)).^2 ;
    else
        Bc(i) = 0;
    end
       hc(i) = max(0.0, 0.8 - Bc(i));
       wc(i) = hc(i) + Bc(i);
       if hc(i) == 0
        uc(i) = 0;
       else
       uc(i) = huc(i) ./ hc(i);
       end
    end
   % % 当计算域包含干湿锋时，测试当前方案捕获静水稳态解的小扰动的能力。
    % for i = 1:N
    % 
    % if xc(i) >= 300 && xc(i) <= 500
    %     Bc(i) = (sin(pi*(xc(i)-300)/200)).^2 ;
    % else
    %     Bc(i) = 0;
    % end
    %     if xc(i) >= 700 && xc(i) <= 750
    %     hc(i) = max(0.0, 0.8 - Bc(i)) + 0.05;
    %     else
    %     hc(i) = max(0.0, 0.8 - Bc(i)) ;
    %     end      
    %     huc(i) = 0;
    %     wc(i) = hc(i) + Bc(i);
    %    if hc(i) == 0
    %     uc(i) = 0;
    %    else
    %     uc(i) = huc(i) ./ hc(i);
    %    end
    % end
     %Weak and strong water-sediment interactions 
%      for i = 1:N
%         % 解h(x,0)的方程
%         Bc(i) = 0.1 + 0.1*exp(-(xc(i) - 5).^2);
%         fun = @(h) g*h + 0.125/(h^2) - (6.386 - 0.1*g - 0.1*g*exp(-(xc(i) - 5).^2));
%         hc(i) = fsolve(fun, 1, optimset('Display', 'off')); % 初始猜测为1
%         huc(i) = 0.5;
%         wc(i) = hc(i) + Bc(i);
%         if hc(i) == 0
%         uc(i) = 0;
%        else
%         uc(i) = huc(i) ./ hc(i);
%        end
%      end
