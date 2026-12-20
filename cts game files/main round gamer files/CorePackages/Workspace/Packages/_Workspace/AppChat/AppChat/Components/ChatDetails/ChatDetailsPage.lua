-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.ChatDetailsPage
-- Decompile time: 16.75 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Logger = require(script.Parent.Logger)
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useCallback = React.useCallback
local memo = React.memo
local Images = require(Parent.UIBlox).App.ImageSet.Images
local useTextSizeOffset = require(Parent.UIBlox).Core.Style.useTextSizeOffset
local useTokens = require(Parent.Foundation).Hooks.useTokens
local SectionHeader = require(script.Parent.SectionHeader)
local GroupNameEntryCell = require(script.Parent.GroupNameEntryCell)
local AddFriendsEntry = require(script.Parent.AddFriendsEntry)
local ParticipantList = require(script.Parent.ParticipantList)
local LeaveGroupCell = require(script.Parent.LeaveGroupCell)
local TestStyle = (require(AppChat.SocialLibraries)).Components.TestStyle
local ConversationTypeCell = require(script.Parent.UnfilteredThreads.ConversationTypeCell)
local CreateUnfilteredChatCell = require(script.Parent.UnfilteredThreads.CreateUnfilteredChatCell)
local useIsAppChatVerticallyConstrained = require(AppChat.App.Hooks.useIsAppChatVerticallyConstrained)
local u88 = game:DefineFastFlag("AppChatDetailsPageAutomaticCanvasSize", false)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local DomLocators = require(AppChat.Utils.DomLocators)
local useIsChatUserMessagesEnabled = require(AppChat.Hooks.useIsChatUserMessagesEnabled)
local u101 = {
    isGroupConversation = false,
    topBarHeight = 0,
    shouldShowCreateUnfilteredChat = false,
    shouldHideGroupChatFunctionality = false,
    shouldShowAddFriends = true,
    shouldShowConversationTypeInfo = true,
    conversationTitle = "PlaceholderTitle",
    pageHeaderText = "localizedText.ChatDetails",
    generalText = "localizedText.General",
    membersText = "localizedText.Members",
    addFriendsText = "localizedText.AddFriends",
    leaveGroupText = "localizedText.LeaveGroup",
    onlinePresenceText = "localizedText.OnlineText",
    offlinePresenceText = "localizedText.OfflineText",
    conversationTypeHeaderText = "Expressive Chat Features",
    conversationTypeText = "localizedText.ConversationTypeText",
    createUnfilteredChatText = "Create new chat without filters",
    createUnfilteredChatSubTitleText = "All members of this conversation will be invited, but some are not eligible to join.",
    LayoutOrder = 0,
    participants = {},
}

function u101.navigateBack() -- Line: 83
end

function u101.onGroupNameEntryCellActivated(a1) -- Line: 98; upvalues: Logger (val)
    Logger:warning("onGroupNameEntryCellActivated was not passed to ChatDetailsPage")
end

function u101.onAddFriendsCellActivated(a1) -- Line: 101; upvalues: Logger (val)
    Logger:warning("onAddFriendsCellActivated was not passed to ChatDetailsPage")
end

function u101.onLeaveGroupCellActivated(a1) -- Line: 104; upvalues: Logger (val)
    Logger:warning("onLeaveGroupCellActivated was not passed to ChatDetailsPage")
end

function u101.onParticipantCellActivated(a1, a2) -- Line: 107; upvalues: Logger (val)
    Logger:warning("onParticipantCellActivated was not passed to ChatDetailsPage")
end

function u101.onConversationTypeIconActivated(a1) -- Line: 110; upvalues: Logger (val)
    Logger:warning("onConversationTypeIconActivated was not passed to ChatDetailsPage")
end

function u101.onCreateUnfilteredChatCellActivated(a1) -- Line: 113; upvalues: Logger (val)
    Logger:warning("onCreateUnfilteredChatCellActivated was not passed to ChatDetailsPage")
end

u101.style = Cryo.Dictionary.join(
    TestStyle,
    {Tokens = {Color = {None = {}}, Size = {Size_0 = 0}}}
)

function ChatDetailsPage(a1)
    -- Line: 132
    -- upvalues: Cryo (val), u101 (val), useTextSizeOffset (val), useTokens (val)
    -- upvalues: useIsAppChatVerticallyConstrained (val), Logger (val), useCallback (val)
    -- upvalues: useIsChatUserMessagesEnabled (val), React (val), u88 (val), SectionHeader (val)
    -- upvalues: GroupNameEntryCell (val), Images (val), AddFriendsEntry (val), ParticipantList (val)
    -- upvalues: LeaveGroupCell (val), FFlagDebugAppChatEnableDomLocators (val), DomLocators (val)
    -- upvalues: ConversationTypeCell (val), CreateUnfilteredChatCell (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u101, a1)
    local style = u6.style
    local v1 = useTextSizeOffset()
    local v2 = useTokens().Size.Size_1200 + 2 * v1
    local v3 = useIsAppChatVerticallyConstrained()
    local v4 = {
        ChatGroupHeader = {
            marginTop = style.Tokens.Size.Size_0,
            marginBottom = style.Tokens.Size.Size_0,
        },
    }
    v4.MembersHeader = {
        marginTop = style.Tokens.Size.Size_0,
        marginBottom = style.Tokens.Size.Size_0,
    }
    v4.GroupNameEntryCell = {paddingBottom = style.Tokens.Size.Size_0}

    local function v5() -- Line: 155; upvalues: u6 (val)
        u6.onGroupNameEntryCellActivated(u6.conversation)
    end

    local function v6() -- Line: 159; upvalues: u6 (val)
        u6.onAddFriendsCellActivated(u6.conversation)
    end

    local function v7() -- Line: 163; upvalues: u6 (val)
        u6.onLeaveGroupCellActivated(u6.conversation)
    end

    local function v8(a1, a2) -- Line: 167; upvalues: Logger (upval), u6 (val)
        Logger:info("onParticipantCellActivated: {}", a1.id)

        if a1.isLocalUser then
            return
        end

        u6.onParticipantCellActivated(a1.id, a2)
    end

    local v9 = {u6.conversation}
    local v10 = useCallback(
        function() -- Line: 176; upvalues: u6 (val)
            u6.onCreateUnfilteredChatCellActivated(u6.conversation)
        end,
        v9
    )
    local v11 = useCallback(function(a1, a2, a3) -- Line: 181; upvalues: u6 (val)
        if not u6.wideMode and a2 == Enum.SwipeDirection.Right and a3 == 1 then
            u6.navigateBack()
        end
    end)
    v9 = 0

    for k, v in pairs(u6.participants) do
        v9 = v9 + 1
    end

    local v12 = useIsChatUserMessagesEnabled()
    local shouldShowAddFriends = u6.shouldShowAddFriends
    local v13 = (if not shouldShowAddFriends then v9 else v9 + 1) * v2
    local v14 = v13 + 8 * v2
    local createElement = React.createElement
    local v15 = {
        AutoButtonColor = false,
        BackgroundColor3 = style.Theme.BackgroundDefault.Color,
        BorderSizePixel = 0,
        LayoutOrder = u6.LayoutOrder,
        Size = UDim2.new(1, 0, 1, 0),
        Text = "",
        Transparency = style.Tokens.Color.None.Transparency,
        [React.Event.TouchSwipe] = v11,
        ["Selectable"] = false,
    }
    local v16 = {}
    local createElement_2 = React.createElement
    local v17 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 0,
        Selectable = false,
        Size = UDim2.new(1, 0, 1, 0),
    }
    v17.CanvasSize = UDim2.new(1, 0, 0, if not u88 then v14 else 0)
    v17.AutomaticCanvasSize = if not u88 then nil else Enum.AutomaticSize.Y
    v17.LayoutOrder = u6.LayoutOrder
    v17.ScrollingDirection = Enum.ScrollingDirection.Y
    local v18 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local isGroupConversation = u6.isGroupConversation
        and React.createElement(
            SectionHeader,
            {
                LayoutOrder = 1,
                marginTop = if not v3 then 20 else v4.ChatGroupHeader.marginTop,
                marginBottom = if not v3 then nil else v4.ChatGroupHeader.marginBottom,
                Text = u6.chatGroupText,
                style = u6.style,
            }
        )
    v18.ChatGroupHeader = isGroupConversation
    local isGroupConversation_2 = u6.isGroupConversation
        and React.createElement(
            GroupNameEntryCell,
            {
                LayoutOrder = 2,
                groupNameText = u6.conversationTitle,
                iconImage = Images["icons/actions/edit/edit"],
                isDisabled = u6.shouldHideGroupChatFunctionality or not v12,
                cellHeight = v2,
                paddingBottom = if not v3 then nil else v4.GroupNameEntryCell.paddingBottom,
                onActivated = v5,
                style = u6.style,
            }
        )
    v18.GroupNameEntryCell = isGroupConversation_2
    v18.MembersHeader = React.createElement(
        SectionHeader,
        {
            LayoutOrder = 3,
            marginTop = if not v3 then 14 else v4.MembersHeader.marginTop,
            marginBottom = if not v3 then 8 else v4.MembersHeader.marginBottom,
            Text = u6.membersText,
            style = u6.style,
        }
    )
    v18.MembersFrame = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            LayoutOrder = 4,
            Size = UDim2.new(1, 0, 0, v13),
            BackgroundColor3 = style.Theme.BackgroundDefault.Color,
            BackgroundTransparency = style.Tokens.Color.None.Transparency,
        },
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            AddFriendsCell = if not shouldShowAddFriends then
                nil
            else
                React.createElement(
                    AddFriendsEntry,
                    {
                        LayoutOrder = 1,
                        Text = u6.addFriendsText,
                        iconImage = Images["icons/actions/edit/add"],
                        cellHeight = v2,
                        onActivated = v6,
                        style = u6.style,
                    }
                ),
            ParticipantList = React.createElement(
                ParticipantList,
                {
                    LayoutOrder = 2,
                    childWidth = 120,
                    activeParticipantId = u6.activeParticipantId,
                    entries = u6.participants,
                    entryHeight = v2,
                    onlinePresenceText = u6.onlinePresenceText,
                    offlinePresenceText = u6.offlinePresenceText,
                    onEntryActivated = v8,
                }
            ),
        }
    )
    local isGroupConversation_3 = u6.isGroupConversation
        and React.createElement(
            LeaveGroupCell,
            {
                LayoutOrder = 5,
                leaveGroupText = u6.leaveGroupText,
                iconImage = Images["icons/controls/vehicle/exit"],
                cellHeight = v2,
                onActivated = v7,
                style = u6.style,
                testId = if not FFlagDebugAppChatEnableDomLocators then
                    nil
                else
                    DomLocators.chatDetailsListActionButton("leaveGroup"),
            }
        )
    v18.LeaveGroupCell = isGroupConversation_3
    v18.ConversationTypeHeader = if not v12 then
        nil
    else
        React.createElement(
            SectionHeader,
            {
                LayoutOrder = 6,
                marginTop = 26,
                Text = u6.conversationTypeHeaderText,
                style = u6.style,
            }
        )
    v18.ConversationTypeCell = if not v12 then
        nil
    else
        React.createElement(
            ConversationTypeCell,
            {
                layoutOrder = 7,
                bodyText = u6.conversationTypeText,
                iconImage = Images["icons/actions/info"],
                onIconActivated = u6.onConversationTypeIconActivated,
                shouldShowIcon = u6.shouldShowConversationTypeInfo,
                style = u6.style,
            }
        )
    v18.CreateUnfilteredChatCell = if not v12 or not u6.shouldShowCreateUnfilteredChat then
        nil
    else
        React.createElement(
            CreateUnfilteredChatCell,
            {
                layoutOrder = 8,
                bodyText = u6.createUnfilteredChatText,
                subTitleText = u6.createUnfilteredChatSubTitleText,
                iconImage = Images["icons/actions/edit/copy"],
                cellHeight = v2,
                isLoading = u6.isCreateUnfilteredChatLoading,
                conversationId = u6.conversationId,
                onActivated = v10,
                style = u6.style,
            }
        )
    v16.ScrollingContent = createElement_2("ScrollingFrame", v17, v18)

    return createElement("TextButton", v15, v16)
end

return memo(ChatDetailsPage)