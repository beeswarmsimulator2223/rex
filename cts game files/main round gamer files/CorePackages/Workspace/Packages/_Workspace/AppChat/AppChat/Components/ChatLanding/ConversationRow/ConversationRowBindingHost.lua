-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationRow.ConversationRowBindingHost
-- Decompile time: 1.66 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local ConversationRowView = require(script.Parent.ConversationRowView)
local useConversationRowBindingPresentation = require(script.Parent.useConversationRowBindingPresentation)
local useMarkedRowRef = require(script.Parent.useMarkedRowRef)

return React.memo(function(a1)
    -- Line: 23
    -- upvalues: useConversationRowBindingPresentation (val), useMarkedRowRef (val), React (val), SignalsReact (val)
    -- upvalues: ConversationRowView (val)
    -- types: a1: table
    local v1 = useConversationRowBindingPresentation({itemSignal = a1.itemSignal})
    local v2 = useMarkedRowRef(a1.itemSignal, v1.rowRef)
    local useCallback = React.useCallback
    local v3 = {a1.itemSignal}
    local v4 = SignalsReact.useSignalState(
        (useCallback(
            function(a1_2) -- Line: 28; upvalues: a1 (val)
                return a1.itemSignal(a1_2).hideDivider == true
            end,
            v3
        ))
    )

    if not v1.hasConversation then
        return nil
    end

    return React.createElement(
        ConversationRowView,
        {
            itemSignal = a1.itemSignal,
            entryHeight = v1.entryHeight,
            pagePaddingLeft = v1.pagePaddingLeft,
            pagePaddingRight = v1.pagePaddingRight,
            testId = v1.testId,
            locatorTitle = v1.locatorTitle,
            title = v1.title,
            subtitleText = v1.subtitleText,
            timestampText = v1.timestampText,
            showSubscriptionBadge = v1.showSubscriptionBadge,
            showUnread = v1.showUnread,
            showSquadButton = v1.showSquadButton,
            showTimestamp = v1.showTimestamp,
            squadLocation = v1.squadLocation,
            rowRef = v2 or v1.rowRef,
            onRowActivated = v1.onRowActivated,
            onSquadActivated = v1.onSquadActivated,
            showBackground = v1.showBackground,
            debugCellValue = v1.debugCellValue,
            hideDivider = v4,
        }
    )
end)