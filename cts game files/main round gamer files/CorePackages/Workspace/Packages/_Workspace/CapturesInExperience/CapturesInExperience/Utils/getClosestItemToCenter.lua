-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.getClosestItemToCenter
-- Decompile time: 0.77 ms

return function(a1, a2) -- Line: 1; types: a1: userdata, a2: userdata
    local AbsoluteSize = a2.AbsoluteSize
    local CanvasPosition = a2.CanvasPosition
    local v1 = math.floor((CanvasPosition.X + AbsoluteSize.X / 2) / a1.X) + 1

    return v1, (math.abs(CanvasPosition.X - (v1 - 1) * a1.X))
end