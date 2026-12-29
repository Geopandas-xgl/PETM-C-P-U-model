function apply_s8_type(fig,ha,stage,key,note,letters,ptPerSourcePt)
% Assign each label once after the axes are set. Keep point sizes of all
% labels independent of the MATLAB axes' automatic font multipliers.
% Oversample the layout to reduce font rounding in the vector exporter.
pointsPerPixel = 0.2753903;
lineUnit = 72/get(groot,'ScreenPixelsPerInch')/pointsPerPixel;
% On this layout a font pixel is about 0.275 pt. Snap to whole pixels
% to prevent truncation of the last pixel during vector export.
fontSize = @(pt) (round(pt/pointsPerPixel)+0.10)*72/get(groot,'ScreenPixelsPerInch');
font = 'Arial';
tickPt = 7.70;
titlePt = 7.98;
keyPt = 6.33;
panelPt = 9.08;
for ax = [ha(:); stage; key]'
    if ~isempty(ax.Toolbar), ax.Toolbar.Visible = 'off'; end
end
for k = 1:length(ha)
    ax = ha(k);
    numbers = replace(string(ax.YTickLabel),'-','−');
    set(ax,'FontUnits','points','FontName',font,'FontSize',fontSize(tickPt), ...
        'YTickLabel',numbers,'TickLabelInterpreter','none');
    if strcmp(ax.YAxisLocation,'left')
        center = -0.129;
        letterX = 0.03;
        alignment = 'left';
    else
        center = 1.145;
        letterX = 0.97;
        alignment = 'right';
    end
    set(ax.YLabel,'FontName',font,'FontUnits','points','FontSize',fontSize(titlePt), ...
        'Units','normalized','Rotation',90,'HorizontalAlignment','center', ...
        'VerticalAlignment','middle','Position',[center 0.50 0]);
    text(ax,letterX,0.908,letters(k),'Units','normalized', ...
        'HorizontalAlignment',alignment,'VerticalAlignment','middle', ...
        'FontName',font,'FontSize',fontSize(panelPt));
end
numbers = replace(string(stage.XTickLabel),'-','−');
set(stage,'FontName',font,'FontUnits','points','FontSize',fontSize(tickPt), ...
    'XTickLabel',numbers,'TickLabelInterpreter','none');
set(stage.XLabel,'FontUnits','points','FontName',font,'FontSize',fontSize(titlePt));
% Leave an extra 1.4 pt between the title and the tick labels.
drawnow;
stage.XLabel.Units = 'pixels';
stage.XLabel.Position = stage.XLabel.Position - [0 5 0];
set(note,'FontName',font,'FontSize',fontSize(7.43));
set(findobj(key,'Type','text'),'FontName',font,'FontSize',fontSize(keyPt));
set(findobj(stage,'Type','text'),'FontName',font,'FontSize',fontSize(keyPt));
strokes = findall(fig,'-property','LineWidth');
for k = 1:numel(strokes)
    strokes(k).LineWidth = strokes(k).LineWidth*ptPerSourcePt*lineUnit;
end
end
