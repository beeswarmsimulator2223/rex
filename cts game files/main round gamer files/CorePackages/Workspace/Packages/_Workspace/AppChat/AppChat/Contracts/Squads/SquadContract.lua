-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Contracts.Squads.SquadContract
-- Decompile time: 10.75 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local Conversation = require(AppChat.Models.Conversation)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local createConversation = require(AppChat.Conversations.Thunks.createConversation)
local createFriendConversation = require(AppChat.Conversations.Thunks.createFriendConversation)
local ModerationType = require(AppChat.Models.ConversationChannels).ModerationType
local expandToGroupConversation = require(AppChat.Conversations.Thunks.expandToGroupConversation)
local fetchLatestConversationDetails = require(AppChat.Conversations.Thunks.fetchLatestConversationDetails)
local getConversationTitle = require(AppChat.Conversations.getConversationTitle)
local NavigateIntoSquadLobby = require(AppChat.Conversations.Thunks.NavigateIntoSquadLobby)
local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local useGetConversationHasGroupUpFromId = require(AppChat.Hooks.useGetConversationHasGroupUpFromId)
local useIsUserPending = require(AppChat.Hooks.useIsUserPending)
local useIsChatEnabled = require(AppChat.Hooks.useIsChatEnabled)
local useIsChatUserMessagesEnabled = require(AppChat.Hooks.useIsChatUserMessagesEnabled)
local useChatSettingsRetrievalStatus = require(AppChat.Hooks.useChatSettingsRetrievalStatus)
local FFlagReadAppChatFetchingVariable = require(Parent.SharedFlags).FFlagReadAppChatFetchingVariable
local FFlagAppChatNavigateBackIfOSAUnacknowledged = require(Parent.SharedFlags).FFlagAppChatNavigateBackIfOSAUnacknowledged
local FFlagEnableSquadRegroupExperimentation = (require(Parent.SharedFlags)).FFlagEnableSquadRegroupExperimentation
local shouldShowOSAForConversation = require(AppChat.Utils.shouldShowOSAForConversation)
local GetOverlayStore = require(AppChat.Stores.GetOverlayStore)
local OverlayTypes = require(AppChat.Stores.GetOverlayStore.OverlayTypes)
local HttpService = game:GetService("HttpService")
local CreateExperienceInvite = (require(Parent.Squads.Thunks)).CreateExperienceInvite

return {
    fetchParentChannelDetails = function(a1, a2) -- Line: 33; upvalues: fetchLatestConversationDetails (val)
        return a1(fetchLatestConversationDetails(a2))
    end,
    inviteToParentChannel = function(a1, a2, a3)
        -- Line: 37
        -- upvalues: Conversation (val), AppChatNetworking (val), expandToGroupConversation (val)
        -- types: a3: table
        if a2.conversationType == Conversation.Type.MULTI_USER_CONVERSATION then
            return (a1((AppChatNetworking.rodux.AddUserToConversation.API(a2.id, a3)))):andThen(function()
                -- Line: 41
                -- upvalues: a2 (val)
                return a2.id
            end)
        end

        return a1(expandToGroupConversation(a2.id, a3)):andThen(function(a1) -- Line: 47
            return a1.id
        end)
    end,
    navigateIntoSquadLobby = NavigateIntoSquadLobby,
    removeUserFromParentChannel = function(a1, a2, a3) -- Line: 53; upvalues: AppChatNetworking (val)
        return a1(AppChatNetworking.rodux.RemoveUserFromConversation.API(a2, a3))
    end,
    createConversation = createConversation,
    createFriendConversation = createFriendConversation,
    createExperienceInvite = if not FFlagEnableSquadRegroupExperimentation then
        nil
    else
        function(a1, a2, a3) -- Line: 122; upvalues: CreateExperienceInvite (val); types: a1: string, a3: string
            return CreateExperienceInvite(a1, a2, a3)
        end,
    useGetConversationFromId = useGetConversationFromId,
    useParentChannelHasGroupUp = function(a1) -- Line: 57; upvalues: useGetConversationHasGroupUpFromId (val)
        return useGetConversationHasGroupUpFromId(a1)
    end,
    useParentChannelHasSquadAccess = function(a1)
        -- Line: 61
        -- upvalues: useGetConversationFromId (val), ConversationChannels (val), useIsUserPending (val)
        assert(a1 ~= nil, "Missing parent channel ID")

        local v1 = useGetConversationFromId(a1) or {}

        if v1.source == "friends" then
            return true
        end

        local v2 = v1.participantPendingStatus == ConversationChannels.UserPendingStatus.Pending

        return not useIsUserPending(v1) and not v2
    end,
    useParentChannelIsPartyVoiceEligible = function(a1) -- Line: 79; upvalues: useGetConversationFromId (val), ModerationType (val)
        local v1 = useGetConversationFromId(a1)

        if v1 and v1.moderationType ~= nil then
            return v1.moderationType == ModerationType.TrustedComms
        end

        return nil
    end,
    useParentChannelTitleSelector = function(a1) -- Line: 87; upvalues: useGetConversationFromId (val), getConversationTitle (val)
        return getConversationTitle((useGetConversationFromId(a1)))
    end,
    useIsChatEnabled = useIsChatEnabled,
    useIsLoadingChatSettings = function()
        -- Line: 92
        -- upvalues: useChatSettingsRetrievalStatus (val), FFlagReadAppChatFetchingVariable (val), RetrievalStatus (val)
        local v1 = useChatSettingsRetrievalStatus()

        if FFlagReadAppChatFetchingVariable then
            return v1 ~= RetrievalStatus.Done
        end

        return nil
    end,
    useIsChatUserMessagesEnabled = useIsChatUserMessagesEnabled,
    shouldShowOSAForConversation = if not FFlagAppChatNavigateBackIfOSAUnacknowledged then nil else shouldShowOSAForConversation,
    showGroupOSADialog = function(a1, a2, a3)
        -- Line: 98
        -- upvalues: GetOverlayStore (val), OverlayTypes (val), HttpService (val)
        -- types: a1: string, a2: function, a3: function
        local u5 = GetOverlayStore(false)
        u5.showOverlay(
            OverlayTypes.GroupOSADialog,
            {
                conversationId = a1,
                impressionId = HttpService:GenerateGUID(false),
                onJoin = function() -- Line: 103; upvalues: u5 (val), a2 (val)
                    u5.dismissOverlay()
                    a2()
                end,
                onDecline = function() -- Line: 107; upvalues: u5 (val), a3 (val)
                    u5.dismissOverlay()
                    a3()
                end,
            }
        )
    end,
}