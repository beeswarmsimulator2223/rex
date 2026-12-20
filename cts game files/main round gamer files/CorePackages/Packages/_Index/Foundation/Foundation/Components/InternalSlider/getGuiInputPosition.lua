-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.getGuiInputPosition
-- Decompile time: 0.55 ms

local Foundation = script:FindFirstAncestor("Foundation")
local GuiService = require(Foundation.Utility.Wrappers).Services.GuiService

return function(a1, a2) -- Line: 11; upvalues: GuiService (val); types: a1: userdata, a2: userdata
    local v1 = a2:FindFirstAncestorWhichIsA("ScreenGui")

    if not v1 or not v1.IgnoreGuiInset then
        return a1
    end

    return a1
        + GuiService:GetInsetArea(if v1.ScreenInsets ~= Enum.ScreenInsets.DeviceSafeInsets then Enum.ScreenInsets.None else Enum.ScreenInsets.DeviceSafeInsets).Min
end