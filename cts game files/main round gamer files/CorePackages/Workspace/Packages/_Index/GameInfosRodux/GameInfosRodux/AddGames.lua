-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameInfosRodux.GameInfosRodux.AddGames
-- Decompile time: 0.63 ms

local Parent = script:FindFirstAncestor("GameInfosRodux").Parent
local makeActionCreator = (require(Parent.Rodux)).makeActionCreator

require(Parent.DiscoveryTypes)

return makeActionCreator(
    script.Name,
    function(a1) -- Line: 9; types: a1: table
        local v1 = string.format("AddGames action expects games to be a table, was %s", (type(a1)))
        assert(type(a1) == "table", v1)

        return {games = a1}
    end
)