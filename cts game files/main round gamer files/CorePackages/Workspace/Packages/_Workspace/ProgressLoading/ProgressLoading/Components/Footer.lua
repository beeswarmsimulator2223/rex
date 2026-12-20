-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.Components.Footer
-- Decompile time: 4.52 ms

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 27
    -- upvalues: useTokens (val), useLocalization (val), React (val), View (val), Text (val), Image (val)
    -- types: a1: table
    local v1 = useTokens()
    local Size_300 = v1.Size.Size_300

    return React.createElement(
        View,
        {
            tag = a1.tag or "auto-xy",
            LayoutOrder = a1.LayoutOrder,
            layout = {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, v1.Size.Size_150),
                SortOrder = Enum.SortOrder.LayoutOrder,
            },
            testId = a1.testId,
        },
        {
            Label = React.createElement(
                Text,
                {
                    tag = "auto-xy text-body-medium content-default",
                    LayoutOrder = 1,
                    Text = (useLocalization({poweredBy = "Feature.Landing.Label.PoweredBy"})).poweredBy,
                    testId = a1.textTestId,
                }
            ),
            Wordmark = React.createElement(
                Image,
                {
                    Image = "icons/logo/letterform",
                    LayoutOrder = 2,
                    imageStyle = v1.Color.Content.Default,
                    Size = UDim2.fromOffset(Size_300 * 5.222222222222222, Size_300),
                    testId = a1.wordmarkTestId,
                }
            ),
        }
    )
end