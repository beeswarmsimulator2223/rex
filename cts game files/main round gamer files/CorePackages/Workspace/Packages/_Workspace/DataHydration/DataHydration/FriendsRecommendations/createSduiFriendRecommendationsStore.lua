-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.FriendsRecommendations.createSduiFriendRecommendationsStore
-- Decompile time: 2.65 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local createDataCache = require(DataHydration.createDataCache)

require(DataHydration.DataHydrationTypes)
require(script.Parent.SduiFriendRecommendationTypes)

local SduiRecommendationType = require(script.Parent.SduiRecommendationType)

return function() -- Line: 16; upvalues: createDataCache (val), SduiRecommendationType (val)
    local u1 = createDataCache()
    local u2 = {}

    return {
        getFriendRecommendation = function(a1) -- Line: 20; upvalues: u1 (val), SduiRecommendationType (upval); types: a1: string
            local u4 = u1.getItem(a1)
            return {
                data = function(a1) -- Line: 23; upvalues: u4 (val), SduiRecommendationType (upval)
                    local v1 = u4.data(a1)

                    if v1 and v1.recommendationType ~= SduiRecommendationType.Invalid then
                        return v1
                    end

                    return nil
                end,
                status = u4.status,
            }
        end,
        replaceFriendRecommendations = function(a1) -- Line: 31; upvalues: u2 (ref), u1 (val), SduiRecommendationType (upval); types: a1: table
            local replaceItem, v1

            for i in u2 do
                if a1[i] == nil then
                    replaceItem = u1.replaceItem
                    v1 = {recommendationType = SduiRecommendationType.Invalid}

                    replaceItem(i, v1)
                end
            end

            u1.replaceItems(a1)

            u2 = {}

            for j in a1 do
                u2[j] = true
            end
        end,
        dispose = function() -- Line: 48; upvalues: u2 (ref), u1 (val)
            u2 = {}
            u1.dispose()
        end,
    }
end