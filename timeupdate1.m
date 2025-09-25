%function [a]=timeupdate1(ul,starhl,ur,starhr)
   global N g CFL dx
 for i = 1:N
    %a(i) = abs(uc(i,step))+sqrt(g*hc(i,step));
    a(i) = max(abs(ul(i))+sqrt(g*starhl(i)),abs(ur(i))+sqrt(g*starhr(i)));
%     ar(i) = max([ul(i)+sqrt(g*starhl(i)),ur(i)+sqrt(g*starhr(i)),0]);
%     al(i) = min([ul(i)-sqrt(g*starhl(i)),ur(i)-sqrt(g*starhr(i)),0]);
%     a(i) = max(abs(ul(i,step))+sqrt(g*starhl(i,step)),abs(ur(i,step))+sqrt(g*starhr(i,step)));
%     if ~isreal(a(i,1))%检查是否有复数
%         stop = 1;
%     end
end

%da = slope1(a,theta,dx);

%计算最大局部传播速度
% a_max(step) = max(ar(i),-al(i));
 a_max = max(a);
% %计算时间步长
 dt = CFL*dx/a_max;
% %更新时间t
% if (t + dt) >tend
%     dt = tend - t;
%     t = tend;
% else
%     t = t + dt;
% end

