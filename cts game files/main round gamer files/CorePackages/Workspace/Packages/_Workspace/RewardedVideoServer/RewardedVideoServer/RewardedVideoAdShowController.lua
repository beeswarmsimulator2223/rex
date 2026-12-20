-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RewardedVideoServer.RewardedVideoServer.RewardedVideoAdShowController
-- Decompile time: 7.61 ms

local AdService = game:GetService("AdService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Parent_2 = script.Parent.Parent
local Promise = require(Parent_2.Promise)
local AdsRewardServiceApi = require(script.Parent.AdsRewardServiceApi)
local u26 = {}
u26.__index = u26

function u26.new() -- Line: 34; upvalues: u26 (val)
    local v1 = {adShowsByPlayer = {}}
    setmetatable(v1, u26)

    return v1
end

function u26:abandonAdShow(a2, a3, a4) -- Line: 42; types: a2: userdata, a3: string, a4: boolean
    self.adShowsByPlayer[a2] = nil

    if a4 then
        error(a3, 0)
    end

    return Enum.ShowAdResult.InternalError, a3
end

function u26.onShowRewardedVideoAd(a1, a2, a3, a4)
    -- Line: 56
    -- upvalues: AdsRewardServiceApi (val), Players (val), AdService (val), Promise (val)
    -- types: a2: userdata, a3: number, a4: number?
    if a1.adShowsByPlayer[a2] then
        return Enum.ShowAdResult.AdAlreadyShowing
    end

    local u7 = {productId = a3}
    a1.adShowsByPlayer[a2] = u7
    local u13, v1 = AdsRewardServiceApi.validateRewardAndPlacement(a3, a4)

    if not u13 then
        return a1:abandonAdShow(a2, ("Reward validation failed - %*"):format(v1), false)
    end

    if not u13.isValidReward then
        return a1:abandonAdShow(a2, ("Reward is invalid for product id %*"):format(a3), true)
    end

    if a2.Parent ~= Players then
        return a1:abandonAdShow(a2, "Player instance is null in validation callback", false)
    end

    if a4 ~= nil and not u13.isValidPlacement then
        return a1:abandonAdShow(a2, ("AdService:ShowRewardedVideoAdAsync - Invalid placementId '%*'"):format(a4), true)
    end

    local success, err = pcall(function()
        -- Line: 91
        -- upvalues: AdService (upval), a2 (val), a3 (val), u13 (val), a4 (val)
        AdService:PlayRewardedVideoAdOnClient(
            a2,
            {
                productId = a3,
                productName = u13.productName,
                imageAssetIdString = u13.imageAssetIdString,
            },
            a4 or u13.defaultPlacementId
        )
    end)

    if not success then
        return a1:abandonAdShow(a2, ("Failed to start playback - %*"):format(err), false)
    end

    return Promise.new(function(a1) -- Line: 102; upvalues: u7 (val)
        u7.resolvePlayback = a1
    end):expect()
end

function u26.onRewardedVideoAdResult(a1, a2, a3, a4, a5)
    -- Line: 108
    -- upvalues: RunService (val), AdsRewardServiceApi (val), AdService (val)
    -- types: a2: userdata, a4: string, a5: string
    local u6 = a1.adShowsByPlayer[a2]

    if u6 and u6.resolvePlayback then
        a1.adShowsByPlayer[a2] = nil
        u6.resolvePlayback(a3)

        if a3 == Enum.ShowAdResult.ShowCompleted then
            task.spawn(function()
                -- Line: 124
                -- upvalues: RunService (upval), AdsRewardServiceApi (upval), a2 (val), u6 (val), a4 (val), a5 (val)
                -- upvalues: AdService (upval)
                if not RunService:IsStudio() then
                    local v1, v2 = AdsRewardServiceApi.grantAdReward(a2.UserId, u6.productId, a4, a5)

                    if not v1 then
                        warn((("Failed to grant ad reward: %*"):format(v2)))
                        return
                    end
                end

                AdService:CompleteRewardedVideoGrant(a2.UserId, u6.productId)
            end)
        end
    end
end

function u26.onPlayerRemoving(a1, a2) -- Line: 143; types: a2: userdata
    local v1 = a1.adShowsByPlayer[a2]
    a1.adShowsByPlayer[a2] = nil

    if v1 and v1.resolvePlayback then
        v1.resolvePlayback(Enum.ShowAdResult.ShowInterrupted)
    end
end

return u26