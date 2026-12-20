-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.MomentItem
-- Decompile time: 30.11 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local AppComposition = require(Parent.AppComposition)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.DataHydration.MomentsStoreTypes)
require(Parent.MomentsTypes)

local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Text = Foundation.Text
local View = Foundation.View
local useCompositionLayout = AppComposition.useCompositionLayout
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useTokens = Foundation.Hooks.useTokens
local GradientBackdrop = MomentsCommon.Components.GradientBackdrop
local momentLayout = require(script.Parent.momentLayout)
local MomentContext = require(script.Parent.MomentContext)
local MomentImpressionMemory = require(script.Parent.MomentImpressionMemory)
local useMomentsHost = require(Moments.MomentsHostContext).useMomentsHost
local AvatarActionBar = require(script.Parent.AvatarActionBar)
local CallToAction = require(script.Parent.CallToAction)
local Scrubber = require(script.Parent.Scrubber)
local TopContent = require(script.Parent.TopContent)
local VideoScrim = require(script.Parent.VideoScrim)
local PlaybackToggleIndicator = require(script.Parent.PlaybackToggleIndicator)
local MomentOverlayInsetContext = require(script.Parent.MomentOverlayInsetContext)
local MomentPushedFeedSafeAreaContext = require(script.Parent.MomentPushedFeedSafeAreaContext)
local ReactionEffectsContext = require(script.Parent.Reactions.ReactionEffectsContext)
local MomentGestureLayer = require(script.Parent.Reactions.MomentGestureLayer)
local ReactionExplosionLayer = require(script.Parent.Reactions.ReactionExplosionLayer)
local FFlagMomentsFeedAboveNavBar = require(Moments.Flags.FFlagMomentsFeedAboveNavBar)
local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)
local GetFFlagMomentsRenderPostAssets = require(Parent.MomentsCommon.GetFFlagMomentsRenderPostAssets)
local FFlagMomentsAvatarLookTryOn = require(Parent.SharedFlags).FFlagMomentsAvatarLookTryOn
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed
local GetFFlagMomentsDisplayWakeLock = require(Moments.Flags.GetFFlagMomentsDisplayWakeLock)
local FFlagMomentsFixOverlayRemountImpressions = require(Moments.Flags.FFlagMomentsFixOverlayRemountImpressions)
local FFlagMomentsFeedMuteIxpEnabled = require(Moments.Flags.FFlagMomentsFeedMuteIxpEnabled)
local FFlagMomentsAvatarPostPlaybackIndicator = require(Moments.Flags.FFlagMomentsAvatarPostPlaybackIndicator)
local useFeedMuteExposure = require(Moments.Components.FeedMuteToggle.useFeedMuteExposure)
local getFeedMuteVariant = require(Moments.Components.FeedMuteToggle.getFeedMuteVariant)
local StaticMomentMuteToggle = require(script.Parent.StaticMomentMuteToggle)
local useDisplayWakeLock = require(Moments.Hooks.useDisplayWakeLock)
local useIsPlaying = require(Moments.Hooks.useIsPlaying)
local useMomentsSession = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession
local deriveMomentFromPost = require(Moments.Utils.deriveMomentFromPost)
local MomentsGetPostAssetStore = require(Parent.DataHydration.MomentsGetPostAssetStore)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local VideoLiftContainer = if not FFlagMomentsComments then
    nil
else
    require(script.Parent.VideoLift.VideoLiftContainer)
local useCommentsChromeTransparency = if not FFlagMomentsComments then
    nil
else
    require(script.Parent.useCommentsChromeTransparency)
local useCommentsEvents = if not FFlagMomentsComments then
    nil
else
    require(Moments.Components.Comments.useCommentsEvents)

local function DisplayWakeLockEffect() -- Line: 112; upvalues: useIsPlaying (val), useDisplayWakeLock (val)
    useDisplayWakeLock((useIsPlaying()))
    return nil
end

local function OverlayInfoFrame(a1)
    -- Line: 136
    -- upvalues: useTokens (val), MomentOverlayInsetContext (val), FFlagMomentsHideNavBarOnScroll (val)
    -- upvalues: FFlagMomentsFeedAboveNavBar (val), React (val), View (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = MomentOverlayInsetContext.useMomentOverlayInset()
    local v3 = if not FFlagMomentsHideNavBarOnScroll then
        nil
    else
        MomentOverlayInsetContext.useMomentOverlayInsetRatio()
    local horizontalPadding = a1.horizontalPadding
    local verticalPadding = a1.verticalPadding
    local safeAreaInsets = a1.safeAreaInsets
    local left = if safeAreaInsets == nil then 0 else safeAreaInsets.left
    local right = if safeAreaInsets == nil then 0 else safeAreaInsets.right
    local bottom = if safeAreaInsets == nil then 0 else safeAreaInsets.bottom
    local v4 = v2

    if FFlagMomentsFeedAboveNavBar then
        v4 = 0
    end

    local v5 = math.max(verticalPadding, bottom) + v4

    if v2 > 0 then
        v5 = v1.Padding.Medium + v4
    end

    local v6 = UDim.new(0, v5)

    if v3 ~= nil and v2 > 0 then
        v6 = MomentOverlayInsetContext.mapSlidingInsetPadding(v3, v2, v1.Padding.Medium)
    end

    return React.createElement(
        View,
        {
            tag = "col align-x-center align-y-bottom gap-large position-bottom-center anchor-bottom-center size-full-0 auto-y",
            testId = "--moments-info-frame-overlay",
            ZIndex = 2,
            padding = {
                top = UDim.new(0, verticalPadding),
                left = UDim.new(0, (math.max(horizontalPadding, left))),
                right = UDim.new(0, (math.max(horizontalPadding, right))),
                bottom = v6,
            },
            sizeConstraint = {MaxSize = a1.maxSize},
            onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
        },
        a1.children
    )
end

return function(a1)
    -- Line: 187
    -- upvalues: useTokens (val), useCompositionLayout (val), useDeviceInsets (val), ReactUtils (val)
    -- upvalues: MomentPushedFeedSafeAreaContext (val), FFlagMomentsRenderAvatarPostsInFeed (val)
    -- upvalues: GetFFlagMomentsRenderPostAssets (val), React (val), Signals (val), MomentsGetPostAssetStore (val)
    -- upvalues: SignalsReact (val), deriveMomentFromPost (val), FFlagMomentsAvatarLookTryOn (val), useMomentsHost (val)
    -- upvalues: FFlagMomentsComments (val), VideoLiftContainer (val), useCommentsChromeTransparency (val)
    -- upvalues: FFlagMomentsFeedMuteIxpEnabled (val), SharedFlags (val), useFeedMuteExposure (val)
    -- upvalues: useCommentsEvents (val), useMomentsSession (val), TopContent (val), Scrubber (val)
    -- upvalues: AvatarActionBar (val), CallToAction (val), momentLayout (val), OverlayInfoFrame (val)
    -- upvalues: MomentContext (val), View (val), Text (val), VideoScrim (val), MomentGestureLayer (val)
    -- upvalues: GradientBackdrop (val), FFlagMomentsAvatarPostPlaybackIndicator (val), getFeedMuteVariant (val)
    -- upvalues: StaticMomentMuteToggle (val), PlaybackToggleIndicator (val), ReactionExplosionLayer (val)
    -- upvalues: GetFFlagMomentsDisplayWakeLock (val), DisplayWakeLockEffect (val)
    -- upvalues: FFlagMomentsFixOverlayRemountImpressions (val), MomentImpressionMemory (val)
    -- upvalues: ReactionEffectsContext (val)
    -- types: a1: table
    local u228, v1, v2
    local v3 = useTokens()
    local v4 = useCompositionLayout()
    local v5 = useDeviceInsets()
    local v6 = ReactUtils.createNextOrder()
    local v7 = MomentPushedFeedSafeAreaContext.useMomentPushedFeedSafeArea()
    local margin = v4.margin
    local moment = a1.moment
    local data = a1.data
    local v8 = nil
    local mediaSurface = a1.mediaSurface
    local v9 = FFlagMomentsRenderAvatarPostsInFeed and a1.isStaticMedia == true
    local v10 = FFlagMomentsRenderAvatarPostsInFeed and a1.isWorkspaceRendered == true

    if GetFFlagMomentsRenderPostAssets() then
        local postAssetId = if a1.moment == nil then
            nil
        else
            if a1.moment.postAsset == nil then nil else a1.moment.postAsset.postAssetId
        v1 = {postAssetId or false}
        local u51 = SignalsReact.useSignalState(
            (React.useMemo(
                function()
                    -- Line: 205
                    -- upvalues: Signals (upval), postAssetId (val), MomentsGetPostAssetStore (upval)
                    return Signals.createComputed(function(a1)
                        -- Line: 206
                        -- upvalues: postAssetId (upval), MomentsGetPostAssetStore (upval)
                        if postAssetId == nil then
                            return nil
                        end

                        return MomentsGetPostAssetStore(false).getCachedPostAsset(postAssetId).data(a1)
                    end)
                end,
                v1
            ))
        )
        local useMemo_2 = React.useMemo
        local v11 = {a1.moment, u51 or false}
        local u60 = useMemo_2(
            function() -- Line: 214; upvalues: a1 (val), u51 (val), deriveMomentFromPost (upval)
                if a1.moment ~= nil and u51 ~= nil then
                    return deriveMomentFromPost(a1.moment, u51)
                end

                return nil
            end,
            v11
        )
        moment = u60 or a1.moment

        if moment ~= nil and a1.renderMediaSurface ~= nil then
            mediaSurface = a1.renderMediaSurface(moment)
        end

        local useMemo_3 = React.useMemo
        v2 = {a1.data, u51 or false}
        v8 = if (useMemo_3(
            function() -- Line: 224; upvalues: u60 (val), a1 (val), FFlagMomentsAvatarLookTryOn (upval)
                if u60 == nil then
                    return a1.data
                end

                local v1 = table.clone(a1.data)
                local description = u60.metadata.description or v1.description
                v1.description = description

                if v1.kind == "experience" then
                    local placeId = u60.metadata.placeId or v1.placeId
                    v1.placeId = placeId
                    local universeId = u60.metadata.universeId or v1.universeId
                    v1.universeId = universeId

                    if FFlagMomentsAvatarLookTryOn then
                        local outfitId = u60.metadata.outfitId or v1.outfitId
                        v1.outfitId = outfitId
                    end

                    if u60.metadata.hasAuthoritativePartnerUploadType then
                        v1.isSponsored = u60.metadata.partnerUploadType == "influencer"
                    end
                end

                local v2 = true

                if v1.description == a1.data.description then
                    v2 = false

                    if v1.kind == "experience" then
                        v2 = false

                        if a1.data.kind == "experience" then
                            v2 = true

                            if v1.placeId == a1.data.placeId then
                                v2 = true

                                if v1.universeId == a1.data.universeId then
                                    v2 = true

                                    if v1.isSponsored == a1.data.isSponsored then
                                        v2 = FFlagMomentsAvatarLookTryOn
                                            and v1.outfitId ~= a1.data.outfitId
                                    end
                                end
                            end
                        end
                    end
                end

                if v2 then
                    return v1
                end

                return a1.data
            end,
            v2
        ))
            == a1.data then
            nil
        else
            ("post:%*"):format(postAssetId)
    end

    local v12 = false

    if FFlagMomentsAvatarLookTryOn then
        local openAvatarLookTryOn = useMomentsHost().openAvatarLookTryOn
        local outfitId = if data.kind ~= "experience" then
            if not FFlagMomentsRenderAvatarPostsInFeed then
                nil
            else
                if data.kind ~= "avatar" then
                    nil
                else
                    if data.outfit.source.type ~= "outfit" then
                        nil
                    else
                        data.outfit.source.id
        else
            data.outfitId
        local id = if not FFlagMomentsRenderAvatarPostsInFeed then
            nil
        else
            if data.kind ~= "avatar" then
                nil
            else
                if data.outfit.source.type ~= "look" then
                    nil
                else
                    data.outfit.source.id
        local v13 = false

        if openAvatarLookTryOn ~= nil then
            v13 = false

            if outfitId ~= nil then
                v13 = outfitId > 0
            end
        end

        v13 = v13

        if not v13 then
            v13 = false

            if openAvatarLookTryOn ~= nil then
                v13 = id ~= nil
            end
        end

        v12 = v13
    end

    if FFlagMomentsComments and VideoLiftContainer ~= nil and mediaSurface ~= nil then
        mediaSurface = React.createElement(
            VideoLiftContainer,
            {feedItemId = data.feedItemId},
            mediaSurface
        )
    end

    local v14 = nil

    if FFlagMomentsComments and useCommentsChromeTransparency ~= nil then
        v14 = useCommentsChromeTransparency(data.feedItemId)
    end

    if FFlagMomentsFeedMuteIxpEnabled and SharedFlags.FFlagEnableArgus then
        useFeedMuteExposure()
    end

    local v15 = nil

    if FFlagMomentsComments and useCommentsEvents ~= nil then
        v1 = useMomentsSession()
        v15 = useCommentsEvents(if moment == nil then nil else moment.recommendationMetadata, v1.getMomentsSessionId, data.contentType)
    end

    v1, u228 = React.useBinding(UDim2.fromScale(1, 0))
    local u252 = 2 * v3.Padding.XLarge
    local v16 = {u252}
    v2 = React.useCallback(
        function(a1) -- Line: 316; upvalues: u228 (val), u252 (val); types: a1: userdata
            u228(UDim2.new(1, 0, 0, a1.AbsoluteSize.Y + u252))
        end,
        v16
    )
    local v17 = {
        TopContent = React.createElement(
            TopContent,
            {LayoutOrder = v6(), moment = moment, onOpenComments = v15}
        ),
    }
    v17.Scrubber = if not v9 then React.createElement(
        Scrubber,
        {LayoutOrder = v6()}
    ) else nil
    v17.CallToAction = if not FFlagMomentsRenderAvatarPostsInFeed
        or data.kind ~= "avatar" or v12 then
        React.createElement(
            if not v12 then CallToAction else AvatarActionBar,
            {LayoutOrder = v6()}
        )
    else
        nil
    local v18 = React.createElement(
        OverlayInfoFrame,
        {
            horizontalPadding = margin,
            verticalPadding = v3.Padding.XLarge,
            safeAreaInsets = if v7 == nil then v5 else v7,
            maxSize = momentLayout.BOTTOM_UI_MAX_SIZE,
            onAbsoluteSizeChanged = v2,
        },
        v17
    )
    local createElement_6 = React.createElement
    local Provider = MomentContext.Provider
    local v19 = {}
    local createElement_7 = React.createElement
    local v20 = {testId = "--moments-item-root", LayoutOrder = a1.layoutOrder}
    v20.backgroundStyle = if not v10 then nil else {Transparency = 1}
    v20.tag = {["size-full clip"] = true, ["bg-surface-0"] = not v10}
    v19.Root = createElement_7(
        View,
        v20,
        {
            Video = React.createElement(
                View,
                {tag = "size-full", testId = "--moments-item-video", ZIndex = 1},
                {
                    Surface = if mediaSurface == nil then
                        React.createElement(
                            View,
                            {tag = "size-full bg-surface-100"},
                            {
                                Label = React.createElement(
                                    Text,
                                    {
                                        tag = "size-full text-body-large text-align-x-center text-align-y-center content-emphasis",
                                        Text = "[ video ]",
                                    }
                                ),
                            }
                        )
                    else
                        mediaSurface,
                    Scrim = React.createElement(
                        VideoScrim,
                        {ZIndex = 2}
                    ),
                    GestureLayer = React.createElement(
                        MomentGestureLayer,
                        {ZIndex = 3}
                    ),
                }
            ),
            Overlay = React.createElement(
                View,
                {
                    tag = "position-bottom-center anchor-bottom-center size-full-0 auto-y",
                    testId = "--moments-item-overlay",
                    ZIndex = 2,
                    GroupTransparency = v14,
                },
                {
                    Backdrop = React.createElement(
                        GradientBackdrop,
                        {
                            rotation = 270,
                            color3 = v3.Color.Common.Scrim.Color3,
                            size = v1,
                        }
                    ),
                    InfoFrame = v18,
                }
            ),
            PlaybackIndicator = if not v9 then
                React.createElement(PlaybackToggleIndicator)
            else
                if FFlagMomentsAvatarPostPlaybackIndicator then
                    React.createElement(PlaybackToggleIndicator)
                else
                    if getFeedMuteVariant() ~= "PlayButton" then
                        nil
                    else
                        React.createElement(StaticMomentMuteToggle),
            ReactionExplosionLayer = React.createElement(ReactionExplosionLayer),
        }
    )
    v19.DisplayWakeLock = if not GetFFlagMomentsDisplayWakeLock() then
        nil
    else
        if v9 then nil else React.createElement(DisplayWakeLockEffect)
    local v21 = createElement_6(
        Provider,
        {data = data, dataVersion = v8},
        v19
    )

    if FFlagMomentsFixOverlayRemountImpressions then
        v21 = React.createElement(MomentImpressionMemory.Provider, nil, v21)
    end

    return React.createElement(ReactionEffectsContext.Provider, nil, v21)
end