-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.InviteListEntry
-- Decompile time: 6.64 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local Modules = game:GetService("CoreGui").RobloxGui.Modules
local ShareGame = Modules.Settings.Pages.ShareGame
local OpenTypeSupport = require(CorePackages.Packages.UIBlox).Utility.OpenTypeSupport
local Constants = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Constants
local Theme = require(Modules.Settings.Theme)
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local GameInviteEvents = require(CorePackages.Workspace.Packages.GameInvite).GameInviteEvents
local Constants_2 = require(ShareGame.Constants)
local PresenceUtil = require(ShareGame.PresenceUtil)
local SingleUserThumbnail = require(ShareGame.Components.SingleUserThumbnail)
local InviteButton = require(ShareGame.Components.InviteButton)
local InviteStatus = Constants_2.InviteStatus
local ThrottleFunctionCall = require(ShareGame.ThrottleFunctionCall)
local GetFFlagAbuseReportAnalyticsHasLaunchData = require(Modules.Settings.Flags.GetFFlagAbuseReportAnalyticsHasLaunchData)
local GetFFlagEnableNewInviteSendEndpoint = require(Modules.Flags.GetFFlagEnableNewInviteSendEndpoint)
local GetFFlagThrottleInviteSendEndpoint = require(Modules.Flags.GetFFlagThrottleInviteSendEndpoint)
local GetFIntThrottleInviteSendEndpointDelay = require(Modules.Flags.GetFIntThrottleInviteSendEndpointDelay)
local GetFFlagLuaAppEnableOpenTypeSupport = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagLuaAppEnableOpenTypeSupport
local u102 = Rect.new(10, 10, 10, 10)

return function(a1)
    -- Line: 64
    -- upvalues: React (val), InviteStatus (val), Players (val), GetFFlagEnableNewInviteSendEndpoint (val)
    -- upvalues: GameInviteEvents (val), GetFFlagAbuseReportAnalyticsHasLaunchData (val)
    -- upvalues: GetFFlagThrottleInviteSendEndpoint (val), ThrottleFunctionCall (val)
    -- upvalues: GetFIntThrottleInviteSendEndpointDelay (val), u102 (val), Theme (val), ReactRoblox (val)
    -- upvalues: SingleUserThumbnail (val), PresenceUtil (val), Constants (val), AppFonts (val)
    -- upvalues: GetFFlagLuaAppEnableOpenTypeSupport (val), OpenTypeSupport (val), InviteButton (val)
    -- types: a1: table
    local user = a1.user
    local useCallback = React.useCallback
    local v1 = {a1.inviteUser, a1.inviteStatus, a1.analytics, user}
    local v2 = useCallback(
        function()
            -- Line: 66
            -- upvalues: a1 (val), InviteStatus (upval), user (val), Players (upval)
            -- upvalues: GetFFlagEnableNewInviteSendEndpoint (upval), GameInviteEvents (upval)
            -- upvalues: GetFFlagAbuseReportAnalyticsHasLaunchData (upval)
            local inviteUser = a1.inviteUser
            local inviteStatus = a1.inviteStatus
            local analytics = a1.analytics

            if inviteStatus and inviteStatus ~= InviteStatus.Failed then
                return
            end

            local function v1(a1) -- Line: 74; upvalues: user (upval), Players (upval), analytics (val)
                if not a1 then
                    return
                end

                local v1 = {user.id}

                if Players.LocalPlayer and a1 then
                    analytics:onActivatedInviteSent(Players.LocalPlayer.UserId, a1.conversationId, v1)
                end
            end

            if not GetFFlagEnableNewInviteSendEndpoint() then
                inviteUser(user.id):andThen(
                    v1,
                    function() -- Line: 100
                    end
                )
                return
            end

            local v2 = false

            if a1.launchData ~= nil then
                v2 = a1.launchData ~= ""
            end

            analytics:sendEvent(
                a1.trigger,
                GameInviteEvents.SendInvite,
                {
                    recipient = user.id,
                    isLaunchDataProvided = if not GetFFlagAbuseReportAnalyticsHasLaunchData() then nil else v2,
                }
            )

            ;(inviteUser(user.id, analytics, a1.trigger, a1.inviteMessageId, a1.launchData)):andThen(
                v1,
                function() -- Line: 97
                end
            )
        end,
        v1
    )

    if GetFFlagThrottleInviteSendEndpoint() then
        v2 = React.useCallback(
            ThrottleFunctionCall(GetFIntThrottleInviteSendEndpointDelay(), v2),
            {v2}
        )
    end

    if not a1.visible then
        return
    end

    local createElement = React.createElement
    local v3 = {
        Size = UDim2.new(1, 0, 0, 60),
        ScaleType = Enum.ScaleType.Stretch,
        SliceCenter = u102,
        BackgroundColor3 = Theme.color("PlayerRowFrame"),
        BackgroundTransparency = Theme.transparency("PlayerRowFrame", 1),
        ImageTransparency = 0.85,
        LayoutOrder = a1.layoutOrder,
    }
    local Activated = ReactRoblox.Event.Activated
    v3[Activated] = if not a1.isFullRowActivatable then nil else v2

    return createElement(
        "ImageButton",
        v3,
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = Theme.MenuContainerCornerRadius}
            ),
            Padding = React.createElement(
                "UIPadding",
                {PaddingRight = UDim.new(0, 16), PaddingLeft = UDim.new(0, 8)}
            ),
            Thumbnail = React.createElement(
                SingleUserThumbnail,
                {
                    user = user,
                    size = UDim2.new(0, 44, 0, 44),
                    position = UDim2.new(0, 0, 0.5, 0),
                    anchorPoint = Vector2.new(0, 0.5),
                }
            ),
            UserInfo = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    ClipsDescendants = true,
                    Position = UDim2.new(0, 44, 0, 0),
                    Size = UDim2.new(1, -118, 1, 0),
                },
                {
                    Padding = React.createElement(
                        "UIPadding",
                        {PaddingLeft = UDim.new(0, 8)}
                    ),
                    ListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            Padding = UDim.new(0, 4),
                        }
                    ),
                    DisplayNameWrapper = React.createElement(
                        "Frame",
                        {BackgroundTransparency = 1, Size = UDim2.new(0, 0, 0, 16)},
                        {
                            PresenceIconLayout = React.createElement(
                                "UIListLayout",
                                {
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    Padding = UDim.new(0, 4),
                                }
                            ),
                            Icon = PresenceUtil.GetIcon(user.presence),
                            DisplayName = React.createElement(
                                "TextLabel",
                                {
                                    TextSize = 16,
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 2,
                                    Size = UDim2.new(0, 0, 0, 16),
                                    Text = user.displayName,
                                    TextColor3 = Constants.COLORS.WHITE,
                                    Font = AppFonts.default:getMedium(),
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                }
                            ),
                        }
                    ),
                    Username = React.createElement(
                        "TextLabel",
                        {
                            TextSize = 16,
                            BackgroundTransparency = 1,
                            Size = UDim2.new(0, 0, 0, 16),
                            Text = "@" .. user.name,
                            TextColor3 = Constants.COLORS.PUMICE,
                            Font = AppFonts.default:getDefault(),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            OpenTypeFeatures = if not GetFFlagLuaAppEnableOpenTypeSupport() then
                                nil
                            else
                                OpenTypeSupport:getUserNameStylisticAlternative(),
                        }
                    ),
                }
            ),
            InviteButton = React.createElement(
                InviteButton,
                {
                    size = UDim2.new(0, 66, 0, 36),
                    position = UDim2.new(1, 0, 0.5, 0),
                    anchorPoint = Vector2.new(1, 0.5),
                    onInvite = v2,
                    inviteStatus = a1.inviteStatus,
                }
            ),
        }
    )
end