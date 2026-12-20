-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.FreeTrialChipHostView
-- Decompile time: 1.04 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)

return function(a1) -- Line: 32; upvalues: React (val); types: a1: table
    local createElement = React.createElement
    local v1 = {
        AnchorPoint = Vector2.new(1, 0),
        BackgroundTransparency = 1,
        Position = a1.position,
        Size = a1.size,
        Visible = a1.visible,
        ZIndex = a1.zIndex,
        [React.Tag] = "data-testid=FreeTrialChipHost",
    }
    v1[React.Change.AbsoluteSize] = a1.onAbsoluteSizeChanged

    return (createElement(
        "Frame",
        v1,
        {
            Align = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(1, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Position = UDim2.fromScale(1, 0),
                    Size = UDim2.fromOffset(0, 0),
                },
                {
                    Slot = React.createElement(
                        a1.slot,
                        {
                            onActivated = a1.onActivated,
                            maxWidth = a1.maxWidth,
                            hostVisible = a1.visible,
                        }
                    ),
                }
            ),
        }
    ))
end