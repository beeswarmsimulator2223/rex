-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.usePendingMomentRecord
-- Decompile time: 1.32 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local SignalsReact = require(Parent.SignalsReact)

require(Parent.DataHydration.MomentsStoreTypes)

local MomentsGetMomentsUserStore = require(Parent.DataHydration.MomentsGetMomentsUserStore)

return function(a1) -- Line: 16; upvalues: SignalsReact (val), MomentsGetMomentsUserStore (val); types: a1: string
    local v1 = SignalsReact.useSignalState(MomentsGetMomentsUserStore(false).getPendingUserMoments)
    local v2 = nil
    local v3 = nil

    for i, j in v1, v2, v3 do
        if j ~= nil then
            for k, n in j do
                if n.moment.momentId == a1 then
                    if n.publishedMoment == nil then
                        return n
                    end

                    return nil
                end
            end
        end
    end

    return nil
end