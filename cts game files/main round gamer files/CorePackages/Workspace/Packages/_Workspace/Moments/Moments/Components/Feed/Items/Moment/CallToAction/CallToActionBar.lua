-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.CallToAction.CallToActionBar
-- Decompile time: 23.04 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Button = Foundation.Button
local Image = Foundation.Image
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local Radius = Foundation.Enums.Radius
local getRbxThumb = Foundation.Utility.getRbxThumb
local useTokens = Foundation.Hooks.useTokens
local useScaledValue = Foundation.Hooks.useScaledValue
local useLocalization = Localization.Hooks.useLocalization
local useSignalState = SignalsReact.useSignalState
local useExperienceDetails = require(Moments.Hooks.useExperienceDetails)
local useIsTvRemoteDevice = require(Parent.RoactUtils).Hooks.useIsTvRemoteDevice
local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)
local GetFFlagMomentsAndroidTvEnabled = require(Moments.Flags.GetFFlagMomentsAndroidTvEnabled)
local ImageWithSkeleton = require(Moments.Components.ImageWithSkeleton)
local FeedContext = require(Moments.Components.Feed.FeedContext)

require(Moments.Components.Feed.FeedTypes)

local MomentContext = require(script.Parent.Parent.MomentContext)
local getExperienceDetailsSheetStore = require(Moments.ExperienceDetailsSheet.Sheet.getExperienceDetailsSheetStore)
local JoinButton = require(Moments.ExperienceDetailsSheet.Join.JoinButton)
local PostStatusRowContainer = require(Moments.Components.PostFeedback.PostStatusRow.PostStatusRowContainer)
local usePendingMomentRecord = require(Moments.Components.PostFeedback.usePendingMomentRecord)
local FFlagMomentsServeEDPVideos = require(Parent.SharedFlags).FFlagMomentsServeEDPVideos
local FFlagMomentsPostFeedbackFeedStatus = require(Parent.SharedFlags).FFlagMomentsPostFeedbackFeedStatus
local u107 = game:DefineFastFlag("MomentsFixExperienceHandleVerifiedSpacing", false)
local FFlagMomentsFixRecommendationImpressionLifecycle = require(Moments.Flags.FFlagMomentsFixRecommendationImpressionLifecycle)
local FFlagMomentsJoinImpression = require(Moments.Flags.FFlagMomentsJoinImpression)
local FFlagMomentsFollowingFeed = require(Moments.Flags.FFlagMomentsFollowingFeed)
local FFlagMomentsRecommendationFeedType = require(Moments.Flags.FFlagMomentsRecommendationFeedType)
local FFlagMomentsShowIarcRating = require(Moments.Flags.FFlagMomentsShowIarcRating)
local FFlagExperienceGuidelinesRatingDisplayStore = require(Parent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)
local useGetRatingDisplayByUniverseId = if not FFlagMomentsShowIarcRating then
    nil
else
    if not FFlagExperienceGuidelinesRatingDisplayStore then
        nil
    else
        require(Parent.SocialCommon.useGetRatingDisplayByUniverseId)
local VerifiedBadge = if not u107 then nil else require(Parent.VerifiedBadges.VerifiedBadge)
local u146 = {join = "Feature.Moments.Action.Play"}
local u149 = utf8.char(57344)

local function useIarcRatingIconElement(a1, a2, a3, a4)
    -- Line: 85
    -- upvalues: useGetRatingDisplayByUniverseId (val), React (val), Image (val)
    -- types: a1: number, a2: boolean, a3: boolean, a4: number
    local v1 = useGetRatingDisplayByUniverseId(if not (a1 > 0) then nil else if a2 then nil else a1)
    local fullIconVariant = if type(v1) ~= "table" then nil else v1.fullIconVariant
    local contentId = if type(fullIconVariant) ~= "table" then nil else fullIconVariant.contentId
    local aspectRatio = if type(fullIconVariant) ~= "table" then nil else fullIconVariant.aspectRatio

    if not a3
        and type(contentId) == "string"
        and contentId ~= ""
        and type(aspectRatio) == "number"
        and aspectRatio > 0 then
        return React.createElement(
            Image,
            {
                LayoutOrder = 2,
                tag = "no-flex",
                testId = "moments-experience-iarc-rating-icon",
                Image = contentId,
                Size = UDim2.fromOffset(a4 * aspectRatio, a4),
                ScaleType = Enum.ScaleType.Fit,
            }
        )
    end

    return nil
end

local function withIarcRatingIcon(a1, a2) -- Line: 116; types: a1: table
    if a2 ~= nil then
        a1.IarcRatingIcon = a2
    end

    return a1
end

return React.memo(function(a1)
    -- Line: 126
    -- upvalues: useLocalization (val), u146 (val), useTokens (val), MomentContext (val), useSignalState (val)
    -- upvalues: GetMomentsPreferencesStore (val), GetFFlagMomentsAndroidTvEnabled (val), useIsTvRemoteDevice (val)
    -- upvalues: useExperienceDetails (val), FFlagMomentsServeEDPVideos (val), useScaledValue (val)
    -- upvalues: FFlagMomentsFixRecommendationImpressionLifecycle (val), FFlagMomentsFollowingFeed (val)
    -- upvalues: FFlagMomentsRecommendationFeedType (val), FeedContext (val), FFlagMomentsPostFeedbackFeedStatus (val)
    -- upvalues: usePendingMomentRecord (val), FFlagMomentsShowIarcRating (val)
    -- upvalues: FFlagExperienceGuidelinesRatingDisplayStore (val), useIarcRatingIconElement (val), getRbxThumb (val)
    -- upvalues: Foundation (val), React (val), PostStatusRowContainer (val), u107 (val), u149 (val)
    -- upvalues: ImageWithSkeleton (val), Radius (val), View (val), Text (val), Skeleton (val), VerifiedBadge (val)
    -- upvalues: IconSize (val), getExperienceDetailsSheetStore (val), Button (val), JoinButton (val)
    -- upvalues: FFlagMomentsJoinImpression (val)
    -- types: a1: table
    local isVerified
    local v1 = useLocalization(u146)
    local v2 = useTokens()
    local store = MomentContext.useMoment().store
    local u12 = store.getData(false)
    local v3 = u12.kind == "ad"
    local advertiser = if u12.kind ~= "ad" then nil else u12.advertiser
    local placeId = if u12.kind ~= "experience" then 0 else u12.placeId
    local universeId = if u12.kind ~= "experience" then 0 else u12.universeId
    local v4 = useSignalState(GetMomentsPreferencesStore(false).getIsTeleporting)
    local v5 = useSignalState(store.getIsModerated)
    local v6 = GetFFlagMomentsAndroidTvEnabled()
    local v7 = useIsTvRemoteDevice()
    local v8 = useExperienceDetails(if not v3 then universeId else nil)
    local rootPlaceId = if not FFlagMomentsServeEDPVideos then
        placeId
    else
        if placeId ~= 0 then
            placeId
        else
            if v8.rootPlaceId == nil then placeId else v8.rootPlaceId
    local v9 = FFlagMomentsServeEDPVideos

    if v9 then
        v9 = not v3

        if v9 then
            v9 = false

            if universeId ~= 0 then
                v9 = rootPlaceId == 0
            end
        end
    end

    local v10 = useScaledValue(160)
    local u86 = nil

    if FFlagMomentsFixRecommendationImpressionLifecycle
        or FFlagMomentsFollowingFeed
        or FFlagMomentsRecommendationFeedType then
        u86 = FeedContext.useFeedOptional()
    end

    local recommendationSource = if FFlagMomentsFollowingFeed then
        if u86 == nil then nil else u86.recommendationSource
    else
        if not FFlagMomentsRecommendationFeedType then
            nil
        else
            if u86 == nil then nil else u86.recommendationSource
    local v11 = if not FFlagMomentsPostFeedbackFeedStatus then
        nil
    else
        usePendingMomentRecord(u12.momentId)
    local v12 = false

    if v11 ~= nil then
        v12 = false

        if u12.kind == "experience" then
            v12 = u12.isPending == true
        end
    end

    local v13 = if not FFlagMomentsShowIarcRating then
        nil
    else
        if not FFlagExperienceGuidelinesRatingDisplayStore then
            nil
        else
            useIarcRatingIconElement(universeId, v12, v9, v2.Size.Size_1300)
    local iconImage = if not v3 then
        if universeId == 0 then
            getRbxThumb(Foundation.Enums.ThumbnailType.Asset, rootPlaceId)
        else
            getRbxThumb(Foundation.Enums.ThumbnailType.GameIcon, universeId)
    else
        if not advertiser then nil else advertiser.iconImage

    if v12 then
        return (React.createElement(
            PostStatusRowContainer,
            {momentId = u12.momentId, LayoutOrder = a1.LayoutOrder}
        ))
    end

    if not v3 and rootPlaceId == 0 and not v9 then
        return nil
    end

    local title = if not FFlagMomentsServeEDPVideos then
        if not v3 then v8.name else if not advertiser then nil else advertiser.title
    else
        if not v9 then
            if not v3 then v8.name else if not advertiser then nil else advertiser.title
        else
            nil
    local subtitle = if not FFlagMomentsServeEDPVideos then
        if not v3 then v8.creatorName else if not advertiser then nil else advertiser.subtitle
    else
        if not v9 then
            if not v3 then
                v8.creatorName
            else
                if not advertiser then nil else advertiser.subtitle
        else
            nil

    if not v3 then
        isVerified = v8.isCreatorVerified == true
    else
        isVerified = false

        if advertiser ~= nil then
            isVerified = advertiser.isVerified
        end
    end

    local ctaText = if not v3 then
        v1.join
    else
        if not advertiser then v1.join else advertiser.ctaText
    local v14 = if u107 then
        subtitle
    else
        if not subtitle then
            subtitle
        else
            if not isVerified then subtitle else ("%* %*"):format(subtitle, u149)
    local Size_1000 = v2.Size.Size_1000
    local v15 = React.createElement(
        ImageWithSkeleton,
        {
            LayoutOrder = 1,
            Image = iconImage,
            Size = UDim2.fromOffset(Size_1000, Size_1000),
            radius = Radius.Medium,
            backgroundStyle = v2.Color.Shift.Shift_300,
        }
    )
    local createElement_3 = React.createElement
    local v16 = {}
    local v17 = if not title then
        React.createElement(
            Skeleton,
            {
                LayoutOrder = 1,
                Size = UDim2.fromOffset(v10, v2.Size.Size_400),
                testId = if not FFlagMomentsServeEDPVideos then nil else "moments-experience-title-skeleton",
            }
        )
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y text-title-medium text-align-x-left text-align-y-top text-truncate-end content-emphasis",
                Text = title,
            }
        )
    v16.Title = v17

    if not u107 then
        v17 = if not v14 then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-xy text-body-medium text-align-x-left text-align-y-center text-truncate-end content-default",
                    Text = v14,
                }
            )
    elseif v14 then
        v17 = React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = "row align-x-left align-y-center gap-xsmall size-full-0 auto-y",
                testId = "moments-experience-handle",
            },
            {
                Handle = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "shrink auto-xy text-body-medium text-align-x-left text-align-y-center text-truncate-end content-default",
                        Text = v14,
                    }
                ),
                VerifiedBadge = if not isVerified then
                    nil
                else
                    React.createElement(
                        VerifiedBadge,
                        {
                            LayoutOrder = 2,
                            testId = "moments-experience-verified-badge",
                            size = IconSize.XSmall,
                        }
                    ),
            }
        )
    else
        v17 = if not v14 then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-xy text-body-medium text-align-x-left text-align-y-center text-truncate-end content-default",
                    Text = v14,
                }
            )
    end

    v16.Subtitle = v17
    local v18 = createElement_3(
        View,
        {LayoutOrder = 2, tag = "col align-x-left align-y-center grow gap-xsmall auto-y"},
        v16
    )
    local createElement_10 = React.createElement
    v16 = {
        LayoutOrder = 1,
        tag = "row align-x-left align-y-center grow gap-medium auto-y",
        testId = "moments-experience-row",
        onActivated = if v3 then
            nil
        else
            if v5 then
                nil
            else
                if not FFlagMomentsServeEDPVideos then
                    function()
                        -- Line: 283
                        -- upvalues: getExperienceDetailsSheetStore (upval), rootPlaceId (val), universeId (val)
                        -- upvalues: u12 (val), recommendationSource (val)
                        -- upvalues: FFlagMomentsFixRecommendationImpressionLifecycle (upval), u86 (ref)
                        local open = getExperienceDetailsSheetStore(false).open
                        local v1 = {
                            placeId = rootPlaceId,
                            universeId = universeId,
                            feedItemId = u12.feedItemId,
                            tracingId = u12.feedSessionId,
                            contentType = u12.contentType,
                            recommendationSource = recommendationSource,
                        }
                        v1.onBeforeJoin = if not FFlagMomentsFixRecommendationImpressionLifecycle then
                            nil
                        else
                            if u86 == nil then nil else u86.flushView

                        open(v1)
                    end
                else
                    if rootPlaceId == 0 then
                        nil
                    else
                        function()
                            -- Line: 283
                            -- upvalues: getExperienceDetailsSheetStore (upval), rootPlaceId (val), universeId (val)
                            -- upvalues: u12 (val), recommendationSource (val)
                            -- upvalues: FFlagMomentsFixRecommendationImpressionLifecycle (upval), u86 (ref)
                            local open = getExperienceDetailsSheetStore(false).open
                            local v1 = {
                                placeId = rootPlaceId,
                                universeId = universeId,
                                feedItemId = u12.feedItemId,
                                tracingId = u12.feedSessionId,
                                contentType = u12.contentType,
                                recommendationSource = recommendationSource,
                            }
                            v1.onBeforeJoin = if not FFlagMomentsFixRecommendationImpressionLifecycle then
                                nil
                            else
                                if u86 == nil then nil else u86.flushView

                            open(v1)
                        end,
    }
    v16.stateLayer = if v3 or v5 then
        nil
    else
        if not FFlagMomentsServeEDPVideos then
            {affordance = Foundation.Enums.StateLayerAffordance.None}
        else
            if rootPlaceId == 0 then
                nil
            else
                {affordance = Foundation.Enums.StateLayerAffordance.None}
    v16.selection = if not v6 then nil else if not v7 then nil else {Selectable = false}
    local v19 = if not FFlagMomentsShowIarcRating then 2 else 3
    v16 = {
        MediaAndMetadata = createElement_10(
            View,
            v16,
            {Thumbnail = v15, Metadata = v18}
        ),
    }
    v16.CtaButton = if not v6 then
        if v3 then
            React.createElement(
                Button,
                {
                    LayoutOrder = v19,
                    isDisabled = v4 or v5,
                    onActivated = function() -- Line: 318
                    end,
                    size = Foundation.Enums.InputSize.Medium,
                    text = ctaText,
                    variant = Foundation.Enums.ButtonVariant.Emphasis,
                }
            )
        else
            if not FFlagMomentsServeEDPVideos then
                React.createElement(
                    JoinButton,
                    {
                        LayoutOrder = v19,
                        context = {
                            placeId = rootPlaceId,
                            universeId = universeId,
                            feedItemId = u12.feedItemId,
                            tracingId = u12.feedSessionId,
                            contentType = u12.contentType,
                            recommendationSource = recommendationSource,
                        },
                        text = ctaText,
                        isDisabled = v5 or not FFlagMomentsServeEDPVideos and rootPlaceId == 0,
                        reportsImpression = FFlagMomentsJoinImpression,
                    }
                )
            else
                if rootPlaceId == 0 then
                    nil
                else
                    React.createElement(
                        JoinButton,
                        {
                            LayoutOrder = v19,
                            context = {
                                placeId = rootPlaceId,
                                universeId = universeId,
                                feedItemId = u12.feedItemId,
                                tracingId = u12.feedSessionId,
                                contentType = u12.contentType,
                                recommendationSource = recommendationSource,
                            },
                            text = ctaText,
                            isDisabled = v5 or not FFlagMomentsServeEDPVideos and rootPlaceId == 0,
                            reportsImpression = FFlagMomentsJoinImpression,
                        }
                    )
    else
        if v7 then
            nil
        else
            if v3 then
                React.createElement(
                    Button,
                    {
                        LayoutOrder = v19,
                        isDisabled = v4 or v5,
                        onActivated = function() -- Line: 318
                        end,
                        size = Foundation.Enums.InputSize.Medium,
                        text = ctaText,
                        variant = Foundation.Enums.ButtonVariant.Emphasis,
                    }
                )
            else
                if not FFlagMomentsServeEDPVideos then
                    React.createElement(
                        JoinButton,
                        {
                            LayoutOrder = v19,
                            context = {
                                placeId = rootPlaceId,
                                universeId = universeId,
                                feedItemId = u12.feedItemId,
                                tracingId = u12.feedSessionId,
                                contentType = u12.contentType,
                                recommendationSource = recommendationSource,
                            },
                            text = ctaText,
                            isDisabled = v5 or not FFlagMomentsServeEDPVideos and rootPlaceId == 0,
                            reportsImpression = FFlagMomentsJoinImpression,
                        }
                    )
                else
                    if rootPlaceId == 0 then
                        nil
                    else
                        React.createElement(
                            JoinButton,
                            {
                                LayoutOrder = v19,
                                context = {
                                    placeId = rootPlaceId,
                                    universeId = universeId,
                                    feedItemId = u12.feedItemId,
                                    tracingId = u12.feedSessionId,
                                    contentType = u12.contentType,
                                    recommendationSource = recommendationSource,
                                },
                                text = ctaText,
                                isDisabled = v5 or not FFlagMomentsServeEDPVideos and rootPlaceId == 0,
                                reportsImpression = FFlagMomentsJoinImpression,
                            }
                        )
    local createElement_13 = React.createElement
    local v20 = {
        tag = "row align-x-left align-y-center gap-medium size-full-0 auto-y",
        LayoutOrder = a1.LayoutOrder,
    }

    if FFlagMomentsShowIarcRating then
        if v13 ~= nil then
            v16.IarcRatingIcon = v13
        end
    end

    return (createElement_13(View, v20, v16))
end)