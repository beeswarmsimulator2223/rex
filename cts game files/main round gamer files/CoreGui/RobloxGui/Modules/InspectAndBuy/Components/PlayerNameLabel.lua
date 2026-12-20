-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.PlayerNameLabel
-- Decompile time: 2.47 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local Parent = script.Parent.Parent
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local Colors = require(Parent.Colors)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local VerifiedBadges = require(CorePackages.Workspace.Packages.VerifiedBadges)
local UserLib = require(CorePackages.Workspace.Packages.UserLib)
local InspectAndBuyContext = require(Parent.Components.InspectAndBuyContext)
local v1 = Roact.PureComponent:extend("PlayerNameLabel")
local verified = VerifiedBadges.emoji.verified

function v1.render(a1)
    -- Line: 21
    -- upvalues: Players (val), UserLib (val), RobloxTranslator (val), verified (val), Roact (val)
    -- upvalues: InspectAndBuyContext (val), Colors (val), AppFonts (val)
    local locale = a1.props.locale
    local view = a1.props.view
    local playerName = a1.props.playerName
    local v1 = tonumber(a1.props.playerId)
    local PlayerByUserId = v1 and Players:GetPlayerByUserId(v1)
    local v2 = if not PlayerByUserId then false else UserLib.Utils.isPlayerVerified(PlayerByUserId)
    local u47 = if playerName == "" then
        ""
    else
        if not v2 then
            RobloxTranslator:FormatByKeyForLocale(
                "InGame.InspectMenu.Label.Avatar",
                locale,
                {PLAYER_NAME = playerName}
            )
        else
            RobloxTranslator:FormatByKeyForLocale(
                "InGame.InspectMenu.Label.VerifiedAvatar",
                locale,
                {PLAYER_NAME = playerName, VERIFIED_BADGE = verified}
            )

    return (Roact.createElement(
        InspectAndBuyContext.Consumer,
        {
            render = function(a1) -- Line: 43; upvalues: view (val), Roact (upval), Colors (upval), u47 (ref), AppFonts (upval)
                local v1 = a1[view]
                return Roact.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        TextScaled = true,
                        TextSize = 36,
                        LayoutOrder = 2,
                        Size = UDim2.new(1, -(v1.AvatarHeadShotSize + v1.BorderPaddingSize * 2 + 10), 0, v1.TopSizeY),
                        TextColor3 = Colors.White,
                        Text = u47,
                        Font = AppFonts.default:getBlack(),
                        TextXAlignment = Enum.TextXAlignment.Left,
                    },
                    {
                        TextSizeConstraint = Roact.createElement(
                            "UITextSizeConstraint",
                            {MaxTextSize = 36}
                        ),
                    }
                )
            end,
        }
    ))
end

return RoactRodux.UNSTABLE_connect2(function(a1, a2) -- Line: 66
    return {
        view = a1.view,
        playerName = a1.playerName,
        playerId = a1.playerId,
        locale = a1.locale,
    }
end)(v1)