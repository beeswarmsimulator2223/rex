-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.getZoomedSizeAndOffset
-- Decompile time: 0.96 ms

return function(a1, a2, a3) -- Line: 7; types: a1: userdata, a2: number, a3: userdata?
    local X = if not a3 then 0.5 else a3.X
    local Y = if not a3 then 0.5 else a3.Y
    local X_2 = if a2 ~= 0 then a1.X / a2 else a1.X
    local Y_2 = if a2 ~= 0 then a1.Y / a2 else a1.Y

    return {
        offset = Vector2.new((a1.X - X_2) * X, (a1.Y - Y_2) * Y),
        size = Vector2.new(X_2, Y_2),
    }
end