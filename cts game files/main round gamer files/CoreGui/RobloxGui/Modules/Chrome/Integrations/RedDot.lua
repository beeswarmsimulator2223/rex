-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.RedDot
-- Decompile time: 1.03 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ChromeShared = script.Parent.Parent.ChromeShared
local GetStyleTokens = require(ChromeShared.Utility.GetStyleTokens)
local u21 = Color3.new(0.918, 0.2, 0.137)

return function(a1) -- Line: 15; upvalues: React (val), GetStyleTokens (val), u21 (val); types: a1: table
    local v1 = React.useMemo(
        function() -- Line: 18; upvalues: GetStyleTokens (upval)
            return GetStyleTokens().Size.Size_100
        end,
        {}
    )
    return React.createElement(
        "Frame",
        {
            Name = a1.name or "RedDot",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = a1.position,
            Size = UDim2.fromOffset(v1, v1),
            BackgroundColor3 = u21,
            Visible = a1.visible,
        },
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            ),
        }
    )
end