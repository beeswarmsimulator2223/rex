-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Utils.buildSlotCategoryLocalizationKeys
-- Decompile time: 0.46 ms

require(script.Parent.Parent.Types)
require(script.Parent.Parent.Enums.Categories)

return function(a1) -- Line: 8; types: a1: table
    local v1 = {}

    for i, j in a1 do
        if not j.hide then
            v1[j.nameTranslationKey] = j.nameTranslationKey
        end
    end

    return v1
end