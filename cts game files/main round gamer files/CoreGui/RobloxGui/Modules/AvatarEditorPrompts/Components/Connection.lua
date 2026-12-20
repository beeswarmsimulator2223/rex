-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.Connection
-- Decompile time: 0.58 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local ContextActionsBinder = require(script.ContextActionsBinder)
local v1 = Roact.PureComponent:extend("Connection")

function v1.render(a1) -- Line: 9; upvalues: Roact (val), ContextActionsBinder (val)
    return Roact.createFragment({ContextActionsBinder = Roact.createElement(ContextActionsBinder)})
end

return v1