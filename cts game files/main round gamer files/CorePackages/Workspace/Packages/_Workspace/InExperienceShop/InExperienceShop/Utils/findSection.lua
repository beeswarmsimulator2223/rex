-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Utils.findSection
-- Decompile time: 1.11 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
require(InExperienceShop.Types)

return function(a1, a2) -- Line: 13; types: a1: table, a2: string
    for i, j in a1 do
        if j.id == a2 then
            return j
        end
    end

    return nil
end