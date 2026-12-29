function fig = CPU_plot(root, resultsFile, outputStem)
%CPU_PLOT Plot the packaged ensemble and comparison data from any directory.
if nargin < 2, resultsFile = fullfile(root, 'Data', 'results', 'CPU_dU_results.mat'); end
if nargin < 3, outputStem = fullfile(root, 'Output', 'Fig_S8_final_2000'); end
load(resultsFile, 'data_sens', 'data_median');
data1 = readtable(fullfile(root, 'Data', 'input', 'tingri_carbon.csv'));
data2 = readtable(fullfile(root, 'Data', 'input', 'site690_carbon.csv'));
reference = readtable(fullfile(root, 'Data', 'input', 'inverse_reference.csv'));
data.dC1 = data1.d13C_permil;
data.age1 = data1.age_kyr;
data.dC2 = data2.d13C_permil;
data.age2 = data2.age_kyr;
time_seq = reference.age_kyr;
d238Usw_quant_out = table2array(reference(:, 2:101));
fanox_quant_out = table2array(reference(:, 102:201));
[xmin,xmax,tick_min,tick_inter,tick_max] = deal(-50,324,-50,50,324);

label = ["a","b","c","d","e","f"];
% label = [" "," "," "," "," "];
row = 1:6;
col = 1;
label = reshape(label,length(row),length(col));
[~,end_idx] = min(abs(data_sens.time_kyr(:,1)- 324));
trange = 1:end_idx; 
%% 

PETM_onset = [-4, 5];
POE_range = [-37.5,-35.5];

fig = figure("Position",[0,0,530,720], "Color", "white");
ha = CPU_axes(fig);
% This 97.5 mm layout in R2025b exports one source point as 0.7604895 pt,
% including the figure scale below and exportgraphics' crop adjustment.
% Keep the line widths of the model and data series independent.
ptPerSourcePt = 0.76048950677;
frame.ink = [33 33 33]/255;
frame.width = 0.45/ptPerSourcePt;
frame.keyWidth = 0.40/ptPerSourcePt;

axes(ha(1))
CPU_plotEnsemble(gca,data_sens.time_kyr(trange,1), data_sens.A_meth(trange,:),"#915A59");
CPU_plotEnsemble(gca,data_sens.time_kyr(trange,1), data_sens.A_mett(trange,:),"#915A59");
data_sens.A_total = cumtrapz(data_sens.time_kyr(:,1)*1e3,data_sens.A_forc);
data_median.A_total = cumtrapz(data_sens.time_kyr(:,1)*1e3,data_median.A_forc);
xlim([xmin,xmax]);
ylim([0,0.3]);
yticks(0:0.05:0.3);
CPU_ticklabels('y',yticks,2,'F');
yrange = get(gca, 'Ylim');
onset = rectangle("Position",[PETM_onset(1),yrange(1),diff(PETM_onset),diff(yrange)],'FaceColor', "#FECDD8", 'EdgeColor', 'none');
uistack(onset, 'bottom');
text_norm(0.03,0.9,label(1,1),13);
text_norm(0.60,0.80,["Cumulative carbon input",round(median(data_sens.A_total(end,:)),0) + " ± " + round(2*std(data_sens.A_total(end,:))) + " GtC (2 SD)"],10);
ylabel(["Carbon input rate","   (GtC yr^{-1})"]);
BorderLine1(gca,"right",frame);
set(gca,"YAxisLocation","left","Xcolor","none","Xtick",[],"linewidth", 1,"FontSize",10,"FontName", "Times","TickLength",[0.015,0.03],"Layer","top");
BorderLine1(gca,"upper",frame);



axes(ha(2))
CPU_plotEnsemble(gca,data_sens.time_kyr(trange,1), data_sens.dA_forc(trange,:),"#915A59");
box off
xlim([xmin,xmax]);
ylim([-80,10]);
xticks(tick_min:tick_inter:tick_max);
yticks(-80:20:0);
yticklabels(yticks);
ylabel({"Released carbon","\delta^{13}C (‰)"});
yrange = get(gca, 'Ylim');
onset = rectangle("Position",[PETM_onset(1),yrange(1),diff(PETM_onset),diff(yrange)],'FaceColor', "#FECDD8", 'EdgeColor', 'none');
uistack(onset, 'bottom');
text_norm(0.93,0.93,label(2,1),13);
BorderLine1(gca,"left",frame);
set(gca,"YAxisLocation","right","Xcolor","none","Xtick",[],"linewidth", 1,"FontSize",10,"FontName", "Times","TickLength",[0.015,0.03],"Layer","top");


axes(ha(3))
sel_cri = (data.age2 >= xmin) & (data.age2 <= xmax);
dC_sel = data.dC2(sel_cri);
Age_sel = data.age2(sel_cri);
plot(Age_sel(~isnan(dC_sel)), dC_sel(~isnan(dC_sel)),"Linestyle","-","LineWidth",1.2,"Color","#59A572"); hold on
plot(data.age1,data.dC1,"LineWidth",1.2,"Color","#F6BA92");
CPU_plotEnsemble(gca,data_sens.time_kyr(trange,1), data_sens.dA_sw(trange,:),"#915A59");
box off
xlim([xmin,xmax]);
ylim([-6,4]);
xticks(tick_min:tick_inter:tick_max);
yticks(-6:2:4);
CPU_ticklabels("y",yticks,2,"T");
ylabel("\delta^{13}C (‰)");
yrange = get(gca, 'Ylim');
onset = rectangle("Position",[PETM_onset(1),yrange(1),diff(PETM_onset),diff(yrange)],'FaceColor', "#FECDD8", 'EdgeColor', 'none');
uistack(onset, 'bottom');
text_norm(0.03,0.95,label(3,1),13);
BorderLine1(gca,"right",frame);
set(gca,"YAxisLocation","left","Xcolor","none","Xtick",[],"linewidth", 1,"FontSize",10,"FontName", "Times","TickLength",[0.015,0.03],"Layer","top");


axes(ha(4))
sel_cri = (data.age2 >= xmin) & (data.age2 <= xmax);
CPU_plotEnsemble(gca,data_sens.time_kyr(trange,1), data_sens.P_P0(trange,:),"#915A59");
box off
xlim([xmin,xmax]);
ylim([0.9,1.5]);
xticks(tick_min:tick_inter:tick_max);
yticks(0.9:0.1:1.5);
CPU_ticklabels("y",yticks,2,"T");
ylabel("P/P_{0} (normalized)");
yrange = get(gca, 'Ylim');
onset = rectangle("Position",[PETM_onset(1),yrange(1),diff(PETM_onset),diff(yrange)],'FaceColor', "#FECDD8", 'EdgeColor', 'none');
uistack(onset, 'bottom');
text_norm(0.93,0.95,label(4,1),13);
BorderLine1(gca,"left",frame);
set(gca,"YAxisLocation","right","Xcolor","none","Xtick",[],"linewidth", 1,"FontSize",10,"FontName", "Times","TickLength",[0.015,0.03],"Layer","top");

axes(ha(5))
for i = 1:45
    lower = 100*10.^fanox_quant_out(:, 50 - i + 1);
    upper = 100*10.^fanox_quant_out(:, 50 + i);
    patch([time_seq; flipud(time_seq)], [lower; flipud(upper)], [55 153 181]/255,'FaceAlpha', 0.05,'EdgeColor', 'none'); hold on
end
lower16 = 100*10.^fanox_quant_out(:,16);
upper84 = 100*10.^fanox_quant_out(:,84);
patch([time_seq; flipud(time_seq)],[lower16; flipud(upper84)],[55 153 181]/255,"FaceColor",'none','EdgeColor', [55 153 181]/255,'LineStyle', '--','LineWidth', 1); 
median50 = 100*10.^fanox_quant_out(:,50);
plot(time_seq, median50, 'Color', '#006A87', 'LineWidth', 1.2);
CPU_plotEnsemble(gca,data_sens.time_kyr(trange,1), data_sens.f_anox(trange,:),"#915A59");
% CPU_plotEnsemble(gca,data_sens.time_kyr(trange,1), data_sens.f_anox(trange,:),"#666666");

box off
xlim([xmin,xmax]);
ylim([-0.2,4]);
xticks(tick_min:tick_inter:tick_max);
yticks(0:1:4);
ylabel({"Anoxic seafloor", "(f_{anox}) (%)"});
yrange = get(gca, 'Ylim');
onset = rectangle("Position",[PETM_onset(1),yrange(1),diff(PETM_onset),diff(yrange)],'FaceColor', "#FECDD8", 'EdgeColor', 'none');
uistack(onset, 'bottom');
yticklabels(string(yticks));
text_norm(0.03,0.95,label(5,1),13);
BorderLine1(gca,"right",frame);
set(gca,"YAxisLocation","left","Xcolor","none","Xtick",[],"linewidth", 1,"FontSize",10,"FontName", "Times","TickLength",[0.015,0.03],"Layer","top");

axes(ha(6))
for i = 1:45
    lower = d238Usw_quant_out(:, 50 - i + 1);
    upper = d238Usw_quant_out(:, 50 + i);
    patch([time_seq; flipud(time_seq)], [lower; flipud(upper)], [55 153 181]/255,'FaceAlpha', 0.05,'EdgeColor', 'none'); hold on
end
lower16 = d238Usw_quant_out(:,16);
upper84 = d238Usw_quant_out(:,84);
patch([time_seq; flipud(time_seq)],[lower16; flipud(upper84)],[55 153 181]/255,"FaceColor",'none','EdgeColor', [55 153 181]/255,'LineStyle', '--','LineWidth', 1);
median50 = d238Usw_quant_out(:,50);
plot(time_seq, median50, 'Color', '#006A87', 'LineWidth', 1.2);
CPU_plotEnsemble(gca,data_sens.time_kyr(trange,1),  data_sens.dU_sw(trange,:),"#915A59");
box off
xlim([xmin,xmax]);
ylim([-0.7,-0.1]);
xticks(tick_min:tick_inter:tick_max);
xticklabels(string(tick_min:tick_inter:tick_max));
xlabel("Age relative to CIE onset (kyr)");
yticks(-0.6:0.1:-0.1);
CPU_ticklabels("y",yticks,2,"F");
ylabel("\delta^{238}U_{sw} (‰)");
yrange = get(gca, 'Ylim');
onset = rectangle("Position",[PETM_onset(1),yrange(1),diff(PETM_onset),diff(yrange)],'FaceColor', "#FECDD8", 'EdgeColor', 'none');
uistack(onset, 'bottom');
text_norm(0.93,0.95,label(6,1),13);
BorderLine1(gca,"left",frame);
set(gca,"YAxisLocation","right","linewidth", 1,"FontSize",10,"FontName", "Times","TickLength",[0.015,0.03],"Layer","top");

%% 
% Shared stage strip and key for the 2000-member ensemble.
add_s8_stage_strip(ha(6),frame);
add_s8_model_key(ha(1),frame);
set(ha,'YColor',frame.ink,'LineWidth',frame.width,'FontSize',10.5);
% Set final physical size and uniformly scale text/strokes from source layout.
scale = (97.5/25.4)/(530/get(groot,'ScreenPixelsPerInch'));
fontObjects = findall(fig,'-property','FontSize');
for k = 1:numel(fontObjects)
    fontObjects(k).FontSize = fontObjects(k).FontSize*scale;
    if isprop(fontObjects(k),'FontName'), fontObjects(k).FontName = 'Arial'; end
end
lineObjects = findall(fig,'-property','LineWidth');
for k = 1:numel(lineObjects)
    lineObjects(k).LineWidth = lineObjects(k).LineWidth*scale;
end
set(fig,'Units','centimeters','Position',[1,1,9.75,9.75*720/530]);
drawnow;
% Quantile bands use all simulations; export editable vector artwork.
CPU_exportFigure(fig, outputStem);
%%
total_A_range = [min(data_sens.A_total(end,:)),max(data_sens.A_total(end,:))];

[~,idx_max] = min(abs(data_median.f_anox - max(data_median.f_anox)));
time_anox_max = data_median.time_kyr(idx_max);

end
