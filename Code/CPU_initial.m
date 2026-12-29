%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%   Flux values at present   %%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%% set up global structures
function [run, parameters] = CPU_initial()
global stepnumber
global pars
global workingstate
% Reset per-run state without clearing caller variables or suppressing warnings.
pars = struct();
workingstate = struct();

%%%% C cycle (mol.C.y-1)
pars.k_locb = 4.5e12; % F_torg_modern values *
pars.k_mocb = 4.5e12; % F_morg *
pars.k_ocdeg = 8e12; % F_d *
pars.k_silw = 8e12;  % F_w*
pars.k_oxidw = 9e12; % F_ox *
pars.k_lip = 0; % F_LIP *
pars.k_carbw = 16e12; % F_cw *
pars.F_in = (pars.k_ocdeg+pars.k_oxidw+pars.k_carbw);
pars.F_org = pars.k_mocb+pars.k_locb;

pars.dA_in = -5; % (‰) *
pars.dA_lip = -5; % *
pars.DA_org = -26;% *

%%%% P cycle （mol P.y-1）
pars.k_phosw = 7.2e10; % F_Pw *
pars.k_mopb = 1.8e10; % F_OrgP *
pars.k_fepb = 1.8e10; % F_FeP *
pars.k_capb = 3.6e10; % F_Cap *
pars.CP_anox = 1000; % (C/P)organic under anoxic *
pars.CP_oxic = 250; % (C/P)organic under oxic *

%%%% U cycle and U isotope (mol U.y-1)
% pars.k_uriv = 4.0e7; % k_riv Zhang-2020 *
pars.k_uriv = 4.79e7; % k_riv Clarkson-2018 *
% pars.k_uanox = 6e6; % k_anoxic Zhang-2020 *
pars.k_uanox = 6.2e6; % k_anoxic Clarkson-2018 *
% pars.k_uother = 3.4e7; % k_other Zhang-220 *
pars.k_uother = 3.6e7;% k_other Clarkson-2018 *
pars.k_uhydr = 5.7e6; % k_hydr *
% pars.f_anox = 0.0025; % Zhang-2020 *
pars.f_anox = 0.003; % Clarkson-2020 *
pars.k_anox = 12; % Sharpness of transition *
pars.k_u = 0.5; % Nutrient utilization efficency *

% pars.dU_riv = -0.26; % (‰) zhang-2020 *
pars.dU_riv = -0.29; % Clarkson-2018 *
pars.DU_hydr = 0.2; % *
%pars.DU_anox = 0.6; % Zhang-2020 *
pars.DU_anox = 0.6; % Clarkson-2018 *
% pars.DU_other = 0.005; % Zhang-2020 *
pars.DU_other = 0.0156; % Clarkson-2018 *

%%%% climate sensitivity
pars.k_A = 4; % *
pars.k_sl = 7.4; % *

pars.time_onset = 50*1000;

%%%% Tune 1
pars.meth.total = 3000/12*1e15;   % Total release of thermogenic methane [GtC], st. val 1000
pars.meth.rate_base = 0;
pars.meth.frac   = 0.1;   % Fraction of CH4tot that occurs by an amount of time (tfrac) after initial release (at time tCH4)
pars.meth.t_start   = -10*1e3 + pars.time_onset;    % see above  [yr], st. val. 500 
pars.meth.t_end = 70*1e3 + pars.time_onset;
pars.meth.tfrac  = 5*1e3;    % see above  [yr], st. val. 3500
[pars.meth.A,pars.meth.B]  = InitRel(pars.meth.total,pars.meth.frac,pars.meth.tfrac);
pars.meth.MHM    = [pars.meth.t_start pars.meth.t_end pars.meth.A pars.meth.B];

pars.mett.total = 6000/12.*1e15;   % Total release of thermogenic methane [GtC], st. val 1000 
pars.mett.rate_base = 0;
pars.mett.frac   = 0.1;   % Fraction of CH4tot that occurs by an amount of time (tfrac) after initial release (at time tCH4)                         
pars.mett.t_start   = pars.time_onset;    % see above  [yr], st. val. 500  
pars.mett.t_end = 120*1e3 + pars.time_onset;
pars.mett.tfrac  = 20*1e3;    % see above  [yr], st. val. 3500
[pars.mett.A,pars.mett.B]  = InitRel(pars.mett.total,pars.mett.frac,pars.mett.tfrac);
pars.mett.MHM    = [pars.mett.t_start pars.mett.t_end pars.mett.A pars.mett.B];

pars.lip.total = pars.k_A*1000/2;   % Total release of thermogenic methane [GtC], st. val 1000 
pars.lip.rate_base = 0;
pars.lip.frac   = 0.5;   % Fraction of CH4tot that occurs by an amount of time (tfrac) after initial release (at time tCH4)                         
pars.lip.t_start   = -40*1e3 + pars.time_onset;    % see above  [yr], st. val. 500  
pars.lip.t_end = 0*1e3 + pars.time_onset;
pars.lip.tfrac  = 10*1e3;    % see above  [yr], st. val. 3500
[pars.lip.A,pars.lip.B]  = InitRel(pars.lip.total,pars.lip.frac,pars.lip.tfrac);
pars.lip.MHM    = [pars.lip.t_start pars.lip.t_end pars.lip.A pars.mett.B];

pars.k_A_forc = rand_normal_2sd(0.75,1);
pars.dA_forc = rand_normal_2sd(-60,-11);
pars.O = rand_normal_2sd(0.95,1.05); % O2/O2o 

pars.W = 1;
pars.E = 1;

%%%% inital conditions
pars.D = 1; % The desgass of seafloor in any time equals that in modern time when D = 1 *

%%%% reservoir present day sizes (mol)
% time set up
pars.whenstart = 0;
pars.whenend = 5e5;
options = odeset("MaxStep",0.3e3);
stepnumber = 1;

%%%%  model start state
pars.A_sa0 = 3.2e18; %*
pars.P_sw0 = 3.1e15; 
pars.U_sw0 = 1.85e13; % Clarkson-2018 *
pars.dA_sw0 = pars.dA_in - pars.F_org*pars.DA_org/pars.F_in; 
pars.dU_sw0 = pars.dU_riv - (pars.k_uanox*pars.DU_anox +pars.k_uother*pars.DU_other + pars.k_uhydr*pars.DU_hydr)/pars.k_uriv;

%%%% initial parameter
pars.startstate(1) = pars.A_sa0;
pars.startstate(2) = pars.P_sw0;
pars.startstate(3) = pars.U_sw0;
pars.startstate(4) = pars.dA_sw0;
pars.startstate(5) = pars.dU_sw0;
%% 
[rawoutput.T, rawotput.Y] = ode15s(@CPU_equations, [pars.whenstart pars.whenend], pars.startstate,options);
%% 
%%%% size of output 
pars.output_length = length(rawoutput.T) ;
    
[sharedvals,trecords] = intersect(workingstate.time,rawoutput.T,'stable') ;

%%%%%% assemble output state vectors
field_names = fieldnames(workingstate) ;

for numfields = 1:length(field_names)
    eval([' state.' char( field_names(numfields) ) ' = workingstate.' char( field_names(numfields) ) '(trecords) ; '])
end

state.time_kyr = (state.time -pars.time_onset)/1000;
%%
run = state;
parameters = pars;
end
