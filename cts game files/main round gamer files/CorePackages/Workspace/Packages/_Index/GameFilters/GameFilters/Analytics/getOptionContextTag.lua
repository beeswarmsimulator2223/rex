-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.Analytics.getOptionContextTag
-- Decompile time: 0.76 ms

local Parent = (script:FindFirstAncestor("GameFilters")).Parent
require(Parent.DiscoveryTypes)

return function(a1, a2) -- Line: 6; types: a2: string?
    if a2 == nil then
        return nil
    end

    for i, j in a1.filterOptions do
        if j.optionId == a2 then
            if j.optionContextTag and j.optionContextTag ~= "" then
                return j.optionContextTag
            end

            return nil
        end
    end

    return nil
end