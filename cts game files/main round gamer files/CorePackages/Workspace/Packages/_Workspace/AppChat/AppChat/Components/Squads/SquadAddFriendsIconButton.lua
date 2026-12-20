-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Squads.SquadAddFriendsIconButton
-- Decompile time: 5.92 ms

local AppChat = script:FindFirstAncestor("AppChat")
local EnumScreens = require(AppChat.EnumScreens)
local Parent = AppChat.Parent
local Constants = require(AppChat.Constants)
local React = require(Parent.React)
local SquadExternalContractProvider = require(Parent.SquadsCore.SquadExternalContractProvider)
local UIBlox = require(Parent.UIBlox)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local useCurrentSquadParentChannelId = require(Parent.SquadsCore.Hooks).useCurrentSquadParentChannelId
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local Images = UIBlox.App.ImageSet.Images
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadExternalContractContext = SquadExternalContractProvider.SquadExternalContractContext
local SquadInvitePageNavSourceEnum = (require(Parent.Squads.Enums)).SquadInvitePageNavSourceEnum

return function(a1)
    -- Line: 28
    -- upvalues: React (val), SquadExternalContractContext (val), useCurrentSquadParentChannelId (val)
    -- upvalues: useGetConversationFromId (val), useLocalization (val), Constants (val), EnumScreens (val)
    -- upvalues: EventNames (val), SquadInvitePageNavSourceEnum (val), IconButton (val), Images (val), IconSize (val)
    -- types: a1: table
    local participants
    local u4 = React.useContext(SquadExternalContractContext)
    local u7 = useCurrentSquadParentChannelId() or ""
    local v1 = useGetConversationFromId(u7)

    if not v1 then
        participants = {}
    else
        participants = v1.participants

        if not participants then
            participants = {}
        end
    end

    local u21 = useLocalization({
        tooManyPeopleText = {
            "Feature.Chat.Message.AddFriendsPartyLimit",
            friendNum = Constants.MAX_PARTICIPANT_COUNT,
            connectionsNum = Constants.MAX_PARTICIPANT_COUNT,
        },
    })

    return React.createElement(
        IconButton,
        {
            layoutOrder = 0,
            size = UDim2.fromOffset(0, 0),
            icon = Images["icons/actions/friends/friendAdd"],
            iconSize = IconSize.Medium,
            onActivated = React.useCallback(
                function()
                    -- Line: 43
                    -- upvalues: participants (val), Constants (upval), a1 (val), EnumScreens (upval), u21 (val)
                    -- upvalues: u4 (val), EventNames (upval), SquadInvitePageNavSourceEnum (upval), u7 (val)
                    local v1 = #participants

                    if Constants.MAX_PARTICIPANT_COUNT < v1 then
                        a1.navigation.navigate(
                            EnumScreens.RoactChatToast,
                            {toastProps = {toastContent = {toastTitle = u21.tooManyPeopleText}}}
                        )
                        return
                    end

                    u4.fireSquadAnalytics(
                        EventNames.SquadInvitePageNavSource,
                        {
                            inviteNavSource = SquadInvitePageNavSourceEnum.SquadLobbyAddFriendsIconButtonClicked,
                            parentChannelId = u7,
                        }
                    )

                    a1.navigation.navigate(
                        EnumScreens.SquadInviteFriends,
                        {conversationId = u7}
                    )
                end,
                {u7, a1.navigation, participants}
            ),
        }
    )
end