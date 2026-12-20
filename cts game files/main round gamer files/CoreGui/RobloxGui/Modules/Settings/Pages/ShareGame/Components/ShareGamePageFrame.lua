-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.ShareGamePageFrame
-- Decompile time: 7.26 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local RobloxGui = CoreGui:WaitForChild("RobloxGui", (1 / 0))
local Constants = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Constants
local Modules = CoreGui.RobloxGui.Modules
local ShareGame = Modules.Settings.Pages.ShareGame
local Promise = require(CorePackages.Packages.Promise)
local Utility = require(RobloxGui.Modules.Settings.Utility)
local GetFFlagEnableNewInviteMenu = require(Modules.Flags.GetFFlagEnableNewInviteMenu)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local RoactAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy).RoactAppPolicy
local httpRequest = require(Modules.Common.httpRequest)
local Header = require(ShareGame.Components.Header)
local ConversationList = require(ShareGame.Components.ConversationList)
local Constants_2 = require(ShareGame.Constants)
local ShareInviteLink = require(ShareGame.Components.ShareInviteLink)
local GetGameNameAndDescription = require(CorePackages.Workspace.Packages.GameDetailRodux).GetGameNameAndDescription
local BackButton = require(ShareGame.Components.BackButton)
local SetGameInfoCreated = require(ShareGame.Actions.SetGameInfoCreated)
local u100 = 10
local u101 = 44

if GetFFlagEnableNewInviteMenu() then
    u100 = 16
    u101 = 52
end

local v1 = Roact.PureComponent:extend("ShareGamePageFrame")
local ErrorToaster = require(ShareGame.Components.ErrorToaster)

function v1.init(a1) -- Line: 43
    a1.state = {}
end

function v1:shouldShowInviteLink(a2) -- Line: 49; upvalues: Constants (val), Utility (val)
    if self.props.experienceInviteShareLinkEnabled
        and self.state.serverType == Constants.STANDARD_SERVER
        and Utility:IsExperienceOlderThanOneWeek(a2) then
        return true
    end

    return false
end

function v1.didMount(a1) -- Line: 61; upvalues: Promise (val), RobloxReplicatedStorage (val)
    a1.props.fetchGameInfo()

    if a1.state.serverType == nil then
        (Promise.try(function() -- Line: 64; upvalues: RobloxReplicatedStorage (upval)
            return RobloxReplicatedStorage:WaitForChild("GetServerType", (1 / 0)):InvokeServer()
        end)):andThen(function(a1_2) -- Line: 67; upvalues: a1 (val)
            a1:setState({serverType = a1_2})
        end)
    end
end

function v1.render(a1)
    -- Line: 73
    -- upvalues: Constants_2 (val), BackButton (val), u101 (ref), Roact (val), CoreGui (val), ErrorToaster (val)
    -- upvalues: Header (val), ShareInviteLink (val), ConversationList (val), u100 (ref)
    local v1
    local analytics = a1.props.analytics
    local deviceLayout = a1.props.deviceLayout
    local zIndex = a1.props.zIndex
    local closePage = a1.props.closePage
    local searchAreaActive = a1.props.searchAreaActive
    local searchText = a1.props.searchText
    local v2 = Constants_2.LayoutSpecific[deviceLayout]
    local HEADER_HEIGHT = v2.HEADER_HEIGHT
    local Arrow = not (deviceLayout == Constants_2.DeviceLayout.DESKTOP)
        and BackButton.IconType.Arrow
        or BackButton.IconType.None
    local isVisible = a1.props.isVisible
    local v3 = a1:shouldShowInviteLink(a1.props.gameInfo)
    local v4 = 0
    local v5 = 0

    if v3 then
        v4 = v4 - u101
        v5 = 10
    end

    local createElement = Roact.createElement
    local v6 = {
        BackgroundTransparency = 1,
        AutoLocalize = false,
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        ZIndex = zIndex,
    }
    local v7 = {
        toasterPortal = Roact.createElement(
            Roact.Portal,
            {target = CoreGui},
            {Toaster = Roact.createElement(ErrorToaster)}
        ),
    }
    v7.Header = Roact.createElement(
        Header,
        {
            layoutOrder = 0,
            deviceLayout = deviceLayout,
            size = UDim2.new(1, 0, 0, HEADER_HEIGHT),
            position = UDim2.new(0, 0, 0, -HEADER_HEIGHT),
            zIndex = zIndex,
            closePage = closePage,
            searchAreaActive = searchAreaActive,
            toggleSearchIcon = not v1,
            iconType = Arrow,
            analytics = analytics,
        }
    )
    local v8 = v3
        and Roact.createElement(
            ShareInviteLink,
            {
                layoutOrder = 1,
                position = UDim2.new(0, 0, 0, v5),
                analytics = analytics,
                deviceLayout = deviceLayout,
                size = UDim2.new(1, 0, 0, u101),
                zIndex = zIndex,
            }
        )
        or nil
    v7.ShareInviteLink = v8
    local createElement_5 = Roact.createElement
    local v9 = {
        trigger = "GameMenu",
        analytics = analytics,
        size = UDim2.new(1, 0, 1, v2.EXTEND_BOTTOM_SIZE - u100 + v4),
    }
    v9.topPadding = v3 and u100 + u101 + v5 or u100
    v9.layoutOrder = if not v3 then 1 else 2
    v9.zIndex = zIndex
    v9.searchText = searchText
    v9.isVisible = isVisible
    v7.ConversationList = createElement_5(ConversationList, v9)

    return createElement("Frame", v6, v7)
end

v1 = RoactRodux.connect(
    function(a1) -- Line: 143
        return {gameInfo = a1.GameInfo}
    end,
    function(a1)
        -- Line: 147
        -- upvalues: httpRequest (val), HttpRbxApiService (val), GetGameNameAndDescription (val)
        -- upvalues: SetGameInfoCreated (val)
        return {
            fetchGameInfo = function()
                -- Line: 149
                -- upvalues: httpRequest (upval), HttpRbxApiService (upval), GetGameNameAndDescription (upval), a1 (val)
                -- upvalues: SetGameInfoCreated (upval)
                local v1 = httpRequest(HttpRbxApiService)
                ;(GetGameNameAndDescription(v1, game.GameId)):andThen(function(a1_2)
                    -- Line: 151
                    -- upvalues: a1 (upval), SetGameInfoCreated (upval)
                    a1(SetGameInfoCreated(a1_2.Created))
                end)
            end,
        }
    end
)(v1)

return (RoactAppPolicy.connect(function(a1) -- Line: 158
    return {experienceInviteShareLinkEnabled = a1.getExperienceInviteShareLinkEnabled()}
end)(v1))