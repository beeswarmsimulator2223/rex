-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Util.getMaxSpeed
-- Decompile time: 1.89 ms

local Parent = script.Parent.Parent
local GuiService = game:GetService("GuiService")
local Properties = require(Parent.Properties)

return function() -- Line: 8; upvalues: GuiService (val), Properties (val)
    return GuiService:GetScreenResolution().Magnitude * Properties.MaxSpeedRelative
end