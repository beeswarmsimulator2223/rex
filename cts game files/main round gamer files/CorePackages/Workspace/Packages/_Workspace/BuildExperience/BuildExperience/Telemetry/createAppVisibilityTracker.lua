-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.createAppVisibilityTracker
-- Decompile time: 0.66 ms

return function(a1) -- Line: 4; types: a1: userdata
    local u1 = false
    a1.OnHide:Connect(function() -- Line: 6; upvalues: u1 (ref)
        u1 = true
    end)

    a1.OnUnhide:Connect(function() -- Line: 9; upvalues: u1 (ref)
        u1 = false
    end)

    return function() -- Line: 12; upvalues: u1 (ref)
        return u1
    end
end