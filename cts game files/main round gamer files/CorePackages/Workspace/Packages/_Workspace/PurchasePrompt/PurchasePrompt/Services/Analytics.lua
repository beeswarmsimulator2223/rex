-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Services.Analytics
-- Decompile time: 18.98 ms

local Parent = script.Parent.Parent
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local MarketplaceService = game:GetService("MarketplaceService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

require(Parent.Utils.getPaymentPlatform)

local GetFFlagEnableLuobuInGameUpsell = require(Parent.Flags.GetFFlagEnableLuobuInGameUpsell)
local GetFFlagUsePlatformNameForUnknown = require(Parent.Flags.GetFFlagUsePlatformNameForUnknown)
local GetFFlagEnableQuestIAPAnalytics = require(Parent.Flags.GetFFlagEnableQuestIAPAnalytics)

return {
    new = function()
        -- Line: 18
        -- upvalues: UserInputService (val), GetFFlagUsePlatformNameForUnknown (val), HttpService (val)
        -- upvalues: GetFFlagEnableQuestIAPAnalytics (val), GetFFlagEnableLuobuInGameUpsell (val), RunService (val)
        -- upvalues: RbxAnalyticsService (val), MarketplaceService (val), Players (val)
        local v1 = {}
        local v2 = {
            __tostring = function() -- Line: 22
                return "Service(Analytics)"
            end,
        }

        setmetatable(v1, v2)

        local function GetPlatformString()
            -- Line: 27
            -- upvalues: UserInputService (upval), GetFFlagUsePlatformNameForUnknown (upval), HttpService (upval)
            -- upvalues: GetFFlagEnableQuestIAPAnalytics (upval), GetFFlagEnableLuobuInGameUpsell (upval)
            local Platform = UserInputService:GetPlatform()
            local v1 = "UNKNOWN"

            if GetFFlagUsePlatformNameForUnknown() then
                v1 = tostring(Platform)
            end

            if Platform == Enum.Platform.Windows then
                v1 = "Windows"
            elseif Platform == Enum.Platform.OSX then
                v1 = "OSX"
            elseif Platform == Enum.Platform.IOS then
                v1 = "IOS"
            elseif Platform == Enum.Platform.Android then
                local UserAgent = HttpService:GetUserAgent()
                v1 = if not string.find(UserAgent, "AmazonAppStore") then "Android" else "Amazon"

                if GetFFlagEnableQuestIAPAnalytics() and string.find(UserAgent, "OculusQuest3Store") then
                    v1 = "Quest"
                end
            elseif Platform == Enum.Platform.XBoxOne then
                v1 = "XBoxOne"
            elseif Platform == Enum.Platform.UWP then
                v1 = "UWP"
            elseif Platform == Enum.Platform.PS4 then
                v1 = "PlayStation"
            end

            if GetFFlagEnableLuobuInGameUpsell() then
                v1 = v1 + "-Luobu"
            end

            return v1
        end

        local function ReportPlatformCounter(a1)
            -- Line: 65
            -- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (val)
            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:ReportCounter(a1 .. (GetPlatformString()))
        end

        function v1.sendCounter(a1)
            -- Line: 72
            -- upvalues: RunService (upval), RbxAnalyticsService (upval)
            -- types: a1: string
            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:ReportCounter(a1)
        end

        local function ReportEvent(a1, a2) -- Line: 79; upvalues: RunService (upval), RbxAnalyticsService (upval)
            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:SetRBXEvent(
                "client",
                "InGamePrompt",
                a1,
                a2 or {}
            )
        end

        function v1.signalEvent(a1, a2) -- Line: 86; upvalues: RunService (upval), RbxAnalyticsService (upval)
            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:SetRBXEvent(
                "client",
                "InGamePrompt",
                a1,
                a2 or {}
            )
        end

        function v1.reportRobuxUpsellStarted() -- Line: 90; upvalues: MarketplaceService (upval)
            return MarketplaceService:ReportRobuxUpsellStarted()
        end

        function v1.signalPurchaseSuccess(a1, a2, a3, a4)
            -- Line: 94
            -- upvalues: MarketplaceService (upval), Players (upval)
            if a2 == Enum.InfoType.Product then
                MarketplaceService:SignalClientPurchaseSuccess(a4.receipt, Players.LocalPlayer.UserId, a1)
                return
            end

            MarketplaceService:ReportAssetSale(a1, a3)
        end

        function v1.signalAdultLegalTextShown() -- Line: 102; upvalues: RbxAnalyticsService (upval)
            RbxAnalyticsService:SetRBXEvent(
                "client",
                "InGamePrompt",
                "AdultLegalTextShown",
                {gameID = game.GameId}
            )
        end

        function v1.signalFailedPurchasePostUpsell()
            -- Line: 106
            -- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (val)
            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:ReportCounter("FailedBalanceCheckPostUpsell" .. (GetPlatformString()))
        end

        function v1.signalProductPurchaseShown(a1, a2)
            -- Line: 110
            -- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (val)
            local v1 = {gameID = game.GameId, productId = a1, requestType = tostring(a2)}

            if not RunService:IsStudio() then
                RbxAnalyticsService:SetRBXEvent(
                    "client",
                    "InGamePrompt",
                    "ProductPurchaseShown",
                    v1 or {}
                )
            end

            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:ReportCounter("ProductPurchaseShown" .. (GetPlatformString()))
        end

        function v1.signalProductPurchaseUpsellShown(a1, a2, a3)
            -- Line: 119
            -- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (val)
            local v1 = {
                gameID = game.GameId,
                productId = a1,
                requestType = tostring(a2),
                iapProductId = a3,
            }

            if not RunService:IsStudio() then
                RbxAnalyticsService:SetRBXEvent(
                    "client",
                    "InGamePrompt",
                    "ProductPurchaseUpsellShown",
                    v1 or {}
                )
            end

            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:ReportCounter("ProductPurchaseUpsellShown" .. (GetPlatformString()))
        end

        function v1.signalProductPurchaseConfirmed(a1, a2)
            -- Line: 129
            -- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (val)
            local v1 = {gameID = game.GameId, productId = a1, requestType = tostring(a2)}

            if not RunService:IsStudio() then
                RbxAnalyticsService:SetRBXEvent(
                    "client",
                    "InGamePrompt",
                    "ProductPurchaseConfirmed",
                    v1 or {}
                )
            end

            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:ReportCounter("ProductPurchaseConfirmed" .. (GetPlatformString()))
        end

        function v1.signalProductPurchaseUpsellConfirmed(a1, a2, a3)
            -- Line: 138
            -- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (val)
            local v1 = {
                gameID = game.GameId,
                productId = a1,
                requestType = tostring(a2),
                iapProductId = a3,
            }

            if not RunService:IsStudio() then
                RbxAnalyticsService:SetRBXEvent(
                    "client",
                    "InGamePrompt",
                    "ProductPurchaseUpsellConfirmed",
                    v1 or {}
                )
            end

            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:ReportCounter("ProductPurchaseUpsellConfirmed" .. (GetPlatformString()))
        end

        function v1.signalScaryModalShown(a1, a2, a3)
            -- Line: 148
            -- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (val)
            local v1 = {
                gameID = game.GameId,
                productId = a1,
                requestType = a2,
                iapProductId = a3 or "",
            }

            if not RunService:IsStudio() then
                RbxAnalyticsService:SetRBXEvent(
                    "client",
                    "InGamePrompt",
                    "ScaryModalShown",
                    v1 or {}
                )
            end

            v1 = "ScaryModalShown" .. a2

            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:ReportCounter(v1 .. (GetPlatformString()))
        end

        function v1.signalScaryModalConfirmed(a1, a2, a3)
            -- Line: 158
            -- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (val)
            local v1 = {
                gameID = game.GameId,
                productId = a1,
                requestType = a2,
                iapProductId = a3 or "",
            }

            if not RunService:IsStudio() then
                RbxAnalyticsService:SetRBXEvent(
                    "client",
                    "InGamePrompt",
                    "ScaryModalConfirmed",
                    v1 or {}
                )
            end

            v1 = "ScaryModalConfirmed" .. a2

            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:ReportCounter(v1 .. (GetPlatformString()))
        end

        function v1.signalScaryModalCanceled(a1, a2, a3)
            -- Line: 168
            -- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (val)
            local v1 = {
                gameID = game.GameId,
                productId = a1,
                requestType = a2,
                iapProductId = a3 or "",
            }

            if not RunService:IsStudio() then
                RbxAnalyticsService:SetRBXEvent(
                    "client",
                    "InGamePrompt",
                    "ScaryModalCanceled",
                    v1 or {}
                )
            end

            v1 = "ScaryModalCanceled" .. a2

            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:ReportCounter(v1 .. (GetPlatformString()))
        end

        function v1.signalXboxInGamePurchaseCanceled(a1, a2, a3)
            -- Line: 178
            -- upvalues: RunService (upval), RbxAnalyticsService (upval)
            local v1 = {
                gameID = game.GameId,
                productId = a1,
                requestType = a2,
                iapProductId = a3 or "",
            }

            if not RunService:IsStudio() then
                RbxAnalyticsService:SetRBXEvent(
                    "client",
                    "InGamePrompt",
                    "XboxPaymentsInGamePurchaseCanceled",
                    v1 or {}
                )
            end

            if not RunService:IsStudio() then
                RbxAnalyticsService:ReportCounter("XboxPaymentsInGamePurchaseCanceled")
            end
        end

        function v1.signalXboxInGamePurchaseSuccess(a1, a2, a3)
            -- Line: 190
            -- upvalues: RunService (upval), RbxAnalyticsService (upval)
            local v1 = {
                gameID = game.GameId,
                productId = a1,
                requestType = a2,
                iapProductId = a3 or "",
            }

            if not RunService:IsStudio() then
                RbxAnalyticsService:SetRBXEvent(
                    "client",
                    "InGamePrompt",
                    "XboxPaymentsInGamePurchaseSuccess",
                    v1 or {}
                )
            end

            if not RunService:IsStudio() then
                RbxAnalyticsService:ReportCounter("XboxPaymentsInGamePurchaseSuccess")
            end
        end

        function v1.signalXboxInGamePurchaseFailure(a1, a2, a3)
            -- Line: 202
            -- upvalues: RunService (upval), RbxAnalyticsService (upval)
            local v1 = {
                gameID = game.GameId,
                productId = a1,
                requestType = a2,
                iapProductId = a3 or "",
            }

            if not RunService:IsStudio() then
                RbxAnalyticsService:SetRBXEvent(
                    "client",
                    "InGamePrompt",
                    "XboxPaymentsInGamePurchaseFailure",
                    v1 or {}
                )
            end

            if not RunService:IsStudio() then
                RbxAnalyticsService:ReportCounter("XboxPaymentsInGamePurchaseFailure")
            end
        end

        function v1.signalTwoSVSettingsErrorShown(a1, a2)
            -- Line: 214
            -- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (val)
            local v1 = {gameID = game.GameId, productId = a1, requestType = a2}

            if not RunService:IsStudio() then
                RbxAnalyticsService:SetRBXEvent(
                    "client",
                    "InGamePrompt",
                    "2SVSettingsErrorShown",
                    v1 or {}
                )
            end

            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:ReportCounter("2SVSettingsErrorShown" .. (GetPlatformString()))
        end

        function v1.signalTwoSVSettingsErrorConfirmed(a1, a2)
            -- Line: 223
            -- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (val)
            local v1 = {gameID = game.GameId, productId = a1, requestType = a2}

            if not RunService:IsStudio() then
                RbxAnalyticsService:SetRBXEvent(
                    "client",
                    "InGamePrompt",
                    "2SVSettingsErrorConfirmed",
                    v1 or {}
                )
            end

            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:ReportCounter("2SVSettingsErrorConfirmed" .. (GetPlatformString()))
        end

        function v1.signalRobuxUpsellInGameIXP(a1)
            -- Line: 232
            -- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (val)
            if not RunService:IsStudio() then
                RbxAnalyticsService:SetRBXEvent(
                    "client",
                    "InGamePrompt",
                    "RobuxUpsellInGameIXP",
                    {} or {}
                )
            end

            if a1 then
                if RunService:IsStudio() then
                    return
                end

                RbxAnalyticsService:ReportCounter("RobuxUpsellInGameIXP" .. (GetPlatformString()))
            end
        end

        function v1.signalAvatarCreationPurchaseSubmit()
            -- Line: 239
            -- upvalues: RbxAnalyticsService (upval), RunService (upval), GetPlatformString (val)
            RbxAnalyticsService:SetRBXEvent(
                "client",
                "InGamePrompt",
                "AvatarCreationPurchaseSubmit",
                {gameID = game.GameId}
            )

            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:ReportCounter("AvatarCreationPurchaseSubmit" .. (GetPlatformString()))
        end

        function v1.signalUserSettingEligibilityModal(a1)
            -- Line: 244
            -- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (val)
            local v1 = {gameID = game.GameId, requestType = a1}

            if not RunService:IsStudio() then
                RbxAnalyticsService:SetRBXEvent(
                    "client",
                    "InGamePrompt",
                    "UserSettingEligibilityModalShown",
                    v1 or {}
                )
            end

            v1 = "UserSettingEligibilityModalShown" .. a1

            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:ReportCounter(v1 .. (GetPlatformString()))
        end

        function v1.signalEconomicRestrictionError(a1, a2)
            -- Line: 252
            -- upvalues: RunService (upval), RbxAnalyticsService (upval)
            local v1 = {gameID = game.GameId, violationType = a1, timeoutMinutes = a2}

            if RunService:IsStudio() then
                return
            end

            RbxAnalyticsService:SetRBXEvent(
                "client",
                "InGamePrompt",
                "EconomicRestrictionErrorShown",
                v1 or {}
            )
        end

        return v1
    end,
}