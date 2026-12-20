-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.Overlay.Overlay
-- Decompile time: 1.09 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local useFocusNavigableSurfaceRegistryConnection = require(Parent.FocusNavigationUtils).useFocusNavigableSurfaceRegistryConnection
local FocusNavigableSurfaceIdentifierEnum = (require(Parent.FocusNavigationUtils)).FocusNavigableSurfaceIdentifierEnum

return function(a1)
    -- Line: 8
    -- upvalues: React (val), useFocusNavigableSurfaceRegistryConnection (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val)
    local v1, v2 = React.useState(nil)
    useFocusNavigableSurfaceRegistryConnection(v1, FocusNavigableSurfaceIdentifierEnum.CentralOverlay)

    v1 = table.clone(a1)
    v1.ref = v2
    v1.SelectionGroup = true
    v1.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
    v1.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
    v1.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
    v1.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop

    return React.createElement("Frame", v1)
end