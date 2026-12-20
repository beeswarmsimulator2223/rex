-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationRow.ConversationRow
-- Decompile time: 17.44 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local DomLocators = require(AppChat.Utils.DomLocators)
local Squads = require(Parent.Squads)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local FFlagAppChatExtendConversationListRowDividers = require(AppChat.Flags.FFlagAppChatExtendConversationListRowDividers)
local FFlagAppChatRemoveConversationListDivider = require(AppChat.Flags.FFlagAppChatRemoveConversationListDivider)
local FFlagAppChatTimestampInSubtitleConversationRow = require(AppChat.Flags.FFlagAppChatTimestampInSubtitleConversationRow)
local ConversationFacePile = require(AppChat.Components.Cells.ConversationFacePile)
local ConversationRowSubtitle = require(script.Parent.ConversationRowSubtitle)
local useConversationRowPresentation = require(script.Parent.useConversationRowPresentation)
local SquadButtonSourceEnum = Squads.Enums.SquadButtonSourceEnum
local SquadComponentAccessWrapper = Squads.SquadComponentAccessWrapper
local SquadJoinButton = Squads.SquadJoinButton
local u56 = React.memo(ConversationFacePile)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 47
        -- upvalues: useConversationRowPresentation (val), Foundation (val), React (val)
        -- upvalues: FFlagDebugAppChatEnableDomLocators (val), FFlagAppChatExtendConversationListRowDividers (val)
        -- upvalues: u56 (val), FFlagAppChatTimestampInSubtitleConversationRow (val), ConversationRowSubtitle (val)
        -- upvalues: SquadComponentAccessWrapper (val), SquadJoinButton (val), SquadButtonSourceEnum (val)
        -- upvalues: DomLocators (val), FFlagAppChatRemoveConversationListDivider (val)
        -- types: a1: table
        local v1
        local v2 = useConversationRowPresentation({
            conversationId = a1.conversationId,
            entryHeight = a1.entryHeight,
            isSquadEnabled = a1.isSquadEnabled,
            isWideMode = a1.isWideMode,
            showBackground = a1.showBackground,
            onActivated = a1.onActivated,
            onSquadJoinButtonActivated = a1.onSquadJoinButtonActivated,
            fireImpressionEvent = a1.fireImpressionEvent,
            fireClickEvent = a1.fireClickEvent,
        })
        local v3 = Foundation.Hooks.useTokens()
        local rowRef = v2.rowRef
        local v4 = {a2, rowRef}
        local v5 = React.useCallback(
            function(a1) -- Line: 64; upvalues: rowRef (val), a2 (val); types: a1: userdata?
                rowRef.current = a1

                if type(a2) == "function" then
                    a2(a1)
                    return
                end

                if a2 ~= nil then
                    a2.current = a1
                end
            end,
            v4
        )

        if not v2.hasConversation then
            return nil
        end

        local v6 = UDim.new(0, v2.pagePaddingLeft)
        v4 = UDim.new(0, v2.pagePaddingRight)
        local showBackground = v2.showBackground
        local createElement = React.createElement
        local View = Foundation.View
        local v7 = {
            BorderSizePixel = 0,
            backgroundStyle = v3.Color.None,
            Size = UDim2.new(1, 0, 0, v2.entryHeight),
        }
        v7.testId = if not FFlagDebugAppChatEnableDomLocators then nil else v2.testId
        local v8 = {}
        local createElement_2 = React.createElement
        local View_2 = Foundation.View
        local v9 = {
            Name = "cell",
            Size = if not FFlagAppChatExtendConversationListRowDividers then UDim2.fromScale(1, 1) else nil,
        }
        v9.tag = {["size-full"] = true, ["bg-surface-0"] = showBackground}
        v9.backgroundStyle = if not showBackground then v3.Color.None else nil
        v9.selection = {Selectable = true}
        v9.onActivated = v2.onRowActivated
        v9.stateLayer = if not showBackground then
            nil
        else
            {affordance = Foundation.Enums.StateLayerAffordance.Background}
        v9.ref = v5
        local v10 = {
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
        local v11 = {
            tag = "row align-y-center gap-small size-full",
            Size = if not FFlagAppChatExtendConversationListRowDividers then UDim2.fromScale(1, 1) else nil,
        }
        v11.padding = {
            left = v6,
            right = if not FFlagAppChatExtendConversationListRowDividers then v4 else nil,
        }
        local v12 = {
            avatar = React.createElement(
                Foundation.View,
                {tag = "size-1000-1000", LayoutOrder = 0},
                {
                    facePile = React.createElement(
                        u56,
                        {
                            selectable = false,
                            conversationId = v2.conversationId,
                            onActivated = v2.onRowActivated,
                            participants = v2.participants,
                            localUserId = a1.localUserId,
                        }
                    ),
                }
            ),
        }
        local createElement_8 = React.createElement
        local View_5 = Foundation.View
        local v13 = {}
        local createElement_9 = React.createElement
        local View_6 = Foundation.View
        local v14 = {}
        local createElement_10 = React.createElement
        local View_7 = Foundation.View
        local v15 = {}
        local createElement_11 = React.createElement
        local View_8 = Foundation.View
        local v16 = {
            title = React.createElement(
                Foundation.Text,
                {
                    tag = "shrink auto-xy text-title-large text-align-x-left text-truncate-split content-default",
                    Name = "title",
                    LayoutOrder = 1,
                    Text = v2.title,
                }
            ),
        }
        local createElement_13 = React.createElement
        local View_9 = Foundation.View
        local v17 = {
            tag = "size-400-400",
            Name = "subscriptionBadge",
            LayoutOrder = 2,
            Visible = v2.showSubscriptionBadge,
        }
        local v18 = {}
        local createElement_14 = React.createElement
        local Icon = Foundation.Icon
        local v19 = {
            name = Foundation.Enums.IconName.RobloxPlus,
            size = Foundation.Enums.IconSize.Small,
            style = v3.Color.Content.Emphasis,
        }
        v18.icon = createElement_14(Icon, v19)
        v16.subscriptionBadge = createElement_13(View_9, v17, v18)
        v15.titleContainer = createElement_11(
            View_8,
            {
                tag = "row align-y-center gap-xxsmall size-full-0 auto-y clip",
                Name = "titleContainer",
                LayoutOrder = 1,
            },
            v16
        )
        v15.subtitle = if not FFlagAppChatTimestampInSubtitleConversationRow then
            React.createElement(
                Foundation.Text,
                {
                    tag = "size-full-0 auto-y text-body-small text-align-x-left text-truncate-end content-default",
                    LayoutOrder = 2,
                    Text = v2.subtitleText,
                }
            )
        else
            nil
        v15.subtitleRow = if not FFlagAppChatTimestampInSubtitleConversationRow then
            nil
        else
            React.createElement(
                ConversationRowSubtitle,
                {
                    LayoutOrder = 2,
                    subtitleText = v2.subtitleText,
                    timestampText = v2.timestampText,
                }
            )
        v14.info = createElement_10(
            View_7,
            {tag = "col align-y-center fill gap-xxsmall size-0-full clip", LayoutOrder = 1},
            v15
        )
        local createElement_17 = React.createElement
        local View_10 = Foundation.View
        local v20 = {
            tag = "row align-y-center size-0-full auto-x",
            LayoutOrder = 2,
            AutomaticSize = Enum.AutomaticSize.X,
        }
        v15 = {}

        if not v2.showSquadButton then
            v1 = nil
        else
            local createElement_18 = React.createElement
            local View_11 = Foundation.View
            v16 = {}
            local createElement_19 = React.createElement
            v17 = {parentChannelId = v2.conversationId}
            v18 = {}
            local createElement_20 = React.createElement
            v19 = {
                isFullWidth = false,
                isInCard = false,
                layoutOrder = 0,
                Selectable = false,
                shouldAnimate = false,
                conversationId = v2.conversationId,
                onActivated = v2.onSquadActivated,
                squadButtonSource = SquadButtonSourceEnum.ConversationEntry,
                squadLocation = v2.squadLocation,
            }
            v19.testId = if not FFlagDebugAppChatEnableDomLocators then
                nil
            else
                if not v2.locatorTitle then
                    nil
                else
                    DomLocators.chatLandingConversationEntrySquadButton(v2.locatorTitle)
            v18.button = createElement_20(SquadJoinButton, v19)
            v16.wrapper = createElement_19(SquadComponentAccessWrapper, v17, v18)
            v1 = createElement_18(
                View_11,
                {tag = "row align-x-right align-y-center auto-xy", LayoutOrder = 0},
                v16
            )
        end

        v15.squadButton = v1
        v15.timestampCluster = React.createElement(
            Foundation.View,
            {
                tag = "row align-y-center gap-xsmall auto-xy",
                Name = "timestampCluster",
                LayoutOrder = 1,
                Visible = v2.showTimestamp,
            },
            {
                timestamp = if not FFlagAppChatTimestampInSubtitleConversationRow then
                    React.createElement(
                        Foundation.Text,
                        {
                            tag = "auto-xy text-body-small content-default",
                            Name = "timeStamp",
                            LayoutOrder = 1,
                            Text = v2.timestampText,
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
                        Visible = v2.showUnread,
                    }
                ),
            }
        )
        v14.rightContent = createElement_17(View_10, v20, v15)
        v13.mainContent = createElement_9(
            View_6,
            {
                tag = "row align-y-center fill gap-small size-full-0 clip",
                Name = "mainContent",
                LayoutOrder = 1,
                padding = if not FFlagAppChatExtendConversationListRowDividers then nil else {right = v4},
            },
            v14
        )
        v13.divider = if FFlagAppChatRemoveConversationListDivider or a1.hideDivider then
            nil
        else
            React.createElement(
                Foundation.View,
                {tag = "size-full-0 auto-y", Name = "divider", LayoutOrder = 2},
                {line = React.createElement(Foundation.Divider)}
            )
        v12.body = createElement_8(
            View_5,
            {tag = "col fill size-0-full clip", Name = "body", LayoutOrder = 1},
            v13
        )
        v10.content = createElement_5(View_3, v11, v12)
        v8.cell = createElement_2(View_2, v9, v10)

        return createElement(View, v7, v8)
    end)
)