-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.ReportAnything.Components.Divider
-- Decompile time: 1.41 ms

local CorePackages = game:GetService("CorePackages")
local UIBlox = require(CorePackages.Packages.UIBlox)
local React = require(CorePackages.Packages.React)
local Cryo = require(CorePackages.Packages.Cryo)
local withStyle = UIBlox.Core.Style.withStyle

return function(a1) -- Line: 17; upvalues: withStyle (val), React (val), Cryo (val); types: a1: table
    return withStyle(function(a1_2) -- Line: 18; upvalues: React (upval), Cryo (upval), a1 (val)
        return React.createElement(
            "Frame",
            Cryo.Dictionary.join(
                {Size = UDim2.new(1, 0, 0, 1)},
                a1,
                {
                    BorderSizePixel = 0,
                    BackgroundColor3 = a1_2.Theme.Divider.Color,
                    BackgroundTransparency = a1_2.Theme.Divider.Transparency,
                }
            )
        )
    end)
end