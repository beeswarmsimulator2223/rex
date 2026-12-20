-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Util.isScreenSpaceGuiObject
-- Decompile time: 2.20 ms

return function(a1) -- Line: 6; types: a1: userdata
    local v1 = a1:FindFirstAncestorWhichIsA("LayerCollector")
    local v2 = false

    if v1 ~= nil then
        v2 = v1:IsA("ScreenGui")
    end

    return v2
end