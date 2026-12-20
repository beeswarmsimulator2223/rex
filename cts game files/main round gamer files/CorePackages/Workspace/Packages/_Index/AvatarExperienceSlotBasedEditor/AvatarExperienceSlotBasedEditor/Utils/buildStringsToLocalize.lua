-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Utils.buildStringsToLocalize
-- Decompile time: 0.35 ms

require(script.Parent.Parent.Types)
return function(a1) -- Line: 4; types: a1: table
    local v1 = {}

    for i, j in a1 do
        v1[j.nameTranslationKey] = j.nameTranslationKey
    end

    return v1
end