-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Upload.refreshOwnMomentsAfterPublish
-- Decompile time: 4.26 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Players = game:GetService("Players")

require(Parent.DataHydration.MomentsStoreTypes)

local MomentsGetMomentsUserStore = require(Parent.DataHydration.MomentsGetMomentsUserStore)

local function findByAssetId(a1, a2) -- Line: 33; types: a1: table?, a2: number
    if a1 == nil then
        return nil
    end

    for i, j in a1 do
        if j.assetId == a2 then
            return j
        end
    end

    return nil
end

return function(a1, a2)
    -- Line: 45
    -- upvalues: MomentsGetMomentsUserStore (val), Players (val)
    -- types: a1: number, a2: table?
    local UserId, moments, v1, v2, v3, v4
    local v5 = a2 or {}
    local userStore = if v5.userStore == nil then
        MomentsGetMomentsUserStore(false)
    else
        v5.userStore
    local wait = v5.wait
        or function(a1) -- Line: 50; types: a1: number
            task.wait(a1)
        end

    if v5.getLocalUserId == nil then
        local LocalPlayer = Players.LocalPlayer
        UserId = if LocalPlayer == nil then nil else LocalPlayer.UserId
    else
        UserId = v5.getLocalUserId()
    end

    if UserId == nil then
        return nil
    end

    for i = 1, 6 do
        if i > 1 then
            wait(2)
        end

        userStore.invalidateUser(UserId)

        v4, v2 = userStore.getUserMoments(UserId, nil):await()

        if v4 then
            moments = v2.moments

            if moments ~= nil then
                for j, k in moments do
                    if k.assetId == v1 then
                        if k == nil then
                            break
                        end

                        return v3
                    end
                end
            end

            v3 = nil

            if v3 ~= nil then
                return v3
            end
        end
    end

    return nil
end