-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.AssetCard
-- Decompile time: 14.24 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Roact = require(Parent.Roact)
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local ChatBubbleContainer = require(script.Parent.Bubble.ChatBubbleContainer)
local Constants = require(AppChat.Constants)
local Foundation = require(Parent.Foundation)
local useScaledValue = Foundation.Hooks.useScaledValue
local GetTextSize = require(Parent.Style).GetTextSize
local PlaceIdContainer = require(AppChat.Components.ChatConversation.ShareLinkComponents.GameCardComponents.PlaceIdContainer)
local GameCardContainer = require(AppChat.Components.ChatConversation.ShareLinkComponents.GameCardComponents.GameCardContainer)
local ShareLinkContainer = require(AppChat.Components.ChatConversation.ShareLinkComponents.ShareLinkContainer)
local ShareLinkV2Presentation = require(AppChat.Components.ChatConversation.ShareLinkComponents.ShareLinkV2Presentation)
local useShareLinkV2Presentation = require(AppChat.Components.ChatConversation.ShareLinkComponents.useShareLinkV2Presentation)
local PlainText = require(script.Parent.PlainText)
local ChatMessageContainerConstants = require(script.Parent.ChatMessageContainerConstants)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local ChatBubbleEnum = require(script.Parent.Bubble.ChatBubbleEnum)
local RepliedToMarker = require(script.Parent.Bubble.RepliedToMarker)
local toMessageGroupShape = require(script.Parent.Grouping.toMessageGroupShape)
local isAssetCardClassification = require(AppChat.Components.ChatConversation.ShareLinkComponents.isAssetCardClassification)
local GetShareLinkV2Store = require(AppChat.Stores.GetShareLinkV2Store)
local FFlagAppChatShareLinkV2Fallbacks = require(AppChat.Flags.FFlagAppChatShareLinkV2Fallbacks)
local FFlagAppChatFullPlaintextBeforeGameCards = require(AppChat.Flags.FFlagAppChatFullPlaintextBeforeGameCards)
local FFlagAppChatIntrinsicAssetCardHeight = require(AppChat.Flags.FFlagAppChatIntrinsicAssetCardHeight)
local FFlagAppChatResolveShareLinkV2 = require(AppChat.Flags.FFlagAppChatResolveShareLinkV2)
local FFlagAppChatPlusReferralAssetCard = require(AppChat.Flags.FFlagAppChatPlusReferralAssetCard)
local FFlagAppChatMomentAssetCard = require(AppChat.Flags.FFlagAppChatMomentAssetCard)
local FFlagAppChatGameAssetCard = require(AppChat.Flags.FFlagAppChatGameAssetCard)
local FFlagAppChatGenericShareLinkCard = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)
local BUBBLE_PADDING = ChatMessageContainerConstants.BUBBLE_PADDING
local TEXT_BUBBLE_X_PADDING = ChatMessageContainerConstants.TEXT_BUBBLE_X_PADDING
local TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING = ChatMessageContainerConstants.TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING
local u144 = {
    hasTail = false,
    innerPadding = 0,
    isIncoming = false,
    isPending = true,
    isUnfiltered = false,
    isLastMessageInMessageGroup = false,
    maxWidth = 0,
    parentWidth = 0,
    wideMode = false,
}
u144.additionalProps = {
    onDetailsOpened = function() -- Line: 55
    end,
    openGameDetailsPage = function() -- Line: 56
    end,
}
local u150 = Signals.createSignal(nil)

local function useRendersAssetCardView(a1)
    -- Line: 72
    -- upvalues: FFlagAppChatResolveShareLinkV2 (val), GetShareLinkV2Store (val), React (val), SignalsReact (val)
    -- upvalues: u150 (val), FFlagAppChatGameAssetCard (val), isAssetCardClassification (val)
    -- types: a1: table?
    local linkId = if not FFlagAppChatResolveShareLinkV2 then
        nil
    else
        if not a1 then nil else if a1.version ~= 2 then nil else a1.linkId
    local u7 = GetShareLinkV2Store(false)
    local v1 = {u7, linkId or ""}
    local v2 = React.useMemo(
        function() -- Line: 79; upvalues: linkId (val), u7 (val)
            if linkId then
                return (u7.getAndFetchClassification(linkId))
            end

            return nil
        end,
        v1
    )
    local v3 = SignalsReact.useSignalState(if not v2 then u150 else v2.data)

    if linkId == nil then
        return FFlagAppChatGameAssetCard
    end

    return isAssetCardClassification(v3)
end

local function renderAssetCardViewRow(a1, a2)
    -- Line: 92
    -- upvalues: React (val), Foundation (val), ChatBubbleEnum (val), RepliedToMarker (val)
    local createElement = React.createElement
    local View = Foundation.View
    local v1 = {
        tag = "auto-xy",
        testId = "AssetCardRow",
        layout = {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = if not a1.isIncoming then
                Enum.HorizontalAlignment.Right
            else
                Enum.HorizontalAlignment.Left,
            Padding = UDim.new(0, ChatBubbleEnum.REPLIED_TO_MARKER_GAP),
        },
        LayoutOrder = a1.LayoutOrder,
    }
    local v2 = {
        Card = React.createElement(
            Foundation.View,
            {tag = "auto-xy", LayoutOrder = 1},
            {Card = a2}
        ),
    }
    v2.RepliedToMarker = if not a1.isRepliedTo then
        nil
    else
        React.createElement(
            RepliedToMarker,
            {
                isIncoming = a1.isIncoming,
                layoutOrder = if not a1.isIncoming then 2 else 0,
            }
        )

    return createElement(View, v1, v2)
end

return function(a1)
    -- Line: 120
    -- upvalues: Cryo (val), u144 (val), ShareLinkContainer (val), PlaceIdContainer (val), GameCardContainer (val)
    -- upvalues: useScaledValue (val), Constants (val), FFlagAppChatShareLinkV2Fallbacks (val)
    -- upvalues: useShareLinkV2Presentation (val), FFlagAppChatPlusReferralAssetCard (val)
    -- upvalues: FFlagAppChatMomentAssetCard (val), FFlagAppChatGameAssetCard (val)
    -- upvalues: FFlagAppChatGenericShareLinkCard (val), useRendersAssetCardView (val), React (val)
    -- upvalues: toMessageGroupShape (val), ShareLinkV2Presentation (val)
    -- upvalues: FFlagAppChatFullPlaintextBeforeGameCards (val), TEXT_BUBBLE_X_PADDING (val), BUBBLE_PADDING (val)
    -- upvalues: TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING (val), GetTextSize (val), Roact (val), PlainText (val)
    -- upvalues: renderAssetCardViewRow (val), ChatBubbleContainer (val), FFlagAppChatIntrinsicAssetCardHeight (val)
    local v1
    local u6 = Cryo.Dictionary.union(u144, a1)
    local v2 = Cryo.Dictionary.union(u144.additionalProps, u6.additionalProps)
    local v3 = if not v2.shareLink then
        v2.placeId and PlaceIdContainer or GameCardContainer
    else
        ShareLinkContainer
    local isPending = u6.isPending
    local v4 = useScaledValue(Constants.GameCard.THUMBNAIL_WIDTH)
    local v5 = useScaledValue(Constants.GameCard.THUMBNAIL_HEIGHT + Constants.GameCard.FOOTER_HEIGHT)
    local v6 = nil

    if FFlagAppChatShareLinkV2Fallbacks then
        local shareLink = v2.shareLink
        v6 = useShareLinkV2Presentation(if not shareLink then nil else if shareLink.version ~= 2 then nil else shareLink.linkId)
    end

    local v7 = false
    local v8 = nil

    if FFlagAppChatPlusReferralAssetCard
        or FFlagAppChatMomentAssetCard
        or FFlagAppChatGameAssetCard
        or FFlagAppChatGenericShareLinkCard then
        v7 = useRendersAssetCardView(v2.shareLink)
        local useMemo = React.useMemo
        v1 = {
            u6.hasTail,
            u6.isLastMessageInMessageGroup,
            u6.isRepliedTo,
            u6.isIncoming,
        }
        v8 = useMemo(
            function() -- Line: 151; upvalues: toMessageGroupShape (upval), u6 (val)
                return toMessageGroupShape(u6.hasTail, u6.isLastMessageInMessageGroup, u6.isRepliedTo, u6.isIncoming)
            end,
            v1
        )
    end

    if v6 == ShareLinkV2Presentation.Fallback then
        local url = v2.shareLink.url

        if not FFlagAppChatFullPlaintextBeforeGameCards and url ~= nil then
            v1 = GetTextSize(url, u6.textSize, u6.font, Vector2.new(u6.parentWidth - (TEXT_BUBBLE_X_PADDING + BUBBLE_PADDING) * 2 - (if not u6.wideMode then 0 else TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING), 10000))
            local createElement = Roact.createElement
            local v9 = {
                text = url,
                font = u6.font,
                textSize = u6.textSize,
                innerPadding = u6.innerPadding,
                maxWidth = v1.X + BUBBLE_PADDING * 2,
                hasTail = u6.hasTail,
                isIncoming = u6.isIncoming,
                isPending = u6.isPending,
                isUnfiltered = u6.isUnfiltered,
                isRepliedTo = u6.isRepliedTo,
                isPressed = u6.isPressed,
                isLastMessageInMessageGroup = u6.isLastMessageInMessageGroup,
                bubbleRef = u6.bubbleRef,
                LayoutOrder = u6.LayoutOrder,
            }
            v9[Roact.Change.AbsoluteSize] = u6[Roact.Change.AbsoluteSize]

            return createElement(PlainText, v9)
        end

        return nil
    end

    v2.isStartOfGroup = u6.hasTail
    v2.isIncoming = u6.isIncoming
    v2.isUnfiltered = u6.isUnfiltered
    v2.isPending = u6.isPending
    v2.isRepliedTo = u6.isRepliedTo

    if v7 then
        return renderAssetCardViewRow(
            u6,
            Roact.createElement(
                v3,
                Cryo.Dictionary.join(
                    v2,
                    {groupShape = v8, mediaRef = u6.bubbleRef}
                )
            )
        )
    end

    local createElement_3 = Roact.createElement
    v1 = {
        hasTail = u6.hasTail,
        isIncoming = u6.isIncoming,
        isPending = isPending,
        isAssetCard = true,
        LayoutOrder = u6.LayoutOrder,
        padding = 0,
    }
    local isLastMessageInMessageGroup = u6.isLastMessageInMessageGroup
        or u144.isLastMessageInMessageGroup
    v1.isLastMessageInMessageGroup = isLastMessageInMessageGroup
    v1.bubbleRef = u6.bubbleRef
    v1[Roact.Change.AbsoluteSize] = u6[Roact.Change.AbsoluteSize]
    local v10 = {}
    local createElement_4 = Roact.createElement
    local v11 = {BackgroundTransparency = 1}
    local v12 = if not FFlagAppChatIntrinsicAssetCardHeight then
        UDim2.fromOffset(v4 or 256, v5 or 208)
    else
        UDim2.fromOffset(v4 or 256, 0)
    v11.Size = v12
    v11.AutomaticSize = Enum.AutomaticSize.XY
    v10.AssetCard = createElement_4(
        "Frame",
        v11,
        {Card = Roact.createElement(v3, v2)}
    )

    return createElement_3(ChatBubbleContainer, v1, v10)
end