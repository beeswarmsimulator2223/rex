-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.ConversationList
-- Decompile time: 15.00 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local sortFriendsByCorrectedPresenceAndRank = require(CorePackages.Packages.LuaSocialLibrariesDeps).SocialLibraries.config({}).User.sortFriendsByCorrectedPresenceAndRank
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Modules = CoreGui.RobloxGui.Modules
local ShareGame = RobloxGui.Modules.Settings.Pages.ShareGame
local Theme = require(Modules.Settings.Theme)
local Constants = require(ShareGame.Constants)
local GameInviteEvents = require(CorePackages.Workspace.Packages.GameInvite).GameInviteEvents
local ConversationEntry = require(ShareGame.Components.ConversationEntry)
local InviteListEntry = require(ShareGame.Components.InviteListEntry)
local FriendsErrorPage = require(ShareGame.Components.FriendsErrorPage)
local InviteUserIdToPlaceId = require(ShareGame.Thunks.InviteUserIdToPlaceId)
local InviteUserIdToPlaceIdCustomized = require(ShareGame.Thunks.InviteUserIdToPlaceIdCustomized)
local NewInviteMenuExperimentManager = require(ShareGame.NewInviteMenuExperimentManager)
local LoadingFriendsPage = require(ShareGame.Components.LoadingFriendsPage)
local NoFriendsPage = require(ShareGame.Components.NoFriendsPage)
local PlayerSearchPredicate = require(CoreGui.RobloxGui.Modules.InGameMenu.Utility.PlayerSearchPredicate)
local GetFFlagAbuseReportAnalyticsHasLaunchData = require(Modules.Settings.Flags.GetFFlagAbuseReportAnalyticsHasLaunchData)
local GetFFlagEnableNewInviteMenu = require(Modules.Flags.GetFFlagEnableNewInviteMenu)
local GetFFlagEnableNewInviteSendEndpoint = require(Modules.Flags.GetFFlagEnableNewInviteSendEndpoint)
local UserModel = require(CorePackages.Workspace.Packages.UserLib).Models.UserModel
local httpRequest = require(Modules.Common.httpRequest)
local memoize = require(CorePackages.Workspace.Packages.AppCommonLib).memoize
local RetrievalStatus = require(CorePackages.Workspace.Packages.Http).Enum.RetrievalStatus
local GetFFlagInviteListRerank = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagInviteListRerank
local u156 = require(ShareGame.getTranslator)()
local u159 = Theme.font(Enum.Font.SourceSans)
local GRAY3 = Constants.Color.GRAY3
local u164 = Theme.textSize(19)
local u165 = {
    [UserModel.PresenceType.ONLINE] = 3,
    [UserModel.PresenceType.IN_GAME] = 2,
    [UserModel.PresenceType.IN_STUDIO] = 1,
    [UserModel.PresenceType.OFFLINE] = 0,
}
local u178 = {SORT_BY_FREQUENCY = 1, SORT_BY_PRESENCE_AND_FREQUENCY = 2}
local v1 = Roact.PureComponent:extend("ConversationList")
v1.defaultProps = {entryHeight = 62, entryPadding = 16}

function v1.init(a1) -- Line: 76; upvalues: Roact (val)
    a1.scrollingRef = Roact.createRef()

    function a1.inviteUser(a1_2) -- Line: 78; upvalues: a1 (val); types: a1_2: string
        return a1.props.inviteUser(a1_2, a1.props.analytics, a1.props.trigger, a1.props.inviteMessageId, a1.props.launchData)
    end
end

function v1.render(a1)
    -- Line: 89
    -- upvalues: Roact (val), GetFFlagEnableNewInviteSendEndpoint (val), GetFFlagEnableNewInviteMenu (val)
    -- upvalues: PlayerSearchPredicate (val), InviteListEntry (val), UserInputService (val), ConversationEntry (val)
    -- upvalues: RetrievalStatus (val), LoadingFriendsPage (val), NoFriendsPage (val), FriendsErrorPage (val)
    -- upvalues: u159 (val), u156 (val), GRAY3 (val), u164 (val)
    local v1, v2
    local analytics = a1.props.analytics
    local v3 = a1.props[Roact.Children] or {}
    local entryHeight = a1.props.entryHeight
    local entryPadding = a1.props.entryPadding
    local friends = a1.props.friends
    local friendsRetrievalStatus = a1.props.friendsRetrievalStatus
    local layoutOrder = a1.props.layoutOrder
    local size = a1.props.size
    local zIndex = a1.props.zIndex
    local topPadding = a1.props.topPadding
    local invites = a1.props.invites
    local inviteUser = a1.props.inviteUser
    local searchText = a1.props.searchText

    if GetFFlagEnableNewInviteSendEndpoint() then
        inviteUser = a1.inviteUser
    end

    local v4 = GetFFlagEnableNewInviteMenu()
    v3.RowListLayout = Roact.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, entryPadding),
        }
    )
    local v5 = 0
    local v6 = a1

    for i, v in ipairs(friends) do
        v1 = PlayerSearchPredicate(searchText, v.name, v.displayName)

        if not v4 then
            v2 = "User-" .. tostring(i)
            v3[v2] = (Roact.createElement(
                ConversationEntry,
                {
                    analytics = analytics,
                    visible = v1,
                    size = UDim2.new(1, 0, 0, entryHeight),
                    layoutOrder = i,
                    zIndex = zIndex,
                    title = v.displayName,
                    subtitle = "@" .. v.name,
                    presence = v.presence,
                    users = {v},
                    inviteUser = inviteUser,
                    inviteStatus = invites[v.id],
                }
            ))
        else
            v2 = "User-" .. tostring(i)
            v3[v2] = (Roact.createElement(
                InviteListEntry,
                {
                    analytics = analytics,
                    user = v,
                    visible = v1,
                    layoutOrder = i,
                    inviteUser = inviteUser,
                    inviteStatus = invites[v.id],
                    isFullRowActivatable = UserInputService.GamepadEnabled,
                    trigger = v6.props.trigger,
                    inviteMessageId = v6.props.inviteMessageId,
                    launchData = v6.props.launchData,
                }
            ))
        end

        if v1 then
            v5 = v5 + 1
        end
    end

    if #friends ~= 0 and friendsRetrievalStatus ~= RetrievalStatus.Fetching then
        if v5 == 0 then
            return Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    TextTransparency = 0.22,
                    LayoutOrder = layoutOrder,
                    Font = u159,
                    Size = UDim2.new(1, 0, 0, entryHeight),
                    Text = u156:FormatByKey("Feature.SettingsHub.Label.InviteSearchNoResults"),
                    TextColor3 = GRAY3,
                    TextSize = u164,
                    ZIndex = zIndex,
                    Position = UDim2.new(0, 0, 0, topPadding),
                }
            )
        end

        local createElement_3 = Roact.createElement
        local v7 = {
            BackgroundTransparency = 1,
            LayoutOrder = layoutOrder,
            Size = size,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 0, 0, topPadding),
        }
        local v8 = if not v4 then
            UDim2.new(0, 0, 0, v5 * (entryHeight + entryPadding))
        else
            UDim2.new()
        v7.CanvasSize = v8
        v7.AutomaticCanvasSize = if not v4 then nil else Enum.AutomaticSize.Y
        v7.ScrollBarThickness = 0
        v7.ZIndex = zIndex
        v7.Selectable = false
        v7[Roact.Ref] = v6.scrollingRef

        return createElement_3("ScrollingFrame", v7, v3)
    end

    local v9 = LoadingFriendsPage

    if friendsRetrievalStatus == RetrievalStatus.Done then
        v9 = NoFriendsPage
    elseif friendsRetrievalStatus == RetrievalStatus.Failed then
        v9 = FriendsErrorPage
    end

    return Roact.createElement(
        v9,
        {
            BorderSizePixel = 0,
            LayoutOrder = layoutOrder,
            Position = UDim2.new(0, 0, 0, topPadding),
            ZIndex = zIndex,
        }
    )
end

local function handleBinding(a1)
    -- Line: 211
    -- upvalues: GetFFlagEnableNewInviteMenu (val), UserInputService (val), GuiService (val)
    if GetFFlagEnableNewInviteMenu() and not UserInputService.GamepadEnabled then
        return
    end

    local v1 = a1.scrollingRef:getValue()

    if v1
        and v1:FindFirstAncestorOfClass("ScreenGui").Enabled
        and GuiService.SelectedCoreObject == nil then
        GuiService:AddSelectionParent("invitePrompt", v1)

        for i, v in ipairs(v1:GetChildren()) do
            if v:IsA("GuiObject") and v.LayoutOrder == 1 then
                GuiService.SelectedCoreObject = v
                return
            end
        end
    end
end

v1.didUpdate = handleBinding

if not GetFFlagEnableNewInviteSendEndpoint() then
    v1.didMount = handleBinding
else
    function v1.didMount(a1)
        -- Line: 237
        -- upvalues: Constants (val), GameInviteEvents (val), GetFFlagAbuseReportAnalyticsHasLaunchData (val)
        -- upvalues: handleBinding (val)
        if a1.props.analytics and a1.props.trigger == Constants.Triggers.GameMenu then
            local v1 = false

            if a1.props.launchData ~= nil then
                v1 = a1.props.launchData ~= ""
            end

            a1.props.analytics:sendEvent(
                a1.props.trigger,
                GameInviteEvents.ModalOpened,
                if not GetFFlagAbuseReportAnalyticsHasLaunchData() then nil else {isLaunchDataProvided = v1}
            )
        end

        handleBinding(a1)
    end
end

local u195 = memoize(function(a1) -- Line: 256; upvalues: u165 (val)
    local v1 = {}

    for k, v in pairs(a1) do
        if v.isFriend then
            v1[#v1 + 1] = v
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 258; upvalues: u165 (upval)
            local v1 = u165[a1.presence]
            local v2 = u165[a2.presence]

            if v1 == v2 then
                return (a1.name:lower()) < a2.name:lower()
            end

            return v2 < v1
        end
    )

    return v1
end)
local u199 = memoize(function(a1) -- Line: 280; upvalues: sortFriendsByCorrectedPresenceAndRank (val)
    local v1 = {}

    for k, v in pairs(a1) do
        if v.isFriend then
            v1[#v1 + 1] = v
        end
    end

    table.sort(v1, sortFriendsByCorrectedPresenceAndRank)

    return v1
end)
local u202 = memoize(function(a1) -- Line: 293
    local v1 = {}

    for k, v in pairs(a1) do
        if v.isFriend then
            v1[#v1 + 1] = v
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 295
            local v1 = tonumber(a1.friendFrequentRank) or 0
            local v2 = tonumber(a2.friendFrequentRank) or 0

            if v1 == v2 then
                return (a1.name:lower()) < a2.name:lower()
            end

            return v1 < v2
        end
    )

    return v1
end)

local function v2() -- Line: 317; upvalues: NewInviteMenuExperimentManager (val), u202 (val), u199 (val), u195 (val)
    local v1 = NewInviteMenuExperimentManager.default:getInviteListSortOrder() or 0

    if v1 == 1 then
        return u202
    end

    if v1 == 2 then
        return u199
    end

    return u195
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2)
        -- Line: 329
        -- upvalues: u195 (val), GetFFlagInviteListRerank (val), NewInviteMenuExperimentManager (val), u178 (val)
        -- upvalues: u202 (val), u199 (val), Players (val)
        local v1 = u195

        if GetFFlagInviteListRerank() then
            local v2 = NewInviteMenuExperimentManager.default:getInviteListSortOrder() or 0
            v1 = if v2 ~= u178.SORT_BY_FREQUENCY then
                if v2 ~= u178.SORT_BY_PRESENCE_AND_FREQUENCY then u195 else u199
            else
                u202
        end

        return {
            friends = v1(a1.Users),
            friendsRetrievalStatus = a1.Friends.retrievalStatus[tostring(Players.LocalPlayer.UserId)],
            invites = a1.Invites,
        }
    end,
    function(a1)
        -- Line: 341
        -- upvalues: httpRequest (val), HttpRbxApiService (val), GetFFlagEnableNewInviteSendEndpoint (val)
        -- upvalues: InviteUserIdToPlaceIdCustomized (val), InviteUserIdToPlaceId (val)
        return {
            inviteUser = function(a1_2, a2, a3, a4, a5)
                -- Line: 343
                -- upvalues: httpRequest (upval), HttpRbxApiService (upval), GetFFlagEnableNewInviteSendEndpoint (upval)
                -- upvalues: a1 (val), InviteUserIdToPlaceIdCustomized (upval), InviteUserIdToPlaceId (upval)
                -- types: a1_2: string, a3: string, a4: string?, a5: string?
                local v1 = httpRequest(HttpRbxApiService)
                local v2 = tostring(game.PlaceId)

                if GetFFlagEnableNewInviteSendEndpoint() then
                    return a1(InviteUserIdToPlaceIdCustomized(v1, a1_2, v2, a2, a3, a4, a5))
                end

                return a1(InviteUserIdToPlaceId(v1, a1_2, v2))
            end,
        }
    end
)(v1)