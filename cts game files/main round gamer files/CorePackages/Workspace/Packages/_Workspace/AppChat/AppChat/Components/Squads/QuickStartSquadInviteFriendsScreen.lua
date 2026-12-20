-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Squads.QuickStartSquadInviteFriendsScreen
-- Decompile time: 4.53 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local resetForSquadLobbyForCompactMode = require(AppChat.Utils.resetForSquadLobbyForCompactMode)
local resetForSquadLobbyForWideMode = require(AppChat.Utils.resetForSquadLobbyForWideMode)
local ArgCheck = require(Parent.ArgCheck)
local React = require(Parent.React)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local EnumScreens = require(AppChat.EnumScreens)
local NavProps = (require(AppChat.Constants)).NavProps
local QuickStartSquadInviteFriendsContainer = require(Parent.Squads.QuickStartSquadInviteFriendsContainer)
local v1 = React.PureComponent:extend("QuickStartSquadInviteFriendsScreen")

function v1.navigationOptions(a1) -- Line: 19
    return {backButtonEnabled = true}
end

function v1.init(a1)
    -- Line: 25
    -- upvalues: NavProps (val), GetTopBarStore (val), EnumScreens (val), resetForSquadLobbyForWideMode (val)
    -- upvalues: resetForSquadLobbyForCompactMode (val)
    a1.wideMode = a1.props.navigation.getScreenProps(NavProps.WIDE_MODE, false)
    ;(GetTopBarStore(false)).setScreenTopBar(
        EnumScreens.QuickStartSquadInviteFriends,
        {
            backButtonEnabled = true,
            systemButtonText = "Feature.Squads.Action.Start",
            headerText = {raw = "Feature.Squads.Action.Party", shouldLocalize = true},
        }
    )

    function a1.navigateIntoSquadLobby(a1_2)
        -- Line: 37
        -- upvalues: a1 (val), NavProps (upval), resetForSquadLobbyForWideMode (upval)
        -- upvalues: resetForSquadLobbyForCompactMode (upval)
        local v1 = a1.props.navigation.getScreenProps(NavProps.WIDE_MODE, false)
        local v2 = a1.props.navigation.getParam("partyAttemptId", nil)

        if v1 then
            resetForSquadLobbyForWideMode(
                a1.props.navigation,
                a1_2,
                {squadCreateOrJoinAttemptId = v2}
            )
            return
        end

        resetForSquadLobbyForCompactMode(
            a1.props.navigation,
            a1_2,
            {squadCreateOrJoinAttemptId = v2}
        )
    end

    function a1.onSelectedFriendsChanged(a1_2, a2)
        -- Line: 51
        -- upvalues: a1 (val), GetTopBarStore (upval), EnumScreens (upval)
        if not a1.wideMode then
            return
        end

        ;(GetTopBarStore(false)).setScreenTopBar(
            EnumScreens.QuickStartSquadInviteFriends,
            {systemButtonEnabled = a1_2, systemButtonActivated = a2}
        )
    end
end

function v1.render(a1) -- Line: 63; upvalues: ArgCheck (val), React (val), QuickStartSquadInviteFriendsContainer (val)
    local v1 = ArgCheck.isNotNil(a1.props.navigation, "navigation in CreateNewChatScreen")
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, if not (v1.getScreenProps("wideMode", false)) then 0 else -(v1.getScreenProps("topBarHeight", 0))),
        },
        {
            React.createElement(
                QuickStartSquadInviteFriendsContainer,
                {
                    navigateIntoSquadLobby = a1.navigateIntoSquadLobby,
                    partyAttemptId = a1.props.navigation.getParam("partyAttemptId", nil),
                    onSelectedFriendsChanged = a1.onSelectedFriendsChanged,
                    shouldHideFooterButton = a1.wideMode,
                }
            ),
        }
    )
end

function v1.didMount(a1) -- Line: 81
    if a1.wideMode then
        a1.onSelectedFriendsChanged(false, nil)
    end
end

return v1