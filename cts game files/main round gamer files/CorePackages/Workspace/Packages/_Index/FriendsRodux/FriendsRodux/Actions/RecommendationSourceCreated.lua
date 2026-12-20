-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Actions.RecommendationSourceCreated
-- Decompile time: 0.50 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)

require(Parent_2.roduxFriendsTypes)

return Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 8; types: a1: table
        return {payload = a1}
    end
)