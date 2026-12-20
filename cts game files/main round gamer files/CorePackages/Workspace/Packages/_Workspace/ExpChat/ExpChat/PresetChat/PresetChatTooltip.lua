-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.PresetChatTooltip
-- Decompile time: 5.50 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local Coachmark = Foundation.Coachmark
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local ExpChatShared = require(Parent.ExpChatShared)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local FFlagExpChatUseUnifiedTooltipStore = ExpChatShared.Flags.FFlagExpChatUseUnifiedTooltipStore
local FFlagExpChatPresetFullWidthButtonFixes = require(ExpChat.Flags.FFlagExpChatPresetFullWidthButtonFixes)
local Constants = require(ExpChat.PresetChat.Constants)
local Localization = require(ExpChat.Localization)
local GetChatTooltipStore = require(ExpChat.Stores.GetChatTooltipStore)
local useChatTooltipLifecycle = require(ExpChat.ChatWindow.UI.useChatTooltipLifecycle)

return React.memo(function(a1)
    -- Line: 42
    -- upvalues: FFlagExpChatPresetChatEnabled (val), FFlagExpChatUseUnifiedTooltipStore (val), React (val)
    -- upvalues: GetChatTooltipStore (val), SignalsReact (val), useChatTooltipLifecycle (val), Localization (val)
    -- upvalues: ExpChatShared (val), Constants (val), FFlagExpChatPresetFullWidthButtonFixes (val), Coachmark (val)
    -- upvalues: PopoverSide (val), PopoverAlign (val)
    -- types: a1: table
    if FFlagExpChatPresetChatEnabled and FFlagExpChatUseUnifiedTooltipStore then
        local u11 = SignalsReact.useSignalState((GetChatTooltipStore(false)).getShouldShow("PresetChatTooltip"))
        local u15 = useChatTooltipLifecycle({tooltipKey = "PresetChatTooltip", targetTextChannel = a1.targetTextChannel})
        local v1 = Localization.useLocalization({
            headerText = "CoreScripts.TextChat.Tooltip.QuickWords.Header",
            bodyText = "CoreScripts.TextChat.Tooltip.QuickWords.Body",
        })
        local useCallback = React.useCallback
        local v2 = {u15.onDismiss}
        local v3 = useCallback(
            function() -- Line: 60; upvalues: u15 (val), ExpChatShared (upval), Constants (upval)
                u15.onDismiss()

                ExpChatShared.Analytics:TelemetryLogEvent(
                    ExpChatShared.Analytics.ExpChatPresetActionConfig,
                    {
                        event_type = Constants.Analytics.EventTypes.Dismiss,
                        component = Constants.Analytics.Components.PresetTooltip,
                    },
                    ExpChatShared.Analytics.DefaultStandardizedFields
                )
            end,
            v2
        )
        local v4 = {u11}

        React.useEffect(
            function() -- Line: 69; upvalues: u11 (val), ExpChatShared (upval), Constants (upval)
                if u11 then
                    ExpChatShared.Analytics:TelemetryLogEvent(
                        ExpChatShared.Analytics.ExpChatPresetActionConfig,
                        {
                            event_type = Constants.Analytics.EventTypes.Show,
                            component = Constants.Analytics.Components.PresetTooltip,
                        },
                        ExpChatShared.Analytics.DefaultStandardizedFields
                    )
                end
            end,
            v4
        )

        if not u11 then
            return React.createElement(React.Fragment, nil, a1.children)
        end

        if FFlagExpChatPresetFullWidthButtonFixes and a1.anchorRef ~= nil then
            return React.createElement(
                React.Fragment,
                nil,
                a1.children,
                React.createElement(
                    Coachmark,
                    {
                        title = v1.headerText,
                        text = v1.bodyText,
                        isOpen = u15.isActive,
                        onClose = v3,
                        side = PopoverSide.Right,
                        align = PopoverAlign.Center,
                        anchorRef = a1.anchorRef,
                    }
                )
            )
        end

        return React.createElement(
            Coachmark,
            {
                title = v1.headerText,
                text = v1.bodyText,
                isOpen = u15.isActive,
                onClose = v3,
                side = PopoverSide.Right,
                align = PopoverAlign.Center,
            },
            a1.children
        )
    end

    return React.createElement(React.Fragment, nil, a1.children)
end)