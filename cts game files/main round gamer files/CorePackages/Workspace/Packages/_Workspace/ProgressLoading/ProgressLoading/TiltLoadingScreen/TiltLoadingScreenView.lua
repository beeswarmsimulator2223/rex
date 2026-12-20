-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.TiltLoadingScreen.TiltLoadingScreenView
-- Decompile time: 16.51 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Progress = Foundation.Progress
local ProgressShape = Foundation.Enums.ProgressShape
local Badge = Foundation.Badge
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local Enums = Foundation.Enums
local IconSize = Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local isPioneerLaunch = require(Parent.PioneerUtils).isPioneerLaunch
local TiltLockup = require(script.Parent.Components.TiltLockup)
local TiltLoadingScreenStatusPanel = require(script.Parent.Components.TiltLoadingScreenStatusPanel)
local FFlagTiltLoadingScreenConsoleHints = require(Parent.SharedFlags).FFlagTiltLoadingScreenConsoleHints
local FFlagTiltLoadingScreenNoRootCanvasGroup = require(Parent.SharedFlags).FFlagTiltLoadingScreenNoRootCanvasGroup
local FFlagTiltLoadingScreenCompactLandscapeKeyart = require(ProgressLoading.Flags.FFlagTiltLoadingScreenCompactLandscapeKeyart)
local FFlagTiltLoadingScreenDelayCancelButton = require(ProgressLoading.Flags.FFlagTiltLoadingScreenDelayCancelButton)
local FFlagLoadingScreenRatingBadge = require(Parent.SharedFlags).FFlagLoadingScreenRatingBadge

require(script.Parent.Types)

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: useTokens (val), useLocalization (val), FFlagTiltLoadingScreenConsoleHints (val)
    -- upvalues: FFlagTiltLoadingScreenNoRootCanvasGroup (val), React (val), View (val), isPioneerLaunch (val)
    -- upvalues: FFlagTiltLoadingScreenDelayCancelButton (val), IconButton (val), Enums (val), Icon (val)
    -- upvalues: IconSize (val), Text (val), TiltLockup (val), FFlagTiltLoadingScreenCompactLandscapeKeyart (val)
    -- upvalues: Badge (val), TiltLoadingScreenStatusPanel (val), FFlagLoadingScreenRatingBadge (val), Progress (val)
    -- upvalues: ProgressShape (val)
    local v1
    local v2 = useTokens()
    local v3 = useLocalization({
        autoTranslate = "CoreScripts.TopBar.LoadingScreen.AutoTranslate",
        back = if not FFlagTiltLoadingScreenConsoleHints then nil else "CoreScripts.TopBar.Back",
    })
    local u32 = if not FFlagTiltLoadingScreenNoRootCanvasGroup then
        nil
    else
        v2.Color.Surface.Surface_0.Color3:Lerp(v2.Color.Extended.Black.Black_50.Color3, 1 - v2.Color.Extended.Black.Black_50.Transparency)
    local createElement = React.createElement
    local v4 = {
        testId = "tilt-loading-screen-root",
        tag = {["size-full"] = true, ["bg-surface-0"] = not FFlagTiltLoadingScreenNoRootCanvasGroup},
    }
    v4.backgroundStyle = if not FFlagTiltLoadingScreenNoRootCanvasGroup then
        nil
    else
        a1.chromeReveal:map(function(a1) -- Line: 51; upvalues: u32 (val); types: a1: number
            return {Color3 = u32, Transparency = 1 - a1}
        end)
    v4.GroupTransparency = if not FFlagTiltLoadingScreenNoRootCanvasGroup then
        a1.chromeReveal:map(function(a1) -- Line: 57; types: a1: number
            return 1 - a1
        end)
    else
        nil
    local v5 = {
        Overlay = if not FFlagTiltLoadingScreenNoRootCanvasGroup then
            React.createElement(
                View,
                {
                    tag = "size-full",
                    ZIndex = 0,
                    backgroundStyle = v2.Color.Extended.Black.Black_50,
                }
            )
        else
            nil,
    }

    if not a1.showContent then
        v1 = nil
    else
        local createElement_3 = React.createElement
        local v6 = {
            tag = "size-full",
            ZIndex = 1,
            testId = "tilt-loading-screen-safe-area",
            padding = {
                left = UDim.new(0, a1.safeAreaInsets.left),
                top = UDim.new(0, a1.safeAreaInsets.top),
                right = UDim.new(0, a1.safeAreaInsets.right),
                bottom = UDim.new(0, a1.safeAreaInsets.bottom),
            },
        }
        v6.Visible = if not FFlagTiltLoadingScreenNoRootCanvasGroup then
            nil
        else
            a1.chromeReveal:map(function(a1) -- Line: 80; types: a1: number
                return a1 >= 1
            end)
        local v7 = {
            CancelButton = if isPioneerLaunch() or a1.isDirectionalInput then
                nil
            else
                if not FFlagTiltLoadingScreenDelayCancelButton then
                    React.createElement(
                        View,
                        {tag = "col align-x-left align-y-top size-full padding-xlarge", ZIndex = 2},
                        {
                            Button = React.createElement(
                                IconButton,
                                {
                                    isCircular = true,
                                    testId = "tilt-loading-screen-cancel-button",
                                    icon = Enums.IconName.X,
                                    variant = Enums.ButtonVariant.Standard,
                                    size = Enums.InputSize.Large,
                                    onActivated = a1.onCancel,
                                }
                            ),
                        }
                    )
                else
                    if not a1.showCancelButton then
                        nil
                    else
                        React.createElement(
                            View,
                            {tag = "col align-x-left align-y-top size-full padding-xlarge", ZIndex = 2},
                            {
                                Button = React.createElement(
                                    IconButton,
                                    {
                                        isCircular = true,
                                        testId = "tilt-loading-screen-cancel-button",
                                        icon = Enums.IconName.X,
                                        variant = Enums.ButtonVariant.Standard,
                                        size = Enums.InputSize.Large,
                                        onActivated = a1.onCancel,
                                    }
                                ),
                            }
                        ),
        }
        v7.GamepadCancelHint = if isPioneerLaunch() or not a1.isDirectionalInput then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "col align-x-left align-y-bottom size-full padding-xlarge",
                    ZIndex = 2,
                    testId = "tilt-loading-screen-gamepad-cancel-hint",
                },
                {
                    Hint = React.createElement(
                        View,
                        {tag = "row align-y-center gap-small auto-xy padding-x-medium"},
                        {
                            ButtonIcon = React.createElement(
                                Icon,
                                {
                                    LayoutOrder = 1,
                                    name = a1.gamepadCancelIcon,
                                    size = IconSize.Medium,
                                    style = v2.Color.System.Contrast,
                                }
                            ),
                            Label = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 2,
                                    tag = "auto-xy text-title-large content-system-contrast",
                                    Text = v3.back,
                                }
                            ),
                        }
                    ),
                }
            )
        v7.Layout = React.createElement(
            View,
            {tag = "col size-full", ZIndex = 1},
            {
                Content = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        tag = "col align-x-center align-y-center grow gap-large size-full-0 padding-x-xxlarge",
                        testId = "tilt-loading-screen-lockup-slot",
                    },
                    {
                        Lockup = React.createElement(
                            TiltLockup,
                            {
                                LayoutOrder = 1,
                                gameName = if not a1.gameData then nil else a1.gameData.name,
                                creatorName = if not a1.gameData then nil else a1.gameData.creator,
                                isCreatorVerified = if not a1.gameData then nil else a1.gameData.verified,
                                thumbnailUrl = a1.thumbnailUrl,
                                onThumbnailLoaded = a1.onThumbnailLoaded,
                                animation = a1.animation,
                                compactKeyart = if not FFlagTiltLoadingScreenCompactLandscapeKeyart then
                                    nil
                                else
                                    a1.isCompactKeyart,
                            }
                        ),
                        AutoTranslate = if not a1.isAutoTranslated then
                            nil
                        else
                            React.createElement(
                                View,
                                {
                                    LayoutOrder = 2,
                                    tag = "auto-xy",
                                    GroupTransparency = a1.animation.creator.reveal:map(function(a1) -- Line: 151
                                        return 1 - a1
                                    end),
                                },
                                {
                                    Badge = React.createElement(
                                        Badge,
                                        {
                                            text = v3.autoTranslate,
                                            variant = Enums.BadgeVariant.Neutral,
                                            shape = Enums.BadgeShape.Box,
                                            icon = {
                                                name = Enums.IconName.LanguageCharacters,
                                                size = Enums.IconSize.XSmall,
                                                position = Enums.IconPosition.Left,
                                            },
                                        }
                                    ),
                                }
                            ),
                    }
                ),
                StatusPanel = React.createElement(
                    TiltLoadingScreenStatusPanel,
                    {
                        LayoutOrder = 3,
                        status = a1.statusPanel.status,
                        statusText = a1.statusPanel.statusText,
                        queuePosition = a1.statusPanel.queuePosition,
                        queueTreatment = a1.statusPanel.queueTreatment,
                        followUserId = a1.statusPanel.followUserId,
                        isSubjectToChinaPolicies = a1.statusPanel.isSubjectToChinaPolicies,
                        onAutoJoinNewServer = a1.statusPanel.onAutoJoinNewServer,
                        onJoinNewServer = a1.statusPanel.onJoinNewServer,
                        onJoinTheLine = a1.statusPanel.onJoinTheLine,
                        onShowConnectionHealth = a1.statusPanel.onShowConnectionHealth,
                        ratingDisplay = if not FFlagLoadingScreenRatingBadge then nil else a1.ratingDisplay,
                    }
                ),
                ProgressBar = if a1.statusPanel.queueTreatment ~= nil then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            LayoutOrder = 4,
                            testId = "tilt-loading-screen-progress-slot",
                            tag = {
                                ["size-full-0 auto-y padding-x-medium padding-bottom-xlarge"] = a1.isMobile,
                                ["size-full-0 auto-y"] = not a1.isMobile,
                            },
                        },
                        {
                            Bar = React.createElement(
                                Progress,
                                {
                                    testId = "loading-screen-progress-bar",
                                    shape = ProgressShape.Bar,
                                }
                            ),
                        }
                    ),
            }
        )
        v1 = createElement_3(View, v6, v7)
    end

    v5.SafeArea = v1

    return createElement(View, v4, v5)
end)