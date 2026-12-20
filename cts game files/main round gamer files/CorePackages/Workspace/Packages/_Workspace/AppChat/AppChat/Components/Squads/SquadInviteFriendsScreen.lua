-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Squads.SquadInviteFriendsScreen
-- Decompile time: 8.08 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local RoactRodux = require(Parent.RoactRodux)
local SharedFlags = require(Parent.SharedFlags)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local EnumScreens = require(AppChat.EnumScreens)
local FFlagEnablePartyQuickStartButton = SharedFlags.FFlagEnablePartyQuickStartButton
local NavProps = (require(AppChat.Constants)).NavProps
local SquadInviteFriends = require(Parent.Squads.SquadInviteFriends)
local SquadInviteFriendsContainer = require(Parent.Squads.SquadInviteFriendsContainer)
local v1 = React.PureComponent:extend("SquadInviteFriendsScreen")

local function navigationOptions(a1) -- Line: 22
    return {}
end

v1.navigationOptions = navigationOptions

function v1.init(a1)
    -- Line: 27
    -- upvalues: NavProps (val), GetTopBarStore (val), EnumScreens (val), FFlagEnablePartyQuickStartButton (val)
    a1.wideMode = a1.props.navigation.getScreenProps(NavProps.WIDE_MODE, false)
    GetTopBarStore(false).setScreenTopBar(
        EnumScreens.SquadInviteFriends,
        {
            backButtonEnabled = true,
            systemButtonText = "Feature.Squads.Action.Add",
            headerText = if not FFlagEnablePartyQuickStartButton then
                nil
            else
                {raw = "Feature.Squads.Action.Add", shouldLocalize = true},
        }
    )

    function a1.onSelectedFriendsChanged(a1_2, a2)
        -- Line: 41
        -- upvalues: a1 (val), GetTopBarStore (upval), EnumScreens (upval)
        if not a1.wideMode then
            return
        end

        ;(GetTopBarStore(false)).setScreenTopBar(
            EnumScreens.SquadInviteFriends,
            {systemButtonEnabled = a1_2, systemButtonActivated = a2}
        )
    end
end

function v1.render(a1)
    -- Line: 53
    -- upvalues: React (val), FFlagEnablePartyQuickStartButton (val), SquadInviteFriendsContainer (val)
    -- upvalues: SquadInviteFriends (val)
    return React.createElement(
        if not FFlagEnablePartyQuickStartButton then SquadInviteFriends else SquadInviteFriendsContainer,
        {
            participants = a1.props.participants,
            onSelectedFriendsChanged = if not a1.wideMode then nil else a1.onSelectedFriendsChanged,
            shouldHideFooterButton = a1.wideMode,
        }
    )
end

function v1.didMount(a1) -- Line: 63
    if a1.wideMode then
        a1.onSelectedFriendsChanged(false, nil)
    end
end

v1 = RoactRodux.connect(function(a1, a2) -- Line: 69
    local v1 = a1.ChatAppReducer.Conversations[(a2.navigation.getParam("conversationId"))]
    return {participants = v1 and v1.participants or nil}
end)(v1)
v1.navigationOptions = navigationOptions

return v1