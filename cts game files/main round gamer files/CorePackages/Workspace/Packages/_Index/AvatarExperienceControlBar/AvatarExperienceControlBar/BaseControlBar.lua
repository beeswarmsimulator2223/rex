-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.BaseControlBar
-- Decompile time: 1.44 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local UserInputService = game:GetService("UserInputService")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local IconOnlyMenu = require(AvatarExperienceControlBar.Components.IconOnlyMenu)
local IconTextMenu = require(AvatarExperienceControlBar.Components.IconTextMenu)
local ExternalEventConnection = require(Parent.RoactUtils).ExternalEventConnection

require(AvatarExperienceControlBar.ControlBarTypes)

return React.memo(function(a1)
    -- Line: 14
    -- upvalues: React (val), Foundation (val), IconOnlyMenu (val), IconTextMenu (val), ExternalEventConnection (val)
    -- upvalues: UserInputService (val)
    local v1, u10 = React.useBinding(UDim2.new(0, 0, 0, 0))
    return React.createElement(
        Foundation.View,
        {
            tag = "no-clip",
            Size = v1,
            ref = a1.containerRef,
            LayoutOrder = a1.LayoutOrder,
        },
        {
            MainMenu = React.createElement(
                IconOnlyMenu,
                {
                    items = a1.menus,
                    activeItemId = a1.activeMenuItemId,
                    onItemActivated = a1.onMenuItemActivated,
                    ref = a1.iconMenuRef,
                    onAbsoluteSizeChanged = function(a1) -- Line: 27; upvalues: u10 (val); types: a1: userdata
                        u10(UDim2.fromOffset(a1.AbsoluteSize.X, a1.AbsoluteSize.Y))
                    end,
                }
            ),
            Submenu = if not a1.submenuItems then
                nil
            else
                React.createElement(
                    IconTextMenu,
                    {
                        key = a1.activeMenuItemId,
                        items = a1.submenuItems,
                        onItemActivated = a1.onSubmenuItemActivated,
                        Position = a1.submenuPosition,
                    }
                ),
            OnInputEnded = React.createElement(
                ExternalEventConnection,
                {event = UserInputService.InputEnded, callback = a1.onInputEnded}
            ),
        }
    )
end)