-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.DataStore.SetGameFilters
-- Decompile time: 0.70 ms

local Parent = script:FindFirstAncestor("GameFilters").Parent
local makeActionCreator = (require(Parent.Rodux)).makeActionCreator

require(Parent.DiscoveryTypes)

return makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 9; types: a1: string, a2: table, a3: number
        return {groupId = a1, filters = a2, updatedTimestamp = a3}
    end
)