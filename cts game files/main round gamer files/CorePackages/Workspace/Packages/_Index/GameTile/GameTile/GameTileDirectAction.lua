-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.GameTileDirectAction
-- Decompile time: 5.03 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local Cryo = require(Parent.Cryo)
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)

require(GameTile.GameTileOverflowMenu)

local useGameTileActions = require(GameTile.useGameTileActions)
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconButton = Foundation.IconButton
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local gameTileOverflowMenuAction = DiscoveryAnalytics.Events.gameTileOverflowMenuAction
local FFlagLuaAppEnableNxMRoduxApportioning = SharedFlags.FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppGameTileDirectActionTelemetry = SharedFlags.FFlagLuaAppGameTileDirectActionTelemetry

return function(a1)
    -- Line: 34
    -- upvalues: useTokens (val), React (val), Cryo (val), FFlagLuaAppGameTileDirectActionTelemetry (val)
    -- upvalues: gameTileOverflowMenuAction (val), FFlagLuaAppEnableNxMRoduxApportioning (val), useGameTileActions (val)
    -- upvalues: View (val), IconButton (val), IconSize (val), ButtonVariant (val)
    local v1 = useTokens()
    local useMemo = React.useMemo
    local v2 = {a1.actionId}
    local v3 = Cryo.Dictionary.join(
        a1,
        {
            availableMenuItems = useMemo(
                function() -- Line: 36; upvalues: a1 (val)
                    return {[a1.actionId] = true}
                end,
                v2
            ),
        }
    )
    v2 = nil

    if FFlagLuaAppGameTileDirectActionTelemetry then
        local useCallback = React.useCallback
        local v4 = {
            a1.appPage,
            a1.universeId,
            a1.collectionId,
            if not FFlagLuaAppEnableNxMRoduxApportioning then nil else a1.contentType,
        }
        v2 = useCallback(
            function(a1_2)
                -- Line: 48
                -- upvalues: gameTileOverflowMenuAction (upval), a1 (val), FFlagLuaAppEnableNxMRoduxApportioning (upval)
                -- types: a1_2: string
                gameTileOverflowMenuAction(
                    {
                        actionType = "GameTileOverflowMenuItemActivated",
                        isDirectAction = true,
                        universeId = a1.universeId,
                        sortId = a1.collectionId or "",
                        menuItem = a1_2,
                        availableMenuItems = a1_2,
                        contentType = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else a1.contentType,
                    },
                    a1.appPage
                )
            end,
            v4
        )
    end

    local v5 = useGameTileActions(v3, if not FFlagLuaAppGameTileDirectActionTelemetry then nil else v2)[1]

    if v5 and a1.isHovered then
        local iconOverride = a1.iconOverride or v5.icon
        local id = v5.id
        local onActivated = v5.onActivated

        if iconOverride and id and onActivated then
            return React.createElement(
                View,
                {
                    tag = "auto-xy radius-circle",
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -v1.Padding.Medium, 0, v1.Padding.Medium),
                    backgroundStyle = v1.Color.OverMedia.OverMedia_0,
                },
                {
                    IconButton = React.createElement(
                        IconButton,
                        {
                            isCircular = true,
                            testId = "game-tile-direct-action",
                            icon = iconOverride,
                            onActivated = function() -- Line: 91; upvalues: onActivated (val), id (val)
                                onActivated(id)
                            end,
                            size = IconSize.Small,
                            variant = ButtonVariant.Utility,
                        }
                    ),
                }
            )
        end

        return nil
    end

    return nil
end