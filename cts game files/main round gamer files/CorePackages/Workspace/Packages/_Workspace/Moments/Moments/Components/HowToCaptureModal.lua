-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.HowToCaptureModal
-- Decompile time: 11.75 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Button = Foundation.Button
local Icon = Foundation.Icon
local Image = Foundation.Image
local Text = Foundation.Text
local View = Foundation.View
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useFormFactor = MomentsCommon.Hooks.useFormFactor
local useLocalization = Localization.Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens
local FormFactor = MomentsCommon.Enums.FormFactor
local Constants = require(Moments.Constants)
local Analytics = MomentsCommon.Analytics
local EventNames = Analytics.EventNames
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent
local u39 = {
    title = "Feature.Moments.Label.HowToUseCaptureTitle",
    step1 = "Feature.Moments.Description.HowToCaptureStep1",
    step2 = "Feature.Moments.Description.HowToCaptureStep2",
    step3 = "Feature.Moments.Description.HowToCaptureStep3",
    back = "Feature.Moments.Action.Back",
    done = "Feature.Moments.Action.Done",
    next = "Feature.Moments.Action.Continue",
}
local u40 = {}
local v1 = {descriptionKey = "step1", image = Constants.HowToCaptureModalSteps.image1}
local v2 = {descriptionKey = "step2", image = Constants.HowToCaptureModalSteps.image2}
local v3 = {descriptionKey = "step3", image = Constants.HowToCaptureModalSteps.image3}
u40[1] = v1
u40[2] = v2
u40[3] = v3

return function(a1)
    -- Line: 63
    -- upvalues: useLocalization (val), u39 (val), useDeviceInsets (val), useTokens (val), useFormFactor (val)
    -- upvalues: React (val), fireAnalyticsEvent (val), EventNames (val), u40 (val), View (val), FormFactor (val)
    -- upvalues: Icon (val), Foundation (val), Text (val), Image (val), Button (val)
    -- types: a1: table
    local v1
    local v2 = useLocalization(u39)
    local v3 = useDeviceInsets()
    local v4 = useTokens()
    local v5 = useFormFactor()
    local u91, u14 = React.useState(1)
    local u19 = React.useRef({true})
    local v6 = {u91}

    React.useEffect(
        function() -- Line: 73; upvalues: u19 (val), u91 (val), fireAnalyticsEvent (upval), EventNames (upval)
            if not u19.current[u91] then
                u19.current[u91] = true
                fireAnalyticsEvent(EventNames.FTUXHowToCaptureCarouselImpression)
            end
        end,
        v6
    )

    local v7 = React.useCallback(
        function() -- Line: 80; upvalues: u14 (val)
            u14(function(a1) -- Line: 81
                return (math.max(1, a1 - 1))
            end)
        end,
        {}
    )
    local v8 = React.useCallback(
        function() -- Line: 86; upvalues: u14 (val), u40 (upval)
            u14(function(a1) -- Line: 87; upvalues: u40 (upval)
                return (math.min(#u40, a1 + 1))
            end)
        end,
        {}
    )
    v6 = u40[u91]
    local v9 = {}
    local v10 = #u40

    for i = 1, v10 do
        v1 = "dot_" .. i
        v9[v1] = (React.createElement(
            View,
            {
                LayoutOrder = i,
                Size = UDim2.fromOffset(8, 8),
                tag = {
                    ["radius-circle bg-system-contrast"] = i == u91,
                    ["radius-circle bg-system-emphasis"] = not (i == u91),
                },
            }
        ))
    end

    local createElement_2 = React.createElement
    local v11 = {
        tag = "position-center-center anchor-center-center size-full-full radius-large bg-surface-0",
        sizeConstraint = {MaxSize = if v5 ~= FormFactor.Wide then nil else Vector2.new(600, 700)},
    }
    v1 = {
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
                    View,
                    {
                        tag = "size-1100-1100 padding-medium radius-circle bg-over-media-0",
                        onActivated = a1.onClose,
                    },
                    {
                        CloseIcon = React.createElement(
                            Icon,
                            {
                                name = "icons/navigation/close_small",
                                ZIndex = 2,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                size = Foundation.Enums.IconSize.Small,
                                style = v4.Color.ActionEmphasis.Foreground,
                            }
                        ),
                    }
                ),
            }
        ),
    }
    local createElement_6 = React.createElement
    local v12 = {
        tag = "col align-x-center align-y-center gap-large size-full",
        padding = {
            top = UDim.new(0, v3.top + v4.Padding.XLarge),
            bottom = UDim.new(0, (math.max(v3.bottom, v4.Padding.Medium))),
            left = UDim.new(0, (math.max(v3.left, v4.Padding.Large))),
            right = UDim.new(0, (math.max(v3.right, v4.Padding.Large))),
        },
    }
    local v13 = {
        Title = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y text-heading-large text-wrap text-align-x-center content-emphasis",
                Text = v2.title,
            }
        ),
        StepImage = React.createElement(
            Image,
            {
                LayoutOrder = 2,
                Image = v6.image,
                ScaleType = Enum.ScaleType.Fit,
                Size = UDim2.fromScale(0.8, 0.45),
                SizeConstraint = Enum.SizeConstraint.RelativeXX,
            }
        ),
        Dots = React.createElement(
            View,
            {LayoutOrder = 3, tag = "row align-x-center align-y-center gap-small auto-xy"},
            v9
        ),
        Description = React.createElement(
            Text,
            {
                LayoutOrder = 4,
                tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-center content-muted",
                Text = v2[v6.descriptionKey],
            }
        ),
    }
    local createElement_10 = React.createElement
    local v14 = {
        BackButton = if not (u91 > 1) then
            nil
        else
            React.createElement(
                Button,
                {
                    LayoutOrder = 1,
                    fillBehavior = Foundation.Enums.FillBehavior.Fill,
                    onActivated = v7,
                    size = Foundation.Enums.InputSize.Large,
                    text = v2.back,
                    variant = Foundation.Enums.ButtonVariant.Standard,
                    width = UDim.new(1, 0),
                }
            ),
    }
    local createElement_12 = React.createElement
    local v15 = {
        LayoutOrder = 2,
        fillBehavior = Foundation.Enums.FillBehavior.Fill,
        onActivated = if not (u91 < #u40) then a1.onClose else v8,
        size = Foundation.Enums.InputSize.Large,
    }
    local next = if not (u91 < #u40) then v2.done else v2.next
    v15.text = next
    v15.variant = Foundation.Enums.ButtonVariant.Emphasis
    v15.width = UDim.new(1, 0)
    v14.NextButton = createElement_12(Button, v15)
    v13.Nav = createElement_10(
        View,
        {LayoutOrder = 5, tag = "row align-x-center align-y-center gap-medium size-full-0 auto-y"},
        v14
    )
    v1.Body = createElement_6(View, v12, v13)

    return createElement_2(View, v11, v1)
end