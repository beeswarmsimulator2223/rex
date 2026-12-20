-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PopLatencyOverlay.PopLatencyOverlay.canToggleForProbe
-- Decompile time: 1.22 ms

return function(a1, a2) -- Line: 3
    if not a1 then
        return not a2
    end

    local success, err = pcall(function() -- Line: 8; upvalues: a1 (val)
        return a1:IsEnabled()
    end)

    if not success then
        return not a2
    end

    return err == true
end