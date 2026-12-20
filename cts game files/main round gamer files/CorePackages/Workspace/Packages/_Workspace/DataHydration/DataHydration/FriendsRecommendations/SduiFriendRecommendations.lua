-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.FriendsRecommendations.SduiFriendRecommendations
-- Decompile time: 1.00 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local SduiFriendRecommendationsStoresByConfigKey = require(script.Parent.SduiFriendRecommendationsStoresByConfigKey)
local FFlagPymkCarouselExtendProps = require(Parent.SharedFlags).FFlagPymkCarouselExtendProps
local v1 = {
    RecommendationType = require(script.Parent.SduiRecommendationType),
    createStore = if not FFlagPymkCarouselExtendProps then
        require(script.Parent.createSduiFriendRecommendationsStore)
    else
        nil,
}
local get = if not FFlagPymkCarouselExtendProps then
    require(script.Parent.getSduiFriendRecommendationsStore)
else
    SduiFriendRecommendationsStoresByConfigKey.get
v1.getStore = get
v1.disposeStore = if not FFlagPymkCarouselExtendProps then
    nil
else
    SduiFriendRecommendationsStoresByConfigKey.dispose
v1.mapFromProto = require(script.Parent.mapSduiFriendRecommendationsFromProto)

return v1