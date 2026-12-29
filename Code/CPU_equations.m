function dy = CPU_equations(t,y)
global pars
global stepnumber
global workingstate

dy = zeros(5,1);

%%%% geologucal time 

%%% get variables from Y to make working easier
A_sa =  y(1);
P_sw = y(2);
U_sw = y(3);
dA_sw = y(4);
dU_sw = y(5);

%%% forcing %%%%
% A_forc = interp1(pars.time,pars.A_forc,(t/1e3),"linear");

if ((t >= pars.meth.MHM(1) && t <= pars.meth.MHM(2) ))
     pars.meth.rate = pars.k_A_forc*((pars.meth.MHM (3)*(t-pars.meth.MHM (1))^4*exp(-pars.meth.MHM (4)*(t-pars.meth.MHM (1)))) + pars.meth.rate_base); 
else
     pars.meth.rate = pars.k_A_forc*pars.meth.rate_base;  
end

if ((t >= pars.mett.MHM(1) && t <= pars.mett.MHM(2)))
     pars.mett.rate = pars.k_A_forc*((pars.mett.MHM (3)*(t-pars.mett.MHM (1))^4*exp(-pars.mett.MHM (4)*(t-pars.mett.MHM (1)))) + pars.mett.rate_base);
else
      pars.mett.rate = pars.k_A_forc*pars.mett.rate_base;
end

if ((t >= pars.lip.MHM(1) && t <= pars.lip.MHM(2)))
     pars.lip.rate = pars.k_A_forc*((pars.lip.MHM (3)*(t-pars.lip.MHM (1))^4*exp(-pars.lip.MHM (4)*(t-pars.lip.MHM (1)))) + pars.lip.rate_base);
else
      pars.lip.rate = pars.k_A_forc*pars.lip.rate_base;
end


A_forc = pars.meth.rate + pars.mett.rate;

W = pars.W;
E = pars.E;

A_atm = (A_sa/pars.A_sa0)^2;
f_A = 2*A_atm/(1+A_atm);
DT = pars.k_A*log(A_atm)-pars.k_sl*(t/1e6/570); % Global temperature t: Ma
f_T = exp(0.09*DT);
f_anox = 1/(1+exp(-pars.k_anox*(pars.k_u*(P_sw/pars.P_sw0)-pars.O)));

%%% carbon circle
locb = pars.k_locb*f_A;   % land orgarnic carbon bury
mocb = pars.k_mocb*(P_sw/pars.P_sw0); %
oxidw = pars.k_oxidw;
ocdeg = pars.k_ocdeg*pars.D;  % What is D? the ratio between ocdeg and pars.k_ocd
silw = pars.k_silw*W*E*f_A*f_T; % E and W
carbw = pars.k_carbw;

%%% Phosphorus circle
phosw = pars.k_phosw*(silw/pars.k_silw); 
mopb = pars.k_mocb*((f_anox/pars.CP_anox)+(1-f_anox)/pars.CP_oxic);
fepb = pars.k_fepb*(1-f_anox);
capb =  pars.k_capb*(P_sw/pars.P_sw0);

DA_in = pars.dA_in - dA_sw;
DA_forc  = pars.dA_forc - dA_sw;

%%% Urium circle
uriv = pars.k_uriv*(silw/pars.k_silw);
uanox = pars.k_uanox*(f_anox/pars.f_anox)*(U_sw/pars.U_sw0);
% uother = pars.k_uother*((1-f_anox)/(1-pars.f_anox))*(U_sw/pars.U_sw0); % zhang-2020
uother = pars.k_uother*(U_sw/pars.U_sw0);
uhydr = pars.k_uhydr*pars.D*(U_sw/pars.U_sw0);
DU_sw = pars.dU_riv - dU_sw;

dy(1) = (carbw + oxidw +ocdeg) + A_forc -(mocb + locb) - (carbw + silw);
dy(2) = phosw - mopb - fepb - capb;
dy(3) = uriv - (uanox + uother);
dy(4) = ((carbw + oxidw +ocdeg)*DA_in + A_forc*DA_forc - (mocb + locb)*pars.DA_org)/A_sa;
dy(5) = (uriv*DU_sw-uanox*pars.DU_anox - uother*pars.DU_other- uhydr*pars.DU_hydr)/U_sw;

workingstate.A_meth(stepnumber,1) = pars.meth.rate*12/1e15;
workingstate.A_mett(stepnumber,1) = pars.mett.rate*12/1e15;
workingstate.A_forc(stepnumber,1) = A_forc*12/1e15;
workingstate.A_total(stepnumber,1) = (pars.meth.total+pars.mett.total)*12/1e15;
workingstate.dA_forc(stepnumber,1) = pars.dA_forc;
workingstate.mocb(stepnumber,1) = -((mocb-pars.k_mocb)*12/1e15);
workingstate.silw(stepnumber,1) = -silw*12/1e15;
workingstate.total_out(stepnumber,1) = -(mocb+silw-pars.k_mocb-pars.k_silw)*12/1e15;
workingstate.O(stepnumber,1) = pars.O;
workingstate.A_A0(stepnumber,1) = A_sa/pars.A_sa0;
workingstate.P_P0(stepnumber,1) = P_sw/pars.P_sw0;
workingstate.U_U0(stepnumber,1) = U_sw/pars.U_sw0;
workingstate.dA_sw(stepnumber,1) = dA_sw;
workingstate.dU_sw(stepnumber,1) = dU_sw;
workingstate.f_anox(stepnumber,1) = f_anox*100;
workingstate.T(stepnumber,1) = DT;
workingstate.time(stepnumber,1) = t;

stepnumber = stepnumber + 1;
end


