-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.PresetChatButton
-- Decompile time: 10.39 ms

local HttpService = game:GetService("HttpService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ExpChatShared = require(Parent.ExpChatShared)
local SignalsReact = require(Parent.SignalsReact)
local Config = require(ExpChat.Config)
local Constants = require(ExpChat.PresetChat.Constants)
local GetPresetChatStore = require(ExpChat.Stores.GetPresetChatStore)
local GetChatTooltipStore = require(ExpChat.Stores.GetChatTooltipStore)
local Localization = require(ExpChat.Localization)
local PresetChatTooltip = require(script.Parent.PresetChatTooltip)
local hasPresetEmoji = require(script.Parent.hasPresetEmoji)
local setIsPresetTrayOpen = require(script.Parent.Thunks.setIsPresetTrayOpen)
local FFlagExpChatUseUnifiedTooltipStore = ExpChatShared.Flags.FFlagExpChatUseUnifiedTooltipStore
local FFlagExpChatCenterMobilePresetButton = require(ExpChat.Flags.FFlagExpChatCenterMobilePresetButton)
local FFlagExpChatPresetFullWidthButtonFixes = require(ExpChat.Flags.FFlagExpChatPresetFullWidthButtonFixes)
local FFlagExpChatPresetEntryPointClickAction = require(ExpChat.Flags.FFlagExpChatPresetEntryPointClickAction)
local FFlagExpChatPresetChatCircleFaceEmojiEntryPointRolloutEnabled = require(ExpChat.Flags.FFlagExpChatPresetChatCircleFaceEmojiEntryPointRolloutEnabled)
local ExpChatPresetChatEmojiTabExperimentation = (require(Parent.SocialExperiments)).ExpChatPresetChatEmojiTabExperimentation

return React.memo(function(a1)
    -- Line: 35
    -- upvalues: React (val), FFlagExpChatPresetFullWidthButtonFixes (val), Localization (val), GetPresetChatStore (val)
    -- upvalues: SignalsReact (val), FFlagExpChatPresetChatCircleFaceEmojiEntryPointRolloutEnabled (val)
    -- upvalues: hasPresetEmoji (val), ExpChatPresetChatEmojiTabExperimentation (val)
    -- upvalues: FFlagExpChatUseUnifiedTooltipStore (val), GetChatTooltipStore (val), setIsPresetTrayOpen (val)
    -- upvalues: ExpChatShared (val), Constants (val), FFlagExpChatPresetEntryPointClickAction (val), HttpService (val)
    -- upvalues: Foundation (val), Config (val), PresetChatTooltip (val), FFlagExpChatCenterMobilePresetButton (val)
    -- types: a1: table
    local v1
    local u4 = React.useRef(false)
    local v2 = if not FFlagExpChatPresetFullWidthButtonFixes then nil else React.useRef(nil)
    local v3 = if not FFlagExpChatPresetFullWidthButtonFixes then nil else React.useRef(nil)
    local v4 = if not a1.fullWidth then v2 else v3
    local v5 = Localization.useLocalization({sendQuickWords = "CoreScripts.TextChat.Action.SendQuickWords"})
    local u31 = GetPresetChatStore(false)
    local v6 = SignalsReact.useSignalState(u31.getIsTrayOpen)
    local v7 = false

    if FFlagExpChatPresetChatCircleFaceEmojiEntryPointRolloutEnabled then
        local u41 = SignalsReact.useSignalState(u31.getCategoryGroups)
        local v8 = {u41}
        v7 = React.useMemo(
            function() -- Line: 53; upvalues: hasPresetEmoji (upval), u41 (val)
                return hasPresetEmoji(u41)
            end,
            v8
        )
    elseif ExpChatPresetChatEmojiTabExperimentation.isExperimentEnabled then
        v7 = ExpChatPresetChatEmojiTabExperimentation.getIsEmojiIconEnabled()
    end

    local v9 = {u31}
    local v10 = React.useCallback(
        function()
            -- Line: 60
            -- upvalues: FFlagExpChatUseUnifiedTooltipStore (upval), GetChatTooltipStore (upval), u4 (val), u31 (val)
            -- upvalues: setIsPresetTrayOpen (upval), ExpChatShared (upval), Constants (upval)
            -- upvalues: FFlagExpChatPresetEntryPointClickAction (upval), HttpService (upval)
            local v1, v2

            if FFlagExpChatUseUnifiedTooltipStore then
                v1 = GetChatTooltipStore(false)

                if not u4.current then
                    u4.current = true
                    v1.reportImpression("PresetChatTooltip")
                end

                v1.setIsDismissed("PresetChatTooltip", true)
            end

            v1 = u31.getIsTrayOpen(false)
            setIsPresetTrayOpen(u31, not v1)

            local Analytics = ExpChatShared.Analytics
            local ExpChatPresetActionConfig = ExpChatShared.Analytics.ExpChatPresetActionConfig
            local v3 = {
                event_type = Constants.Analytics.EventTypes.Click,
                component = Constants.Analytics.Components.PresetEntryPointButton,
            }

            if not FFlagExpChatPresetEntryPointClickAction then
                v2 = nil
            else
                v2 = HttpService
                local v4 = {}
                local Close = if not v1 then
                    Constants.Analytics.ClickActions.Open
                else
                    Constants.Analytics.ClickActions.Close
                v4.click_action = Close
                v2 = v2:JSONEncode(v4)
            end

            v3.extra_json = v2
            Analytics:TelemetryLogEvent(ExpChatPresetActionConfig, v3, ExpChatShared.Analytics.DefaultStandardizedFields)
        end,
        v9
    )

    if not a1.fullWidth then
        local createElement_2 = React.createElement
        local IconButton = Foundation.IconButton
        local v11 = {isDisabled = false, testId = "--social-exp-chat-iconbutton-quick-words"}
        local v12 = {}
        local EmojiIcon = if not v7 then
            Config.PresetChat.Icon
        else
            Config.PresetChat.EmojiIcon
        v12.name = EmojiIcon
        local IconVariantActive = if not v6 then
            Config.PresetChat.IconVariant
        else
            Config.PresetChat.IconVariantActive
        v12.variant = IconVariantActive
        v11.icon = v12
        v11.variant = Foundation.Enums.ButtonVariant.Standard
        local size = if a1.size == nil then
            Foundation.Enums.InputSize.Small
        else
            a1.size
        v11.size = size
        v11.isCircular = if a1.isCircular == nil then true else a1.isCircular
        v11.onActivated = v10
        v11.ref = if not FFlagExpChatPresetFullWidthButtonFixes then nil else v4
        v1 = createElement_2(IconButton, v11)
    else
        v1 = React.createElement(
            Foundation.Button,
            {
                testId = "--social-exp-chat-button-send-quick-words",
                fillBehavior = Foundation.Enums.FillBehavior.Fit,
                onActivated = v10,
                text = v5.sendQuickWords,
                variant = Foundation.Enums.ButtonVariant.Standard,
                width = UDim.new(1, 0),
                ref = if not FFlagExpChatPresetFullWidthButtonFixes then nil else v4,
            }
        )
    end

    v9 = React.createElement(
        PresetChatTooltip,
        {
            targetTextChannel = a1.targetTextChannel,
            anchorRef = if not FFlagExpChatPresetFullWidthButtonFixes then nil else v4,
        },
        v1
    )

    if FFlagExpChatCenterMobilePresetButton and a1.addTopPadding ~= nil then
        return React.createElement(
            Foundation.View,
            {
                tag = {
                    ["size-full-0 auto-y"] = FFlagExpChatPresetFullWidthButtonFixes and a1.fullWidth == true,
                    ["auto-xy"] = not (FFlagExpChatPresetFullWidthButtonFixes and a1.fullWidth == true),
                },
                padding = {
                    top = UDim.new(0, if not a1.addTopPadding then 0 else 8),
                    bottom = UDim.new(0, 1),
                },
            },
            v9
        )
    end

    return v9
end)