-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.VideoProgressBar
-- Decompile time: 1.43 ms

local Parent = script:FindFirstAncestor("VideoUtils").Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens

return function(a1) -- Line: 17; upvalues: useTokens (val), React (val); types: a1: table
    local v1 = useTokens()
    local Muted = v1.DarkMode.Content.Muted
    local Emphasis = v1.Color.Content.Emphasis

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            AnchorPoint = a1.AnchorPoint,
            Position = a1.Position,
            Size = a1.Size,
            BackgroundColor3 = Muted.Color3,
            BackgroundTransparency = Muted.Transparency,
            LayoutOrder = a1.LayoutOrder,
        },
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            ),
            ProgressFill = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = a1.progressBinding:map(function(a1) -- Line: 37; types: a1: number
                        return UDim2.fromScale(a1, 1)
                    end),
                    BackgroundColor3 = Emphasis.Color3,
                    BackgroundTransparency = Emphasis.Transparency,
                },
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(1, 0)}
                    ),
                }
            ),
        }
    )
end