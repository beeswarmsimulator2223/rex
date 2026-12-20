-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadInviteFriends.SquadInviteFriendsContainer
-- Decompile time: 11.37 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local dependencies = require(Squads.dependencies)
local SquadInviteSourceEnum = require(Squads.Enums.SquadInviteSourceEnum)
local inviteToSquad = require(Squads.Thunks.inviteToSquad)
local InviteToParentChannel = require(Squads.Thunks.InviteToParentChannel)
local NotificationModalsManager = require(Parent.NotificationModalsManager)
local Promise = require(Parent.Promise)
local UIBlox = require(Parent.UIBlox)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local Cryo = dependencies.Cryo
local React = dependencies.React
local useCurrentSquadSelector = dependencies.Hooks.useCurrentSquadSelector
local useDispatch = dependencies.Hooks.useDispatch
local useLocalization = dependencies.Hooks.useLocalization
local Constants = require(Parent.SquadsCore.Constants)
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadPromptType = require(Parent.SquadsCore.Enums).SquadPromptType
local useNavigation = dependencies.useNavigation
local useStore = dependencies.Hooks.useStore
local Images = UIBlox.App.ImageSet.Images
local SquadInviteFriends = require(script.Parent.SquadInviteFriends)

return function(a1)
    -- Line: 33
    -- upvalues: React (val), SquadExternalContractContext (val), useNavigation (val), useDispatch (val), useStore (val)
    -- upvalues: useLocalization (val), useCurrentSquadSelector (val), useLocalUserId (val), useAppPolicy (val)
    -- upvalues: Cryo (val), NotificationModalsManager (val), Images (val), SquadInviteSourceEnum (val)
    -- upvalues: EventNames (val), Promise (val), InviteToParentChannel (val), inviteToSquad (val), Constants (val)
    -- upvalues: SquadPromptType (val), SquadInviteFriends (val)
    local v1
    local u4 = React.useContext(SquadExternalContractContext)
    local u6 = useNavigation()
    local u8 = useDispatch()
    local u10 = useStore()
    local u13 = useLocalization({
        addText = "Feature.Squads.Action.Add",
        user = "Feature.Squads.Description.User",
        youAddedMoreThanTwoToChat = "Feature.Squads.Description.YouAddedMoreThanTwoToChat",
        youAddedToChat = "Feature.Squads.Description.YouAddedToChat",
        youAddedTwoToChat = "Feature.Squads.Description.YouAddedTwoToChat",
    })
    local v2 = React.useRef(false)
    local u19 = useCurrentSquadSelector()
    local parentChannelId = if not u19 then
        ""
    else
        if not u19.parentChannelId then "" else u19.parentChannelId
    local u28 = u4.useGetConversationFromId(parentChannelId)
    local u30 = useLocalUserId()
    local u38 = useAppPolicy(
        (React.useCallback(
            function(a1) -- Line: 57
                return a1.getCanUsePlatformChat()
            end,
            {}
        ))
    )
    local useCallback = React.useCallback
    local v3 = {u13.youAddedMoreThanTwoToChat, u13.youAddedToChat, u13.youAddedTwoToChat}
    local u48 = useCallback(
        function(a1) -- Line: 65; upvalues: Cryo (upval), u13 (val), NotificationModalsManager (upval), Images (upval)
            local v1 = Cryo.Dictionary.keys(a1)
            local displayName = a1[v1[1]].displayName
            local v2 = if #v1 > 2 then
                u13.youAddedMoreThanTwoToChat:gsub(
                    "{(.-)}",
                    {username = displayName, userCountMinusOne = tostring(#v1 - 1)}
                )
            else
                if #v1 ~= 2 then
                    u13.youAddedToChat:gsub(
                        "{(.-)}",
                        {username = displayName}
                    )
                else
                    u13.youAddedTwoToChat:gsub(
                        "{(.-)}",
                        {username1 = displayName, username2 = a1[v1[2]].displayName}
                    )

            NotificationModalsManager.SetUIBloxToast({iconImage = Images["icons/actions/friends/friendAdd"], toastTitle = v2})
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v4 = {parentChannelId, u4.fireSquadAnalytics}
    local u55 = useCallback_2(
        function(a1)
            -- Line: 92
            -- upvalues: Cryo (upval), parentChannelId (val), SquadInviteSourceEnum (upval), u4 (val)
            -- upvalues: EventNames (upval)
            local v1 = Cryo.Dictionary.union(
                {
                    parentChannelId = parentChannelId,
                    source = SquadInviteSourceEnum.SourceSquadInvitePage,
                },
                a1
            )
            u4.fireSquadAnalytics(EventNames.SquadInvite, v1)
        end,
        v4
    )
    local useCallback_3 = React.useCallback
    local v5 = {
        u19,
        u8,
        u6,
        u28,
        u55,
        u48,
        u4.setSquadPrompt,
        u4.inviteToParentChannel,
        u10,
        u38,
        u30,
        u4,
    }
    v3 = useCallback_3(
        function(a1)
            -- Line: 101
            -- upvalues: u19 (val), u28 (val), Cryo (upval), u30 (val), u4 (val), u8 (val), Promise (upval)
            -- upvalues: InviteToParentChannel (upval), u6 (val), inviteToSquad (upval), u55 (val), u48 (val)
            -- upvalues: Constants (upval), u10 (val), SquadPromptType (upval), u38 (val)
            if u19 and u28 then
                local u7 = Cryo.Dictionary.keys(a1)
                local u13 = Cryo.List.toSet(u28.participants)
                local u19_2 = Cryo.List.filter(
                    u7,
                    function(a1) -- Line: 112; upvalues: u13 (val)
                        return u13[a1] == nil
                    end
                )

                local function u20()
                    -- Line: 116
                    -- upvalues: Cryo (upval), u28 (upval), u7 (val), u30 (upval), u4 (upval), u8 (upval)
                    -- upvalues: Promise (upval), u19_2 (val), InviteToParentChannel (upval), u6 (upval)
                    -- upvalues: inviteToSquad (upval), u19 (upval), u55 (upval), u48 (upval), a1 (val)
                    local u6_2 = Cryo.List.filter(
                        u28.participants,
                        function(a1) -- Line: 119; upvalues: Cryo (upval), u7 (upval), u30 (upval)
                            local v1 = false

                            if Cryo.List.find(u7, (tostring(a1))) == nil then
                                v1 = a1 ~= u30
                            end

                            return v1
                        end
                    )
                    local v1 = {}

                    if #u6_2 > 0 then
                        for i, v in ipairs(u6_2) do
                            table.insert(v1, (u4.removeUserFromParentChannel(u8, u28.id, v)))
                        end
                    end

                    ;(Promise.all(v1)):andThen(function()
                        -- Line: 136
                        -- upvalues: u19_2 (upval), u8 (upval), InviteToParentChannel (upval), u6_2 (val), u6 (upval)
                        -- upvalues: u28 (upval), inviteToSquad (upval), u19 (upval), u30 (upval), u55 (upval)
                        -- upvalues: u48 (upval), a1 (upval), u4 (upval)
                        if #u19_2 > 0 then
                            u8(
                                InviteToParentChannel({
                                    dispatch = u8,
                                    onErrorCallback = function() -- Line: 140; upvalues: u6_2 (upval), u6 (upval)
                                        if #u6_2 > 0 then
                                            u6.pop()
                                        end
                                    end,
                                    onSuccessCallback = function(a1_2)
                                        -- Line: 145
                                        -- upvalues: u28 (upval), u8 (upval), inviteToSquad (upval), u19 (upval)
                                        -- upvalues: u30 (upval), u19_2 (upval), u55 (upval), u48 (upval), a1 (upval)
                                        -- upvalues: u6 (upval)
                                        -- types: a1_2: string
                                        local v1 = a1_2 ~= u28.id
                                        u8(inviteToSquad(u19.squadId, a1_2, u30, u19_2, u55, v1))
                                        u48(a1)
                                        u6.pop()
                                    end,
                                    parentChannel = u28,
                                    userIds = u19_2,
                                    squadExternalContext = u4,
                                })
                            )
                            return
                        end

                        u6.pop()
                    end)
                end

                if u28.type == Constants.CONVERSATION_CHANNEL_ONE_TO_ONE_TYPE
                    and u28.moderationType == Constants.TRUSTED_COMM_MODERATION_TYPE then
                    u4.setSquadPrompt(
                        u10,
                        {
                            hideCancelButton = true,
                            promptType = SquadPromptType.CannotExpandToGroupChatActiveParty,
                            onConfirm = function() -- Line: 177; upvalues: u6 (upval)
                                u6.pop()
                            end,
                        }
                    )
                    return
                end

                if u28.type == Constants.CONVERSATION_CHANNEL_GROUP_TYPE and u38 and #u19_2 > 0 then
                    u4.setSquadPrompt(
                        u10,
                        {
                            hideCancelButton = false,
                            promptType = SquadPromptType.ConfirmInviteToSquad,
                            onConfirm = function() -- Line: 189; upvalues: u20 (val)
                                u20()
                            end,
                        }
                    )
                    return
                end

                u20()
            end
        end,
        v5
    )
    local createElement = React.createElement
    local v6 = {participants = a1.participants, onMultiInvite = v3, buttonText = u13.addText}
    v6.analyticsInfo = {selectionPageType = "SquadInvite"}
    v6.partyStartedRef = v2
    v6.onRemoveCallback = if not u28 then
        nil
    else
        function(a1, a2)
            -- Line: 220
            -- upvalues: Cryo (upval), u28 (val), u4 (val), u10 (val), u13 (val), SquadPromptType (upval)
            if Cryo.List.find(u28.participants, a1) then
                u4.setSquadPrompt(
                    u10,
                    {
                        hideCancelButton = true,
                        bodyTextLocalizationProps = {displayName = a2 or u13.user},
                        promptType = SquadPromptType.RemoveFromParty,
                    }
                )
            end
        end
    local participants = u28
        and u28.participants
            and Cryo.List.filter(
                u28.participants,
                function(a1) -- Line: 235; upvalues: u30 (val)
                    return a1 ~= u30
                end
            )
    v6.preselectedUsers = participants

    if not u28 then
        v1 = nil
    else
        v1 = true

        if u28.type ~= Constants.CONVERSATION_CHANNEL_ONE_TO_ONE_TYPE then
            v1 = u28.initiator ~= tostring(u30)
        end
    end

    v6.preselectedUsersUnremovable = v1
    v6.onSelectedFriendsChanged = a1.onSelectedFriendsChanged
    v6.shouldHideFooterButton = a1.shouldHideFooterButton

    return createElement(SquadInviteFriends, v6)
end