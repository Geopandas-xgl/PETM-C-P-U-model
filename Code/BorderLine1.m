function BorderLine1(obj, side, frame)
% Draw only the edges that do not already carry a visible axis.
x = obj.XLim;
y = obj.YLim;
switch side
    case "right"
        x = x([2 2]);
    case "left"
        x = x([1 1]);
    case "upper"
        y = y([2 2]);
        % The topmost inward y tick already draws the start of this edge.
        % All panels are wider than tall so its length scales with x span.
        if strcmp(obj.TickDir,'in') && any(obj.YTick == y(1))
            tick = obj.TickLength(1)*diff(x);
            if strcmp(obj.YAxisLocation,'left')
                x(1) = x(1)+tick;
            else
                x(2) = x(2)-tick;
            end
        end
    otherwise
        error("Unexpected frame edge: %s",side);
end
line(obj,x,y,'Color',frame.ink,'LineWidth',frame.width);
end
