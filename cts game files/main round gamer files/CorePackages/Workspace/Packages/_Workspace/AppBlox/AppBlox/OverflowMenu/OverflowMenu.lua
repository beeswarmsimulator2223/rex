-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.OverflowMenu.OverflowMenu
-- Decompile time: 10.99 ms

local AppBlox = script:FindFirstAncestor("AppBlox")
local Parent = AppBlox.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Cryo = require(Parent.Cryo)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local ThreeDotsHorizontal = BuilderIcons.Icon.ThreeDotsHorizontal
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusNavigableSurfaceRegistryConnection = FocusNavigationUtils.useFocusNavigableSurfaceRegistryConnection
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconButton = Foundation.IconButton
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local Menu = Foundation.Menu
local View = Foundation.View
local getOverflowMenuSignalStore = require(AppBlox.OverflowMenu.getOverflowMenuSignalStore)
local useOverflowMenuOpen = require(AppBlox.OverflowMenu.useOverflowMenuOpen)
local FFlagLuaAppSduiGameTileFeedback = SharedFlags.FFlagLuaAppSduiGameTileFeedback

return React.memo(function(a1)
    -- Line: 58
    -- upvalues: React (val), getOverflowMenuSignalStore (val), useOverflowMenuOpen (val), Cryo (val)
    -- upvalues: useFocusNavigableSurfaceRegistryConnection (val), FocusNavigableSurfaceIdentifierEnum (val), View (val)
    -- upvalues: FFlagLuaAppSduiGameTileFeedback (val), IconButton (val), ThreeDotsHorizontal (val), IconSize (val)
    -- upvalues: ButtonVariant (val), Menu (val), PopoverAlign (val), PopoverSide (val), InputSize (val)
    -- types: a1: table
    local u52, v1, v2
    local menuKey = a1.menuKey
    local v3 = React.useRef(nil)
    local u7 = getOverflowMenuSignalStore()
    local u10 = useOverflowMenuOpen(menuKey)
    local useCallback = React.useCallback
    local v4 = {menuKey, u7, u10, a1.onMenuOpenChanged}
    local v5 = useCallback(
        function() -- Line: 65; upvalues: u10 (val), u7 (val), menuKey (val), a1 (val)
            u7.toggleMenu(menuKey)

            if a1.onMenuOpenChanged then
                a1.onMenuOpenChanged(u10)
            end
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v6 = {menuKey, u7, a1.onMenuOpenChanged}
    local v7 = useCallback_2(
        function() -- Line: 81; upvalues: u7 (val), menuKey (val), a1 (val)
            u7.closeMenu(menuKey)

            if a1.onMenuOpenChanged then
                a1.onMenuOpenChanged(true)
            end
        end,
        v6
    )
    local useMemo = React.useMemo
    local v8 = {a1.menuItems, menuKey, u7, a1.onMenuOpenChanged}
    v4 = useMemo(
        function() -- Line: 96; upvalues: Cryo (upval), a1 (val), u7 (val), menuKey (val)
            return Cryo.List.map(
                a1.menuItems,
                function(a1_2) -- Line: 97; upvalues: u7 (upval), menuKey (upval), a1 (upval)
                    return {
                        icon = a1_2.icon,
                        id = a1_2.id,
                        text = a1_2.text,
                        onActivated = function() -- Line: 102; upvalues: a1_2 (val), u7 (upval), menuKey (upval), a1 (upval)
                            task.spawn(function() -- Line: 103; upvalues: a1_2 (upval)
                                a1_2.onActivated()
                            end)

                            u7.closeMenu(menuKey)

                            if a1.onMenuOpenChanged then
                                a1.onMenuOpenChanged(true)
                            end
                        end,
                    }
                end
            )
        end,
        v8
    )
    local u40 = React.useRef(menuKey)
    local v9 = {menuKey, u7}

    React.useEffect(
        function() -- Line: 124; upvalues: u40 (val), menuKey (val), u7 (val)
            if u40.current ~= menuKey and u7 then
                u40.current = menuKey
                u7.closeMenu(menuKey)
            end
        end,
        v9
    )

    v8, u52 = React.useState(nil)
    local useCallback_3 = React.useCallback
    local v10 = {a1.setFocusRef}
    v9 = useCallback_3(
        function(a1_2) -- Line: 132; upvalues: u52 (val), a1 (val); types: a1_2: userdata?
            u52(a1_2)

            if a1.setFocusRef then
                a1.setFocusRef(a1_2)
            end
        end,
        v10
    )

    useFocusNavigableSurfaceRegistryConnection(v8, FocusNavigableSurfaceIdentifierEnum.ContextualMenu, true)

    if not a1.shouldShowAnchor and not u10 then
        return nil
    end

    local createElement = React.createElement
    local Fragment = React.Fragment
    local v11 = {}

    if not a1.hasOverflowButton then
        v1 = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                AnchorPoint = a1.anchorPoint,
                Position = a1.anchorPosition,
                Size = UDim2.fromScale(0, 0),
                ZIndex = if not FFlagLuaAppSduiGameTileFeedback then nil else a1.zIndex,
                ref = v3,
            }
        )
    else
        local buttonIcon, buttonIconSize, buttonVariant, createElement_2, createElement_3, v12, v13

        if a1.shouldShowAnchor then
            createElement_2 = React.createElement
            v2 = {
                AnchorPoint = a1.anchorPoint,
                Position = a1.anchorPosition,
                ZIndex = if not FFlagLuaAppSduiGameTileFeedback then nil else a1.zIndex,
                tag = if a1.buttonTag == nil then "auto-xy radius-circle" else a1.buttonTag,
                backgroundStyle = a1.buttonIconBackgroundStyle,
                ref = v3,
            }
            v12 = {}
            createElement_3 = React.createElement
            v13 = {}
            buttonIcon = a1.buttonIcon or ThreeDotsHorizontal
            v13.icon = buttonIcon
            v13.isCircular = if a1.buttonIsCircular == nil then true else a1.buttonIsCircular
            v13.onActivated = v5
            buttonIconSize = a1.buttonIconSize or IconSize.Medium
            v13.size = buttonIconSize
            buttonVariant = a1.buttonVariant or ButtonVariant.Utility
            v13.variant = buttonVariant
            v12.IconButton = createElement_3(IconButton, v13)
            v1 = createElement_2(View, v2, v12)
        elseif not u10 then
            v1 = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = a1.anchorPoint,
                    Position = a1.anchorPosition,
                    Size = UDim2.fromScale(0, 0),
                    ZIndex = if not FFlagLuaAppSduiGameTileFeedback then nil else a1.zIndex,
                    ref = v3,
                }
            )
        else
            createElement_2 = React.createElement
            v2 = {
                AnchorPoint = a1.anchorPoint,
                Position = a1.anchorPosition,
                ZIndex = if not FFlagLuaAppSduiGameTileFeedback then nil else a1.zIndex,
                tag = if a1.buttonTag == nil then "auto-xy radius-circle" else a1.buttonTag,
                backgroundStyle = a1.buttonIconBackgroundStyle,
                ref = v3,
            }
            v12 = {}
            createElement_3 = React.createElement
            v13 = {}
            buttonIcon = a1.buttonIcon or ThreeDotsHorizontal
            v13.icon = buttonIcon
            v13.isCircular = if a1.buttonIsCircular == nil then true else a1.buttonIsCircular
            v13.onActivated = v5
            buttonIconSize = a1.buttonIconSize or IconSize.Medium
            v13.size = buttonIconSize
            buttonVariant = a1.buttonVariant or ButtonVariant.Utility
            v13.variant = buttonVariant
            v12.IconButton = createElement_3(IconButton, v13)
            v1 = createElement_2(View, v2, v12)
        end
    end

    v11.MenuAnchor = v1

    if not u10 then
        v1 = nil
    else
        local createElement_5 = React.createElement
        v2 = {isOpen = true}
        local popoverAlign = a1.popoverAlign or PopoverAlign.End
        v2.align = popoverAlign
        v2.items = v4
        v2.onPressedOutside = v7
        local popoverSide = a1.popoverSide or PopoverSide.Bottom
        v2.side = popoverSide
        local menuItemSize = a1.menuItemSize or InputSize.Medium
        v2.size = menuItemSize
        v2.width = a1.menuWidth
        v2.anchorRef = v3
        v2.ref = v9
        v1 = createElement_5(Menu, v2)
    end

    v11.OverflowMenu = v1

    return (createElement(Fragment, nil, v11))
end)