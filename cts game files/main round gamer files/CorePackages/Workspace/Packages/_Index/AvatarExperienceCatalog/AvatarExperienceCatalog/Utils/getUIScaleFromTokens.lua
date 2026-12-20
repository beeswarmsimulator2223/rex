-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Utils.getUIScaleFromTokens
-- Decompile time: 0.39 ms

return function(a1) -- Line: 6
    if a1 and a1.Config and a1.Config.UI and a1.Config.UI.Scale then
        return a1.Config.UI.Scale
    end

    return 1
end