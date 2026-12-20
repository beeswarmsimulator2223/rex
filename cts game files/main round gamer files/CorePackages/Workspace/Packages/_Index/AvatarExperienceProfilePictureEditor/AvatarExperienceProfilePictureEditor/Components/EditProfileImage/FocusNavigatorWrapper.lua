-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.EditProfileImage.FocusNavigatorWrapper
-- Decompile time: 1.92 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local InputHandlers = require(Parent.InputHandlers)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local FFlagAXFixPPEV2ConsoleSidebarNav = require(AvatarExperienceProfilePictureEditor.Flags.FFlagAXFixPPEV2ConsoleSidebarNav)

return function(a1)
    -- Line: 18
    -- upvalues: React (val), FocusNavigableSurfaceWrapper (val), FFlagAXFixPPEV2ConsoleSidebarNav (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {}
    local SubRouterView = if not FFlagAXFixPPEV2ConsoleSidebarNav then
        FocusNavigableSurfaceIdentifierEnum.PopUp
    else
        FocusNavigableSurfaceIdentifierEnum.SubRouterView
    v1.surfaceIdentifier = SubRouterView
    v1.isIsolated = not FFlagAXFixPPEV2ConsoleSidebarNav
    local v2 = {}
    v2[FocusNavigationEventNameEnum.NavigateBack] = {
        handler = InputHandlers.onRelease(function(a1_2) -- Line: 26; upvalues: a1 (val)
            a1.onClose()
            a1_2:cancel()
        end),
    }
    v1.customEventHandlers = v2

    return createElement(FocusNavigableSurfaceWrapper, v1, a1.children)
end