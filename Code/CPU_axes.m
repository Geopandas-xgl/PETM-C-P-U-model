function ha = CPU_axes(fig)
%CPU_AXES Six vertically stacked axes using only MATLAB graphics.
% Independent package layout; positions match the source plotting settings.
ha = gobjects(6,1);
bottom = 0.075; top = 0.025; left = 0.15; width = 0.70;
height = (1-bottom-top)/6;
for i = 1:6
    ha(i) = axes('Parent',fig,'Units','normalized', ...
        'Position',[left, bottom+(6-i)*height, width, height], ...
        'XTickLabel',[],'YTickLabel',[]);
end
end
