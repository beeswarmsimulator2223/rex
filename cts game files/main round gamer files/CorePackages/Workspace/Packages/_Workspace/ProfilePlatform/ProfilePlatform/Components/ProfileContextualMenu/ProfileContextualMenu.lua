-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfileContextualMenu.ProfileContextualMenu
-- Decompile time: 7.51 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local CoreGui = game:GetService("CoreGui")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useIsSpatial = require(Parent.Responsive).useIsSpatial
local FFlagProfileFixMenuNavigation = require(Parent.SharedFlags).FFlagProfileFixMenuNavigation
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local InputSize = Foundation.Enums.InputSize
local Menu = Foundation.Menu
local OverlayProvider = Foundation.OverlayProvider

local function getVROverlaySurfaceGui() -- Line: 38; upvalues: FFlagProfileFixMenuNavigation (val), CoreGui (val)
    if not FFlagProfileFixMenuNavigation then
        return nil
    end

    local LuaAppScreenGui = CoreGui:FindFirstChild("LuaAppScreenGui")

    if LuaAppScreenGui then
        return (LuaAppScreenGui:FindFirstChild("MainAppScreen_SurfaceGui"))
    end

    return nil
end

return function(a1)
    -- Line: 50
    -- upvalues: FFlagProfileFixMenuNavigation (val), useIsSpatial (val), CoreGui (val), PopoverSide (val), React (val)
    -- upvalues: OverlayProvider (val), Menu (val), PopoverAlign (val), InputSize (val)
    -- types: a1: table
    local v1, v2

    if not FFlagProfileFixMenuNavigation or not useIsSpatial() or not FFlagProfileFixMenuNavigation then
        v1 = nil
    else
        local LuaAppScreenGui = CoreGui:FindFirstChild("LuaAppScreenGui")
        v1 = if not LuaAppScreenGui then nil else LuaAppScreenGui:FindFirstChild("MainAppScreen_SurfaceGui")
    end

    local Top = if not (a1.screenSize.Y / 2 < a1.rootElementPosition.Y) then
        PopoverSide.Bottom
    else
        PopoverSide.Top

    if Top ~= PopoverSide.Top then
        v2 = a1.rootElementPosition.Y + 60
    else
        local v3 = a1.screenSize.X / a1.screenSize.Y
        v2 = -(a1.screenSize.Y - a1.rootElementPosition.Y) + -20
        local v4 = false

        if v3 >= 1.3 then
            v4 = v3 < 1.7
        end

        if 700 < a1.screenSize.Y and not v4 then
            v2 = v2 + a1.screenSize.Y * 0.05
        end
    end

    if FFlagProfileFixMenuNavigation then
        return (React.createElement(
            OverlayProvider,
            {gui = v1},
            {
                Menu = React.createElement(
                    Menu,
                    {
                        align = PopoverAlign.End,
                        anchorRef = a1.rootElementRef,
                        isOpen = if a1.isOpen == nil then true else a1.isOpen,
                        items = a1.buttonProps,
                        onPressedOutside = a1.onDismiss,
                        side = Top,
                        size = InputSize.Medium,
                        ref = if not FFlagProfileFixMenuNavigation then nil else a1.menuRef,
                    }
                ),
            }
        ))
    end

    return (React.createElement(
        Menu,
        {
            align = PopoverAlign.End,
            anchorRef = a1.rootElementRef,
            isOpen = if a1.isOpen == nil then true else a1.isOpen,
            items = a1.buttonProps,
            onPressedOutside = a1.onDismiss,
            side = Top,
            size = InputSize.Medium,
            ref = if not FFlagProfileFixMenuNavigation then nil else a1.menuRef,
        }
    ))
end