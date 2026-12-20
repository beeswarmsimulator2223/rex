-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Utils.getOffersForKey
-- Decompile time: 7.71 ms

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
require(InExperienceOffers.Types)

return function(a1, a2, a3) -- Line: 15; types: a2: string
    if a1 == nil then
        return nil
    end

    local v1 = a1[a2]

    if v1 ~= nil and a3 ~= nil then
        local v2 = {}

        for i, j in v1 do
            if j.offerStatus == a3 then
                table.insert(v2, j)
            end
        end

        if #v2 > 0 then
            return v2
        end

        return nil
    end

    return v1
end