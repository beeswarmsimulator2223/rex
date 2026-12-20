-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.ShareLinkContainer
-- Decompile time: 16.53 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local DataHydration = require(Parent.DataHydration)
local Foundation = require(Parent.Foundation)

require(Parent.MomentsTypes)

local RoactUtils = require(Parent.RoactUtils)
local useSignalState = require(Parent.SignalsReact).useSignalState
local GameCardContainer = require(script.Parent.GameCardComponents.GameCardContainer)
local GameCardGroupable = require(script.Parent.GameCardComponents.GameCardGroupable)
local MomentShareCardContainer = require(script.Parent.MomentShareCard.MomentShareCardContainer)
local MomentAssetCard = require(script.Parent.MomentShareCard.MomentAssetCard)
local PlusReferralAssetCard = require(script.Parent.PlusReferralAssetCard.PlusReferralAssetCard)
local GenericShareLinkAssetCard = require(script.Parent.GenericShareLinkAssetCard.GenericShareLinkAssetCard)
local isAssetCardClassification = require(script.Parent.isAssetCardClassification)
local MessageGroupShape = require(AppChat.Components.ChatConversation.Grouping.MessageGroupShape)
local ShareLinkClassification = require(AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.ShareLinkClassification)
local Constants = require(AppChat.Constants)
local ShareLinkV2Presentation = require(script.Parent.ShareLinkV2Presentation)
local getShareLinkV2Presentation = require(script.Parent.getShareLinkV2Presentation)
local u99 = (require(AppChat.Logger)):new(script.Name)
local useEffect = React.useEffect
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useScaledValue = Foundation.Hooks.useScaledValue
local GetShareLinkStore = require(AppChat.Stores.GetShareLinkStore)
local GetShareLinkV2Store = require(AppChat.Stores.GetShareLinkV2Store)
local FFlagAppChatResolveShareLinkV2 = require(AppChat.Flags.FFlagAppChatResolveShareLinkV2)
local FFlagAppChatMomentShareCard = require(AppChat.Flags.FFlagAppChatMomentShareCard)
local FFlagAppChatIntrinsicAssetCardHeight = require(AppChat.Flags.FFlagAppChatIntrinsicAssetCardHeight)
local FFlagAppChatShareLinkV2Fallbacks = require(AppChat.Flags.FFlagAppChatShareLinkV2Fallbacks)
local FFlagAppChatGenericShareLinkCard = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)
local u140 = table.freeze({
    direction = MessageGroupShape.Direction.Incoming,
    position = MessageGroupShape.Position.Only,
})

local function ShareLinkV1Container(a1)
    -- Line: 72
    -- upvalues: GetShareLinkStore (val), useSignalState (val), useDispatch (val), useEffect (val), u99 (val)
    -- upvalues: React (val), GameCardContainer (val)
    -- types: a1: table
    local linkId = a1.shareLink.linkId
    local linkType = a1.shareLink.linkType
    local u7 = GetShareLinkStore(false)
    local u12 = useSignalState(u7.getShareLinkMetadataComputed(linkId))
    local u14 = useDispatch()
    local v1 = {linkId, linkType, u12}

    useEffect(
        function() -- Line: 80; upvalues: u12 (val), u7 (val), u14 (val), linkId (val), linkType (val), u99 (upval)
            if not u12 then
                u7.fetchShareLinkMetadata(u14, linkId, linkType)
                return
            end

            u99:warning("ShareLinkContainer: Missing linkId or linkType in props.")
        end,
        v1
    )

    return React.createElement(
        GameCardContainer,
        {
            universeId = if not u12 then nil else u12.universeId,
            placeId = if not u12 then nil else u12.placeId,
            conversationId = a1.conversationId,
            senderUserId = a1.senderUserId,
            onDetailsOpened = a1.onDetailsOpened,
            openGameDetailsPage = a1.openGameDetailsPage,
            networkImpl = a1.networkImpl,
            eventStream = a1.eventStream,
            eventIngest = a1.eventIngest,
            luaChatPlayTogetherEnabled = a1.luaChatPlayTogetherEnabled,
            isStartOfGroup = a1.isStartOfGroup,
            isIncoming = a1.isIncoming,
            isUnfiltered = a1.isUnfiltered,
            isPending = a1.isPending,
            isRepliedTo = a1.isRepliedTo,
            groupShape = a1.groupShape,
            mediaRef = a1.mediaRef,
        }
    )
end

local function ShareLinkV2Container(a1)
    -- Line: 109
    -- upvalues: GetShareLinkV2Store (val), React (val), useSignalState (val)
    -- upvalues: FFlagAppChatIntrinsicAssetCardHeight (val), FFlagAppChatMomentShareCard (val), useScaledValue (val)
    -- upvalues: Constants (val), FFlagAppChatShareLinkV2Fallbacks (val), isAssetCardClassification (val), u140 (val)
    -- upvalues: ShareLinkClassification (val), PlusReferralAssetCard (val), MomentAssetCard (val)
    -- upvalues: FFlagAppChatGenericShareLinkCard (val), GenericShareLinkAssetCard (val), MomentShareCardContainer (val)
    -- upvalues: getShareLinkV2Presentation (val), ShareLinkV2Presentation (val), GameCardGroupable (val)
    -- upvalues: DataHydration (val), Foundation (val)
    -- types: a1: table
    local linkId = a1.shareLink.linkId
    local u5 = GetShareLinkV2Store(false)
    local v1 = {u5, linkId}
    local v2 = React.useMemo(
        function() -- Line: 112; upvalues: u5 (val), linkId (val)
            return u5.getAndFetchClassification(linkId)
        end,
        v1
    )
    local v3 = useSignalState(v2.data)
    v1 = if not FFlagAppChatIntrinsicAssetCardHeight then
        nil
    else
        if not FFlagAppChatMomentShareCard then nil else useSignalState(v2.status)
    local v4 = if not FFlagAppChatIntrinsicAssetCardHeight then
        nil
    else
        if not FFlagAppChatMomentShareCard then
            nil
        else
            useScaledValue(Constants.GameCard.THUMBNAIL_HEIGHT + Constants.GameCard.FOOTER_HEIGHT)
    local v5 = nil

    if FFlagAppChatShareLinkV2Fallbacks then
        v5 = useSignalState(v2.status)
    end

    if isAssetCardClassification(v3) then
        local groupShape = a1.groupShape or u140

        if v3 and v3.type == ShareLinkClassification.PlusReferral then
            return React.createElement(
                PlusReferralAssetCard,
                {
                    referrerId = v3.referrerId,
                    groupShape = groupShape,
                    mediaRef = a1.mediaRef,
                }
            )
        end

        if v3 and v3.type == ShareLinkClassification.Moment then
            return React.createElement(
                MomentAssetCard,
                {
                    momentId = v3.momentId,
                    targetIdType = v3.targetIdType,
                    openMomentsDeepLink = a1.openMomentsDeepLink,
                    groupShape = groupShape,
                    mediaRef = a1.mediaRef,
                }
            )
        end

        if FFlagAppChatGenericShareLinkCard
            and v3
            and v3.type == ShareLinkClassification.Unhandled
            and a1.shareLink.url then
            return React.createElement(
                GenericShareLinkAssetCard,
                {
                    isInvalid = false,
                    linkId = linkId,
                    url = a1.shareLink.url,
                    linkType = v3.linkType,
                    preview = v3.preview,
                    groupShape = groupShape,
                    mediaRef = a1.mediaRef,
                }
            )
        end

        if FFlagAppChatGenericShareLinkCard
            and v3
            and v3.type == ShareLinkClassification.Invalid
            and a1.shareLink.url then
            return React.createElement(
                GenericShareLinkAssetCard,
                {
                    isInvalid = true,
                    linkId = linkId,
                    url = a1.shareLink.url,
                    linkType = v3.linkType,
                    status = v3.status,
                    groupShape = groupShape,
                    mediaRef = a1.mediaRef,
                }
            )
        end
    end

    if FFlagAppChatMomentShareCard and v3 and v3.type == ShareLinkClassification.Moment then
        return React.createElement(
            MomentShareCardContainer,
            {
                momentId = v3.momentId,
                targetIdType = v3.targetIdType,
                openMomentsDeepLink = a1.openMomentsDeepLink,
                isStartOfGroup = a1.isStartOfGroup,
                isIncoming = a1.isIncoming,
                LayoutOrder = a1.LayoutOrder,
            }
        )
    end

    if FFlagAppChatShareLinkV2Fallbacks
        and (getShareLinkV2Presentation(v3, v5)) == ShareLinkV2Presentation.Loading then
        return React.createElement(
            GameCardGroupable,
            {isLoading = true, gameName = "", gameThumbnail = ""}
        )
    end

    if FFlagAppChatIntrinsicAssetCardHeight
        and FFlagAppChatMomentShareCard
        and v1 == DataHydration.DataStatus.NotReady then
        return React.createElement(
            Foundation.View,
            {
                testId = "ShareLinkPendingCard",
                Size = UDim2.fromOffset(0, v4),
                LayoutOrder = a1.LayoutOrder,
            }
        )
    end

    return nil
end

return function(a1)
    -- Line: 217
    -- upvalues: FFlagAppChatResolveShareLinkV2 (val), React (val), ShareLinkV2Container (val)
    -- upvalues: ShareLinkV1Container (val)
    -- types: a1: table
    if FFlagAppChatResolveShareLinkV2 and a1.shareLink.version == 2 then
        return React.createElement(ShareLinkV2Container, a1)
    end

    return React.createElement(ShareLinkV1Container, a1)
end