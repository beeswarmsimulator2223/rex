-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdPlayer.AdPlayer.components.LinearProgressComponent
-- Decompile time: 3.33 ms

local Parent = script:FindFirstAncestor("AdPlayer").Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens

return function(a1) -- Line: 16; upvalues: useTokens (val), React (val); types: a1: table
    local v1 = useTokens()
    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Position = a1.Position,
            AnchorPoint = a1.AnchorPoint,
            Size = a1.Size,
            ZIndex = a1.ZIndex,
            BackgroundColor3 = v1.Color.Extended.White.White_30.Color3,
            BackgroundTransparency = v1.Color.Extended.White.White_30.Transparency,
        },
        {
            progressFill = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = a1.alpha:map(function(a1) -- Line: 31
                        return UDim2.fromScale(a1, 1)
                    end),
                    BackgroundColor3 = v1.Color.Extended.White.White_100.Color3,
                }
            ),
        }
    )
end