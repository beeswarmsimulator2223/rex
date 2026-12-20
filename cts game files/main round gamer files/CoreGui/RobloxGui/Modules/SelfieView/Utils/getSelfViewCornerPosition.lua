-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfieView.Utils.getSelfViewCornerPosition
-- Decompile time: 0.99 ms

return function(a1, a2) -- Line: 14; types: a2: table
    local screenSize = a2.screenSize
    local windowSize = a2.windowSize
    local screenSideOffset = a2.screenSideOffset

    if a1 == Enum.SelfViewPosition.TopLeft then
        return UDim2.fromOffset(screenSideOffset, a2.windowPadding)
    end

    if a1 == Enum.SelfViewPosition.TopRight then
        return UDim2.fromOffset(screenSize.X - (windowSize.X.Offset + screenSideOffset), a2.windowPadding)
    end

    if a1 == Enum.SelfViewPosition.BottomLeft then
        return UDim2.fromOffset(screenSideOffset, screenSize.Y - (a2.topBarHeight + windowSize.Y.Offset + a2.windowPadding))
    end

    if a1 == Enum.SelfViewPosition.BottomRight then
        return UDim2.fromOffset(screenSize.X - (windowSize.X.Offset + screenSideOffset), screenSize.Y - (a2.topBarHeight + windowSize.Y.Offset + a2.windowPadding))
    end

    return nil
end