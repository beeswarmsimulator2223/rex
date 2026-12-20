-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CustomForms.CustomForms.Form.CustomFormResultBar
-- Decompile time: 3.73 ms

local Parent = script:FindFirstAncestor("CustomForms").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ReactOtter = require(Parent.ReactOtter)
local u20 = {dampingRatio = 1, frequency = 2.5}

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: Foundation (val), useLocalization (val), ReactOtter (val), React (val), u20 (val)
    -- types: a1: table
    local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
    local v1 = Foundation.Hooks.useTokens()
    local v2 = useLocalization({caption = {"Feature.CustomForms.Label.Percent", number = a1.percentage}})
    local v3, u20_2 = ReactOtter.useAnimatedBinding(0)
    local v4 = a1.isSelected == true
    local useEffect = React.useEffect
    local v5 = {a1.percentage, reducedMotion}

    useEffect(
        function() -- Line: 33; upvalues: u20_2 (val), reducedMotion (val), ReactOtter (upval), a1 (val), u20 (upval)
            u20_2(if not reducedMotion then ReactOtter.spring(a1.percentage, u20) else ReactOtter.instant(a1.percentage))
        end,
        v5
    )

    local createElement = React.createElement
    local View = Foundation.View
    v5 = {LayoutOrder = a1.layoutOrder}
    v5.tag = {
        ["size-full-0 auto-y stroke-standard radius-medium clip"] = true,
        ["stroke-emphasis"] = v4,
        ["stroke-default"] = not v4,
    }
    v5.testId = a1.testId
    local v6 = {
        Fill = React.createElement(
            Foundation.View,
            {
                ZIndex = 1,
                Size = v3:map(function(a1) -- Line: 51; types: a1: number
                    return UDim2.fromScale(math.clamp(a1 / 100, 0, 1), 1)
                end),
                tag = {["radius-medium"] = true, ["bg-shift-300"] = v4, ["bg-shift-200"] = not v4},
                testId = ("%*--bar"):format(a1.testId),
            }
        ),
    }
    local createElement_3 = React.createElement
    local View_3 = Foundation.View
    local v7 = {
        Label = React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 1,
                Text = a1.label,
                tag = {["fill auto-y text-body-large text-wrap text-align-x-left content-emphasis"] = true},
            }
        ),
    }
    v7.Check = if not v4 then
        if not v4 then
            nil
        else
            React.createElement(
                Foundation.Icon,
                {
                    LayoutOrder = 2,
                    name = Foundation.Enums.IconName.CircleCheck,
                    size = Foundation.Enums.IconSize.Small,
                    testId = ("%*--selected"):format(a1.testId),
                }
            )
    else
        if a1.viewerUserId then
            React.createElement(
                Foundation.AvatarIcon,
                {
                    LayoutOrder = 2,
                    userId = a1.viewerUserId,
                    size = Foundation.Enums.AvatarIconSize.Medium,
                    backgroundStyle = v1.Color.Shift.Shift_400,
                    testId = ("%*--selected"):format(a1.testId),
                }
            )
        else
            if not v4 then
                nil
            else
                React.createElement(
                    Foundation.Icon,
                    {
                        LayoutOrder = 2,
                        name = Foundation.Enums.IconName.CircleCheck,
                        size = Foundation.Enums.IconSize.Small,
                        testId = ("%*--selected"):format(a1.testId),
                    }
                )
    v7.Caption = React.createElement(
        Foundation.Text,
        {
            LayoutOrder = 3,
            Text = v2.caption,
            testId = ("%*--caption"):format(a1.testId),
            tag = {
                ["auto-xy text-body-large text-align-x-right"] = true,
                ["content-emphasis"] = v4,
                ["content-default"] = not v4,
            },
        }
    )
    v6.Content = createElement_3(
        View_3,
        {
            ZIndex = 2,
            tag = "row align-y-center gap-small size-full-0 auto-y padding-x-medium padding-y-medium",
        },
        v7
    )

    return createElement(View, v5, v6)
end)