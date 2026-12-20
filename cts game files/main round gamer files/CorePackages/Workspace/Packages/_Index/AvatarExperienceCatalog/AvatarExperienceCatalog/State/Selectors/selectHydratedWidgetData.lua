-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.State.Selectors.selectHydratedWidgetData
-- Decompile time: 0.58 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
require(Parent.AvatarExperienceRodux)

return function(a1) -- Line: 17
    return a1
        and a1.AvatarExperience
            and a1.AvatarExperience.Common
                and a1.AvatarExperience.Common.Widgets
                    and a1.AvatarExperience.Common.Widgets.HydratedWidgetData
end