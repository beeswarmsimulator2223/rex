-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationRow.ConversationRowView
-- Decompile time: 14.57 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local DomLocators = require(AppChat.Utils.DomLocators)
local Squads = require(Parent.Squads)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local FFlagAppChatExtendConversationListRowDividers = require(AppChat.Flags.FFlagAppChatExtendConversationListRowDividers)
local FFlagAppChatRemoveConversationListDivider = require(AppChat.Flags.FFlagAppChatRemoveConversationListDivider)
local FFlagAppChatUseBindingConversationFacePile = require(AppChat.Flags.FFlagAppChatUseBindingConversationFacePile)
local FFlagAppChatTimestampInSubtitleConversationRow = require(AppChat.Flags.FFlagAppChatTimestampInSubtitleConversationRow)
local ConversationFacePile = require(AppChat.Components.Cells.ConversationFacePile)
local ConversationFacePileBinding = require(script.Parent.ConversationFacePileBinding)
local ConversationRowSubtitle = require(script.Parent.ConversationRowSubtitle)
local useGetOneToOneFriendIdFromConversationId = require(AppChat.Hooks.useGetOneToOneFriendIdFromConversationId)
local useIsRobloxSubscriberBinding = require(Parent.UserProfiles).Hooks.useIsRobloxSubscriberBinding
local SquadButtonSourceEnum = Squads.Enums.SquadButtonSourceEnum
local SquadComponentAccessWrapper = Squads.SquadComponentAccessWrapper
local SquadJoinButton = Squads.SquadJoinButton
local u75 = React.memo(ConversationFacePile)

local function SubscriptionBadge(a1) -- Line: 71; upvalues: Foundation (val), React (val); types: a1: table
    return React.createElement(
        Foundation.View,
        {
            tag = "size-400-400",
            Name = "subscriptionBadge",
            LayoutOrder = 2,
            testId = "conversation-row-subscription-badge",
            Visible = a1.visible,
        },
        {
            icon = React.createElement(
                Foundation.Icon,
                {
                    name = Foundation.Enums.IconName.RobloxPlus,
                    size = Foundation.Enums.IconSize.Small,
                    style = (Foundation.Hooks.useTokens()).Color.Content.Emphasis,
                }
            ),
        }
    )
end

local function LegacySubscriptionBadgeHost(a1)
    -- Line: 89
    -- upvalues: SignalsReact (val), useGetOneToOneFriendIdFromConversationId (val), useIsRobloxSubscriberBinding (val)
    -- upvalues: React (val), SubscriptionBadge (val)
    -- types: a1: table
    return React.createElement(
        SubscriptionBadge,
        {
            visible = useIsRobloxSubscriberBinding((useGetOneToOneFriendIdFromConversationId((SignalsReact.useSignalState(a1.itemSignal)).id))),
        }
    )
end

local function LegacyConversationFacePileHost(a1)
    -- Line: 101
    -- upvalues: SignalsReact (val), React (val), u75 (val)
    -- types: a1: table
    local v1 = SignalsReact.useSignalState(a1.itemSignal)
    return React.createElement(
        u75,
        {
            selectable = false,
            conversationId = v1.id,
            onActivated = a1.onActivated,
            localUserId = (SignalsReact.useSignalState(v1.presentationSignal)).localUserId,
        }
    )
end

local function SquadButtonHost(a1)
    -- Line: 116
    -- upvalues: SignalsReact (val), React (val), Foundation (val), SquadComponentAccessWrapper (val)
    -- upvalues: SquadJoinButton (val), SquadButtonSourceEnum (val), FFlagDebugAppChatEnableDomLocators (val)
    -- upvalues: DomLocators (val)
    -- types: a1: table
    local v1 = SignalsReact.useSignalState(a1.itemSignal)
    local createElement = React.createElement
    local View = Foundation.View
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {parentChannelId = v1.id}
    local v4 = {}
    local createElement_3 = React.createElement
    local v5 = {
        isFullWidth = false,
        isInCard = false,
        layoutOrder = 0,
        Selectable = false,
        shouldAnimate = false,
        conversationId = v1.id,
        onActivated = a1.onActivated,
        squadButtonSource = SquadButtonSourceEnum.ConversationEntry,
        squadLocation = a1.squadLocation,
    }
    v5.testId = if not FFlagDebugAppChatEnableDomLocators then
        nil
    else
        if not a1.locatorTitle then
            nil
        else
            DomLocators.chatLandingConversationEntrySquadButton(a1.locatorTitle)
    v4.button = createElement_3(SquadJoinButton, v5)
    v2.wrapper = createElement_2(SquadComponentAccessWrapper, v3, v4)

    return createElement(
        View,
        {tag = "row align-x-right align-y-center auto-xy", LayoutOrder = 0},
        v2
    )
end

return React.memo(function(a1)
    -- Line: 149
    -- upvalues: Foundation (val), React (val), FFlagDebugAppChatEnableDomLocators (val)
    -- upvalues: FFlagAppChatExtendConversationListRowDividers (val), FFlagAppChatUseBindingConversationFacePile (val)
    -- upvalues: ConversationFacePileBinding (val), LegacyConversationFacePileHost (val), SubscriptionBadge (val)
    -- upvalues: LegacySubscriptionBadgeHost (val), FFlagAppChatTimestampInSubtitleConversationRow (val)
    -- upvalues: ConversationRowSubtitle (val), SquadButtonHost (val), FFlagAppChatRemoveConversationListDivider (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local v2 = UDim.new(0, a1.pagePaddingLeft)
    local v3 = UDim.new(0, a1.pagePaddingRight)
    local v4 = a1.showBackground ~= false
    local createElement = React.createElement
    local View = Foundation.View
    local v5 = {
        BorderSizePixel = 0,
        backgroundStyle = v1.Color.None,
        Size = UDim2.new(1, 0, 0, a1.entryHeight),
    }
    v5.testId = if not FFlagDebugAppChatEnableDomLocators then nil else a1.testId
    local v6 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v7 = {Name = "cell", tag = {["size-full"] = true, ["bg-surface-0"] = v4}}
    v7.backgroundStyle = if not v4 then v1.Color.None else nil
    v7.selection = {Selectable = true}
    v7.onActivated = a1.onRowActivated
    v7.stateLayer = if not v4 then
        nil
    else
        {affordance = Foundation.Enums.StateLayerAffordance.Background}
    v7.ref = a1.rowRef
    local v8 = {
        debugCellContainer = if not a1.debugCellValue then
            nil
        else
            React.createElement(
                "Folder",
                {},
                {
                    debugCell = React.createElement(
                        "StringValue",
                        {Value = a1.debugCellValue}
                    ),
                }
            ),
    }
    local createElement_5 = React.createElement
    local View_3 = Foundation.View
    local v9 = {}
    local createElement_6 = React.createElement
    local View_4 = Foundation.View
    local v10 = {}
    local v11 = if not FFlagAppChatUseBindingConversationFacePile then
        React.createElement(
            LegacyConversationFacePileHost,
            {itemSignal = a1.itemSignal, onActivated = a1.onRowActivated}
        )
    else
        React.createElement(
            ConversationFacePileBinding,
            {itemSignal = a1.itemSignal}
        )
    v10.facePile = v11
    v9.avatar = createElement_6(
        View_4,
        {tag = "size-1000-1000", LayoutOrder = 0},
        v10
    )
    local createElement_9 = React.createElement
    local View_5 = Foundation.View
    v10 = {}
    local createElement_10 = React.createElement
    local View_6 = Foundation.View
    local v12 = {}
    local createElement_11 = React.createElement
    local View_7 = Foundation.View
    local v13 = {}
    local createElement_12 = React.createElement
    local View_8 = Foundation.View
    local v14 = {
        title = React.createElement(
            Foundation.Text,
            {
                tag = "shrink auto-xy text-title-large text-align-x-left text-truncate-split content-default",
                Name = "title",
                LayoutOrder = 1,
                Text = a1.title,
            }
        ),
    }
    local v15 = if not FFlagAppChatUseBindingConversationFacePile then
        React.createElement(
            LegacySubscriptionBadgeHost,
            {itemSignal = a1.itemSignal}
        )
    else
        React.createElement(
            SubscriptionBadge,
            {visible = a1.showSubscriptionBadge}
        )
    v14.subscriptionBadge = v15
    v13.titleContainer = createElement_12(
        View_8,
        {
            tag = "row align-y-center gap-xxsmall size-full-0 auto-y clip",
            Name = "titleContainer",
            LayoutOrder = 1,
        },
        v14
    )
    v13.subtitle = if not FFlagAppChatTimestampInSubtitleConversationRow then
        React.createElement(
            Foundation.Text,
            {
                tag = "size-full-0 auto-y text-body-small text-align-x-left text-truncate-end content-default",
                LayoutOrder = 2,
                Text = a1.subtitleText,
            }
        )
    else
        nil
    v13.subtitleRow = if not FFlagAppChatTimestampInSubtitleConversationRow then
        nil
    else
        React.createElement(
            ConversationRowSubtitle,
            {
                LayoutOrder = 2,
                subtitleText = a1.subtitleText,
                timestampText = a1.timestampText,
            }
        )
    v12.info = createElement_11(
        View_7,
        {tag = "col align-y-center fill gap-xxsmall size-0-full clip", LayoutOrder = 1},
        v13
    )
    v12.rightContent = React.createElement(
        Foundation.View,
        {tag = "row align-y-center size-0-full auto-x", LayoutOrder = 2},
        {
            squadButton = if not a1.showSquadButton then
                nil
            else
                React.createElement(
                    SquadButtonHost,
                    {
                        itemSignal = a1.itemSignal,
                        locatorTitle = a1.locatorTitle,
                        onActivated = a1.onSquadActivated,
                        squadLocation = a1.squadLocation,
                    }
                ),
            timestampCluster = React.createElement(
                Foundation.View,
                {
                    tag = "row align-y-center gap-xsmall auto-xy",
                    Name = "timestampCluster",
                    LayoutOrder = 1,
                    Visible = a1.showTimestamp,
                },
                {
                    timestamp = if not FFlagAppChatTimestampInSubtitleConversationRow then
                        React.createElement(
                            Foundation.Text,
                            {
                                tag = "auto-xy text-body-small content-default",
                                Name = "timeStamp",
                                LayoutOrder = 1,
                                testId = "conversation-row-timestamp",
                                Text = a1.timestampText,
                            }
                        )
                    else
                        nil,
                    unreadDot = React.createElement(
                        Foundation.View,
                        {
                            tag = "size-200-200 radius-circle bg-action-emphasis",
                            Name = "unreadDot",
                            LayoutOrder = 2,
                            Visible = a1.showUnread,
                        }
                    ),
                }
            ),
        }
    )
    v10.mainContent = createElement_10(
        View_6,
        {
            tag = "row align-y-center fill gap-small size-full-0 clip",
            Name = "mainContent",
            LayoutOrder = 1,
            padding = if not FFlagAppChatExtendConversationListRowDividers then nil else {right = v3},
        },
        v12
    )
    v10.divider = if FFlagAppChatRemoveConversationListDivider or a1.hideDivider then
        nil
    else
        React.createElement(
            Foundation.View,
            {tag = "size-full-0 auto-y", Name = "divider", LayoutOrder = 2},
            {line = React.createElement(Foundation.Divider)}
        )
    v9.body = createElement_9(
        View_5,
        {tag = "col fill size-0-full clip", Name = "body", LayoutOrder = 1},
        v10
    )
    v8.content = createElement_5(
        View_3,
        {
            tag = "row align-y-center gap-small size-full",
            padding = {
                left = v2,
                right = if not FFlagAppChatExtendConversationListRowDividers then v3 else nil,
            },
        },
        v9
    )
    v6.cell = createElement_2(View_2, v7, v8)

    return createElement(View, v5, v6)
end)