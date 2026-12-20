-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryWorldCutout.isTapRelease
-- Decompile time: 0.68 ms

return function(a1, a2) -- Line: 4; types: a1: vector?, a2: userdata?
    if a1 ~= nil and a2 ~= nil then
        local v1 = a2.Position - a1
        return Vector2.new(v1.X, v1.Y).Magnitude <= 10
    end

    return true
end