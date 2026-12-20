-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.AXPartialPageModal.useAXPartialPageModalFocusHandler
-- Decompile time: 2.56 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local useOverlay = require(Parent.Foundation).Hooks.useOverlay
local useFocusGuiObject = require(Parent.ReactFocusNavigation).useFocusGuiObject
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusNavigableSurfaceRegistryConnection = FocusNavigationUtils.useFocusNavigableSurfaceRegistryConnection
local wasLastInputGamepad = (require(Parent.RoactUtils)).wasLastInputGamepad

return function(a1)
    -- Line: 14
    -- upvalues: useOverlay (val), useFocusNavigableSurfaceRegistryConnection (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), useFocusGuiObject (val), wasLastInputGamepad (val)
    -- upvalues: React (val)
    local u2 = useOverlay()
    useFocusNavigableSurfaceRegistryConnection(a1.current, FocusNavigableSurfaceIdentifierEnum.CentralOverlay)

    local u9 = useFocusGuiObject()
    local u11 = wasLastInputGamepad()
    local v1 = {u9, u2, u11}

    React.useEffect(
        function() -- Line: 22; upvalues: a1 (val), u2 (val), u11 (val), u9 (val)
            if a1.current and u2 == nil and u11 then
                task.delay(
                    0.1,
                    function() -- Line: 24; upvalues: u9 (upval), a1 (upval)
                        u9(a1.current)
                    end
                )
            end
        end,
        v1
    )

    return u2
end