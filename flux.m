function [sl,s,sr,F1,F2,F3]=flux(hc,starhl,starhr,starBl,starBr,Bc,ul,ur,al,ar)

       global N g lamdas Ag C sigma m 
        for i=1:N-1
        %求解
        sl(i) = -0.5*g*(hc(i)+starhl(i)).*(starBl(i)-Bc(i));
        s(i) = -0.5*g*(starhl(i)+starhr(i)).*(starBr(i)-starBl(i));
        sr(i) = -0.5*g*(starhr(i)+hc(i+1)).*(Bc(i+1)-starBr(i));
        end
        sl(N) = -0.5*g*(hc(N)+starhl(N)).*(starBl(N)-Bc(N));
        s(N) = -0.5*g*(starhl(N)+starhr(N)).*(starBr(N)-starBl(N));
        sr(N) = -0.5*g*(starhr(N)+hc(N)).*(Bc(N)-starBr(N));
        

        for i=1:N
        zeta(i) = (Ag * abs(abs(ur(i)) - abs(ul(i)))) ./ max(max(Ag * abs(ur(i)), Ag * abs(ul(i))), 1);
        H(i) = ((C*zeta(i)).^m)./(sigma+((C*zeta(i)).^m));
        
        if al(i) == ar(i)
        F1(i) = 0;
        F2(i) = 0;
        F3(i) = 0;
        % % F1(i) = 0.5*(starhl(i).*ul(i)+starhr(i).*ur(i));
        % % F2(i) = 0.5*(starhl(i).*ul(i).^2+0.5*g*starhl(i).^2+starhr(i).*ur(i).^2+0.5*g*starhr(i).^2);
        % % F3(i) = 0.5*lamdas*Ag*(ul(i).^3+ur(i).^3);
        else
        F1(i) = (ar(i).*starhl(i).*ul(i)-al(i).*starhr(i).*ur(i))./(ar(i)-al(i))+ar(i).*al(i)./(ar(i)-al(i)).*(starhr(i)-starhl(i));
        F2(i) = (ar(i).*starhl(i).*ul(i).^2+ar(i).*0.5*g*starhl(i).^2-al(i).*starhr(i).*ur(i).^2-al(i).*0.5*g*starhr(i).^2)./(ar(i)-al(i))+ar(i).*al(i)./(ar(i)-al(i)).*(starhr(i).*ur(i)-starhl(i).*ul(i));
        F3(i) = (ar(i).*lamdas*Ag*ul(i).^3-al(i).*lamdas*Ag*ur(i).^3)./(ar(i)-al(i))+ar(i).*al(i)./(ar(i)-al(i)).*(starBr(i)-starBl(i));
        end
        % F1(i) = 0.5*(starhl(i).*ul(i)+starhr(i).*ur(i))-0.5*a(i).*(starhr(i)-starhl(i));
        % F2(i) = 0.5*(starhl(i).*ul(i).^2+0.5*g*starhl(i).^2+starhr(i).*ur(i).^2+0.5*g*starhr(i).^2)-0.5*a(i).*(starhr(i).*ur(i)-starhl(i).*ul(i));
        % F3(i) = 0.5*lamdas*Ag*(ul(i).*(abs(ul(i)).^2)+ur(i).*(abs(ur(i)).^2))-0.5*H(i).*a(i).*(starBr(i)-starBl(i));
%         if  ar(i) == al(i)
%              F1(i) = 0;
%              F2(i) = 0;
%              F3(i) = 0;
%         else
%         F1(i) = (starhl(i).*ul(i).*ar(i)-starhr(i).*ur(i).*al(i))./(ar(i)-al(i))+ar(i).*al(i).*(starhr(i)-starhl(i))./(ar(i)-al(i));
%         F2(i) = ((starhl(i).*ul(i).^2+0.5*g*starhl(i).^2).*ar(i)+(starhr(i).*ur(i).^2+0.5*g*starhr(i).^2).*al(i))./(ar(i)-al(i))+ar(i).*al(i).*(starhr(i).*ur(i)-starhl(i).*ul(i))./(ar(i)-al(i));
%         F3(i) = (ar(i)*lamdas*Ag*ul(i).*abs(ul(i).^5)-al(i)*lamdas*Ag*ur(i).*abs(ur(i).^5))./(ar(i)-al(i))+H(i).*ar(i).*al(i).*(starBr(i)-starBl(i))./(ar(i)-al(i));
%         end
        
        
        end