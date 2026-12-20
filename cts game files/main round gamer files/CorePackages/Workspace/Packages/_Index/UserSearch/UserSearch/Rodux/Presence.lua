-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Rodux.Presence
-- Decompile time: 1.28 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local RoduxPresence = require(UserSearch.Rodux.RoduxPresence)

return (require(Parent.SocialReducerAdaptors)).convertActions(
    RoduxPresence.installReducer(),
    (require(Parent.SocialReducerAdaptors)).presenceActionAdaptor(RoduxPresence),
    {byUserId = {}, byGameId = {}, byGameInstanceId = {}, byPlaceId = {}}
)