-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.DataStore.getSelectedGameFilterOptions
-- Decompile time: 0.78 ms

local Parent = (script:FindFirstAncestor("GameFilters")).Parent
require(Parent.DiscoveryTypes)

return function(a1) -- Line: 6; types: a1: table
    local v1 = {}

    for i, j in a1 do
        if j.selectedOptionId ~= j.defaultOptionId then
            v1[j.filterType] = j.selectedOptionId
        end
    end

    return v1
end