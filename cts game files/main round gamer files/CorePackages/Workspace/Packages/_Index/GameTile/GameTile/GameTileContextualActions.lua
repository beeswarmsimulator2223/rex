-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.GameTileContextualActions
-- Decompile time: 2.34 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local GameTileDirectAction = require(GameTile.GameTileDirectAction)
local GameTileOverflowMenu = require(GameTile.GameTileOverflowMenu)
local TileOverflowMenuItems = require(GameTile.GameTileConstants).TileOverflowMenuItems
local IconName = Foundation.Enums.IconName
local useLastInput = Responsive.useLastInput

local function countAvailableActions(a1) -- Line: 18; upvalues: TileOverflowMenuItems (val); types: a1: table
    local v1 = 0

    for i, j in TileOverflowMenuItems do
        if a1[j] then
            v1 = v1 + 1
        end
    end

    return v1
end

return function(a1)
    -- Line: 30
    -- upvalues: useLastInput (val), TileOverflowMenuItems (val), Responsive (val), React (val)
    -- upvalues: GameTileDirectAction (val), Cryo (val), IconName (val), GameTileOverflowMenu (val)
    local v1 = useLastInput()
    local v2 = 0

    for i, j in TileOverflowMenuItems do
        if a1.availableMenuItems[j] then
            v2 = v2 + 1
        end
    end

    if v1 == Responsive.Input.Pointer
        and not a1.menuOpen
        and v2 == 1
        and a1.availableMenuItems[TileOverflowMenuItems.NotInterested] then
        return React.createElement(
            GameTileDirectAction,
            Cryo.Dictionary.join(
                a1,
                {
                    actionId = TileOverflowMenuItems.NotInterested,
                    iconOverride = {name = IconName.X},
                }
            )
        )
    end

    return React.createElement(GameTileOverflowMenu, a1)
end