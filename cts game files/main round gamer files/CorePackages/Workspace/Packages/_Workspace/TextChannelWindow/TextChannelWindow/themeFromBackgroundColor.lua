-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.themeFromBackgroundColor
-- Decompile time: 0.87 ms

local Parent_2 = script.Parent.Parent
local Foundation = require(Parent_2.Foundation)

return function(a1) -- Line: 14; upvalues: Foundation (val); types: a1: userdata
    if 0.5 <= 0.299 * a1.R + 0.587 * a1.G + 0.114 * a1.B then
        return Foundation.Enums.ColorMode.Light
    end

    return Foundation.Enums.ColorMode.Dark
end