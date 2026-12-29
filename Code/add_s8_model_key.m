function key = add_s8_model_key(ax,frame)
% Compact shared key in panel a, with separate line and band swatches.
p = ax.Position;
key = axes(ax.Parent,'Position',[p(1)+0.585*p(3),p(2)+0.058*p(4),0.346*p(3),0.535*p(4)], ...
    'XLim',[0 1],'YLim',[0 1],'Visible','off','Color','none');
hold(key,'on');
patch(key,[0.01 0.99 0.99 0.01],[0.02 0.02 0.98 0.98],'w', ...
    'EdgeColor',[0.65 0.65 0.65],'LineWidth',frame.keyWidth);
swatch(0.85,[],[246 186 146]/255,'Tingri');
swatch(0.62,[],[89 165 114]/255,'ODP Site 690');
swatch(0.38,[55 153 181]/255,[0 106 135]/255,'U inverse model');
swatch(0.15,[145 90 89]/255,[0 0 0],'C–P–U model');
    function swatch(y,fill,ink,label)
        sampleX = [0.057 0.192];
        if ~isempty(fill)
            patch(key,sampleX([1 2 2 1]),y+[-0.075 -0.075 0.075 0.075],fill, ...
                'FaceAlpha',0.30,'EdgeColor','none');
        end
        line(key,sampleX,[y y],'Color',ink,'LineWidth',1.05);
        text(key,sampleX(2)+0.053,y,label,'FontSize',8.4,'VerticalAlignment','middle');
    end
end
