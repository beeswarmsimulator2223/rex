-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.MenuConfigs.Experience.SubmitReportButtonMenuConfig
-- Decompile time: 2.80 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")

require(AbuseReportMenu.Components.Types)

local Constants = require(AbuseReportMenu.Components.Constants)
local TnSIXPWrapper = require(AbuseReportMenu.IXP.TnSIXPWrapper)
local AbuseReportBuilder = require(AbuseReportMenu.ReportAnything.Utility.AbuseReportBuilder)
local ReportAbuseAnalytics = require(AbuseReportMenu.Analytics.ReportAbuseAnalytics)
local getToastMessageFromAbuseReason = require(AbuseReportMenu.MenuConfigs.getToastMessageFromAbuseReason)

return {
    componentType = "button",
    variant = "primary",
    fieldLabel = "",
    componentName = "SubmitButton",
    getIsVisible = function(a1) -- Line: 14
        return true
    end,
    getIconSrc = function(a1) -- Line: 18
        return ""
    end,
    getButtonLabel = function(a1) -- Line: 21
        return "SubmitButton"
    end,
    onClick = function(a1, a2, a3)
        -- Line: 24
        -- upvalues: Players (val), TnSIXPWrapper (val), AbuseReportBuilder (val), ReportAbuseAnalytics (val)
        -- upvalues: Constants (val), getToastMessageFromAbuseReason (val), MarketplaceService (val)
        local abuseReason = a1.abuseReason

        if abuseReason ~= nil and Players.LocalPlayer ~= nil then
            if TnSIXPWrapper.getReportAnythingExperienceEnabled() then
                local v1 = AbuseReportBuilder.buildExperienceReportRequest(
                    {
                        localUserId = Players.LocalPlayer.UserId,
                        placeId = game.PlaceId,
                        abuseComment = a1.comment,
                        abuseReason = abuseReason,
                        menuEntryPoint = ReportAbuseAnalytics:getAbuseReportSessionEntryPoint(),
                        variant = AbuseReportBuilder.Constants.Variant.NM,
                    },
                    a3.reportAnythingState,
                    a3.reportAnythingAnalytics.getAccumulatedParameters()
                )
                Players:ReportAbuseV3(Players.LocalPlayer, v1)
                a3.analyticsDispatch({type = Constants.AnalyticsActions.SetSubmissionCompleted})
                a3.onReportComplete((getToastMessageFromAbuseReason(abuseReason, true)))

                return
            end

            spawn(function()
                -- Line: 49
                -- upvalues: MarketplaceService (upval), a1 (val), Players (upval), abuseReason (val)
                local v1 = tostring(game.PlaceId)
                local u5 = "N/A"
                local u6 = "N/A"

                pcall(function() -- Line: 51; upvalues: MarketplaceService (upval), u5 (ref), u6 (ref)
                    local ProductInfoAsync = MarketplaceService:GetProductInfoAsync(game.PlaceId, Enum.InfoType.Asset)
                    u5 = ProductInfoAsync.Name
                    u6 = ProductInfoAsync.Description
                end)

                local v2 = string.format("User Report: \n    %s \nPlace Title: \n    %s \nPlaceId: \n    %s \nPlace Description: \n    %s \n", a1.comment, u5, v1, u6)
                Players:ReportAbuse(nil, abuseReason, v2)
            end)

            a3.analyticsDispatch({type = Constants.AnalyticsActions.SetSubmissionCompleted})
            a3.onReportComplete((getToastMessageFromAbuseReason(abuseReason)))
        end
    end,
}