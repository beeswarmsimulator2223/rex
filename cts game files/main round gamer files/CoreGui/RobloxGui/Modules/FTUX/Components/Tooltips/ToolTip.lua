-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Components.Tooltips.ToolTip
-- Decompile time: 1.61 ms

local CorePackages = game:GetService("CorePackages")
local UIBlox = require(CorePackages.Packages.UIBlox)
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local React = require(CorePackages.Packages.React)

return function(a1)
    -- Line: 11
    -- upvalues: withTooltip (val), TooltipOrientation (val), React (val)
    -- types: a1: table
    local controllerPart = a1.controllerPart
    return withTooltip(
        {bodyText = a1.tooltipText},
        {
            DisplayOrder = 0,
            triggerPointName = "TriggerPart",
            active = true,
            DEBUG_useTargetDirectly = true,
            preferredOrientation = TooltipOrientation.Bottom,
            guiTarget = controllerPart:WaitForChild("BillboardGui"),
        },
        function(a1) -- Line: 24; upvalues: React (upval), controllerPart (val)
            return React.createElement(
                "BillboardGui",
                {
                    AlwaysOnTop = true,
                    Active = false,
                    Parent = controllerPart,
                    Adornee = controllerPart,
                    Size = UDim2.new(0.5, 0, 0.5, 0),
                },
                {
                    TriggerBody = React.createElement(
                        "Frame",
                        {
                            Transparency = 1,
                            Size = UDim2.new(1, 0, 1, 0),
                            Position = UDim2.new(0.49, 0, 1.02, 0),
                            [React.Change.AbsoluteSize] = a1,
                            [React.Change.AbsolutePosition] = a1,
                        }
                    ),
                }
            )
        end
    )
end