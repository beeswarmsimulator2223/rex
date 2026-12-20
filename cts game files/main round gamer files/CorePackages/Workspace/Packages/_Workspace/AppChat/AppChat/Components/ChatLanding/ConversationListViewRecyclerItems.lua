-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationListViewRecyclerItems
-- Decompile time: 13.75 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local SocialCarousel = require(Parent.SocialCarousel)
local ViewRecycler = require(Parent.ViewRecycler)
local ChatLandingModalContainer = require(script.Parent.ChatLandingModal.ChatLandingModalContainer)
local ConversationGroupsEntryContainer = require(script.Parent.ConversationGroupsEntryContainer)
local ConversationListItemKind = require(script.Parent.ConversationListItemKind)

require(script.Parent.ConversationListTrailingItems)

local ConversationRow = require(script.Parent.ConversationRow.ConversationRow)
local ConversationRowBindingHost = require(script.Parent.ConversationRow.ConversationRowBindingHost)
local useMarkedRowRef = require(script.Parent.ConversationRow.useMarkedRowRef)
local PartyQuickStartContainer = require(script.Parent.PartyQuickStartContainer)
local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local FFlagAppChatUseBindingViewRecyclerConversationRow = require(AppChat.Flags.FFlagAppChatUseBindingViewRecyclerConversationRow)
local FFlagFriendsChatSuggestedUsers = require(Parent.SharedFlags).FFlagFriendsChatSuggestedUsers
local Constants = SocialCarousel.Constants
local Text = Foundation.Text
local View = Foundation.View
local v1 = {readiness = ViewRecycler.RecyclableViewReadiness.ReadyOnCommit}

local function selectCanvasSize(a1) -- Line: 55
    return UDim2.new(1, 0, 0, a1.height)
end

local function selectCanvasBackgroundStyle(a1) -- Line: 59
    return a1.backgroundStyle
end

local function SuggestedUserItemView(a1)
    -- Line: 164
    -- upvalues: SignalsReact (val), useChatPagePadding (val), React (val), View (val)
    local v1 = SignalsReact.useSignalState(a1.itemSignal)
    local renderSuggestedUser = SignalsReact.useSignalState(v1.presentationSignal).renderSuggestedUser
    local v2 = useChatPagePadding()
    local createElement = React.createElement
    local v3 = {
        tag = "size-full-0 auto-y",
        padding = {left = UDim.new(0, v2.left), right = UDim.new(0, v2.right)},
    }
    local v4 = {}
    local id = v1.id
    v4[id] = if renderSuggestedUser == nil then nil else renderSuggestedUser(v1.suggestedUser)

    return createElement(View, v3, v4)
end

local v2 = ViewRecycler.createRecyclableView(
    function(a1) -- Line: 87; upvalues: SignalsReact (val), useMarkedRowRef (val), React (val), ConversationRow (val)
        local v1 = SignalsReact.useSignalState(a1.itemSignal)
        local v2 = SignalsReact.useSignalState(v1.presentationSignal)

        return React.createElement(
            ConversationRow,
            {
                ref = useMarkedRowRef(a1.itemSignal),
                conversationId = v1.id,
                entryHeight = v2.entryHeight,
                isSquadEnabled = v2.isSquadEnabled,
                isWideMode = v2.isWideMode,
                onActivated = v2.onActivated,
                onSquadJoinButtonActivated = v2.onSquadJoinButtonActivated,
                fireImpressionEvent = v2.fireImpressionEvent,
                fireClickEvent = v2.fireClickEvent,
                showBackground = v2.showBackground,
                localUserId = v2.localUserId,
                debugCellValue = if not v2.isDebugEnabled then nil else v1.id,
                hideDivider = v1.hideDivider,
            }
        )
    end,
    v1
)
local v3 = ViewRecycler.createRecyclableView(function(a1)
    -- Line: 109
    -- upvalues: React (val), ConversationRowBindingHost (val)
    return React.createElement(
        ConversationRowBindingHost,
        {itemSignal = a1.itemSignal}
    )
end)
local v4 = ViewRecycler.createRecyclableView(function(a1)
    -- Line: 63
    -- upvalues: SignalsReact (val), selectCanvasSize (val), React (val), View (val)
    return React.createElement(
        View,
        {
            BorderSizePixel = 0,
            Size = SignalsReact.useSignalBinding(function(a1_2) -- Line: 64; upvalues: selectCanvasSize (upval), a1 (val)
                return selectCanvasSize(a1.itemSignal(a1_2))
            end),
            backgroundStyle = SignalsReact.useSignalBinding(function(a1_2) -- Line: 67; upvalues: a1 (val)
                return a1.itemSignal(a1_2).backgroundStyle
            end),
        }
    )
end)
local v5 = ViewRecycler.createRecyclableView(
    function(a1)
        -- Line: 142
        -- upvalues: SignalsReact (val), ConversationListItemKind (val), useChatPagePadding (val), React (val)
        -- upvalues: View (val), Text (val)
        local v1 = SignalsReact.useSignalState(a1.itemSignal)
        local v2 = v1.kind == ConversationListItemKind.SectionHeader
        local v3 = useChatPagePadding()

        return React.createElement(
            View,
            {
                tag = "size-full-0 auto-y padding-y-small",
                padding = {
                    left = UDim.new(0, v3.left),
                    right = UDim.new(0, v3.right),
                },
            },
            {
                Text = React.createElement(
                    Text,
                    {
                        tag = {
                            ["size-full-0 auto-y text-wrap text-align-x-left"] = true,
                            ["text-title-medium content-emphasis"] = v2,
                            ["text-body-small content-default"] = not v2,
                        },
                        Text = v1.text,
                    }
                ),
            }
        )
    end,
    v1
)
local freeze = table.freeze
local v6 = {
    [ConversationListItemKind.CanvasBottomPadding] = v4,
    [ConversationListItemKind.CanvasTopPadding] = v4,
}
v6[ConversationListItemKind.ChatLandingModal] = (ViewRecycler.createRecyclableView(function(a1)
    -- Line: 77
    -- upvalues: React (val), ChatLandingModalContainer (val)
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        {ChatLandingModal = React.createElement(ChatLandingModalContainer)}
    )
end))
local v7 = if not FFlagAppChatUseBindingViewRecyclerConversationRow then v2 else v3
v6[ConversationListItemKind.Conversation] = v7
v6[ConversationListItemKind.GroupLink] = (ViewRecycler.createRecyclableView(
    function(a1) -- Line: 115; upvalues: SignalsReact (val), React (val), ConversationGroupsEntryContainer (val)
        return React.createElement(
            ConversationGroupsEntryContainer,
            {entryHeight = (SignalsReact.useSignalState(a1.itemSignal)).entryHeight}
        )
    end,
    v1
))
v6[ConversationListItemKind.QuickStartLink] = (ViewRecycler.createRecyclableView(
    function(a1) -- Line: 122; upvalues: SignalsReact (val), React (val), PartyQuickStartContainer (val)
        return React.createElement(
            PartyQuickStartContainer,
            {entryHeight = (SignalsReact.useSignalState(a1.itemSignal)).entryHeight}
        )
    end,
    v1
))
v6[ConversationListItemKind.SectionHeader] = v5
v6[ConversationListItemKind.SocialCarousel] = (ViewRecycler.createRecyclableView(
    function(a1) -- Line: 129; upvalues: SignalsReact (val), React (val), SocialCarousel (val), Constants (val)
        local v1 = SignalsReact.useSignalState(a1.itemSignal)
        local createElement = React.createElement
        local Entry = SocialCarousel.Entry
        local v2 = {
            roduxKey = "ChatAppReducer",
            hideCarouselHeader = true,
            customTileList = v1.customTileList,
        }
        local PARTY_PAGE_IN_EXP = if not v1.isInExperience then
            Constants.ANALYTICS.SRC.PARTY_PAGE_UA
        else
            Constants.ANALYTICS.SRC.PARTY_PAGE_IN_EXP
        v2.source = PARTY_PAGE_IN_EXP
        v2.unifiedLogging = v1.unifiedLogging

        return createElement(Entry, v2)
    end,
    v1
))
v6[ConversationListItemKind.StatusText] = v5
v6[ConversationListItemKind.SuggestedUser] = (ViewRecycler.createRecyclableView(SuggestedUserItemView, v1))
local SuggestedUserPlaceholder = ConversationListItemKind.SuggestedUserPlaceholder
v6[SuggestedUserPlaceholder] = if not FFlagFriendsChatSuggestedUsers then
    nil
else
    ViewRecycler.createRecyclableView(SuggestedUserItemView, v1)
local u168 = freeze(v6)

return table.freeze({
    canvasBottomPadding = function(a1, a2) -- Line: 224; upvalues: ConversationListItemKind (val)
        return {
            id = "CanvasBottomPadding",
            kind = ConversationListItemKind.CanvasBottomPadding,
            height = a1,
            backgroundStyle = a2,
        }
    end,
    canvasTopPadding = function(a1, a2) -- Line: 233; upvalues: ConversationListItemKind (val)
        return {
            id = "CanvasTopPadding",
            kind = ConversationListItemKind.CanvasTopPadding,
            height = a1,
            backgroundStyle = a2,
        }
    end,
    chatLandingModal = function() -- Line: 242; upvalues: ConversationListItemKind (val)
        return {id = "UnfilteredThreadsFtux", kind = ConversationListItemKind.ChatLandingModal}
    end,
    conversation = function(a1, a2, a3) -- Line: 249; upvalues: ConversationListItemKind (val); types: a3: boolean?
        return {
            id = tostring(a1),
            kind = ConversationListItemKind.Conversation,
            presentationSignal = a2,
            hideDivider = a3,
        }
    end,
    getItemKey = function(a1) -- Line: 220
        return a1.id
    end,
    getItemType = function(a1) -- Line: 214; upvalues: u168 (val)
        local v1 = u168[a1.kind]
        local v2 = ("ConversationListViewRecycler: unknown item kind \"%*\""):format((tostring(a1.kind)))

        assert(v1 ~= nil, v2)

        return v1
    end,
    groupLink = function(a1) -- Line: 258; upvalues: ConversationListItemKind (val)
        return {
            id = "ConversationGroupsEntryContainer",
            kind = ConversationListItemKind.GroupLink,
            entryHeight = a1,
        }
    end,
    quickStart = function(a1) -- Line: 266; upvalues: ConversationListItemKind (val)
        return {
            id = "PartyQuickStartContainer",
            kind = ConversationListItemKind.QuickStartLink,
            entryHeight = a1,
        }
    end,
    socialCarousel = function(a1, a2, a3) -- Line: 274; upvalues: ConversationListItemKind (val)
        return {
            id = "SocialCarousel",
            kind = ConversationListItemKind.SocialCarousel,
            customTileList = a1,
            isInExperience = a2,
            unifiedLogging = a3,
        }
    end,
    suggestedUser = function(a1, a2) -- Line: 284
        return {id = a1.id, kind = a1.kind, suggestedUser = a1, presentationSignal = a2}
    end,
})