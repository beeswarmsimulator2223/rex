-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.FTUXEducationScreen
-- Decompile time: 8.68 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Button = Foundation.Button
local IconButton = Foundation.IconButton
local Image = Foundation.Image
local Text = Foundation.Text
local View = Foundation.View
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useFormFactor = MomentsCommon.Hooks.useFormFactor
local useLocalization = Localization.Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens
local FormFactor = MomentsCommon.Enums.FormFactor
local HowToCaptureModal = require(Moments.Components.HowToCaptureModal)
local Analytics = MomentsCommon.Analytics
local EventNames = Analytics.EventNames
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent
local u46 = {
    title = "Feature.Moments.Label.CaptureLibrary",
    description = "Feature.Moments.Description.EmptyCapturesLibrary",
    howToCapture = "Feature.Moments.Action.HowToCapture",
}

FoundationCloudAssets.preloadAsset("pictograms/captures")

return function(a1)
    -- Line: 58
    -- upvalues: useLocalization (val), u46 (val), useDeviceInsets (val), useTokens (val), useFormFactor (val)
    -- upvalues: React (val), fireAnalyticsEvent (val), EventNames (val), View (val), FormFactor (val), IconButton (val)
    -- upvalues: BuilderIcons (val), Foundation (val), Image (val), FoundationCloudAssets (val), Text (val)
    -- upvalues: Button (val), HowToCaptureModal (val)
    -- types: a1: table
    local v1
    local v2 = useLocalization(u46)
    local v3 = useDeviceInsets()
    local v4 = useTokens()
    local v5 = useFormFactor()
    local v6, u14 = React.useState(false)

    React.useEffect(
        function() -- Line: 67; upvalues: fireAnalyticsEvent (upval), EventNames (upval)
            fireAnalyticsEvent(EventNames.FTUXEducationScreenImpression)
        end,
        {}
    )

    local v7 = React.useCallback(
        function() -- Line: 71; upvalues: fireAnalyticsEvent (upval), EventNames (upval), u14 (val)
            fireAnalyticsEvent(EventNames.FTUXHowToCaptureButtonPressed)
            u14(true)
        end,
        {}
    )
    local v8 = React.useCallback(
        function() -- Line: 76; upvalues: u14 (val)
            u14(false)
        end,
        {}
    )
    local createElement = React.createElement
    local v9 = {
        tag = "position-center-center anchor-center-center size-full-full",
        backgroundStyle = v4.Color.Common.Scrim,
    }
    local v10 = {}

    if v6 then
        v1 = nil
    else
        local createElement_2 = React.createElement
        local v11 = {
            tag = "position-center-center anchor-center-center size-full-full radius-large bg-surface-0",
            sizeConstraint = {
                MaxSize = if v5 ~= FormFactor.Wide then nil else Vector2.new(600, 700),
            },
        }
        local v12 = {
            CloseButtonContainer = React.createElement(
                View,
                {
                    tag = "position-top-right anchor-top-right auto-xy",
                    padding = {
                        top = UDim.new(0, v3.top + v4.Padding.Medium),
                        right = UDim.new(0, v3.right + v4.Padding.Medium),
                    },
                },
                {
                    CloseButton = React.createElement(
                        IconButton,
                        {
                            isCircular = true,
                            testId = "--moments-ftux-education-close",
                            icon = BuilderIcons.Icon.X,
                            onActivated = a1.onClose,
                            size = Foundation.Enums.InputSize.Large,
                            variant = Foundation.Enums.ButtonVariant.Utility,
                        }
                    ),
                }
            ),
        }
        local createElement_5 = React.createElement
        local v13 = {
            padding = {
                top = UDim.new(0, v3.top + v4.Padding.XLarge),
                bottom = UDim.new(0, (math.max(v3.bottom, v4.Padding.Medium))),
                left = UDim.new(0, (math.max(v3.left, v4.Padding.Large))),
                right = UDim.new(0, (math.max(v3.right, v4.Padding.Large))),
            },
            tag = if v5 ~= FormFactor.Wide then
                "col align-x-center align-y-center gap-medium size-full"
            else
                "col align-x-center align-y-center gap-large size-full",
        }
        local v14 = {}
        local createElement_6 = React.createElement
        local v15 = {
            LayoutOrder = 1,
            Image = FoundationCloudAssets.Assets["pictograms/captures"].assetId,
            imageStyle = v4.Color.Content.Emphasis,
            ScaleType = Enum.ScaleType.Fit,
        }
        local v16 = if v5 ~= FormFactor.Wide then
            UDim2.fromScale(0.6, 0.33749999999999997)
        else
            UDim2.fromScale(0.7, 0.39375)
        v15.Size = v16
        v15.SizeConstraint = Enum.SizeConstraint.RelativeXX
        v14.Graphic = createElement_6(Image, v15)
        v14.Title = React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "auto-xy text-heading-large text-align-x-center content-emphasis",
                Text = v2.title,
            }
        )
        v14.Description = React.createElement(
            Text,
            {
                LayoutOrder = 3,
                tag = "auto-xy text-body-large text-align-x-center content-muted",
                Text = v2.description,
            }
        )
        v14.ButtonArea = React.createElement(
            View,
            {LayoutOrder = 4, tag = "col align-x-center gap-medium size-full-0 auto-y"},
            {
                HowToCaptureButton = React.createElement(
                    Button,
                    {
                        LayoutOrder = 1,
                        onActivated = v7,
                        size = Foundation.Enums.InputSize.Large,
                        text = v2.howToCapture,
                        variant = Foundation.Enums.ButtonVariant.Emphasis,
                    }
                ),
            }
        )
        v12.Body = createElement_5(View, v13, v14)
        v1 = createElement_2(View, v11, v12)
    end

    v10.EducationCard = v1
    v10.HowToCard = if not v6 then nil else React.createElement(
        HowToCaptureModal,
        {onClose = v8}
    )

    return createElement(View, v9, v10)
end