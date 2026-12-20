-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.ShareInviteLink
-- Decompile time: 6.94 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local UserInputService = game:GetService("UserInputService")
local default = require(CorePackages.Workspace.Packages.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local ShareGame = RobloxGui.Modules.Settings.Pages.ShareGame
local ReducerDependencies = require(CorePackages.Workspace.Packages.NotificationsCommon).ReducerDependencies
local Constants = require(ShareGame.Constants)
local ShareButton = require(ShareGame.Components.ShareButton)
local u55 = require(ShareGame.getTranslator)()
local ShareInviteLinkMapDispatchToProps = require(ShareGame.Components.ShareInviteLinkMapDispatchToProps)
local ShareInviteLinkMapStateToProps = require(ShareGame.Components.ShareInviteLinkMapStateToProps)
local ShareLinksRodux = ReducerDependencies.ShareLinksRodux
local NetworkStatus = ReducerDependencies.RoduxNetworking.Enum.NetworkStatus
local Theme = require(RobloxGui.Modules.Settings.Theme)
local GetFFlagEnableNewInviteMenu = require(RobloxGui.Modules.Flags.GetFFlagEnableNewInviteMenu)
local v1 = Roact.PureComponent:extend("ShareInviteLink")
local u88 = 12
local u89 = 8
local u90 = 69

if GetFFlagEnableNewInviteMenu() then
    u88 = 16
    u89 = 12
    u90 = 66
end

local u95 = Color3.fromRGB(79, 84, 95)
local u100 = u55:FormatByKey("Feature.SocialShare.Action.Share")
local u104 = u55:FormatByKey("Feature.SocialShare.Label.Copied")
local Platform = UserInputService:GetPlatform()
local v2 = {externalContentSharingProtocol = default}
local v3 = true

if Platform ~= Enum.Platform.Windows then
    v3 = true

    if Platform ~= Enum.Platform.OSX then
        v3 = Platform == Enum.Platform.UWP
    end
end

v2.isDesktopClient = v3
v1.defaultProps = v2

function v1.init(a1) -- Line: 66
    a1.state = {showCopiedText = false}

    function a1.displayShareSheet(a1_2) -- Line: 71; upvalues: a1 (val); types: a1_2: table
        local props = a1.props

        if props.externalContentSharingProtocol then
            props.externalContentSharingProtocol:shareUrl({context = "V1Menu", url = a1_2.shortUrl})

            if props.isDesktopClient then
                a1:setState({showCopiedText = true})

                task.delay(
                    1,
                    function() -- Line: 82; upvalues: a1 (upval)
                        a1:setState({showCopiedText = false})
                    end
                )
            end
        end
    end
end

function v1.didUpdate(a1, a2) -- Line: 90; upvalues: ShareLinksRodux (val)
    local props = a1.props

    if a2.shareInviteLink == nil and a1.props.shareInviteLink ~= nil then
        a1.props.analytics:linkGenerated({
            linkType = ShareLinksRodux.Enums.LinkType.ExperienceInvite.rawValue(),
            linkId = a1.props.shareInviteLink.linkId,
        })

        a1.displayShareSheet(props.shareInviteLink)
    end
end

function v1.render(a1)
    -- Line: 103
    -- upvalues: Constants (val), Roact (val), Theme (val), u95 (val), u88 (ref), u89 (ref), u55 (val), u90 (ref)
    -- upvalues: ShareButton (val), u104 (val), u100 (val), NetworkStatus (val)
    local size = a1.props.size
    local layoutOrder = a1.props.layoutOrder
    local deviceLayout = a1.props.deviceLayout
    local zIndex = a1.props.zIndex
    local v1 = Constants.LayoutSpecific[deviceLayout]
    local createElement = Roact.createElement
    local v2 = {
        BorderSizePixel = 0,
        Size = size,
        Position = a1.props.position,
        LayoutOrder = layoutOrder,
        BackgroundColor3 = Theme.color("PlayerRowFrame", u95),
        BackgroundTransparency = Theme.transparency("PlayerRowFrame", 0),
        ZIndex = zIndex,
    }
    local v3 = {
        Corner = Roact.createElement(
            "UICorner",
            {CornerRadius = Theme.MenuContainerCornerRadius}
        ),
        UIPadding = Roact.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, u88),
                PaddingRight = UDim.new(0, u88),
                PaddingTop = UDim.new(0, u89),
                PaddingBottom = UDim.new(0, u89),
            }
        ),
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
        Title = Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 0,
                TextXAlignment = Enum.TextXAlignment.Left,
                Text = u55:FormatByKey("Feature.SocialShare.Label.ShareServerLink"),
                Size = UDim2.new(1, -u90, 1, 0),
                TextSize = Theme.textSize(v1.PAGE_TITLE_TEXT_SIZE, "ShareLinkTitle"),
                TextColor3 = Constants.Color.WHITE,
                Font = Theme.font(Enum.Font.SourceSansSemibold, "Semibold"),
            }
        ),
    }
    local createElement_6 = Roact.createElement
    local v4 = {
        layoutOrder = 1,
        size = UDim2.new(0, u90, 1, 0),
        onShare = function() -- Line: 110; upvalues: a1 (val)
            local props = a1.props
            a1.props.analytics:onShareButtonClick()

            if a1.props.shareInviteLink == nil then
                a1.props.fetchShareInviteLink()
                return
            end

            a1.displayShareSheet(props.shareInviteLink)
        end,
        text = if not a1.state.showCopiedText then u100 else u104,
    }
    local v5 = false

    if a1.props.fetchShareInviteLinkNetworkStatus ~= NetworkStatus.Fetching then
        v5 = not a1.state.showCopiedText
    end

    v4.isEnabled = v5
    v3.ShareButton = createElement_6(ShareButton, v4)

    return createElement("Frame", v2, v3)
end

return (RoactRodux.connect(ShareInviteLinkMapStateToProps, ShareInviteLinkMapDispatchToProps)(v1))