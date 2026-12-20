-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiTileOverflowMenu
-- Decompile time: 4.95 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local AppBlox = require(Parent.AppBlox)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local GetInputModeStore = Responsive.GetInputModeStore
local InputSize = Foundation.Enums.InputSize
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local useGameTileOverflowMenuFocusNavigation = require(Parent.GameTile).useGameTileOverflowMenuFocusNavigation
local useOverflowMenuOpen = AppBlox.useOverflowMenuOpen
local useTokens = Foundation.Hooks.useTokens
local FFlagSduiGameTileDirectAction = (require(Parent.SharedFlags)).FFlagSduiGameTileDirectAction

return React.memo(function(a1)
    -- Line: 41
    -- upvalues: useTokens (val), useOverflowMenuOpen (val), useGameTileOverflowMenuFocusNavigation (val)
    -- upvalues: FFlagSduiGameTileDirectAction (val), GetInputModeStore (val), Responsive (val), React (val)
    -- upvalues: getSduiComponentWrapper (val), InputSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useOverflowMenuOpen(a1.menuKey)
    local v3 = useGameTileOverflowMenuFocusNavigation(a1.menuKey, a1.isSelected, a1.parentRef, a1.onMenuOpenChanged)
    local v4 = nil

    if FFlagSduiGameTileDirectAction then
        v4 = (GetInputModeStore(false).getLastInputType(false)) == Responsive.Input.Pointer
    end

    if not a1.isHovered and not a1.isSelected and not v2 then
        return nil
    end

    if FFlagSduiGameTileDirectAction
        and a1.directActionComponentConfig
        and a1.isHovered
        and not v2
        and v4 then
        return React.createElement(
            getSduiComponentWrapper(a1.directActionComponentConfig),
            {
                debugName = "SduiTileOverflowMenu.DirectAction",
                componentConfig = a1.directActionComponentConfig,
                sduiContext = a1.sduiContext,
                extraLocalProps = {
                    anchorPoint = Vector2.new(1, 0),
                    position = UDim2.new(1, -v1.Padding.Medium, 0, v1.Padding.Medium),
                    zIndex = a1.zIndex,
                },
            }
        )
    end

    return React.createElement(
        getSduiComponentWrapper(a1.componentConfig),
        {
            componentConfig = a1.componentConfig,
            debugName = a1.debugName,
            sduiContext = a1.sduiContext,
            extraLocalProps = {
                includeMenuItemTelemetry = true,
                anchorPoint = Vector2.new(1, 0),
                buttonIconBackgroundStyle = v1.Color.OverMedia.OverMedia_0,
                buttonSize = InputSize.Small,
                hasOverflowButton = if not FFlagSduiGameTileDirectAction then
                    (GetInputModeStore(false).getLastInputType(false))
                        == Responsive.Input.Pointer
                else
                    v4,
                menuKey = a1.menuKey,
                onMenuOpenChanged = a1.onMenuOpenChanged,
                position = UDim2.new(1, -v1.Padding.Medium, 0, v1.Padding.Medium),
                setFocusRef = v3,
                shouldShowAnchor = a1.isHovered,
                zIndex = a1.zIndex,
            },
        }
    )
end)