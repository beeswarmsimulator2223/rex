-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Components.CarouselUserTile.CarouselUserTile
-- Decompile time: 10.66 ms

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local UIBlox = require(Parent.UIBlox)
local PlayerTile = UIBlox.App.Tile.PlayerTile
local Interactable = UIBlox.Core.Control.Interactable
local getStandardSizeAvatarHeadShotRbxthumb = require(Parent.UserLib).Utils.getStandardSizeAvatarHeadShotRbxthumb
local FFlagCarouselUserTileUseProfileFrameThumbnail = require(SocialCommon.Flags.FFlagCarouselUserTileUseProfileFrameThumbnail)
local PlayerName = require(script.Parent.PlayerName)
local Constants = require(script.Parent.Constants)

local function u40() -- Line: 16
end

local u41 = {
    tileSize = Constants.TILE_SIZE,
    nameTopPadding = Constants.NAME_TOP_PADDING,
    contextualTopPadding = Constants.CONTEXTUAL_TOP_PADDING,
}

return function(a1)
    -- Line: 51
    -- upvalues: Cryo (val), u41 (val), React (val), PlayerTile (val), getStandardSizeAvatarHeadShotRbxthumb (val)
    -- upvalues: FFlagCarouselUserTileUseProfileFrameThumbnail (val), PlayerName (val), Interactable (val), u40 (val)
    -- types: a1: table
    local v1
    local u6 = Cryo.Dictionary.join(u41, a1)
    local tileSize = u6.tileSize

    if not u6.renderPlayerTile then
        local createElement = React.createElement
        local v2 = {
            title = "",
            Selectable = true,
            tileSize = UDim2.fromOffset(u6.tileSize, u6.tileSize),
        }
        local headshotImageUrl = if not u6.headshotImageUrl then
            getStandardSizeAvatarHeadShotRbxthumb(u6.userId, FFlagCarouselUserTileUseProfileFrameThumbnail)
        else
            u6.headshotImageUrl
        v2.thumbnail = headshotImageUrl
        v2.onActivated = u6.onActivatedTile
        v2.buttons = if not u6.renderButtons then nil else u6.renderButtons()
        v2.buttonRef = u6.buttonRef
        v1 = createElement(PlayerTile, v2)
    else
        v1 = u6.renderPlayerTile()
    end

    local function v3() -- Line: 72; upvalues: u6 (val)
        if u6.renderContextualInfo then
            return (u6.renderContextualInfo())
        end

        return nil
    end

    local createElement_2 = React.createElement
    local v4 = {
        BackgroundTransparency = 1,
        LayoutOrder = u6.layoutOrder,
        Size = UDim2.new(0, tileSize, 1, 0),
    }
    local v5 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
        PlayerTileFrame = React.createElement(
            "Frame",
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(tileSize, tileSize),
            },
            {PlayerTile = v1}
        ),
        NameTopPadding = if not u6.nameTopPadding then
            nil
        else
            React.createElement(
                "Frame",
                {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromOffset(0, u6.nameTopPadding),
                }
            ),
    }
    local createElement_6 = React.createElement
    local v6 = {LayoutOrder = 3}
    v6[React.Event.Activated] = u6.onActivatedContextual
    v6.AutomaticSize = Enum.AutomaticSize.XY
    v6.onStateChanged = u40
    v6.BackgroundTransparency = 1
    v6.Selectable = false
    v5.UserInfo = createElement_6(
        Interactable,
        v6,
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            PlayerNameFrame = React.createElement(
                "Frame",
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                },
                {
                    PlayerName = (function() -- Line: 76; upvalues: u6 (val), React (upval), PlayerName (upval)
                        if u6.renderPlayerName then
                            return (u6.renderPlayerName())
                        end

                        return u6.userName
                            and React.createElement(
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
                React.createElement(
                    "Frame",
                    {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(0, u6.contextualTopPadding),
                    }
                ),
            ContextualInfoFrame = React.createElement(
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

    return createElement_2("Frame", v4, v5)
end