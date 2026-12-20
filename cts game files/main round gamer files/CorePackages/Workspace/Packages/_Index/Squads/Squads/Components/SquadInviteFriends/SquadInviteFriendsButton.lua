-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadInviteFriends.SquadInviteFriendsButton
-- Decompile time: 8.66 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local Cryo = require(Parent.Cryo)
local FriendsMenu = require(Parent.FriendsMenu)
local SquadExternalContractProvider = require(Parent.SquadsCore.SquadExternalContractProvider)
local UIBlox = require(Parent.UIBlox)
local UserModel = require(Parent.UserLib).Models.UserModel
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local dependencies = require(Squads.dependencies)
local useIsInviteButtonDisabled = require(Squads.Hooks.useIsInviteButtonDisabled)
local React = dependencies.React
local useLocalization = dependencies.Hooks.useLocalization
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local FriendsListContext = FriendsMenu.FriendsListContext
local InviteCallbackContext = FriendsMenu.InviteCallbackContext
local SelectedUsersContext = FriendsMenu.SelectedUsersContext
local FFlagEnablePartyQuickStartButton = require(Parent.SharedFlags).FFlagEnablePartyQuickStartButton
local encodeUserIds = require(Parent.SquadsCore.encodeUserIds)
local SquadExternalContractContext = SquadExternalContractProvider.SquadExternalContractContext
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadRootViewType = (require(Parent.SquadsCore.Enums)).SquadRootViewType
local u65 = {
    [UserModel.PresenceType.OFFLINE] = 0,
    [UserModel.PresenceType.ONLINE] = 1,
    [UserModel.PresenceType.IN_GAME] = 2,
    [UserModel.PresenceType.IN_STUDIO] = 3,
}

local function getFFlagRenameFriendsToConnectionsPartyLobby() -- Line: 46; upvalues: UniversalAppPolicy (val)
    return UniversalAppPolicy.getAppFeaturePolicies().getRenameFriendsToConnections()
end

return function(a1)
    -- Line: 50
    -- upvalues: React (val), SelectedUsersContext (val), InviteCallbackContext (val), FriendsListContext (val)
    -- upvalues: SquadExternalContractContext (val), useIsInviteButtonDisabled (val), useLocalization (val)
    -- upvalues: FFlagEnablePartyQuickStartButton (val), UserModel (val), u65 (val), Cryo (val), encodeUserIds (val)
    -- upvalues: EventNames (val), SquadRootViewType (val), Button (val), ButtonType (val), UniversalAppPolicy (val)
    -- types: a1: table
    local v1, v2
    local u4 = React.useContext(SelectedUsersContext)
    local u8 = React.useContext(InviteCallbackContext)
    local u12 = React.useContext(FriendsListContext)
    local u16 = React.useContext(SquadExternalContractContext)
    local v3 = useIsInviteButtonDisabled(
        u4.selectedFriendsSize,
        u4.selectedFriends or {},
        u4.preselectedUsers or {}
    )
    local v4 = useLocalization({
        addFriendsText = "Feature.Chat.Label.AddFriends",
        addConnectionsText = "CommonUI.Features.Label.AddConnections",
    })

    if not FFlagEnablePartyQuickStartButton then
        local useCallback_5 = React.useCallback
        v1 = {u8.inviteMultiFriends, u4.selectedFriends}
        v2 = useCallback_5(
            function() -- Line: 174; upvalues: u8 (val), u4 (val)
                u8.inviteMultiFriends(u4.selectedFriends)
            end,
            v1
        )
    else
        local u41 = u16.useSquadRootView()
        local u45 = React.useRef({})
        local useCallback = React.useCallback
        local v5 = {u12.isFetchingFriends, u12.friends}
        local u54 = useCallback(
            function() -- Line: 77; upvalues: u12 (val), UserModel (upval), u65 (upval)
                if u12.isFetchingFriends then
                    return {}, {}
                end

                local v1 = {}
                local v2 = {}

                for k, v in pairs(u12.friends) do
                    if v.presence ~= UserModel.PresenceType.OFFLINE then
                        table.insert(v1, (tonumber(v.id)))
                        table.insert(v2, u65[v.presence])
                    end
                end

                return v1, v2
            end,
            v5
        )
        local useCallback_2 = React.useCallback
        local v6 = {u4.selectedFriends, u12.friends}
        local u62 = useCallback_2(
            function() -- Line: 94; upvalues: u4 (val), u12 (val), u65 (upval)
                local v1 = {}
                local v2 = {}
                local v3 = {}

                for k, v in pairs(u4.selectedFriends) do
                    v3[k] = true
                end

                for i, i2 in ipairs(u12.friends) do
                    if v3[i2.id] then
                        table.insert(v1, (tonumber(i2.id)))
                        table.insert(v2, u65[i2.presence])
                    end
                end

                return v1, v2
            end,
            v6
        )
        local v7 = {u54, u62}

        React.useEffect(
            function() -- Line: 113; upvalues: u54 (val), u62 (val), u45 (val)
                local v1, v2 = u54()
                local v3, v4 = u62()
                u45.current = {
                    onlineFriendsIds = v1,
                    onlineFriendsPresence = v2,
                    selectedFriendsIds = v3,
                    selectedFriendsPresence = v4,
                    numActiveFriends = #v1,
                    numSelectedFriends = #v3,
                }
            end,
            v7
        )

        local useCallback_3 = React.useCallback
        v7 = {u16.squadLocation, u16.fireSquadAnalytics, a1.analyticsInfo}
        local u79 = useCallback_3(
            function(a1_2)
                -- Line: 127
                -- upvalues: u45 (val), Cryo (upval), a1 (val), u16 (val), encodeUserIds (upval), EventNames (upval)
                local current = u45.current
                local v1 = Cryo.Dictionary.join(
                    a1.analyticsInfo,
                    {
                        actionLocation = u16.squadLocation,
                        actionType = a1_2,
                        activeFriendsUserIds = encodeUserIds(current.onlineFriendsIds),
                        activeFriendsPresences = encodeUserIds(current.onlineFriendsPresence),
                        selectedFriendsUserIds = encodeUserIds(current.selectedFriendsIds),
                        selectedFriendsPresences = encodeUserIds(current.selectedFriendsPresence),
                        numActiveFriends = current.numActiveFriends,
                        numSelectedFriends = current.numSelectedFriends,
                        clientTimeStamp = os.time(),
                    }
                )

                u16.fireSquadAnalytics(EventNames.MultiInviteMenuActionStatus, v1)
            end,
            v7
        )

        React.useEffect(
            function() -- Line: 146; upvalues: a1 (val), u79 (val)
                return function() -- Line: 147; upvalues: a1 (upval), u79 (upval)
                    if not a1.partyStartedRef.current then
                        u79("leave_page")
                        return
                    end

                    u79("multi_invite_attempted")
                end
            end,
            {}
        )

        local v8 = {u41, u79}
        React.useEffect(
            function() -- Line: 158; upvalues: u41 (val), SquadRootViewType (upval), u79 (val)
                if u41 == SquadRootViewType.None then
                    u79("leave_page")
                end
            end,
            v8
        )

        local useCallback_4 = React.useCallback
        v8 = {u79, u8.inviteMultiFriends, u4.selectedFriends}
        v2 = useCallback_4(
            function() -- Line: 165; upvalues: u79 (val), u8 (val), u4 (val)
                u79("multi_invite_button_clicked")
                u8.inviteMultiFriends(u4.selectedFriends)
            end,
            v8
        )
    end

    local createElement = React.createElement
    v1 = {
        onActivated = v2,
        buttonTextOverride = {TextWrapped = false},
        buttonType = ButtonType.PrimarySystem,
        size = UDim2.new(1, 0, 0, 36),
    }
    local buttonText = if not FFlagEnablePartyQuickStartButton then
        if not UniversalAppPolicy.getAppFeaturePolicies().getRenameFriendsToConnections() then
            v4.addFriendsText
        else
            v4.addConnectionsText
    else
        a1.buttonText
    v1.text = buttonText
    v1.isDisabled = v3

    return createElement(Button, v1)
end