-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu.openPlayerContextualMenu
-- Decompile time: 0.54 ms

local Parent = script:FindFirstAncestor("PlayerContextualMenu").Parent
local CentralOverlay = require(Parent.CentralOverlay)
local RobloxAppEnums = require(Parent.RobloxAppEnums)

require(script.Parent.Components)

return function(a1) -- Line: 9; upvalues: CentralOverlay (val), RobloxAppEnums (val)
    return function(a1_2) -- Line: 10; upvalues: CentralOverlay (upval), RobloxAppEnums (upval), a1 (val)
        a1_2:dispatch((CentralOverlay.Actions.SetCentralOverlay(RobloxAppEnums.CentralOverlayType.PlayerContextualMenu, a1)))
    end
end