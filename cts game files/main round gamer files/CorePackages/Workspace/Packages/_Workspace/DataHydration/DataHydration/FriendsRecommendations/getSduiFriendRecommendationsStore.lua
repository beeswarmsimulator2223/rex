-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.FriendsRecommendations.getSduiFriendRecommendationsStore
-- Decompile time: 1.08 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Signals = require(Parent.Signals)
local createSduiFriendRecommendationsStore = require(script.Parent.createSduiFriendRecommendationsStore)
local FFlagPymkCarouselExtendProps = (require(Parent.SharedFlags)).FFlagPymkCarouselExtendProps
local u20 = Signals.createComputed(createSduiFriendRecommendationsStore)

if FFlagPymkCarouselExtendProps then
    return nil
end

return function() -- Line: 16; upvalues: u20 (val)
    return u20(false)
end