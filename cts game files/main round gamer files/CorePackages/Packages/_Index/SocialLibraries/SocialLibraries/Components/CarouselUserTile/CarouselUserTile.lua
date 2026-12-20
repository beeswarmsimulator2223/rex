-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.CarouselUserTile.CarouselUserTile
-- Decompile time: 5.53 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local llama = dependencies.llama
local UIBlox = dependencies.UIBlox
local PlayerTile = UIBlox.App.Tile.PlayerTile
local Interactable = UIBlox.Core.Control.Interactable
local getUserAvatarImage = require(SocialLibraries.User.getUserAvatarImage)
local PlayerName = require(script.Parent.PlayerName)

require(script.Parent.StyleTypes)

local Constants = require(script.Parent.Constants)

local function u36() -- Line: 16
end

local u37 = {
    tileSize = Constants.TILE_SIZE,
    nameTopPadding = Constants.NAME_TOP_PADDING,
    contextualTopPadding = Constants.CONTEXTUAL_TOP_PADDING,
}

return function(a1)
    -- Line: 49
    -- upvalues: llama (val), u37 (val), Roact (val), PlayerTile (val), getUserAvatarImage (val), PlayerName (val)
    -- upvalues: Interactable (val), u36 (val)
    -- types: a1: table
    local u6 = llama.Dictionary.join(u37, a1)
    local tileSize = u6.tileSize

    local function v1() -- Line: 53; upvalues: u6 (val)
        if u6.renderButtons then
            return (u6.renderButtons())
        end

        return nil
    end

    local function v2() -- Line: 59; upvalues: u6 (val), Roact (upval), PlayerTile (upval), getUserAvatarImage (upval)
        if u6.renderPlayerTile then
            return (u6.renderPlayerTile())
        end

        return (Roact.createElement(
            PlayerTile,
            {
                tileSize = UDim2.fromOffset(u6.tileSize, u6.tileSize),
                thumbnail = getUserAvatarImage(u6.userId),
                onActivated = u6.onActivatedTile,
                buttons = if not u6.renderButtons then nil else u6.renderButtons(),
            }
        ))
    end

    local function v3() -- Line: 70; upvalues: u6 (val)
        if u6.renderContextualInfo then
            return (u6.renderContextualInfo())
        end

        return nil
    end

    local createElement = Roact.createElement
    local v4 = {
        BackgroundTransparency = 1,
        LayoutOrder = u6.layoutOrder,
        Size = UDim2.fromOffset(tileSize, 0),
    }
    local v5 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
        PlayerTileFrame = Roact.createElement(
            "Frame",
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(tileSize, tileSize),
            },
            {PlayerTile = v2()}
        ),
        NameTopPadding = if not u6.nameTopPadding then
            nil
        else
            Roact.createElement(
                "Frame",
                {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromOffset(0, u6.nameTopPadding),
                }
            ),
    }
    local createElement_5 = Roact.createElement
    local v6 = {LayoutOrder = 3}
    v6[Roact.Event.Activated] = u6.onActivatedContextual
    v6.AutomaticSize = Enum.AutomaticSize.XY
    v6.onStateChanged = u36
    v6.BackgroundTransparency = 1
    v5.UserInfo = createElement_5(
        Interactable,
        v6,
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            PlayerNameFrame = Roact.createElement(
                "Frame",
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                },
                {
                    PlayerName = (function() -- Line: 76; upvalues: u6 (val), Roact (upval), PlayerName (upval)
                        if u6.renderPlayerName then
                            return (u6.renderPlayerName())
                        end

                        return u6.userName
                            and Roact.createElement(
                                PlayerName,
                                {name = u6.userName, width = u6.tileSize}
                            )
                            or nil
                    end)(),
                }
            ),
            ContextualTopPadding = if not u6.contextualTopPadding then
                nil
            else
                Roact.createElement(
                    "Frame",
                    {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(0, u6.contextualTopPadding),
                    }
                ),
            ContextualInfoFrame = Roact.createElement(
                "Frame",
                {
                    LayoutOrder = 3,
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                },
                {
                    ContextualInfo = if not u6.renderContextualInfo then nil else u6.renderContextualInfo(),
                }
            ),
        }
    )

    return createElement("Frame", v4, v5)
end