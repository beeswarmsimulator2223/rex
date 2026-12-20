-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Navigators.rootedChatDetailsNavigation
-- Decompile time: 3.60 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RoactNavigation = require(Parent.RoactNavigation)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local ReceivedConversation = require(AppChat.Conversations.Actions.ReceivedConversation)
local EnumScreens = require(AppChat.EnumScreens)
local ConversationRoduxSeed = require(AppChat.Utils.ConversationRoduxSeed)
local isFriendsPlaceholderConversationId = ConversationRoduxSeed.isFriendsPlaceholderConversationId
local normalizeStoreConversationForRodux = ConversationRoduxSeed.normalizeStoreConversationForRodux
local u31 = {}

function u31.navigateToRootedChatDetails(a1, a2)
    -- Line: 16
    -- upvalues: RoactNavigation (val), EnumScreens (val)
    -- types: a1: string, a2: number?
    return RoactNavigation.Actions.navigate({
        routeName = EnumScreens.ChatLandingStack,
        params = {conversationId = a1},
        action = RoactNavigation.StackActions.reset({
            index = 1,
            actions = {
                RoactNavigation.Actions.navigate({
                    routeName = EnumScreens.ChatDetails,
                    params = {isRooted = true, conversationId = a1, rootedNavigationRequestId = a2},
                }),
            },
        }),
    })
end

function u31.tryNavigateToRootedChatDetails(a1, a2)
    -- Line: 43
    -- upvalues: GetConversationStore (val), ReceivedConversation (val), normalizeStoreConversationForRodux (val)
    -- upvalues: isFriendsPlaceholderConversationId (val), ConversationChannels (val), u31 (val)
    -- types: a1: table
    local conversationId = a2 and a2.conversationId

    if conversationId and a2.rooted == true then
        local v1 = GetConversationStore(false).getConversation(conversationId, false)

        if v1 then
            a1.dispatch(ReceivedConversation(normalizeStoreConversationForRodux(v1)))
        end

        if v1 ~= nil then
            if v1 ~= nil and v1.source ~= ConversationChannels.Source.Friends then
                a1.fetchLatestConversationDetails(conversationId)
            end
        elseif not isFriendsPlaceholderConversationId(conversationId)
            or v1 ~= nil and v1.source ~= ConversationChannels.Source.Friends then
            a1.fetchLatestConversationDetails(conversationId)
        end

        a1.callback(u31.navigateToRootedChatDetails(conversationId, a2.rootedNavigationRequestId))

        return true
    end

    return false
end

return u31