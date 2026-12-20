-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.MenuConfigs.Players.MethodOfAbuseModalMenuConfig
-- Decompile time: 2.01 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CoreGui = game:GetService("CoreGui")

require(AbuseReportMenu.Components.Types)

local CorePackages = game:GetService("CorePackages")
local Constants = require(AbuseReportMenu.Components.Constants)
local getAvailableMethodsOfAbuse = require(AbuseReportMenu.Utility.getAvailableMethodsOfAbuse)
local TnSIXPWrapper = require(AbuseReportMenu.IXP.TnSIXPWrapper)
local RobloxGui = CoreGui.RobloxGui
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local Cryo = require(CorePackages.Packages.Cryo)

return {
    componentType = "modalSelector",
    fieldLabel = "MethodOfAbuse",
    componentName = "MethodOfAbuse",
    getIsVisible = function(a1) -- Line: 15; upvalues: TnSIXPWrapper (val)
        return a1.isVoiceEnabled or TnSIXPWrapper.getReportAnythingAvatarEnabled()
    end,
    getMenuItems = function(a1)
        -- Line: 18
        -- upvalues: Cryo (val), default (val), getAvailableMethodsOfAbuse (val), TnSIXPWrapper (val)
        return getAvailableMethodsOfAbuse(a1.isVoiceEnabled and not Cryo.isEmpty(default:getRecentUsersInteractionData()), TnSIXPWrapper.getReportAnythingAvatarEnabled())
    end,
    getSelectedValue = function(a1) -- Line: 24
        return a1.methodOfAbuse
    end,
    onUpdateSelectedOption = function(a1, a2, a3, a4) -- Line: 27; upvalues: Constants (val)
        a3({
            type = Constants.PlayerMenuActions.UpdateMethodOfAbuse,
            methodOfAbuse = a1.identifier,
        })

        if a1.identifier ~= a2.methodOfAbuse then
            a4.reportAnythingDispatch({type = Constants.ReportAnythingActions.ClearAnnotationFlowProperties})
            a4.analyticsDispatch({type = Constants.AnalyticsActions.IncrementTypeofabuseChanged})

            a4.analyticsDispatch({
                type = Constants.AnalyticsActions.SetTypeOfAbuseSelection,
                selection = a1.identifier,
            })
        end
    end,
}