-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Utils.sortRobuxPackagesByAmountDescending
-- Decompile time: 1.32 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
require(InExperienceShop.Types)

return function(a1) -- Line: 6; types: a1: table
    if #a1 <= 1 then
        return a1
    end

    local v1 = table.clone(a1)
    table.sort(
        v1,
        function(a1, a2) -- Line: 12
            if a1.robuxAmount ~= a2.robuxAmount then
                return a2.robuxAmount < a1.robuxAmount
            end

            return a1.id < a2.id
        end
    )

    return v1
end