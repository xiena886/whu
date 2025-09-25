function [ RR ] = minminmod( a,c )
%MINMOD Summary of this function goes here
%   Detailed explanation goes here
if max([a,c])<0
    RR = max([a,c]);
elseif min([a,c])>0
    RR = min([a,c]);
else
    RR = 0;
end