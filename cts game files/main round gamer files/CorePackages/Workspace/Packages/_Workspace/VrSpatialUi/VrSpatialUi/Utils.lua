-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrSpatialUi.VrSpatialUi.Utils
-- Decompile time: 0.31 ms

return {
    rescaleCFramePosition = function(a1, a2) -- Line: 1; types: a1: userdata, a2: number
        return a1.Rotation + a1.Position * a2
    end,
}