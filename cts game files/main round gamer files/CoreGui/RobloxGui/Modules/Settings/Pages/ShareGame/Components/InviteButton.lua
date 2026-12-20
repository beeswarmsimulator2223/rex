-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.InviteButton
-- Decompile time: 3.06 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Roact = require(CorePackages.Packages.Roact)
local ShareGame = RobloxGui.Modules.Settings.Pages.ShareGame
local Immutable = require(CorePackages.Workspace.Packages.AppCommonLib).Immutable
local Constants = require(ShareGame.Constants)
local RectangleButton = require(ShareGame.Components.RectangleButton)
local Theme = require(RobloxGui.Modules.Settings.Theme)
local u43 = Theme.font(Enum.Font.SourceSansSemibold, "Semibold")
local u46 = Theme.textSize(19)
local InviteStatus = Constants.InviteStatus
local u48 = {
    [InviteStatus.Success] = "Feature.SettingsHub.Label.Invited",
    [InviteStatus.Moderated] = "Feature.SettingsHub.Label.Moderated",
    [InviteStatus.Pending] = "Feature.SettingsHub.Label.Sending",
}
local u59 = require(ShareGame.getTranslator)()
local v1 = Roact.PureComponent:extend("InviteButton")

function v1.render(a1)
    -- Line: 30
    -- upvalues: InviteStatus (val), Immutable (val), Roact (val), RectangleButton (val), u43 (val), u59 (val)
    -- upvalues: u46 (val), Constants (val), u48 (val)
    local anchorPoint = a1.props.anchorPoint
    local position = a1.props.position
    local size = a1.props.size
    local layoutOrder = a1.props.layoutOrder
    local zIndex = a1.props.zIndex
    local onInvite = a1.props.onInvite
    local inviteStatus = a1.props.inviteStatus

    if inviteStatus and inviteStatus ~= InviteStatus.Failed then
        return Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                AnchorPoint = anchorPoint,
                Position = position,
                Size = size,
                Font = u43,
                Text = u59:FormatByKey(u48[inviteStatus] or "Feature.SettingsHub.Label.Moderated"),
                TextSize = u46,
                TextColor3 = Constants.Color.WHITE,
                TextXAlignment = Enum.TextXAlignment.Center,
                LayoutOrder = layoutOrder,
                ZIndex = zIndex,
            }
        )
    end

    return Roact.createElement(
        RectangleButton,
        Immutable.Set(
            a1.props,
            "onClick",
            function() -- Line: 41; upvalues: onInvite (val)
                onInvite()
            end
        ),
        {
            InviteText = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Font = u43,
                    Text = u59:FormatByKey("Feature.SettingsHub.Action.InviteFriend"),
                    TextSize = u46,
                    TextColor3 = Constants.Color.WHITE,
                    ZIndex = zIndex,
                }
            ),
        }
    )
end

return v1