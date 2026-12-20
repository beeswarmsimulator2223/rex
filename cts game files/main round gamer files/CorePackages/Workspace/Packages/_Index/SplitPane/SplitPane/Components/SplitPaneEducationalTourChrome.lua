-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.SplitPaneEducationalTourChrome
-- Decompile time: 19.18 ms

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("SplitPane").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local Responsive = require(Parent.Responsive)
local UserLib = require(Parent.UserLib)
local View = Foundation.View
local Icon = Foundation.Icon
local Image = Foundation.Image
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local FoundationProvider = Foundation.FoundationProvider
local IconName = Foundation.Enums.IconName
local ColorMode = Foundation.Enums.ColorMode
local useTokens = Foundation.Hooks.useTokens
local usePreferences = Foundation.Hooks.usePreferences
local useDeviceType = RobloxAppHooks.useDeviceType
local useDeviceInsets = Responsive.useDeviceInsets
local usePreferredInput = Responsive.usePreferredInput
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSignalState = require(Parent.SignalsReact).useSignalState
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local getStandardSizeAvatarHeadShotRbxthumb = UserLib.Utils.getStandardSizeAvatarHeadShotRbxthumb
local useAssetFetchStatus = require(Parent.RoactUtils).Hooks.useAssetFetchStatus
local useIsTvRemoteDevice = require(Parent.RoactUtils).Hooks.useIsTvRemoteDevice
local FFlagSplitPaneMicroGamepadPointerControls = require(Parent.SharedFlags).FFlagSplitPaneMicroGamepadPointerControls
local VerifiedBadge = require(Parent.VerifiedBadges.VerifiedBadge)

local function noOp() -- Line: 45
end

local function TourProfileChip(a1)
    -- Line: 49
    -- upvalues: useTokens (val), useAssetFetchStatus (val), React (val), View (val), Skeleton (val), Foundation (val)
    -- upvalues: Image (val), Text (val), VerifiedBadge (val), Icon (val), IconName (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = (useAssetFetchStatus(a1.thumbnail)) == Enum.AssetFetchStatus.Success
    local createElement = React.createElement
    local v3 = {
        tag = "row align-y-center gap-medium size-0-1000 auto-x padding-xsmall radius-medium",
        testId = "split-pane-educational-tour--profile-chip",
        LayoutOrder = a1.layoutOrder,
    }
    local v4 = {
        AvatarThumbnail = React.createElement(
            View,
            {
                tag = "size-1000-1000 radius-circle",
                LayoutOrder = 1,
                backgroundStyle = v1.Color.Common.Shimmer,
            },
            {
                ThumbnailShimmer = if not a1.isUserLoaded then
                    React.createElement(
                        Skeleton,
                        {ZIndex = 1, radius = Foundation.Enums.Radius.Circle}
                    )
                else
                    if v2 then
                        nil
                    else
                        React.createElement(
                            Skeleton,
                            {ZIndex = 1, radius = Foundation.Enums.Radius.Circle}
                        ),
                Thumbnail = React.createElement(
                    Image,
                    {tag = "size-full radius-circle", ZIndex = 2, Image = a1.thumbnail}
                ),
            }
        ),
    }
    local createElement_5 = React.createElement
    local v5 = {}
    local createElement_6 = React.createElement
    local v6 = {
        DisplayNameShimmer = if a1.isUserLoaded then
            nil
        else
            React.createElement(
                Skeleton,
                {
                    radius = Foundation.Enums.Radius.Small,
                    Size = UDim2.fromOffset(v1.Size.Size_3000, v1.Size.Size_300),
                }
            ),
    }
    v6.DisplayNameText = if not a1.isUserLoaded then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "auto-xy content-inverse-emphasis",
                LayoutOrder = 1,
                fontStyle = v1.Typography.TitleLarge,
                Text = a1.name,
            }
        )
    v6.VerifiedBadge = if not a1.isUserLoaded or not a1.isVerified then
        nil
    else
        React.createElement(
            VerifiedBadge,
            {LayoutOrder = 2, size = Foundation.Enums.IconSize.Large}
        )
    v6.SubscriberBadge = if not a1.isUserLoaded or not a1.showSubscriberBadge then
        nil
    else
        React.createElement(
            Icon,
            {
                LayoutOrder = 3,
                name = IconName.RobloxPlus,
                size = Foundation.Enums.IconSize.Small,
                style = v1.Inverse.Content.Emphasis,
            }
        )
    v5.DisplayNameRow = createElement_6(
        View,
        {tag = "row align-y-center gap-small auto-xy", LayoutOrder = 1},
        v6
    )
    v4.TextStack = createElement_5(
        View,
        {tag = "auto-xy", LayoutOrder = 2},
        v5
    )

    return createElement(View, v3, v4)
end

local u84 = React.forwardRef(function(a1, a2)
    -- Line: 120
    -- upvalues: useTokens (val), React (val), View (val), Icon (val)
    -- types: a1: table
    local v1 = useTokens()
    local ActionOverMedia = if not a1.usesOverMediaStyle then
        v1.Color.ActionUtility
    else
        v1.Color.ActionOverMedia

    return React.createElement(
        View,
        {
            tag = "row align-x-center align-y-center",
            ref = a2,
            Size = UDim2.fromOffset(v1.Size.Size_1000, v1.Size.Size_1000),
            cornerRadius = UDim.new(0, if not a1.isCircular then v1.Radius.Medium else v1.Radius.Circle),
            backgroundStyle = ActionOverMedia.Background,
            stroke = if ActionOverMedia.Border == nil then
                nil
            else
                {
                    Color = ActionOverMedia.Border.Color3,
                    Transparency = ActionOverMedia.Border.Transparency,
                },
            testId = a1.testId,
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Icon = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = a1.icon,
                    size = v1.Size.Size_600,
                    style = ActionOverMedia.Foreground,
                }
            ),
        }
    )
end)
local u87 = React.forwardRef(function(a1, a2)
    -- Line: 153
    -- upvalues: useTokens (val), React (val), View (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local ActionOverMedia = v1.Color.ActionOverMedia

    return React.createElement(
        View,
        {
            tag = "row align-x-center align-y-center gap-small padding-medium clip",
            ref = a2,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, v1.Size.Size_1000),
            cornerRadius = UDim.new(0, v1.Radius.Medium),
            backgroundStyle = ActionOverMedia.Background,
            stroke = if ActionOverMedia.Border == nil then
                nil
            else
                {
                    Color = ActionOverMedia.Border.Color3,
                    Transparency = ActionOverMedia.Border.Transparency,
                },
            testId = a1.testId,
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Label = React.createElement(
                Text,
                {
                    tag = "shrink size-0-full auto-x text-label-medium text-truncate-end",
                    LayoutOrder = 1,
                    Text = a1.text,
                    textStyle = ActionOverMedia.Foreground,
                }
            ),
        }
    )
end)

local function getHasRobloxSubscription(a1) -- Line: 190; types: a1: userdata?
    if a1 == nil then
        return false
    end

    local success, err = pcall(function() -- Line: 195; upvalues: a1 (val)
        return a1.HasRobloxSubscription == true
    end)

    return success and err
end

return function(a1)
    -- Line: 208
    -- upvalues: useTokens (val), useDeviceType (val), usePreferences (val), useDeviceInsets (val)
    -- upvalues: usePreferredInput (val), Responsive (val), FFlagSplitPaneMicroGamepadPointerControls (val)
    -- upvalues: useIsTvRemoteDevice (val), useLocalization (val), useSignalState (val), LocalUserIdStore (val)
    -- upvalues: Players (val), useAppPolicy (val), React (val), noOp (val), View (val), FoundationProvider (val)
    -- upvalues: ColorMode (val), TourProfileChip (val), getStandardSizeAvatarHeadShotRbxthumb (val), u84 (val)
    -- upvalues: IconName (val), u87 (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local u4 = useDeviceType()
    local u6 = usePreferences()
    local v3 = useDeviceInsets()
    local v4 = usePreferredInput() == Responsive.Input.Directional
    local v5 = if not FFlagSplitPaneMicroGamepadPointerControls then false else useIsTvRemoteDevice()
    local v6 = v4 and not v5
    local v7 = useLocalization({editAvatarButtonText = "Feature.SplitPane.EditAvatarButtonText"})
    local v8 = useSignalState(LocalUserIdStore.getCurrentUserId)
    local LocalPlayer = Players.LocalPlayer
    local v9 = false

    if LocalPlayer ~= nil then
        v9 = v8 ~= ""
    end

    if LocalPlayer ~= nil then
        local success, err = pcall(function() -- Line: 195; upvalues: LocalPlayer (val)
            return LocalPlayer.HasRobloxSubscription == true
        end)
        v1 = success and err
    else
        v1 = false
    end

    local v10 = useAppPolicy(function(a1) -- Line: 226
        return a1.getShowDisplayName()
    end)

    local function scopedStyle(a1) -- Line: 230; upvalues: u4 (val), u6 (val)
        return {colorMode = a1, device = u4, preferences = u6}
    end

    return React.createElement(
        "Frame",
        {
            Name = "TourOwnedSupportPaneChrome",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 2,
            Position = UDim2.fromOffset(a1.supportPaneRect.Min.X, a1.supportPaneRect.Min.Y),
            Size = UDim2.fromOffset(a1.supportPaneRect.Max.X - a1.supportPaneRect.Min.X, a1.supportPaneRect.Max.Y - a1.supportPaneRect.Min.Y),
        },
        {
            InputSink = React.createElement(
                "TextButton",
                {
                    Name = "InputSink",
                    Size = UDim2.fromScale(1, 1),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    Active = true,
                    Selectable = false,
                    Text = "",
                    ZIndex = 2,
                    [React.Event.Activated] = noOp,
                }
            ),
            Vignette = React.createElement(
                "Frame",
                {
                    Name = "Vignette",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    Position = UDim2.fromOffset(0, -v3.top),
                    Size = UDim2.new(1, v3.right, 1, v3.top + v3.bottom),
                },
                {
                    TopScrim = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 0.1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, 158),
                            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                        },
                        {
                            Gradient = React.createElement(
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
                    ),
                    BottomScrim = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 0.3,
                            BorderSizePixel = 0,
                            Position = UDim2.new(0, 0, 1, 0),
                            AnchorPoint = Vector2.new(0, 1),
                            Size = UDim2.new(1, 0, 0, 158),
                            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                        },
                        {
                            Gradient = React.createElement(
                                "UIGradient",
                                {
                                    Rotation = 90,
                                    Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 1),
                                        (NumberSequenceKeypoint.new(1, 0)),
                                    }),
                                }
                            ),
                        }
                    ),
                }
            ),
            Content = React.createElement(
                View,
                {tag = "size-full-full margin-x-medium padding-y-small", ZIndex = 4},
                {
                    BottomPaneTooltipAnchor = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            ref = a1.onBottomPaneTooltipAnchorInstanceChanged,
                            Position = UDim2.new(0, 0, 1, v2.Padding.Small),
                            AnchorPoint = Vector2.new(0, 1),
                            Size = UDim2.new(1, 0, 0, 1),
                        }
                    ),
                    GamepadStepTwoTooltipAnchor = if not v6 then
                        nil
                    else
                        React.createElement(
                            "Frame",
                            {
                                Name = "GamepadStepTwoTooltipAnchor",
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                ref = a1.onGamepadStepTwoTooltipAnchorInstanceChanged,
                                Position = UDim2.new(0.5, 0, 1, -16),
                                AnchorPoint = Vector2.new(0.5, 0),
                                Size = UDim2.fromOffset(1, 1),
                            }
                        ),
                    GamepadFinalTooltipAnchor = if not v4 then
                        nil
                    else
                        React.createElement(
                            "Frame",
                            {
                                Name = "GamepadFinalTooltipAnchor",
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                ref = a1.onGamepadFinalTooltipAnchorInstanceChanged,
                                Position = UDim2.new(0.5, 0, 0.6912442396313364, 0),
                                AnchorPoint = Vector2.new(0.5, 0),
                                Size = UDim2.fromOffset(1, 1),
                            }
                        ),
                    OverMediaScope = React.createElement(
                        View,
                        {Size = UDim2.fromScale(1, 1)},
                        {
                            OverMediaProvider = React.createElement(
                                FoundationProvider,
                                {colorMode = ColorMode.Light, device = u4, preferences = u6},
                                {
                                    TopArea = React.createElement(
                                        View,
                                        {
                                            tag = "row align-y-center anchor-top-center size-full-1200",
                                            Position = UDim2.new(0.5, 0, 0, a1.topInset),
                                            padding = if v6 then
                                                nil
                                            else
                                                {right = UDim.new(0, -v2.Padding.Small)},
                                        },
                                        {
                                            ProfileChip = React.createElement(
                                                TourProfileChip,
                                                {
                                                    layoutOrder = 1,
                                                    isUserLoaded = v9,
                                                    thumbnail = if not v9 then
                                                        nil
                                                    else
                                                        getStandardSizeAvatarHeadShotRbxthumb(v8),
                                                    name = if not LocalPlayer then
                                                        nil
                                                    else
                                                        if not v10 then
                                                            LocalPlayer.Name
                                                        else
                                                            LocalPlayer.DisplayName,
                                                    isVerified = if not LocalPlayer then
                                                        nil
                                                    else
                                                        LocalPlayer.HasVerifiedBadge,
                                                    showSubscriberBadge = v1,
                                                }
                                            ),
                                            Spacer = React.createElement(
                                                View,
                                                {tag = "grow auto-y", LayoutOrder = 2}
                                            ),
                                            CollapseButton = if v6 then
                                                nil
                                            else
                                                React.createElement(
                                                    View,
                                                    {LayoutOrder = 3, AutomaticSize = Enum.AutomaticSize.XY},
                                                    {DarkScope = React.createElement(
                                                        FoundationProvider,
                                                        {colorMode = ColorMode.Dark, device = u4, preferences = u6},
                                                        {CollapseButton = React.createElement(
                                                            u84,
                                                            {testId = "split-pane-educational-tour--collapse", LayoutOrder = 3, ref = a1.onTopRightControlInstanceChanged, icon = IconName.RectangleRightPaneChevronRight}
                                                        )}
                                                    )}
                                                ),
                                            TopEditAvatarButton = if not v6 then
                                                nil
                                            else
                                                React.createElement(
                                                    u87,
                                                    {testId = "split-pane-educational-tour--top-edit-avatar", LayoutOrder = 3, ref = a1.onTopRightControlInstanceChanged, text = v7.editAvatarButtonText}
                                                ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                    MiddleAreaScope = if v6 then
                        nil
                    else
                        React.createElement(
                            View,
                            {Size = UDim2.fromScale(1, 1)},
                            {
                                LightScope = React.createElement(
                                    FoundationProvider,
                                    {
                                        colorMode = ColorMode.Light,
                                        device = u4,
                                        preferences = u6,
                                    },
                                    {
                                        MiddleArea = React.createElement(
                                            View,
                                            {
                                                tag = "row position-center-center anchor-center-center size-full-1000",
                                            },
                                            {
                                                Spacer = React.createElement(
                                                    View,
                                                    {tag = "grow auto-y", LayoutOrder = 1}
                                                ),
                                                RightChevron = React.createElement(
                                                    u84,
                                                    {
                                                        testId = "split-pane-educational-tour--next-avatar",
                                                        isCircular = true,
                                                        usesOverMediaStyle = true,
                                                        LayoutOrder = 3,
                                                        icon = IconName.ChevronLargeRight,
                                                    }
                                                ),
                                            }
                                        ),
                                    }
                                ),
                            }
                        ),
                    BottomAreaScope = if v6 then
                        nil
                    else
                        React.createElement(
                            View,
                            {Size = UDim2.fromScale(1, 1)},
                            {
                                LightScope = React.createElement(
                                    FoundationProvider,
                                    {
                                        colorMode = ColorMode.Light,
                                        device = u4,
                                        preferences = u6,
                                    },
                                    {
                                        BottomArea = React.createElement(
                                            View,
                                            {
                                                tag = "row align-x-center position-bottom-center anchor-bottom-center size-full-1200 padding-bottom-small",
                                            },
                                            {
                                                EditAvatarButton = React.createElement(
                                                    u87,
                                                    {testId = "split-pane-educational-tour--edit-avatar", text = v7.editAvatarButtonText}
                                                ),
                                            }
                                        ),
                                    }
                                ),
                            }
                        ),
                }
            ),
        }
    )
end