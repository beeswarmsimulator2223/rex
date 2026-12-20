-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.ConversationEntry
-- Decompile time: 4.95 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Modules = game:GetService("CoreGui").RobloxGui.Modules
local Roact = require(CorePackages.Packages.Roact)
local Theme = require(Modules.Settings.Theme)
local ShareGame = Modules.Settings.Pages.ShareGame
local ConversationDetails = require(ShareGame.Components.ConversationDetails)
local ConversationThumbnail = require(ShareGame.Components.ConversationThumbnail)
local EventStream = require(CorePackages.Workspace.Packages.Analytics).AnalyticsReporters.EventStream
local InviteButton = require(ShareGame.Components.InviteButton)
local InviteStatus = (require(ShareGame.Constants)).InviteStatus
local v1 = Roact.PureComponent:extend("ConversationEntry")

function v1.init(a1)
    -- Line: 30
    -- upvalues: EventStream (val), RbxAnalyticsService (val), InviteStatus (val), Players (val)
    a1.eventStream = EventStream.new(RbxAnalyticsService)

    function a1.onInvite() -- Line: 33; upvalues: a1 (val), InviteStatus (upval), Players (upval)
        local inviteStatus = a1.props.inviteStatus

        if inviteStatus and inviteStatus ~= InviteStatus.Failed then
            return
        end

        local analytics = a1.props.analytics
        local users = a1.props.users
        local inviteUser = a1.props.inviteUser

        if #users == 1 then
            inviteUser(users[1].id):andThen(
                function(a1) -- Line: 45; upvalues: users (val), Players (upval), analytics (val)
                    if not a1 then
                        return
                    end

                    local v1 = {}

                    for k, v in pairs(users) do
                        table.insert(v1, v.id)
                    end

                    analytics:onActivatedInviteSent(Players.LocalPlayer.UserId, a1.conversationId, v1)
                end,
                function() -- Line: 60
                end
            )
        end
    end
end

function v1.render(a1)
    -- Line: 66
    -- upvalues: Roact (val), Theme (val), ConversationThumbnail (val), ConversationDetails (val), InviteButton (val)
    local visible = a1.props.visible
    local layoutOrder = a1.props.layoutOrder
    local zIndex = a1.props.zIndex
    local size = a1.props.size
    local subtitle = a1.props.subtitle
    local title = a1.props.title
    local users = a1.props.users
    local inviteStatus = a1.props.inviteStatus
    local presence = a1.props.presence
    local createElement = Roact.createElement
    local v1 = {
        Visible = visible,
        Selectable = true,
        BackgroundColor3 = Theme.color("PlayerRowFrame"),
        BackgroundTransparency = Theme.transparency("PlayerRowFrame", 1),
        ImageTransparency = 0,
        ScaleType = Enum.ScaleType.Stretch,
        SliceCenter = Rect.new(),
        Size = size,
        LayoutOrder = layoutOrder,
        ZIndex = zIndex,
    }
    v1[Roact.Event.Activated] = a1.onInvite

    return createElement(
        "ImageButton",
        v1,
        {
            UICorner = Roact.createElement(
                "UICorner",
                {CornerRadius = Theme.MenuContainerCornerRadius}
            ) or nil,
            UIPadding = Roact.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, 12),
                    PaddingRight = UDim.new(0, 12),
                    PaddingTop = UDim.new(0, 12),
                    PaddingBottom = UDim.new(0, 12),
                }
            ),
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 12),
                }
            ),
            Thumbnail = Roact.createElement(
                ConversationThumbnail,
                {
                    layoutOrder = 0,
                    users = users,
                    size = UDim2.new(0, 32, 0, 32),
                    zIndex = zIndex,
                }
            ),
            Details = Roact.createElement(
                ConversationDetails,
                {
                    layoutOrder = 1,
                    title = title,
                    subtitle = subtitle,
                    presence = presence,
                    size = UDim2.new(1, -125, 1, 0),
                    zIndex = zIndex,
                }
            ),
            InviteButton = Roact.createElement(
                InviteButton,
                {
                    layoutOrder = 2,
                    size = UDim2.new(0, 69, 1, 0),
                    zIndex = zIndex,
                    onInvite = a1.onInvite,
                    inviteStatus = inviteStatus,
                }
            ),
        }
    )
end

return v1