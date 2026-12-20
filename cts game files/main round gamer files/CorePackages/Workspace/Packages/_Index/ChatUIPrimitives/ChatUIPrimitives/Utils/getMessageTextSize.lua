-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Utils.getMessageTextSize
-- Decompile time: 0.24 ms

return function(a1, a2) -- Line: 13; types: a1: table?, a2: boolean?
    if a1 == nil then
        return nil
    end

    if a2 then
        return a1.SpatialPanelTextSize
    end

    return a1.TextSize
end