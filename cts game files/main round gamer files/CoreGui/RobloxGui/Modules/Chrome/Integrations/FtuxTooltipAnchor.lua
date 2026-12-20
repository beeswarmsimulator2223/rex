-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.FtuxTooltipAnchor
-- Decompile time: 1.42 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation

return (React.forwardRef(function(a1, a2)
    -- Line: 9
    -- upvalues: withTooltip (val), CoreGui (val), TooltipOrientation (val), React (val)
    return withTooltip(
        {ref = a2, headerText = a1.headerText, bodyText = a1.bodyText},
        {
            DisplayOrder = 10,
            active = a1.shouldShowTooltip,
            guiTarget = CoreGui,
            preferredOrientation = TooltipOrientation.Bottom,
        },
        function(a1) -- Line: 20; upvalues: React (upval)
            return React.createElement(
                "Frame",
                {
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    [React.Change.AbsoluteSize] = a1,
                    [React.Change.AbsolutePosition] = a1,
                }
            )
        end
    )
end))