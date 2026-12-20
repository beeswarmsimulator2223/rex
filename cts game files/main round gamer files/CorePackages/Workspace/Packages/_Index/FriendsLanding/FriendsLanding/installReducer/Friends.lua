-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.installReducer.Friends
-- Decompile time: 1.24 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local RoduxFriends = (require(FriendsLanding.dependencies)).RoduxFriends
local convertActions = require(script.Parent.convertActions)
local friendsActionAdaptor = require(script.Parent.friendsActionAdaptor)
local u19 = {countsByUserId = {}, byUserId = {}, requests = {receivedCount = 0}}

return function(a1)
    -- Line: 16
    -- upvalues: convertActions (val), RoduxFriends (val), friendsActionAdaptor (val), u19 (val)
    return convertActions(RoduxFriends.installReducer(), friendsActionAdaptor(a1), u19)
end