-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.MomentShareCard.useMomentShareCardViewModel
-- Decompile time: 16.55 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.MomentsTypes)

local RoactUtils = require(Parent.RoactUtils)
local UserProfiles = require(Parent.UserProfiles)

require(script.Parent.MomentShareCardView)

local MomentDetailsStatus = require(script.Parent.MomentDetailsStatus)
local buildMomentShareCardMedia = require(script.Parent.buildMomentShareCardMedia)
local getMomentShareCardCornerRadii = require(script.Parent.getMomentShareCardCornerRadii)
local resolveMomentShareCardMetadataText = require(script.Parent.resolveMomentShareCardMetadataText)
local useExperienceName = require(script.Parent.useExperienceName)
local useIsMomentsViewingEligible = require(script.Parent.useIsMomentsViewingEligible)
local useMomentDetails = require(script.Parent.useMomentDetails)
local useMomentShareCardVideoFrame = require(script.Parent.useMomentShareCardVideoFrame)
local Constants = require(AppChat.Constants)
local FFlagAppChatMomentShareCardLoadingSkeletons = require(AppChat.Flags.FFlagAppChatMomentShareCardLoadingSkeletons)
local FFlagAppChatMomentShareCardEdgeCases = require(AppChat.Flags.FFlagAppChatMomentShareCardEdgeCases)
local FFlagAppChatUseUserProfileHydration = require(AppChat.Flags.FFlagAppChatUseUserProfileHydration)
local useProfileName = require(AppChat.Hooks.useProfileName)
local DataStatus = (require(Parent.DataHydration)).DataStatus
local useScaledValue = Foundation.Hooks.useScaledValue
local useAssetFetchStatus = RoactUtils.Hooks.useAssetFetchStatus
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 42
    -- upvalues: useMomentDetails (val), useScaledValue (val), Constants (val), useTokens (val)
    -- upvalues: FFlagAppChatMomentShareCardEdgeCases (val), useIsMomentsViewingEligible (val)
    -- upvalues: FFlagAppChatUseUserProfileHydration (val), useProfileName (val), UserProfiles (val)
    -- upvalues: resolveMomentShareCardMetadataText (val), useExperienceName (val), MomentDetailsStatus (val)
    -- upvalues: DataStatus (val), FFlagAppChatMomentShareCardLoadingSkeletons (val), React (val)
    -- upvalues: buildMomentShareCardMedia (val), useMomentShareCardVideoFrame (val), useAssetFetchStatus (val)
    -- upvalues: getMomentShareCardCornerRadii (val)
    -- types: a1: table
    local v1
    local u4 = useMomentDetails(a1.momentId, a1.targetIdType)
    local status = u4.status
    local v2 = useScaledValue(Constants.GameCard.THUMBNAIL_WIDTH)
    local v3 = useTokens()
    local v4 = if not FFlagAppChatMomentShareCardEdgeCases then true else useIsMomentsViewingEligible()
    local u19 = FFlagAppChatMomentShareCardEdgeCases

    if u19 then
        u19 = not v4
    end

    local creatorId = u4.creatorId
    local v5 = nil
    local v6 = nil

    if not FFlagAppChatUseUserProfileHydration then
        v5 = UserProfiles.Hooks.useUserProfilesFetch({
            userIds = if not creatorId then {} else {(tostring(creatorId))},
            query = UserProfiles.Queries.userProfilesCombinedNameAndUsernameByUserIds,
        })
    else
        v6 = useProfileName(if not creatorId then nil else tostring(creatorId))
    end

    local username = if not FFlagAppChatUseUserProfileHydration then
        if not creatorId then
            nil
        else
            if not v5.data then
                nil
            else
                UserProfiles.Selectors.getUsernameFromId(v5.data, creatorId)
    else
        v6.username
    local v7 = resolveMomentShareCardMetadataText(u4.description, nil, nil)
    local v8 = resolveMomentShareCardMetadataText(nil, u4.experienceName, nil)
    local v9 = false

    if v7 == nil then
        v9 = v8 == nil
    end

    local v10 = useExperienceName(u4.universeId, v9)
    local v11 = resolveMomentShareCardMetadataText(v7, v8, v10.name)
    local v12 = status == MomentDetailsStatus.Loading

    if not FFlagAppChatUseUserProfileHydration then
        v1 = false

        if creatorId ~= nil then
            v1 = true

            if v5.loading ~= true then
                v1 = v5.isRetrying == true
            end
        end
    else
        v1 = false

        if creatorId ~= nil then
            v1 = v6.status == DataStatus.NotReady
        end
    end

    local v13 = FFlagAppChatMomentShareCardLoadingSkeletons

    if v13 then
        v13 = false

        if username == nil then
            v13 = v12 or v1
        end
    end

    local isLoading = FFlagAppChatMomentShareCardLoadingSkeletons

    if isLoading then
        isLoading = false

        if v11 == nil then
            isLoading = v12 or v10.isLoading
        end
    end

    local assetId = u4.assetId
    local captureType = u4.captureType
    local assetAccessContext = u4.assetAccessContext
    local v14 = {u19, status, assetId, captureType, assetAccessContext}
    local v15 = React.useMemo(
        function()
            -- Line: 91
            -- upvalues: u19 (val), status (val), MomentDetailsStatus (upval), buildMomentShareCardMedia (upval)
            -- upvalues: assetId (val), captureType (val), assetAccessContext (val)
            if not u19 and status == MomentDetailsStatus.Ready then
                return buildMomentShareCardMedia({
                    assetId = assetId,
                    captureType = captureType,
                    assetAccessContext = assetAccessContext,
                })
            end

            return nil
        end,
        v14
    )
    local v16 = false

    if v15 ~= nil then
        v16 = v15.captureType == Enum.CaptureType.Video
    end

    local v17 = useMomentShareCardVideoFrame(if v15 == nil then nil else if v15.captureType ~= Enum.CaptureType.Video then nil else v15.content)
    local posterContent = if v15 ~= nil then if not v16 then v15.posterContent else v17 else nil
    local v18 = (useAssetFetchStatus(if v16 then nil else if posterContent == nil then nil else posterContent.Uri))
        == Enum.AssetFetchStatus.Success
    local v19 = if not v16 then v18 else v17 ~= nil
    local Size_500 = v3.Size.Size_500
    local useMemo_2 = React.useMemo
    local v20 = {a1.isStartOfGroup, a1.isIncoming, Size_500}
    local v21 = useMemo_2(
        function() -- Line: 118; upvalues: getMomentShareCardCornerRadii (upval), a1 (val), Size_500 (val)
            return getMomentShareCardCornerRadii(a1.isStartOfGroup, a1.isIncoming, Size_500)
        end,
        v20
    )
    local openMomentsDeepLink = a1.openMomentsDeepLink
    local useCallback = React.useCallback
    local v22 = {u19, openMomentsDeepLink, u4.status, a1.momentId, a1.targetIdType}
    v20 = useCallback(
        function()
            -- Line: 124
            -- upvalues: u19 (val), openMomentsDeepLink (val), u4 (val), MomentDetailsStatus (upval), a1 (val)
            if u19 then
                return
            end

            if openMomentsDeepLink and u4.status == MomentDetailsStatus.Ready then
                openMomentsDeepLink(a1.momentId, a1.targetIdType)
            end
        end,
        v22
    )
    local v23 = {}
    local Locked = if not u19 then u4.status else MomentDetailsStatus.Locked
    v23.status = Locked
    v23.mediaSize = v2
    v22 = not u19

    if v22 then
        v22 = true

        if status ~= MomentDetailsStatus.Loading then
            v22 = v15 ~= nil
        end
    end

    v23.hasMedia = v22
    v23.isVideo = v16
    v23.playIconStyle = v3.Color.Content.Emphasis
    v23.posterContent = posterContent
    v23.isPosterLoaded = v19
    v23.cornerRadii = v21
    v23.username = username
    v23.metadataText = v11
    v23.isUsernameLoading = v13
    v23.isMetadataLoading = isLoading
    v23.onActivated = v20
    v22 = not u19

    if v22 then
        v22 = false

        if status == MomentDetailsStatus.Ready then
            v22 = openMomentsDeepLink ~= nil
        end
    end

    v23.selectable = v22
    v23.LayoutOrder = a1.LayoutOrder

    return v23
end