-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.MenuConfigs.Players.SubmitReportButtonMenuConfig
-- Decompile time: 7.50 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local RobloxGui = game:GetService("CoreGui").RobloxGui

require(AbuseReportMenu.Components.Types)

local getToastMessageFromAbuseReason = require(AbuseReportMenu.MenuConfigs.getToastMessageFromAbuseReason)
local createVoiceAbuseReportRequest = require(RobloxGui.Modules.VoiceChat.createVoiceAbuseReportRequest)
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local AbuseReportBuilder = require(AbuseReportMenu.ReportAnything.Utility.AbuseReportBuilder)
local ReportAbuseAnalytics = require(AbuseReportMenu.Analytics.ReportAbuseAnalytics)
local Constants = require(AbuseReportMenu.Components.Constants)
local TnSIXPWrapper = require(AbuseReportMenu.IXP.TnSIXPWrapper)
local Cryo = require(CorePackages.Packages.Cryo)

function isEligibleForVoiceSubmit(a1, a2) -- Line: 17; upvalues: Players (val)
    local v1 = false

    if a1.allegedAbuser ~= nil then
        v1 = false

        if a1.allegedAbuserId ~= nil then
            v1 = false

            if a1.abuseReason ~= nil then
                v1 = false

                if a1.methodOfAbuse ~= nil then
                    v1 = false

                    if a2.analyticsState.menuOpenedUnixTimestampMilliseconds ~= nil then
                        v1 = Players.LocalPlayer ~= nil
                    end
                end
            end
        end
    end

    return v1
end

function isEligibleForRAOtherSubmit(a1) -- Line: 26; upvalues: Players (val)
    local v1 = false

    if a1.allegedAbuser ~= nil then
        v1 = false

        if a1.allegedAbuserId ~= nil then
            v1 = false

            if a1.abuseReason ~= nil then
                v1 = Players.LocalPlayer ~= nil
            end
        end
    end

    return v1
end

function isEligibleForTextSubmit(a1) -- Line: 32
    local v1 = false

    if a1.allegedAbuser ~= nil then
        v1 = a1.abuseReason ~= nil
    end

    return v1
end

return {
    componentType = "button",
    variant = "primary",
    fieldLabel = "",
    componentName = "SubmitButton",
    getIsVisible = function(a1) -- Line: 38
        return true
    end,
    getIconSrc = function(a1) -- Line: 42
        return ""
    end,
    getButtonLabel = function(a1) -- Line: 45
        return "SubmitButton"
    end,
    getIsDisabled = function(a1, a2) -- Line: 48; upvalues: Constants (val), TnSIXPWrapper (val)
        local methodOfAbuse = a1.methodOfAbuse

        if methodOfAbuse == Constants.AbuseMethods.VoiceChat then
            return not isEligibleForVoiceSubmit(a1, a2)
        end

        if methodOfAbuse ~= Constants.AbuseMethods.TextChat and methodOfAbuse ~= nil then
            if methodOfAbuse == Constants.AbuseMethods.Other
                and not TnSIXPWrapper.getReportAnythingAvatarEnabled() then
                return not isEligibleForTextSubmit(a1)
            end

            if methodOfAbuse ~= Constants.AbuseMethods.Other
                and methodOfAbuse ~= Constants.AbuseMethods.Avatar then
                return false
            end

            return not isEligibleForRAOtherSubmit(a1)
        end

        return not isEligibleForTextSubmit(a1)
    end,
    onClick = function(a1, a2, a3)
        -- Line: 63
        -- upvalues: Constants (val), createVoiceAbuseReportRequest (val), Players (val), default (val), Cryo (val)
        -- upvalues: TnSIXPWrapper (val), getToastMessageFromAbuseReason (val), AbuseReportBuilder (val)
        -- upvalues: ReportAbuseAnalytics (val)
        local allegedAbuser = a1.allegedAbuser
        local allegedAbuserId = a1.allegedAbuserId
        local abuseReason = a1.abuseReason
        local methodOfAbuse = a1.methodOfAbuse
        local menuOpenedUnixTimestampMilliseconds = a3.analyticsState.menuOpenedUnixTimestampMilliseconds

        if methodOfAbuse == Constants.AbuseMethods.VoiceChat then
            if not isEligibleForVoiceSubmit(a1, a3) then
                return
            end

            pcall(function()
                -- Line: 76
                -- upvalues: createVoiceAbuseReportRequest (upval), Players (upval), default (upval)
                -- upvalues: allegedAbuserId (val), a1 (val), abuseReason (val)
                -- upvalues: menuOpenedUnixTimestampMilliseconds (val), Cryo (upval), Constants (upval), a3 (val)
                -- upvalues: allegedAbuser (val)
                task.spawn(function()
                    -- Line: 77
                    -- upvalues: createVoiceAbuseReportRequest (upval), Players (upval), default (upval)
                    -- upvalues: allegedAbuserId (upval), a1 (upval), abuseReason (upval)
                    -- upvalues: menuOpenedUnixTimestampMilliseconds (upval), Cryo (upval), Constants (upval)
                    -- upvalues: a3 (upval), allegedAbuser (upval)
                    local v1 = createVoiceAbuseReportRequest(
                        Players,
                        default,
                        {
                            localUserId = Players.LocalPlayer.UserId,
                            abuserUserId = allegedAbuserId,
                            abuseComment = a1.comment,
                            abuseReason = abuseReason,
                            inExpMenuOpenedUnixMilli = menuOpenedUnixTimestampMilliseconds,
                            sortedPlayerListUserIds = Cryo.List.map(
                                a1.playerObjects,
                                function(a1) -- Line: 84
                                    return a1.UserId
                                end
                            ),
                            abuseVector = Constants.AbuseVector.Voice,
                        }
                    )
                    Players:ReportAbuseV3(Players.LocalPlayer, v1)
                    a3.analyticsDispatch({type = Constants.AnalyticsActions.SetSubmissionCompleted})
                    a3.showReportSentPage(allegedAbuser)
                end)
            end)

            return
        end

        if methodOfAbuse ~= Constants.AbuseMethods.TextChat then
            if methodOfAbuse == Constants.AbuseMethods.Other
                and not TnSIXPWrapper.getReportAnythingAvatarEnabled() then
                if not isEligibleForTextSubmit(a1) then
                    return
                end

                spawn(function()
                    -- Line: 104
                    -- upvalues: Players (upval), allegedAbuser (val), abuseReason (val), a1 (val)
                    Players:ReportAbuse(allegedAbuser, abuseReason, a1.comment)
                end)

                a3.analyticsDispatch({type = Constants.AnalyticsActions.SetSubmissionCompleted})
                a3.onReportComplete((getToastMessageFromAbuseReason(abuseReason)))

                return
            end

            if methodOfAbuse ~= nil then
                if methodOfAbuse == Constants.AbuseMethods.Other then
                    if isEligibleForRAOtherSubmit(a1) then
                        pcall(function()
                            -- Line: 113
                            -- upvalues: AbuseReportBuilder (upval), Players (upval), allegedAbuserId (val), a1 (val)
                            -- upvalues: abuseReason (val), ReportAbuseAnalytics (upval), a3 (val), methodOfAbuse (val)
                            -- upvalues: Constants (upval), getToastMessageFromAbuseReason (upval)
                            task.spawn(function()
                                -- Line: 114
                                -- upvalues: AbuseReportBuilder (upval), Players (upval), allegedAbuserId (upval)
                                -- upvalues: a1 (upval), abuseReason (upval), ReportAbuseAnalytics (upval), a3 (upval)
                                -- upvalues: methodOfAbuse (upval), Constants (upval)
                                -- upvalues: getToastMessageFromAbuseReason (upval)
                                local v1 = AbuseReportBuilder.buildOtherReportRequest(
                                    {
                                        localUserId = Players.LocalPlayer.UserId,
                                        formSelectedAbuserUserId = allegedAbuserId,
                                        abuseComment = a1.comment,
                                        abuseReason = abuseReason,
                                        menuEntryPoint = ReportAbuseAnalytics:getAbuseReportSessionEntryPoint(),
                                        variant = AbuseReportBuilder.Constants.Variant.NM,
                                    },
                                    a3.reportAnythingState,
                                    a3.reportAnythingAnalytics.getAccumulatedParameters()
                                )

                                if not game:GetEngineFeature("WHAM2165")
                                    or methodOfAbuse ~= Constants.AbuseMethods.Avatar then
                                    Players:ReportAbuseV3(Players.LocalPlayer, v1)
                                else
                                    Players:ReportAvatarAbuse(allegedAbuserId, v1)
                                end

                                a3.analyticsDispatch({type = Constants.AnalyticsActions.SetSubmissionCompleted})

                                local v2 = getToastMessageFromAbuseReason(abuseReason, true)
                                a3.onReportComplete(v2)
                            end)
                        end)
                    end
                elseif methodOfAbuse == Constants.AbuseMethods.Avatar
                    and isEligibleForRAOtherSubmit(a1) then
                    pcall(function()
                        -- Line: 113
                        -- upvalues: AbuseReportBuilder (upval), Players (upval), allegedAbuserId (val), a1 (val)
                        -- upvalues: abuseReason (val), ReportAbuseAnalytics (upval), a3 (val), methodOfAbuse (val)
                        -- upvalues: Constants (upval), getToastMessageFromAbuseReason (upval)
                        task.spawn(function()
                            -- Line: 114
                            -- upvalues: AbuseReportBuilder (upval), Players (upval), allegedAbuserId (upval)
                            -- upvalues: a1 (upval), abuseReason (upval), ReportAbuseAnalytics (upval), a3 (upval)
                            -- upvalues: methodOfAbuse (upval), Constants (upval)
                            -- upvalues: getToastMessageFromAbuseReason (upval)
                            local v1 = AbuseReportBuilder.buildOtherReportRequest(
                                {
                                    localUserId = Players.LocalPlayer.UserId,
                                    formSelectedAbuserUserId = allegedAbuserId,
                                    abuseComment = a1.comment,
                                    abuseReason = abuseReason,
                                    menuEntryPoint = ReportAbuseAnalytics:getAbuseReportSessionEntryPoint(),
                                    variant = AbuseReportBuilder.Constants.Variant.NM,
                                },
                                a3.reportAnythingState,
                                a3.reportAnythingAnalytics.getAccumulatedParameters()
                            )

                            if not game:GetEngineFeature("WHAM2165")
                                or methodOfAbuse ~= Constants.AbuseMethods.Avatar then
                                Players:ReportAbuseV3(Players.LocalPlayer, v1)
                            else
                                Players:ReportAvatarAbuse(allegedAbuserId, v1)
                            end

                            a3.analyticsDispatch({type = Constants.AnalyticsActions.SetSubmissionCompleted})

                            local v2 = getToastMessageFromAbuseReason(abuseReason, true)
                            a3.onReportComplete(v2)
                        end)
                    end)
                end

                return
            end
        end

        if not isEligibleForTextSubmit(a1) then
            return
        end

        spawn(function() -- Line: 104; upvalues: Players (upval), allegedAbuser (val), abuseReason (val), a1 (val)
            Players:ReportAbuse(allegedAbuser, abuseReason, a1.comment)
        end)

        a3.analyticsDispatch({type = Constants.AnalyticsActions.SetSubmissionCompleted})
        a3.onReportComplete((getToastMessageFromAbuseReason(abuseReason)))
    end,
}