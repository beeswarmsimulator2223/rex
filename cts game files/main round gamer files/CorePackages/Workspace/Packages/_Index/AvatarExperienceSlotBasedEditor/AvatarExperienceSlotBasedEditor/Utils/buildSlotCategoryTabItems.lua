-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Utils.buildSlotCategoryTabItems
-- Decompile time: 1.03 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")).Parent
require(Parent.AvatarExperienceUIKit)
require(script.Parent.Parent.Types)
require(script.Parent.Parent.Enums.Categories)

return function(a1, a2) -- Line: 13; types: a1: table, a2: table
    local nameTranslationKey, v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        if not j.hide then
            v1 = {id = i}
            nameTranslationKey = a2[j.nameTranslationKey] or j.nameTranslationKey
            v1.text = nameTranslationKey

            table.insert(v2, v1)
        end
    end

    table.sort(
        v2,
        function(a1_2, a2) -- Line: 26; upvalues: a1 (val)
            return a1[a1_2.id].index < a1[a2.id].index
        end
    )

    return v2
end