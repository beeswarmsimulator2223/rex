-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Surfaces.SupportRegionAvatarOverlayAnalytics
-- Decompile time: 7.77 ms

local HttpService = game:GetService("HttpService")
local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent

require(Parent.Signals)

local SignalsUtils = require(Parent.SignalsUtils)
local FFlagSplitPaneAvatarMetrics = require(Parent.SharedFlags).FFlagSplitPaneAvatarMetrics
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local sendUnifiedEventLog = require(AvatarExperienceAnalytics.sendUnifiedEventLog)
local sendAXCounterV2 = require(AvatarExperienceAnalytics.sendAXCounterV2)
local Constants = require(AvatarExperienceAnalytics.Constants)
local UnifiedEventLogEnums = require(AvatarExperienceAnalytics.UnifiedEventLogEnums)
local UnifiedLoggingElementNameEnums = require(AvatarExperienceAnalytics.Enums.UnifiedLoggingElementNameEnums)
local MarketplaceUnifiedAction = UnifiedEventLogEnums.MarketplaceUnifiedAction
local u49 = nil
local u50 = nil

if FFlagSplitPaneAvatarMetrics then
    local v1, v2 = SignalsUtils.createSessionScopedSignal(false)
    u49 = v1
    u50 = v2
end

local u52 = {
    unsaved_changes = UnifiedLoggingElementNameEnums.SUPPORT_PANE_UNSAVED_DIALOG,
    no_additional_avatars = UnifiedLoggingElementNameEnums.SUPPORT_PANE_NO_ADDITIONAL_AVATARS_DIALOG,
}
local u56 = {
    previous = UnifiedLoggingElementNameEnums.SUPPORT_PANE_PREVIOUS_AVATAR_BUTTON,
    next = UnifiedLoggingElementNameEnums.SUPPORT_PANE_NEXT_AVATAR_BUTTON,
}
local u59 = {
    save = UnifiedLoggingElementNameEnums.SUPPORT_PANE_UNSAVED_DIALOG_SAVE_BUTTON,
    switch_anyway = UnifiedLoggingElementNameEnums.SUPPORT_PANE_UNSAVED_DIALOG_SWITCH_ANYWAY_BUTTON,
    close = UnifiedLoggingElementNameEnums.SUPPORT_PANE_UNSAVED_DIALOG_CLOSE_BUTTON,
}
local u63 = {
    create_avatar = UnifiedLoggingElementNameEnums.SUPPORT_PANE_NO_ADDITIONAL_AVATARS_DIALOG_CREATE_BUTTON,
    cancel = UnifiedLoggingElementNameEnums.SUPPORT_PANE_NO_ADDITIONAL_AVATARS_DIALOG_CANCEL_BUTTON,
}

local function sendUnifiedClick(a1, a2)
    -- Line: 56
    -- upvalues: sendUnifiedEventLog (val), MarketplaceUnifiedAction (val), UnifiedLoggingSurface (val)
    -- upvalues: HttpService (val), FFlagSplitPaneAvatarMetrics (val), sendAXCounterV2 (val), Constants (val)
    -- types: a1: string, a2: table?
    sendUnifiedEventLog({
        action = MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
        surface = UnifiedLoggingSurface.SUPPORT_PANE_AVATAR_OVERLAY,
        elementName = a1,
        elementMetadata = if not a2 then nil else HttpService:JSONEncode(a2),
    })

    if FFlagSplitPaneAvatarMetrics then
        sendAXCounterV2(
            Constants.AVATAR_EVENT_COUNTER_NAME.SupportRegionAvatarOverlayControlPressed,
            {control = a1}
        )
    end
end

return {
    Dialog = {UnsavedChanges = "unsaved_changes", NoAdditionalAvatars = "no_additional_avatars"},
    logDialogShown = function(a1)
        -- Line: 73
        -- upvalues: u52 (val), sendUnifiedEventLog (val), MarketplaceUnifiedAction (val), UnifiedLoggingSurface (val)
        -- upvalues: sendAXCounterV2 (val), Constants (val)
        -- types: a1: string
        local v1 = u52[a1]
        sendUnifiedEventLog({
            action = MarketplaceUnifiedAction.UI_ELEMENT_IMPRESSION,
            surface = UnifiedLoggingSurface.SUPPORT_PANE_AVATAR_OVERLAY,
            elementName = v1,
        })

        sendAXCounterV2(
            Constants.AVATAR_EVENT_COUNTER_NAME.SupportRegionAvatarOverlayDialogShown,
            {dialog = v1}
        )
    end,
    logPageView = function()
        -- Line: 84
        -- upvalues: FFlagSplitPaneAvatarMetrics (val), u49 (ref), u50 (ref), sendAXCounterV2 (val), Constants (val)
        -- upvalues: sendUnifiedEventLog (val), MarketplaceUnifiedAction (val), UnifiedLoggingSurface (val)
        -- upvalues: UnifiedLoggingElementNameEnums (val)
        if FFlagSplitPaneAvatarMetrics then
            if u49(false) then
                return
            end

            u50(true)
            sendAXCounterV2(Constants.AVATAR_EVENT_COUNTER_NAME.SupportRegionAvatarOverlayPageView)
        end

        sendUnifiedEventLog({
            action = MarketplaceUnifiedAction.PAGE_VIEW,
            surface = UnifiedLoggingSurface.SUPPORT_PANE_AVATAR_OVERLAY,
            elementName = UnifiedLoggingElementNameEnums.SUPPORT_PANE_AVATAR_OVERLAY,
        })
    end,
    logProfileChipClick = function() -- Line: 99; upvalues: sendUnifiedClick (val), UnifiedLoggingElementNameEnums (val)
        sendUnifiedClick(UnifiedLoggingElementNameEnums.SUPPORT_PANE_PROFILE_CHIP)
    end,
    logEditAvatarClick = function() -- Line: 103; upvalues: sendUnifiedClick (val), UnifiedLoggingElementNameEnums (val)
        sendUnifiedClick(UnifiedLoggingElementNameEnums.SUPPORT_PANE_EDIT_AVATAR_BUTTON)
    end,
    logChevronClick = function(a1, a2) -- Line: 107; upvalues: sendUnifiedClick (val), u56 (val); types: a1: string, a2: boolean
        sendUnifiedClick(
            u56[a1],
            {direction = a1, target_data_ready = a2}
        )
    end,
    logUnsavedDialogClick = function(a1) -- Line: 114; upvalues: sendUnifiedClick (val), u59 (val); types: a1: string
        sendUnifiedClick(u59[a1])
    end,
    logNoAdditionalAvatarsDialogClick = function(a1) -- Line: 118; upvalues: sendUnifiedClick (val), u63 (val); types: a1: string
        sendUnifiedClick(u63[a1])
    end,
}