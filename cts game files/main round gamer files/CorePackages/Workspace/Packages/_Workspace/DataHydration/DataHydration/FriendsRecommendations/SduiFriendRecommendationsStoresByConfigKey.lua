-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.FriendsRecommendations.SduiFriendRecommendationsStoresByConfigKey
-- Decompile time: 1.02 ms

local createSduiFriendRecommendationsStore = require(script.Parent.createSduiFriendRecommendationsStore)
local u5 = {}

return {
    get = function(a1) -- Line: 10; upvalues: u5 (val), createSduiFriendRecommendationsStore (val); types: a1: string?
        local v1 = a1 or "Home"
        local v2 = u5[v1]

        if v2 == nil then
            u5[v1] = (createSduiFriendRecommendationsStore())
        end

        return v2
    end,
    dispose = function(a1) -- Line: 20; upvalues: u5 (val); types: a1: string
        local v1 = u5[a1]

        if v1 then
            v1.dispose()

            u5[a1] = nil
        end
    end,
}