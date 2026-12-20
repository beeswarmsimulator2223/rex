-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ControlsPage.ControlLayouts.TouchControls
-- Decompile time: 0.47 ms

local CorePackages = game:GetService("CorePackages")
local Roact = (require(CorePackages.Packages.InGameMenuDependencies)).Roact
local KeyboardControls = require(script.Parent.KeyboardControls)

return function(a1) -- Line: 8; upvalues: Roact (val), KeyboardControls (val)
    return Roact.createElement(KeyboardControls, a1)
end