-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ContextualMenu
-- Decompile time: 5.30 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent

require(ProfilePlatform.Components.CTARow.Types)

local CoreGui = game:GetService("CoreGui")
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local useIsSpatial = (require(Parent.Responsive)).useIsSpatial
local Menu = Foundation.Menu
local OverlayProvider = Foundation.OverlayProvider
local PopoverAlign = Foundation.Enums.PopoverAlign
local InputSize = Foundation.Enums.InputSize

local function getVROverlaySurfaceGui() -- Line: 30; upvalues: CoreGui (val)
    local LuaAppScreenGui = CoreGui:FindFirstChild("LuaAppScreenGui")

    if LuaAppScreenGui then
        return (LuaAppScreenGui:FindFirstChild("MainAppScreen_SurfaceGui"))
    end

    return nil
end

local function convertToMenuItems(a1, a2) -- Line: 38; upvalues: Dash (val); types: a2: function
    return Dash.map(
        a1,
        function(a1) -- Line: 42; upvalues: Dash (upval), a2 (val)
            return {
                items = Dash.map(
                    a1.items,
                    function(a1) -- Line: 44; upvalues: a2 (upval)
                        local displayValue = a1.displayValue
                        return {
                            id = a1.id,
                            onActivated = function() -- Line: 46; upvalues: a2 (upval), a1 (val)
                                a2()
                                a1.onActivated()
                            end,
                            isDisabled = a1.isDisabled,
                            text = displayValue.text or "",
                            icon = displayValue.icon,
                        }
                    end
                ),
            }
        end
    )
end

return function(a1)
    -- Line: 63
    -- upvalues: useIsSpatial (val), React (val), CoreGui (val), convertToMenuItems (val), OverlayProvider (val)
    -- upvalues: Menu (val), PopoverAlign (val), InputSize (val)
    -- types: a1: table
    local u2 = useIsSpatial()
    local v1 = {u2}
    local v2 = React.useMemo(
        function() -- Line: 65; upvalues: u2 (val), CoreGui (upval)
            if not u2 then
                return nil
            end

            local LuaAppScreenGui = CoreGui:FindFirstChild("LuaAppScreenGui")

            if LuaAppScreenGui then
                return (LuaAppScreenGui:FindFirstChild("MainAppScreen_SurfaceGui"))
            end

            return nil
        end,
        v1
    )
    local useMemo_2 = React.useMemo
    local v3 = {a1.menuItems, a1.closeMenu}
    local v4 = useMemo_2(
        function() -- Line: 69; upvalues: convertToMenuItems (upval), a1 (val)
            return convertToMenuItems(a1.menuItems, a1.closeMenu)
        end,
        v3
    )
    local createElement = React.createElement
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {isOpen = a1.isOpen}
    local align = a1.align or PopoverAlign.End
    v6.align = align
    v6.anchorRef = a1.anchorRef
    v6.items = v4
    v6.onPressedOutside = a1.closeMenu
    v6.ref = a1.menuRef
    v6.size = InputSize.Medium
    v5.Menu = createElement_2(Menu, v6)

    return (createElement(
        OverlayProvider,
        {gui = v2},
        v5
    ))
end