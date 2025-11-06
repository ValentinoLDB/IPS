clc, close all, clear all
I=0.5;
t=0:15;
s= -I:0.001:I;

% SISTEMA 1
h1 = Resp_Imp1(t);
plotCompletoSVID(t, h1, 'Respuesta Impulsional al sistema 1','N','')
H1A=@(s)(0.5+0.5*exp(-i*2*pi*s)) ;
plotCompleto(s, H1A(s) , 'TFTD de la respuesta impulsional al sistema 1. Modulo:', 's')

% SISTEMA 2
h2 = Resp_Imp2(t);
plotCompletoSVID(t, h2, 'Respuesta Impulsional al sistema 2','N','')
H2A=@(s)(0.5-0.5*exp(-i*2*pi*s)) ;
plotCompleto(s, H2A(s) , 'TFTD de la respuesta impulsional al sistema 2. Modulo:', 's')

% SISTEMA 3
h3 = Resp_Imp3(t);
plotCompletoSVID(t, h3, 'Respuesta Impulsional al sistema 3','N','')
H3A=@(s)(0.25./(1-0.5.*exp(-i.*2.*pi.*s))+((0.25.*exp(-i.*2.*pi.*s))./((1-0.5.*exp(-i.*2.*pi.*s))))) ;
plotCompleto(s, H3A(s) , 'TFTD de la respuesta impulsional al sistema 3. Modulo:', 's')

% SISTEMA 4
h4 = Resp_Imp4(t);
plotCompletoSVID(t, h4, 'Respuesta Impulsional al sistema 4','N','')
H4A=@(s)(0.25./(1+0.5.*exp(-i.*2.*pi.*s))-((0.25.*exp(-i.*2.*pi.*s))./((1+0.5.*exp(-i.*2.*pi.*s))))) ;
plotCompleto(s, H4A(s) , 'TFTD de la respuesta impulsional al sistema 4. Modulo:', 's')

