-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.Components.ChatInterventionGenericToast
-- Decompile time: 3.51 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local Images = UIBlox.App.ImageSet.Images
local useTokens = Foundation.Hooks.useTokens
local InExperienceInterventionAnalytics = require(InExperienceIntervention.InExperienceInterventionAnalytics)
local Toast = UIBlox.App.Dialog.Toast
local u31 = game:DefineFastInt("InExperienceInterventionToastDuration", 5)

function ChatNudgeToast(a1)
    -- Line: 25
    -- upvalues: React (val), useTokens (val), InExperienceInterventionAnalytics (val), Toast (val), Images (val)
    -- upvalues: u31 (val)
    -- types: a1: table
    local u6 = React.useRef(DateTime.now().UnixTimestampMillis)
    local v1 = useTokens()
    local createElement = React.createElement
    local v2 = {
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        DisplayOrder = 7,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {}
    local v5 = {toastTitle = a1.toastTitle}
    local v6 = {Transparency = 0}
    local iconColor = a1.iconColor or v1.Color.System.Warning.Color3
    v6.Color = iconColor
    v5.iconColorStyle = v6
    v5.iconImage = Images["icons/status/error_large"]
    v5.iconSize = Vector2.new(36, 36)

    function v5.onAppeared() -- Line: 29; upvalues: u6 (val), InExperienceInterventionAnalytics (upval), a1 (val)
        u6.current = DateTime.now().UnixTimestampMillis
        InExperienceInterventionAnalytics.sendAnalyticsEvent(a1.toastAppearEventName, a1.interventionType, u6.current, a1.eventId, a1.violatingChatLine, a1.remainingDurationSec)
    end

    v5.toastSubtitle = a1.toastBody
    v5.sequenceNumber = DateTime.now().UnixTimestamp

    function v5.onTouchSwipeUp() -- Line: 41; upvalues: InExperienceInterventionAnalytics (upval), a1 (val), u6 (val)
        InExperienceInterventionAnalytics.sendAnalyticsEvent(a1.toastDismissEventName, a1.interventionType, u6.current, a1.eventId, a1.violatingChatLine, a1.remainingDurationSec)
    end

    v4.toastContent = v5
    v4.duration = u31
    v3.Toast = createElement_2(Toast, v4)

    return createElement("ScreenGui", v2, v3)
end

return ChatNudgeToast