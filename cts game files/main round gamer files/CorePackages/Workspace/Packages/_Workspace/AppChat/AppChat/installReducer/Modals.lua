-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.installReducer.Modals
-- Decompile time: 20.14 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)
local Logger = require(AppChat.Logger)
local RemovedConversation = require(AppChat.Conversations.Actions.RemovedConversation)
local FriendConversationCreated = require(AppChat.Conversations.Actions.FriendConversationCreated)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local DismissedChatModal = require(AppChat.Conversations.Actions.DismissedChatModal)
local DismissedAllConversationModalsForSequence = require(AppChat.Conversations.Actions.DismissedAllConversationModalsForSequence)
local FFlagDebugAppChatFae = require(AppChat.Flags.FFlagDebugAppChatFae)
local FFlagDebugAEGIS1AppChatBanner = require(AppChat.Flags.FFlagDebugAEGIS1AppChatBanner)
local FFlagTCUpsellModalEnabled_DEV = require(Parent.SharedFlags).FFlagTCUpsellModalEnabled_DEV
local FFlagDebugEnableTCDoubleOptIn_DEV = require(Parent.SharedFlags).FFlagDebugEnableTCDoubleOptIn_DEV
local FFlagEnableAEGIS2AppChatConversationBanner = require(Parent.SharedFlags).FFlagEnableAEGIS2AppChatConversationBanner
local AppChatNetworking = require(Parent.AppChatNetworking)
local ModalSequence = AppChatNetworking.Constants.ModalSequence
local createReducer = Rodux.createReducer
local v1 = {}

v1[AppChatNetworking.rodux.GetChatLandingModal.Succeeded.name] = function(a1, a2)
    -- Line: 41
    -- upvalues: Cryo (val)
    -- types: a1: table
    return Cryo.Dictionary.join(
        a1,
        {chatLandingModal = a2.responseBody}
    )
end

v1[AppChatNetworking.rodux.GetModalSequence.Succeeded.name] = function(a1, a2)
    -- Line: 53
    -- upvalues: ConversationChannels (val), ModalSequence (val), Cryo (val), Logger (val)
    -- types: a1: table
    local v1, v2
    local postBody = a2.postBody and a2.postBody.conversation_id
    local postBody_2 = a2.postBody and a2.postBody.friend_id

    if postBody_2 and not postBody then
        postBody = ConversationChannels.getFriendConversationId({postBody_2})
    end

    if a2.postBody.modal_sequence == ModalSequence.ConversationOverlay then
        if not postBody then
            return a1
        end

        local join = Cryo.Dictionary.join
        v1 = {}
        local join_2 = Cryo.Dictionary.join
        local conversationOverlays = a1.conversationOverlays
        v2 = {}
        v2[postBody] = a2.responseBody
        v1.conversationOverlays = join_2(conversationOverlays, v2)

        return join(a1, v1)
    end

    if a2.postBody.modal_sequence == ModalSequence.ConversationTopModal then
        if not postBody then
            return a1
        end

        local join_3 = Cryo.Dictionary.join
        v1 = {}
        local join_4 = Cryo.Dictionary.join
        local conversationTopModals = a1.conversationTopModals
        v2 = {}
        v2[postBody] = a2.responseBody
        v1.conversationTopModals = join_4(conversationTopModals, v2)

        return join_3(a1, v1)
    end

    if a2.postBody.modal_sequence ~= ModalSequence.ConversationBottomModal then
        Logger:warning((("GetModalSequence.Succeeded with unsupported modal sequence: %*"):format(a2.postBody.modal_sequence)))
        return a1
    end

    if not postBody then
        return a1
    end

    local join_5 = Cryo.Dictionary.join
    v1 = {}
    local join_6 = Cryo.Dictionary.join
    local conversationBottomModals = a1.conversationBottomModals
    v2 = {}
    v2[postBody] = a2.responseBody
    v1.conversationBottomModals = join_6(conversationBottomModals, v2)

    return join_5(a1, v1)
end

v1[DismissedChatModal.name] = function(a1, a2)
    -- Line: 104
    -- upvalues: ModalSequence (val), Cryo (val)
    -- types: a1: table
    local v1, v2
    local key = a2.key
    local modalSequence = a2.modalSequence

    if modalSequence == ModalSequence.ConversationOverlay then
        if not key then
            return a1
        end

        local join = Cryo.Dictionary.join
        v1 = {}
        local join_2 = Cryo.Dictionary.join
        local conversationOverlays = a1.conversationOverlays
        v2 = {}
        v2[key] = Cryo.None
        v1.conversationOverlays = join_2(conversationOverlays, v2)

        return join(a1, v1)
    end

    if modalSequence ~= ModalSequence.ConversationTopModal or not key then
        return a1
    end

    local join_3 = Cryo.Dictionary.join
    v1 = {}
    local join_4 = Cryo.Dictionary.join
    local conversationTopModals = a1.conversationTopModals
    v2 = {}
    v2[key] = Cryo.None
    v1.conversationTopModals = join_4(conversationTopModals, v2)

    return join_3(a1, v1)
end

v1[DismissedAllConversationModalsForSequence.name] = function(a1, a2)
    -- Line: 129
    -- upvalues: FFlagEnableAEGIS2AppChatConversationBanner (val), ModalSequence (val), Logger (val), Cryo (val)
    -- types: a1: table
    local modalSequence = a2.modalSequence

    if FFlagEnableAEGIS2AppChatConversationBanner and modalSequence == ModalSequence.ConversationBottomModal then
        Logger:debug("Removing all modals of sequence:ConversationBottomModal from the store")

        local v1 = {}

        for i, j in a1.conversationBottomModals do
            v1[i] = Cryo.None
        end

        return Cryo.Dictionary.join(
            a1,
            {
                conversationBottomModals = Cryo.Dictionary.join(a1.conversationBottomModals, v1),
            }
        )
    end

    Logger:warning((("DismissedAllConversationModalsForSequence received unsupported modal sequence: %* "):format(modalSequence)))

    return a1
end

v1[AppChatNetworking.rodux.GetPendingStateModal.Succeeded.name] = function(a1, a2)
    -- Line: 150
    -- upvalues: Cryo (val)
    -- types: a1: table
    local postBody = a2.postBody and a2.postBody.conversation_id

    if not postBody then
        return a1
    end

    local join = Cryo.Dictionary.join
    local v1 = {}
    local join_2 = Cryo.Dictionary.join
    local pendingStateModals = a1.pendingStateModals
    local v2 = {}
    v2[postBody] = a2.responseBody
    v1.pendingStateModals = join_2(pendingStateModals, v2)

    return join(a1, v1)
end

v1[RemovedConversation.name] = function(a1, a2) -- Line: 169; upvalues: Cryo (val); types: a1: table
    local conversationId = a2.conversationId

    if not conversationId then
        return a1
    end

    local join = Cryo.Dictionary.join
    local v1 = {}
    local join_2 = Cryo.Dictionary.join
    local conversationTopModals = a1.conversationTopModals
    local v2 = {}
    v2[conversationId] = Cryo.None
    v1.conversationTopModals = join_2(conversationTopModals, v2)
    local join_3 = Cryo.Dictionary.join
    local pendingStateModals = a1.pendingStateModals
    v2 = {}
    v2[conversationId] = Cryo.None
    v1.pendingStateModals = join_3(pendingStateModals, v2)
    local join_4 = Cryo.Dictionary.join
    local conversationBottomModals = a1.conversationBottomModals
    v2 = {}
    v2[conversationId] = Cryo.None
    v1.conversationBottomModals = join_4(conversationBottomModals, v2)

    return join(a1, v1)
end

v1[FriendConversationCreated.name] = function(a1, a2) -- Line: 187; upvalues: Cryo (val); types: a1: table
    local oldFriendConversationId = a2.oldFriendConversationId
    local newConversationId = a2.newConversationId

    if oldFriendConversationId and newConversationId then
        local v1, v2
        local v3 = a1

        if a1.conversationTopModals[oldFriendConversationId] then
            local join = Cryo.Dictionary.join
            v2 = {}
            local join_2 = Cryo.Dictionary.join
            local conversationTopModals = v3.conversationTopModals
            v1 = {}
            v1[newConversationId] = a1.conversationTopModals[oldFriendConversationId]
            v1[oldFriendConversationId] = Cryo.None
            v2.conversationTopModals = join_2(conversationTopModals, v1)
            v3 = join(v3, v2)
        end

        if a1.conversationOverlays[oldFriendConversationId] then
            local join_3 = Cryo.Dictionary.join
            v2 = {}
            local join_4 = Cryo.Dictionary.join
            local conversationOverlays = v3.conversationOverlays
            v1 = {}
            v1[newConversationId] = a1.conversationOverlays[oldFriendConversationId]
            v1[oldFriendConversationId] = Cryo.None
            v2.conversationOverlays = join_4(conversationOverlays, v1)
            v3 = join_3(v3, v2)
        end

        if a1.conversationBottomModals[oldFriendConversationId] then
            local join_5 = Cryo.Dictionary.join
            v2 = {}
            local join_6 = Cryo.Dictionary.join
            local conversationBottomModals = v3.conversationBottomModals
            v1 = {}
            v1[newConversationId] = a1.conversationBottomModals[oldFriendConversationId]
            v1[oldFriendConversationId] = Cryo.None
            v2.conversationBottomModals = join_6(conversationBottomModals, v1)
            v3 = join_5(v3, v2)
        end

        return v3
    end

    return a1
end

v1.DEBUG_ShowChatLandingAgeVerifiedTimedModal = if not FFlagDebugAEGIS1AppChatBanner then
    nil
else
    function(a1) -- Line: 225; upvalues: Cryo (val), AppChatNetworking (val); types: a1: table
        return Cryo.Dictionary.union(
            a1,
            {
                chatLandingModal = {
                    modal_variant = AppChatNetworking.Constants.ChatLandingModalVariant.ChatLandingAgeVerifiedCommsTimedModal,
                    modal_layout = {
                        id = "asdf",
                        dismissible = true,
                        seen_record_action = "none",
                        dismissed_record_action = "none",
                        header = {
                            text = "FAE Title",
                            additional_content = {
                                {
                                    text = "14 days left",
                                    type = AppChatNetworking.Constants.ModalContentType.Countdown,
                                },
                            },
                        },
                        body = {
                            text = "FAE debug Body",
                            additional_content = {
                                {
                                    text = "Learn more",
                                    type = AppChatNetworking.Constants.ModalContentType.Link,
                                },
                            },
                        },
                        buttons = {
                            {text = "Continue", action = {type = "open_fae_upsell"}},
                            {text = "View Details", action = {type = "open_fae_view_details"}},
                        },
                    },
                },
            }
        )
    end
v1.DEBUG_ShowAppChatFaeUpsell = if not FFlagDebugAppChatFae then
    nil
else
    function(a1) -- Line: 273; upvalues: Cryo (val), AppChatNetworking (val); types: a1: table
        return Cryo.Dictionary.union(
            a1,
            {
                chatLandingModal = {
                    modal_variant = AppChatNetworking.Constants.ChatLandingModalVariant.AgeAssuranceUpsell,
                    modal_layout = {
                        id = "asdf",
                        seen_record_action = "none",
                        dismissed_record_action = "none",
                        label = {text = "New"},
                        header = {text = "FAE Title"},
                        body = {
                            text = "FAE debug Body",
                            additional_content = {
                                {
                                    text = "Learn more",
                                    type = AppChatNetworking.Constants.ModalContentType.Link,
                                },
                            },
                        },
                        buttons = {{text = "Continue"}},
                    },
                },
            }
        )
    end
v1.DEBUG_ShowNewTCOverlay = if FFlagTCUpsellModalEnabled_DEV then
    function(a1, a2) -- Line: 307; upvalues: Cryo (val); types: a1: table
        local join = Cryo.Dictionary.join
        local v1 = {}
        local join_2 = Cryo.Dictionary.join
        local conversationOverlays = a1.conversationOverlays
        local v2 = {}
        v2[a2.conversationId] = {
            modal_variant = a2.modalVariant,
            modal_layout = {id = "asdf", seen_record_action = "none", dismissed_record_action = "none"},
        }
        v1.conversationOverlays = join_2(conversationOverlays, v2)

        return join(a1, v1)
    end
else
    if not FFlagDebugEnableTCDoubleOptIn_DEV then
        nil
    else
        function(a1, a2) -- Line: 307; upvalues: Cryo (val); types: a1: table
            local join = Cryo.Dictionary.join
            local v1 = {}
            local join_2 = Cryo.Dictionary.join
            local conversationOverlays = a1.conversationOverlays
            local v2 = {}
            v2[a2.conversationId] = {
                modal_variant = a2.modalVariant,
                modal_layout = {id = "asdf", seen_record_action = "none", dismissed_record_action = "none"},
            }
            v1.conversationOverlays = join_2(conversationOverlays, v2)

            return join(a1, v1)
        end
v1.DEBUG_ShowNewTopModal = if not FFlagDebugEnableTCDoubleOptIn_DEV then
    nil
else
    function(a1, a2) -- Line: 323; upvalues: Cryo (val); types: a1: table
        local join = Cryo.Dictionary.join
        local v1 = {}
        local join_2 = Cryo.Dictionary.join
        local conversationTopModals = a1.conversationTopModals
        local v2 = {}
        v2[a2.conversationId] = {
            modal_variant = a2.modalVariant,
            modal_layout = {
                id = "",
                seen_record_action = "none",
                dismissed_record_action = "none",
                body = {text = "Add Trusted Connection"},
                buttons = {{text = "Add"}},
            },
        }
        v1.conversationTopModals = join_2(conversationTopModals, v2)

        return join(a1, v1)
    end
v1.DEBUG_DismissChatLandingModal = if FFlagDebugAppChatFae then
    function(a1) -- Line: 347; upvalues: Cryo (val); types: a1: table
        return Cryo.Dictionary.join(
            a1,
            {chatLandingModal = Cryo.None}
        )
    end
else
    if not FFlagDebugAEGIS1AppChatBanner then
        nil
    else
        function(a1) -- Line: 347; upvalues: Cryo (val); types: a1: table
            return Cryo.Dictionary.join(
                a1,
                {chatLandingModal = Cryo.None}
            )
        end

return createReducer(
    {
        chatLandingModal = {},
        conversationTopModals = {},
        conversationOverlays = {},
        pendingStateModals = {},
        conversationBottomModals = {},
    },
    v1
)