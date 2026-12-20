-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.computeDesktopPanelHeight
-- Decompile time: 2.88 ms

local Parent_2 = script.Parent.Parent
local Constants = require(Parent_2.Common.Constants)

return function(a1, a2, a3) -- Line: 11; upvalues: Constants (val); types: a1: number, a2: number, a3: number
    return (math.max(math.min(a2, a1 * Constants.DESKTOP_MAX_VIEWPORT_FRACTION), a3))
end