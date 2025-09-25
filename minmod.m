function [ R ] = minmod( a,b,c )
%MINMOD Summary of this function goes here
%   Detailed explanation goes here
% if max([a,c])<0
%     R = max([a,c]);
% elseif min([a,c])>0
%     R = min([a,c]);
% else
%     R = 0;
% end

if max([a,b,c])<0
    R = max([a,b,c]);
elseif min([a,b,c])>0
    R = min([a,b,c]);
else
    R = 0;
end
end