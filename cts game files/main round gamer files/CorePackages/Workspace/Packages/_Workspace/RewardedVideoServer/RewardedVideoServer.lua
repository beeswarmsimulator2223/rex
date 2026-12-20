-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RewardedVideoServer.RewardedVideoServer
-- Decompile time: 2.73 ms

local AdService = game:GetService("AdService")
local Players = game:GetService("Players")
local RewardedVideoAdShowController = require(script.RewardedVideoAdShowController)

return {
    serverStarterScript = function() -- Line: 16; upvalues: RewardedVideoAdShowController (val), AdService (val), Players (val)
        local u2 = RewardedVideoAdShowController.new()

        function AdService.OnShowRewardedVideoAd(a1, a2)
            -- Line: 19
            -- upvalues: u2 (val)
            -- types: a1: userdata, a2: table
            return u2:onShowRewardedVideoAd(a1, a2.productId, a2.placementId)
        end

        function AdService.OnRewardedVideoAdResult(a1, a2, a3, a4)
            -- Line: 24
            -- upvalues: u2 (val)
            -- types: a1: userdata, a3: string, a4: string
            u2:onRewardedVideoAdResult(a1, a2, a3, a4)
        end

        Players.PlayerRemoving:Connect(function(a1) -- Line: 33; upvalues: u2 (val); types: a1: userdata
            u2:onPlayerRemoving(a1)
        end)
    end,
    ["jest.config"] = script["jest.config"],
}