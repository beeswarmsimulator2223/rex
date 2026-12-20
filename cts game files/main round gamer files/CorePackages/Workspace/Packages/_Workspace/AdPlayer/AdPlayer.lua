-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdPlayer.AdPlayer
-- Decompile time: 2.95 ms

local AdService = game:GetService("AdService")
local CoreGui = game:GetService("CoreGui")
local _script = script
local Parent = _script.Parent
local AdPlayerComponent = require(_script.components.AdPlayerComponent)
local AdsDisplayOrder = require(Parent.AdGuiInteractivity).AdsDisplayOrder
local ReactRoblox = require(Parent.ReactRoblox)
local React = require(Parent.React)
local BaseComponent = require(_script.components.BaseComponent)

return {
    ["jest.config"] = _script["jest.config"],
    init = function()
        -- Line: 21
        -- upvalues: AdsDisplayOrder (val), CoreGui (val), ReactRoblox (val), AdService (val), React (val)
        -- upvalues: BaseComponent (val), AdPlayerComponent (val)
        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "RewardedVideoAdPlayer"
        ScreenGui.DisplayOrder = AdsDisplayOrder.AdPlayer
        ScreenGui.IgnoreGuiInset = true
        ScreenGui.ResetOnSpawn = false
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        ScreenGui.Parent = CoreGui
        local u13 = ReactRoblox.createRoot(ScreenGui)

        function AdService.onDemandVideoPlayInUI(a1)
            -- Line: 32
            -- upvalues: u13 (val), AdService (upval), React (upval), BaseComponent (upval), AdPlayerComponent (upval)
            -- types: a1: table
            local function onVideoCompleted(a1_2) -- Line: 33; upvalues: u13 (upval), AdService (upval), a1 (val)
                u13:render(nil)
                AdService:OnDemandVideoCompleteFromUI(a1_2, a1.encryptedAdTrackingData, a1.encryptionMetadata, a1.rewardDetails)
            end

            local BindableEvent = Instance.new("BindableEvent")
            local u5 = nil

            u13:render(
                (React.createElement(
                    BaseComponent,
                    {},
                    {
                        React.createElement(
                            AdPlayerComponent,
                            {
                                isEligible = a1.isEligible,
                                creativeAssetUrl = a1.creativeAssetUrl,
                                onVideoFrameLoaded = function(a1) -- Line: 50; upvalues: u5 (ref), BindableEvent (val)
                                    u5 = a1

                                    if BindableEvent then
                                        BindableEvent:Fire()
                                    end
                                end,
                                onCancel = function() -- Line: 56; upvalues: u13 (upval), AdService (upval), a1 (val)
                                    local ShowInterrupted = Enum.ShowAdResult.ShowInterrupted
                                    u13:render(nil)
                                    AdService:OnDemandVideoCompleteFromUI(ShowInterrupted, a1.encryptedAdTrackingData, a1.encryptionMetadata, a1.rewardDetails)
                                end,
                                onComplete = function() -- Line: 59; upvalues: u13 (upval), AdService (upval), a1 (val)
                                    local ShowCompleted = Enum.ShowAdResult.ShowCompleted
                                    u13:render(nil)
                                    AdService:OnDemandVideoCompleteFromUI(ShowCompleted, a1.encryptedAdTrackingData, a1.encryptionMetadata, a1.rewardDetails)
                                end,
                                showWhyThisAd = function() -- Line: 62; upvalues: AdService (upval)
                                    AdService:HandleWhyThisAdClicked("advertiserName", "payerName")
                                end,
                                getReportAdInfo = function() -- Line: 65; upvalues: a1 (val)
                                    return {
                                        adUnitName = "Rewarded Video Ad",
                                        assetId = a1.creativeAssetUrl,
                                        encryptionMetadata = a1.encryptionMetadata,
                                        encryptedAdTrackingData = a1.encryptedAdTrackingData,
                                    }
                                end,
                            }
                        ),
                    }
                ))
            )

            if not u5 then
                BindableEvent.Event:Wait()
            end

            BindableEvent:Destroy()

            return u5
        end
    end,
}