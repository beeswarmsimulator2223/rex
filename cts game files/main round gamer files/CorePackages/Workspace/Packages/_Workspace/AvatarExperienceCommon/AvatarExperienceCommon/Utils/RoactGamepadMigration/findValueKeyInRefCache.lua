-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.RoactGamepadMigration.findValueKeyInRefCache
-- Decompile time: 0.74 ms

return function(a1, a2) -- Line: 1; types: a2: table
    for i, j in a2 do
        if j.current == a1 then
            return i
        end
    end

    return nil
end