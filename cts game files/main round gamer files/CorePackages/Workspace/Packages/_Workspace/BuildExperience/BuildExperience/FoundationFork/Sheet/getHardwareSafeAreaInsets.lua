-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.Sheet.getHardwareSafeAreaInsets
-- Decompile time: 1.27 ms

local Foundation_2 = (game:GetService("CorePackages")).Packages._Index.Foundation.Foundation
local GuiService = require(Foundation_2.Utility.Wrappers).Services.GuiService

return function() -- Line: 9; upvalues: GuiService (val)
    local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
    local InsetArea_2 = GuiService:GetInsetArea(Enum.ScreenInsets.None)

    return {
        left = InsetArea.Min.X - InsetArea_2.Min.X,
        top = InsetArea.Min.Y - InsetArea_2.Min.Y,
        right = InsetArea_2.Max.X - InsetArea.Max.X,
        bottom = InsetArea_2.Max.Y - InsetArea.Max.Y,
    }
end