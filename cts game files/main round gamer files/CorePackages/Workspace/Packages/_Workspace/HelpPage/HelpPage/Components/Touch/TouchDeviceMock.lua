-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.Touch.TouchDeviceMock
-- Decompile time: 6.10 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local TouchControlIcon = require(script.Parent.TouchControlIcon)

require(script.Parent.TouchControlList)

return React.memo(function(a1)
    -- Line: 28
    -- upvalues: Foundation (val), React (val), TouchControlIcon (val)
    -- types: a1: table
    local v1, v2
    local layout = a1.layout
    local v3 = Foundation.Hooks.useTokens()
    local XXSmall = v3.Gap.XXSmall
    local v4 = XXSmall / (if not (0 < a1.scale) then 1 else a1.scale)
    local v5 = {}

    for i, v in ipairs(a1.slots) do
        v1 = layout.centerButtonPosition + layout.slotOffsets[i]
        v5[v.id] = (React.createElement(
            TouchControlIcon,
            {
                name = v.icon,
                assetId = v.assetId,
                diameter = layout.smallButtonSize,
                disabled = v.disabled,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset(v1.X, v1.Y),
                testId = "TouchMockIcon-" .. v.id,
            }
        ))
    end

    for i2 = 1, 3 do
        v2 = "TopAction" .. i2
        v5[v2] = (React.createElement(
            TouchControlIcon,
            {
                name = Foundation.Enums.IconName.DiamondSimplified,
                diameter = layout.smallButtonSize,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -layout.sidePadding - (i2 - 1) * (layout.smallButtonSize + layout.topGap), 0, layout.topPadding),
                testId = "TouchMockTopAction-" .. i2,
            }
        ))
    end

    v5[a1.centerControl.id] = (React.createElement(
        TouchControlIcon,
        {
            name = a1.centerControl.icon,
            assetId = a1.centerControl.assetId,
            diameter = layout.centerButtonSize,
            disabled = a1.centerControl.disabled,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(layout.centerButtonPosition.X, layout.centerButtonPosition.Y),
            testId = "TouchMock" .. a1.centerControl.id,
        }
    ))
    v5.Roblox = React.createElement(
        TouchControlIcon,
        {
            inverted = true,
            testId = "TouchMockRoblox",
            name = Foundation.Enums.IconName.Tilt,
            diameter = layout.smallButtonSize,
            Position = UDim2.fromOffset(layout.sidePadding, layout.topPadding),
        }
    )
    v5.InnerOutline = React.createElement(
        Foundation.View,
        {
            testId = "TouchMockInnerOutline",
            Position = UDim2.fromOffset(v4, v4),
            Size = UDim2.new(1, -2 * v4, 1, -2 * v4),
            cornerRadius = UDim.new(0, (math.max(0, layout.cornerRadius - layout.inset + v4))),
            stroke = {
                Thickness = 0.33,
                Color = v3.Color.Extended.White.White_100.Color3,
                Transparency = v3.Color.Extended.White.White_100.Transparency,
            },
        }
    )

    return React.createElement(
        "CanvasGroup",
        {
            Name = "TouchDeviceMock",
            Size = UDim2.fromOffset(layout.size.X, layout.size.Y),
            BackgroundTransparency = 1,
            GroupTransparency = 0,
            [React.Tag] = "data-testid=TouchDeviceMock",
        },
        {
            Scale = React.createElement(
                "UIScale",
                {Scale = a1.scale, [React.Tag] = "data-testid=TouchDeviceMockScale"}
            ),
            Phone = React.createElement(
                Foundation.View,
                {
                    testId = "TouchMockOuterOutline",
                    Position = UDim2.fromOffset(layout.inset / 2, layout.inset / 2),
                    Size = UDim2.new(1, -layout.inset, 1, -layout.inset),
                    cornerRadius = UDim.new(0, layout.cornerRadius),
                    stroke = {
                        Thickness = 0.75,
                        Color = v3.Color.Extended.White.White_100.Color3,
                        Transparency = v3.Color.Extended.White.White_100.Transparency,
                    },
                },
                v5
            ),
        }
    )
end)