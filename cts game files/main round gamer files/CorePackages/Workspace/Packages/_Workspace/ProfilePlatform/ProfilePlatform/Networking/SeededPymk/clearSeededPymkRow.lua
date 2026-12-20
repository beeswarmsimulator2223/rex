-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.SeededPymk.clearSeededPymkRow
-- Decompile time: 1.92 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local getSduiApiStore = require(Parent.SduiSharedUtilities).getSduiApiStore
local FriendRecommendations = require(Parent.DataHydration.FriendsRecommendations).FriendRecommendations
local getSeededPymkConfigKey = require(script.Parent.getSeededPymkConfigKey)
local FFlagSduiReleaseSearchResultsPageState = (require(Parent.SharedFlags)).FFlagSduiReleaseSearchResultsPageState

return function(a1, a2)
    -- Line: 11
    -- upvalues: getSeededPymkConfigKey (val), FriendRecommendations (val), FFlagSduiReleaseSearchResultsPageState (val)
    -- upvalues: getSduiApiStore (val)
    -- types: a1: string, a2: string
    local v1 = getSeededPymkConfigKey(a1, a2)
    FriendRecommendations.disposeStore(v1)

    if FFlagSduiReleaseSearchResultsPageState then
        getSduiApiStore().releaseConfigKey(v1)
    end
end