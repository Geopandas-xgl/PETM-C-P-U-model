function stage = add_s8_stage_strip(ax,frame)
% Share the time axis with panel f and place the ticks below the stage strip.
p = ax.Position;
h = 0.055;
x = ax.XLim;
stage = axes(ax.Parent,'Position',[p(1),p(2)-h,p(3),h], ...
    'XLim',x,'YLim',[0 1],'YTick',[],'YColor','none','Color','w', ...
    'XTick',ax.XTick,'XTickLabel',ax.XTickLabel,'TickDir','out','FontSize',10, ...
    'XColor',frame.ink,'LineWidth',frame.width,'Box','off');
ax.XTick = [];
ax.XLabel.String = '';
ax.XColor = 'none';
hold(stage,'on');
% SI Table S1: base of c, c–d boundary, and adopted upper limit.
onset = 0; body = 3.9; upper = 74.3;
% The strip owns the shared top edge. Its x-axis alone draws the bottom.
line(stage,x([1 1 2 2]),[0 1 1 0],'Color',frame.ink,'LineWidth',frame.width);
for bound = [onset upper]
    line(stage,[bound bound],[0 1],'Color',frame.ink,'LineWidth',frame.width);
end
rowY = 0.45;
line(stage,[onset upper],[rowY rowY],'Color',frame.ink,'LineWidth',frame.width);
% Only the top intersection marks the 3.9 kyr boundary. The bend expands
% the Onset label cell. The two ratios below describe the reference layout.
labelSplit = onset + (upper-onset)*0.493;
bendY = 1 - (17438.82-17338.81)/(18262.22-17338.81);
line(stage,[body labelSplit labelSplit],[1 bendY rowY], ...
    'Color',frame.ink,'LineWidth',frame.width);
labelY = mean([bendY rowY]) + 0.015;
text(stage,mean([onset labelSplit]),labelY,'Onset','FontSize',8, ...
    'HorizontalAlignment','center','VerticalAlignment','middle');
text(stage,mean([labelSplit upper]),labelY,'Body','FontSize',8, ...
    'HorizontalAlignment','center','VerticalAlignment','middle');
text(stage,mean([onset upper]),0.21,'Main CIE','FontSize',8,'HorizontalAlignment','center');
text(stage,mean([x(1) onset]),0.5,'Pre-CIE','FontSize',8,'HorizontalAlignment','center');
% Recovery is shown schematically beyond the upper limit of the Tingri
% section. The model does not estimate the timing of this boundary.
text(stage,mean([upper x(2)]),0.5,'Recovery', ...
    'FontSize',8,'HorizontalAlignment','center');
xlabel(stage,'Age relative to CIE onset (kyr)');
linkaxes([ax stage],'x');
end
