clc, close all, clear all , format long

I=0.5;
t=0:15;

%%%  SISTEMA 1  %%%
h1a = Resp_Imp1(t);
h1= sistema1(DeltaK(t)) ;
plotSVIDComparacion(t, h1a ,t ,h1 ,'Comparativa entre las respuesta impulsionales del sistema 1' ,'h analitica','h numerica', 'N' , 'h1(N)')
[s,H1]=TFTD(h1,I);
%%%  ANALITICAMENTE  %%%
H1A=@(s)(0.5+0.5*exp(-i*2*pi*s)) ;
plot_TCompara(s, H1A(s),H1 , 'Comparativa de Respuesta frecuencial del sistema 1. Modulo:','TFTD analitica','TFTD numerica', 'S')

%%%  SISTEMA 2  %%%
h2a = Resp_Imp2(t);
h2= sistema2(DeltaK(t)) ;
plotSVIDComparacion(t, h2a ,t ,h2 ,'Comparativa entre las respuesta impulsionales del sistema 2' ,'h analitica','h numerica', 'N' , 'h2(N)')
[s,H2]=TFTD(h2,I);
%%%  ANALITICAMENTE  %%%
H2A=@(s)(0.5-0.5*exp(-i*2*pi*s)) ;
plot_TCompara(s, H2A(s),H2 , 'Comparativa de Respuesta frecuencial del sistema 2. Modulo:','TFTD analitica','TFTD numerica', 'S')

%%% SISTEMA 3  %%%
h3a = Resp_Imp3(t);
h3= sistema3(DeltaK(t)) ;
plotSVIDComparacion(t, h3a ,t ,h3 ,'Comparativa entre las respuesta impulsionales del sistema 3' ,'h analitica','h numerica', 'N' , 'h3(N)')
[s,H3]=TFTD(h3,I);
%%%  ANALITICAMENTE  %%%
H3A=@(s)(0.25./(1-0.5.*exp(-i.*2.*pi.*s))+((0.25.*exp(-i.*2.*pi.*s))./((1-0.5.*exp(-i.*2.*pi.*s))))) ;
plot_TCompara(s, H3A(s),H3 , 'Comparativa de Respuesta frecuencial del sistema 3. Modulo:','TFTD analitica','TFTD numerica', 'S')

%%%  SISTEMA 4  %%%
h4a = Resp_Imp4(t);
h4= sistema4(DeltaK(t)) ;
plotSVIDComparacion(t, h4a ,t ,h4 ,'Comparativa entre las respuesta impulsionales del sistema 4' ,'h analitica','h numerica', 'N' , 'h4(N)')
[s,H4]=TFTD(h4,I);
%%%%  ANALITICAMENTE  %%%
H4A=@(s)(0.25./(1+0.5.*exp(-i.*2.*pi.*s))-((0.25.*exp(-i.*2.*pi.*s))./((1+0.5.*exp(-i.*2.*pi.*s))))) ;
plot_TCompara(s, H4A(s),H4 , 'Comparativa de Respuesta frecuencial del sistema 4. Modulo:','TFTD analitica','TFTD numerica', 'S')
