-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Components.Slideshow.Stepper
-- Decompile time: 2.35 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local LuauPolyfill = require(CorePackages.Packages.LuauPolyfill)

return function(a1) -- Line: 11; upvalues: React (val), LuauPolyfill (val); types: a1: table
    local numberOfSteps = a1.numberOfSteps
    local layoutOrder = a1.layoutOrder
    local numberActivated = a1.numberActivated
    local v1 = {}

    for i = 1, numberOfSteps do
        v1[i] = i
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(0.9, 0, 0.12, 0),
            Position = UDim2.new(0, 0, 0, 0),
            LayoutOrder = layoutOrder,
        },
        React.createElement(
            "UIListLayout",
            {
                Padding = UDim.new(0, 10),
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
        (LuauPolyfill.Array.map(
            v1,
            function(a1, a2) -- Line: 37; upvalues: React (upval), numberActivated (val), numberOfSteps (val)
                return React.createElement(
                    "Frame",
                    {
                        LayoutOrder = a2,
                        BackgroundTransparency = if not (a2 <= numberActivated) then 0.7 else 0,
                        Size = UDim2.new(1 / numberOfSteps, 0, 0.5, 0),
                        Position = UDim2.new(0, 0, 0, 0),
                        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    },
                    {
                        React.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(0.5, 0)}
                        ),
                    }
                )
            end
        ))
    )
end