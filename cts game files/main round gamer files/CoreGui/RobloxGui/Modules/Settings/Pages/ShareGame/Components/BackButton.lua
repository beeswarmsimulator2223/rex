-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.BackButton
-- Decompile time: 3.30 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local ShareGame = RobloxGui.Modules.Settings.Pages.ShareGame
local RectangleButton = require(ShareGame.Components.RectangleButton)
local IconButton = require(ShareGame.Components.IconButton)
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(ShareGame.Constants)
local ShareGameIcons = require(RobloxGui.Modules.Settings.Pages.ShareGame.Spritesheets.ShareGameIcons)
local Theme = require(RobloxGui.Modules.Settings.Theme)
local u50 = require(ShareGame.getTranslator)()
local u55 = Roact.PureComponent:extend("BackButton")
u55.IconType = {Arrow = "Arrow", Cross = "Cross", None = "None"}
u55.defaultProps = {iconType = u55.IconType.None}
local u60 = {[u55.IconType.Arrow] = "back", [u55.IconType.Cross] = "cross"}

local function u67(a1) -- Line: 36; upvalues: u60 (val), ShareGameIcons (val), Roact (val), IconButton (val)
    local iconType = a1.iconType
    local visible = a1.visible
    local anchorPoint = a1.anchorPoint
    local position = a1.position
    local size = a1.size
    local zIndex = a1.zIndex
    local onClick = a1.onClick
    local v1 = u60[iconType]

    if v1 then
        return Roact.createElement(
            IconButton,
            {
                visible = visible,
                anchorPoint = anchorPoint,
                position = position,
                size = size,
                zIndex = zIndex,
                onClick = onClick,
                iconHorizontalAlignment = Enum.HorizontalAlignment.Left,
                iconSpritePath = ShareGameIcons:GetImagePath(),
                iconSpriteFrame = ShareGameIcons:GetFrame(v1),
            }
        )
    end
end

function u55.render(a1)
    -- Line: 65
    -- upvalues: u55 (val), Roact (val), RectangleButton (val), u50 (val), Theme (val), Constants (val), u67 (val)
    local iconType = a1.props.iconType
    local zIndex = a1.props.zIndex

    if iconType == u55.IconType.None then
        return Roact.createElement(
            RectangleButton,
            a1.props,
            {
                TextLabel = Roact.createElement(
                    "TextLabel",
                    {
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Text = u50:FormatByKey("Feature.SettingsHub.Action.InviteFriendsBack"),
                        TextSize = Theme.textSize(24, "BackButton"),
                        TextColor3 = Constants.Color.WHITE,
                        Font = Theme.font(Enum.Font.SourceSansSemibold, "BackButton"),
                        ZIndex = zIndex,
                    }
                ),
            }
        )
    end

    return u67(a1.props)
end

return u55