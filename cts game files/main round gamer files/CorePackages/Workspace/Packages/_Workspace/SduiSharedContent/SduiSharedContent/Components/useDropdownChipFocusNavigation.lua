-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.useDropdownChipFocusNavigation
-- Decompile time: 3.55 ms

local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Responsive = require(Parent.Responsive)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useBackButtonBinding = SduiSharedUtilities.useBackButtonBinding
local useFocusNavigableSurfaceRegistryConnection = FocusNavigationUtils.useFocusNavigableSurfaceRegistryConnection

return function(a1)
    -- Line: 24
    -- upvalues: Responsive (val), React (val), GuiService (val), useBackButtonBinding (val)
    -- upvalues: useFocusNavigableSurfaceRegistryConnection (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: ReactFocusNavigation (val)
    -- types: a1: function
    local u8 = Responsive.useLastInput() == Responsive.Input.Directional
    local u12 = React.useRef(nil)
    local v1 = {u8, a1}
    local v2 = React.useCallback(
        function() -- Line: 28; upvalues: a1 (val), u8 (val), u12 (val), GuiService (upval)
            a1(false)

            if u8 and u12.current then
                GuiService.SelectedCoreObject = u12.current
            end
        end,
        v1
    )
    local v3, u26 = React.useState(nil)
    local u29 = useBackButtonBinding(v2)

    useFocusNavigableSurfaceRegistryConnection(v3, FocusNavigableSurfaceIdentifierEnum.ContextualMenu, true)

    local u39, u40 = React.useState(nil)
    local u44 = React.useRef(nil)
    local v4 = React.useCallback(
        function(a1) -- Line: 43; upvalues: u44 (val), u40 (val); types: a1: userdata?
            u44.current = a1
            u40(a1)
        end,
        {}
    )
    local v5 = {u39, u8}

    React.useEffect(
        function() -- Line: 47; upvalues: u39 (val), u8 (val), GuiService (upval)
            if u39 and u8 then
                GuiService.SelectedCoreObject = u39
            end
        end,
        v5
    )

    local v6 = {u29}

    return {
        chipRef = u12,
        closeMenu = v2,
        menuRef = ReactFocusNavigation.useContainerFocusBehavior(
            React.useMemo(
                function() -- Line: 54; upvalues: u44 (val)
                    return {
                        getTargets = function() -- Line: 57; upvalues: u44 (upval)
                            local current = u44.current

                            if current then
                                return {current}
                            end

                            return {}
                        end,
                    }
                end,
                {}
            ),
            (React.useCallback(
                function(a1) -- Line: 63; upvalues: u26 (val), u29 (val); types: a1: userdata?
                    local v1
                    u26(if not a1 then nil else if not a1:IsA("GuiObject") then nil else a1)
                    u29(v1)
                end,
                v6
            ))
        ),
        setFocusedItemRef = v4,
    }
end