-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.UserProfileAvatar
-- Decompile time: 22.12 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local UIBlox = require(Parent.UIBlox)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local React = require(Parent.React)
local useStyle = UIBlox.Core.Style.useStyle
local useStyleMetadata = UIBlox.Core.Style.useStyleMetadata
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Image = Foundation.Image
local Constants = require(ProfilePlatform.Common.Constants)
local DisplayBackground = (require(Parent.EditProfileBackground)).DisplayBackground
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local Enums = require(ProfilePlatform.Common.Enums)
local useAvatarBackgroundFromWrapper = require(ProfilePlatform.Hooks.useAvatarBackgroundFromWrapper)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local FFlagProfilePlatformMeTabMobileProfileHero = require(Parent.SharedFlags).FFlagProfilePlatformMeTabMobileProfileHero
local FFlagProfilePlatformNewProfileHeader = require(Parent.SharedFlags).FFlagProfilePlatformNewProfileHeader
local FFlagPPVBackgroundUse2DAsLoadingState = require(Parent.SharedFlags).FFlagPPVBackgroundUse2DAsLoadingState
local FFlagPPVEnable3DBackground = require(Parent.SharedFlags).FFlagPPVEnable3DBackground
local FFlagProfileInspectAvatarSlideIn = require(Parent.SharedFlags).FFlagProfileInspectAvatarSlideIn
local FFlagProfileInspectAvatarShopChip = require(Parent.SharedFlags).FFlagProfileInspectAvatarShopChip
local FFlagProfilePlatformEnableAvatarBackground = require(Parent.SharedFlags).FFlagProfilePlatformEnableAvatarBackground
local FFlagProfileAvatarSeamlessLoad = require(Parent.SharedFlags).FFlagProfileAvatarSeamlessLoad
local FFlagProfileAvatarStandInBodyShape = require(Parent.SharedFlags).FFlagProfileAvatarStandInBodyShape
local FFlagProfileAvatarLoadTelemetry = (require(Parent.SharedFlags)).FFlagProfileAvatarLoadTelemetry

return function(a1)
    -- Line: 50
    -- upvalues: useStyle (val), useStyleMetadata (val), useProfileJsonComponent (val), Enums (val)
    -- upvalues: FFlagProfileAvatarLoadTelemetry (val), useProfileAnalyticsContext (val), React (val), EventNames (val)
    -- upvalues: FFlagProfileAvatarSeamlessLoad (val), FFlagProfileAvatarStandInBodyShape (val)
    -- upvalues: FFlagPPVEnable3DBackground (val), FFlagProfilePlatformEnableAvatarBackground (val)
    -- upvalues: useAvatarBackgroundFromWrapper (val), FFlagProfilePlatformNewProfileHeader (val), Constants (val)
    -- upvalues: FFlagProfilePlatformMeTabMobileProfileHero (val), Image (val), ImageSetLabel (val), Images (val)
    -- upvalues: View (val), DisplayBackground (val), FFlagPPVBackgroundUse2DAsLoadingState (val)
    -- upvalues: FFlagProfileInspectAvatarSlideIn (val), FFlagProfileInspectAvatarShopChip (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = useStyle()
    local v9 = useStyleMetadata()
    local v10 = useProfileJsonComponent(Enums.Components.ProfileBackground)
    local u13 = if not FFlagProfileAvatarLoadTelemetry then nil else useProfileAnalyticsContext()

    if not FFlagProfileAvatarLoadTelemetry then
        v7 = nil
    else
        local v11 = {u13}
        v7 = React.useCallback(
            function(a1)
                -- Line: 57
                -- upvalues: u13 (val), EventNames (upval), FFlagProfileAvatarSeamlessLoad (upval)
                -- upvalues: FFlagProfileAvatarStandInBodyShape (upval)
                u13.fireAnalyticsEvent(
                    EventNames.ProfileAvatarLoaded,
                    {
                        statValue = a1.loadTimeMs,
                        status = if not a1.succeeded then "Failed" else "Loaded",
                        variant = if FFlagProfileAvatarSeamlessLoad then
                            if not FFlagProfileAvatarStandInBodyShape then "Seamless" else "SeamlessBodyShape"
                        else
                            "Legacy",
                        compositionTimedOut = if a1.compositionTimedOut ~= nil then
                            tostring(a1.compositionTimedOut)
                        else
                            nil,
                    }
                )
            end,
            v11
        )
    end

    local v12 = if FFlagPPVEnable3DBackground then
        nil
    else
        if not FFlagProfilePlatformEnableAvatarBackground then nil else useAvatarBackgroundFromWrapper()
    local assetId = if not FFlagPPVEnable3DBackground then nil else v10 and v10.assetId or -1
    local v13 = FFlagProfilePlatformEnableAvatarBackground and v12 ~= nil
    local v14 = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.25, 0.75),
        NumberSequenceKeypoint.new(0.55, 0.4),
        NumberSequenceKeypoint.new(0.8, 0.15),
        (NumberSequenceKeypoint.new(1, 0)),
    })
    local v15 = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), (NumberSequenceKeypoint.new(1, 0))})
    local height = if not FFlagProfilePlatformNewProfileHeader then
        Constants.USER_PROFILE_HEADER_HEIGHT
    else
        if not a1.height then Constants.USER_PROFILE_HEADER_HEIGHT else a1.height
    local v16 = if not FFlagProfilePlatformMeTabMobileProfileHero
        or a1.layoutVariant ~= Enums.ProfileAvatarLayoutVariant.MeTabMobile then
        0
    else
        math.floor(height * Constants.ME_TAB_MOBILE_TOP_BACKGROUND_INSET_RATIO / (Constants.ME_TAB_MOBILE_AVATAR_HEIGHT_ASPECT + Constants.ME_TAB_MOBILE_TOP_BACKGROUND_INSET_RATIO))
    local v17 = if not FFlagProfilePlatformMeTabMobileProfileHero
        or a1.layoutVariant ~= Enums.ProfileAvatarLayoutVariant.MeTabMobile then
        0
    else
        math.floor(height * Constants.ME_TAB_MOBILE_AVATAR_OFFSET_Y_RATIO)
    local v18 = if not FFlagProfilePlatformMeTabMobileProfileHero then
        height - v16
    else
        if a1.layoutVariant ~= Enums.ProfileAvatarLayoutVariant.MeTabMobile then
            height - v16
        else
            height - v16 + Constants.ME_TAB_MOBILE_AVATAR_EXTRA_HEIGHT
    local v19 = if not FFlagProfilePlatformMeTabMobileProfileHero then
        0
    else
        if a1.layoutVariant ~= Enums.ProfileAvatarLayoutVariant.MeTabMobile then
            0
        else
            Constants.ME_TAB_MOBILE_AVATAR_DOWN_OFFSET - v17

    if FFlagPPVEnable3DBackground then
        v1 = nil
    elseif not FFlagProfilePlatformEnableAvatarBackground or v12 == nil then
        local createElement_2 = React.createElement
        v2 = {
            BorderSizePixel = 0,
            ZIndex = 1,
            Size = UDim2.fromScale(1, 1),
            Image = Images[v8.Theme.PlayerBackgroundDefault.Image],
        }
        v2.ImageColor3 = if not v9 or not v9.HasSurfaceOverrides then
            nil
        else
            v8.Theme.BackgroundUIDefault.Color:Lerp(v8.Theme.PlayerBackgroundDefault.Color, v8.Theme.Overlay.Transparency)
        v1 = createElement_2(ImageSetLabel, v2)
    else
        local ME_TAB_MOBILE_BACKGROUND_SCALE_X = if not FFlagProfilePlatformMeTabMobileProfileHero then
            1.35
        else
            if a1.layoutVariant ~= Enums.ProfileAvatarLayoutVariant.MeTabMobile then
                1.35
            else
                Constants.ME_TAB_MOBILE_BACKGROUND_SCALE_X
        local ME_TAB_MOBILE_BACKGROUND_SCALE_Y = if not FFlagProfilePlatformMeTabMobileProfileHero then
            1.35
        else
            if a1.layoutVariant ~= Enums.ProfileAvatarLayoutVariant.MeTabMobile then
                1.35
            else
                Constants.ME_TAB_MOBILE_BACKGROUND_SCALE_Y
        v2 = if not FFlagProfilePlatformMeTabMobileProfileHero then
            Vector2.new(0.5, 0.5)
        else
            if a1.layoutVariant ~= Enums.ProfileAvatarLayoutVariant.MeTabMobile then
                Vector2.new(0.5, 0.5)
            else
                Vector2.new(0.5, 0)
        v3 = if not FFlagProfilePlatformMeTabMobileProfileHero then
            UDim2.fromScale(0.5, 0.4)
        else
            if a1.layoutVariant ~= Enums.ProfileAvatarLayoutVariant.MeTabMobile then
                UDim2.fromScale(0.5, 0.4)
            else
                UDim2.fromScale(0.5, Constants.ME_TAB_MOBILE_BACKGROUND_OFFSET_Y_RATIO)
        v1 = React.createElement(
            Image,
            {
                ZIndex = 1,
                Size = UDim2.fromScale(ME_TAB_MOBILE_BACKGROUND_SCALE_X, ME_TAB_MOBILE_BACKGROUND_SCALE_Y),
                AnchorPoint = v2,
                Position = v3,
                Image = v12,
                ScaleType = Enum.ScaleType.Crop,
            }
        )
    end

    local createElement_3 = React.createElement
    local Fragment = if not FFlagProfilePlatformNewProfileHeader then React.Fragment else View
    v2 = {}
    v2.Size = if not FFlagProfilePlatformNewProfileHeader then nil else UDim2.new(1, 0, 0, height)
    v2.ClipsDescendants = if not FFlagProfilePlatformMeTabMobileProfileHero then
        nil
    else
        if a1.layoutVariant ~= Enums.ProfileAvatarLayoutVariant.MeTabMobile then nil else true
    v3 = {Background = v1}

    if not FFlagProfilePlatformMeTabMobileProfileHero
        or a1.layoutVariant ~= Enums.ProfileAvatarLayoutVariant.MeTabMobile then
        local createElement_6 = React.createElement
        v5 = {height = height, currentBackgroundId = assetId, userId = a1.userId}
        v5.userThumbnail = if FFlagPPVBackgroundUse2DAsLoadingState then
            a1.userThumbnail
        else
            if not FFlagProfileAvatarSeamlessLoad then nil else a1.userThumbnail
        v5.onAvatarLoadFinished = v7
        v5.onSceneReady = if FFlagProfileInspectAvatarSlideIn then
            a1.onSceneReady
        else
            if not FFlagProfileInspectAvatarShopChip then nil else a1.onSceneReady
        v4 = createElement_6(DisplayBackground, v5)
    else
        local createElement_4 = React.createElement
        v5 = {
            ZIndex = 2,
            Size = UDim2.new(1, 0, 0, v18),
            Position = UDim2.new(0, 0, 1, v19),
            AnchorPoint = Vector2.new(0, 1),
        }
        v6 = {}
        local createElement_5 = React.createElement
        local v20 = {height = v18, currentBackgroundId = assetId, userId = a1.userId}
        v20.userThumbnail = if FFlagPPVBackgroundUse2DAsLoadingState then
            a1.userThumbnail
        else
            if not FFlagProfileAvatarSeamlessLoad then nil else a1.userThumbnail
        v20.cameraDistanceScale = Constants.ME_TAB_MOBILE_CAMERA_DISTANCE_SCALE
        v20.onAvatarLoadFinished = v7
        v20.onSceneReady = if FFlagProfileInspectAvatarSlideIn then
            a1.onSceneReady
        else
            if not FFlagProfileInspectAvatarShopChip then nil else a1.onSceneReady
        v6.DisplayBackground = createElement_5(DisplayBackground, v20)
        v4 = createElement_4(View, v5, v6)
    end

    v3.AvatarThumbnail = v4
    v3.TopGradient = if FFlagPPVEnable3DBackground then
        nil
    else
        if not FFlagProfilePlatformEnableAvatarBackground then
            if not FFlagProfilePlatformNewProfileHeader then
                React.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        ZIndex = 3,
                        Size = UDim2.new(1, 0, 0, Constants.USER_PROFILE_GRADIENT_HEIGHT),
                        Position = UDim2.fromScale(0, 0),
                        BackgroundColor3 = v8.Theme.BackgroundDefault.Color,
                    },
                    {
                        UIGradient = React.createElement(
                            "UIGradient",
                            {
                                Rotation = 90,
                                Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 0),
                                    (NumberSequenceKeypoint.new(1, 1)),
                                }),
                            }
                        ),
                    }
                )
            else
                nil
        else
            if v13 then
                nil
            else
                if not FFlagProfilePlatformNewProfileHeader then
                    React.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            ZIndex = 3,
                            Size = UDim2.new(1, 0, 0, Constants.USER_PROFILE_GRADIENT_HEIGHT),
                            Position = UDim2.fromScale(0, 0),
                            BackgroundColor3 = v8.Theme.BackgroundDefault.Color,
                        },
                        {
                            UIGradient = React.createElement(
                                "UIGradient",
                                {
                                    Rotation = 90,
                                    Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 0),
                                        (NumberSequenceKeypoint.new(1, 1)),
                                    }),
                                }
                            ),
                        }
                    )
                else
                    nil

    if not FFlagProfilePlatformEnableAvatarBackground or not v13 then
        local createElement_9 = React.createElement
        v5 = {BorderSizePixel = 0, ZIndex = 3}
        v6 = if not FFlagProfilePlatformNewProfileHeader then
            UDim2.new(1, 0, 0, height / 2)
        else
            UDim2.new(1, 0, 0, Constants.USER_PROFILE_GRADIENT_HEIGHT)
        v5.Size = v6
        v5.Position = UDim2.fromScale(0, 1)
        v5.AnchorPoint = Vector2.new(0, 1)
        v5.BackgroundColor3 = v8.Theme.BackgroundDefault.Color
        v4 = createElement_9(
            "Frame",
            v5,
            {
                UIGradient = React.createElement(
                    "UIGradient",
                    {
                        Rotation = 90,
                        Transparency = if not FFlagPPVEnable3DBackground then v15 else v14,
                    }
                ),
            }
        )
    else
        v4 = nil
    end

    v3.BottomGradient = v4
    v3.CornerRadius = if not FFlagProfilePlatformNewProfileHeader or not a1.isPeekView then
        nil
    else
        React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, 8)}
        )

    return createElement_3(Fragment, v2, v3)
end