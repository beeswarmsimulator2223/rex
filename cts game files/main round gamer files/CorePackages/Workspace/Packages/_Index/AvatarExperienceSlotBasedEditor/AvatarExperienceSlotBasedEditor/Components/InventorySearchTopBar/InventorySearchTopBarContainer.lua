-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Components.InventorySearchTopBar.InventorySearchTopBarContainer
-- Decompile time: 0.81 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")).Parent
local React = require(Parent.React)
local InventorySearchTopBarView = require(script.Parent.InventorySearchTopBarView)
local useInventorySearchTopBarViewModel = require(script.Parent.useInventorySearchTopBarViewModel)

return function()
    -- Line: 8
    -- upvalues: useInventorySearchTopBarViewModel (val), React (val), InventorySearchTopBarView (val)
    return React.createElement(InventorySearchTopBarView, (useInventorySearchTopBarViewModel()))
end