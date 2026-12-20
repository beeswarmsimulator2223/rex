-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Actions.FriendshipCreated
-- Decompile time: 0.45 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)

require(Parent_2.roduxFriendsTypes)

return Rodux.makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 8; types: a1: string, a2: string
        return {payload = {userId1 = a1, userId2 = a2}}
    end
)