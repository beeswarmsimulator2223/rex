-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Actions.RecommendationDestroyed
-- Decompile time: 0.61 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)

require(Parent_2.roduxFriendsTypes)

return Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 9; types: a1: table
        return {payload = a1}
    end
)