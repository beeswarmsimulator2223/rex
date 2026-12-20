-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Handlers.registerAppChatSignalsActionHandlers
-- Decompile time: 17.06 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ActionHandlers = require(Parent.SignalsMiddleware).ActionHandlers
local FFlagAppChatUseSignalsForChatSettings = require(AppChat.Flags.FFlagAppChatUseSignalsForChatSettings)
local FFlagAppChatUseSignalsForModals = require(AppChat.Flags.FFlagAppChatUseSignalsForModals)

local function isAuthenticatedUserId(a1) -- Line: 47; types: a1: string?
    if typeof(a1) == "string" and a1 ~= "" then
        local v1 = tonumber(a1)

        if v1 ~= nil then
            return v1 > 0
        end

        return true
    end

    return false
end

local function getModalsStore() -- Line: 58; upvalues: AppChat (val)
    return require(AppChat.Stores.GetModalsStore)(false)
end

local function registerModalsHandlers(a1) -- Line: 62; upvalues: ActionHandlers (val), AppChat (val), Parent (val)
    ActionHandlers.register(
        a1,
        "GetChatLandingModal_Succeeded",
        function(a1) -- Line: 63; upvalues: AppChat (upval)
            if a1.responseBody ~= nil then
                require(AppChat.Stores.GetModalsStore)(false).setChatLandingModal(a1.responseBody)
            end

            return false
        end
    )

    ActionHandlers.register(
        a1,
        "GetModalSequence_Succeeded",
        function(a1) -- Line: 69; upvalues: AppChat (upval), Parent (upval)
            local postBody = a1.postBody
            local conversation_id = postBody and postBody.conversation_id
            local friend_id = postBody and postBody.friend_id

            if friend_id and not conversation_id then
                conversation_id = (require(AppChat.Models.ConversationChannels)).getFriendConversationId({friend_id})
            end

            local ModalSequence = require(Parent.AppChatNetworking).Constants.ModalSequence
            local modal_sequence = postBody and postBody.modal_sequence

            if modal_sequence ~= ModalSequence.ConversationOverlay then
                if modal_sequence ~= ModalSequence.ConversationTopModal then
                    if modal_sequence ~= ModalSequence.ConversationBottomModal then
                        (require(AppChat.Logger)):warning((("GetModalSequence.Succeeded with unsupported modal sequence: %*"):format(modal_sequence)))
                    elseif conversation_id and a1.responseBody ~= nil then
                        require(AppChat.Stores.GetModalsStore)(false).setConversationBottomModal(conversation_id, a1.responseBody)
                    end
                elseif conversation_id and a1.responseBody ~= nil then
                    require(AppChat.Stores.GetModalsStore)(false).setConversationTopModal(conversation_id, a1.responseBody)
                end
            elseif conversation_id and a1.responseBody ~= nil then
                require(AppChat.Stores.GetModalsStore)(false).setConversationOverlay(conversation_id, a1.responseBody)
            end

            return false
        end
    )

    ActionHandlers.register(
        a1,
        "GetPendingStateModal_Succeeded",
        function(a1) -- Line: 98; upvalues: AppChat (upval)
            local postBody = a1.postBody and a1.postBody.conversation_id

            if postBody and a1.responseBody ~= nil then
                require(AppChat.Stores.GetModalsStore)(false).setPendingStateModal(postBody, a1.responseBody)
            end

            return false
        end
    )

    ActionHandlers.register(
        a1,
        "DismissedChatModal",
        function(a1) -- Line: 105; upvalues: AppChat (upval)
            require(AppChat.Stores.GetModalsStore)(false).dismissedChatModal(a1.modalSequence, a1.key)
            return false
        end
    )

    ActionHandlers.register(
        a1,
        "DismissedAllConversationModalsForSequence",
        function(a1) -- Line: 109; upvalues: AppChat (upval)
            require(AppChat.Stores.GetModalsStore)(false).dismissedAllConversationModalsForSequence(a1.modalSequence)
            return false
        end
    )

    ActionHandlers.register(
        a1,
        "RemovedConversation",
        function(a1) -- Line: 113; upvalues: AppChat (upval)
            require(AppChat.Stores.GetModalsStore)(false).removedConversation(a1.conversationId)
            return false
        end
    )

    ActionHandlers.register(
        a1,
        "FriendConversationCreated",
        function(a1) -- Line: 117; upvalues: AppChat (upval)
            require(AppChat.Stores.GetModalsStore)(false).friendConversationCreated(a1.oldFriendConversationId, a1.newConversationId)
            return false
        end
    )

    ActionHandlers.register(
        a1,
        "DEBUG_ShowChatLandingAgeVerifiedTimedModal",
        function() -- Line: 122; upvalues: AppChat (upval)
            local DebugModalConfigurations = require(AppChat.Models.DebugModalConfigurations)
            require(AppChat.Stores.GetModalsStore)(false).setChatLandingModal(DebugModalConfigurations.chatLandingAgeVerifiedTimedModal())

            return false
        end
    )

    ActionHandlers.register(
        a1,
        "DEBUG_ShowAppChatFaeUpsell",
        function() -- Line: 127; upvalues: AppChat (upval)
            local DebugModalConfigurations = require(AppChat.Models.DebugModalConfigurations)
            require(AppChat.Stores.GetModalsStore)(false).setChatLandingModal(DebugModalConfigurations.faeUpsell())

            return false
        end
    )

    ActionHandlers.register(
        a1,
        "DEBUG_ShowNewTCOverlay",
        function(a1) -- Line: 132; upvalues: AppChat (upval)
            local DebugModalConfigurations = require(AppChat.Models.DebugModalConfigurations)
            require(AppChat.Stores.GetModalsStore)(false).setConversationOverlay(a1.conversationId, DebugModalConfigurations.conversationOverlay(a1.modalVariant))

            return false
        end
    )

    ActionHandlers.register(
        a1,
        "DEBUG_ShowNewTopModal",
        function(a1) -- Line: 140; upvalues: AppChat (upval)
            local DebugModalConfigurations = require(AppChat.Models.DebugModalConfigurations)
            require(AppChat.Stores.GetModalsStore)(false).setConversationTopModal(a1.conversationId, DebugModalConfigurations.conversationTopModal(a1.modalVariant))

            return false
        end
    )

    ActionHandlers.register(
        a1,
        "DEBUG_DismissChatLandingModal",
        function() -- Line: 148; upvalues: AppChat (upval)
            require(AppChat.Stores.GetModalsStore)(false).setChatLandingModal(nil)
            return false
        end
    )
end

return function(a1)
    -- Line: 154
    -- upvalues: ActionHandlers (val), AppChat (val), FFlagAppChatUseSignalsForChatSettings (val)
    -- upvalues: FFlagAppChatUseSignalsForModals (val), registerModalsHandlers (val)
    ActionHandlers.register(
        a1,
        "EnteredChatFromEntryPoint",
        function(a1) -- Line: 155; upvalues: AppChat (upval)
            require(AppChat.Stores.GetLastEntryPointStore)(false).enteredChatFromEntryPoint(a1.entryPoint)
            return false
        end
    )

    ActionHandlers.register(
        a1,
        "NavigateIntoChat",
        function(a1) -- Line: 161; upvalues: AppChat (upval)
            require(AppChat.Stores.GetExternalNavigationRequestStore)(false).navigateIntoChat(a1.screen, a1.params)
            return false
        end
    )

    if FFlagAppChatUseSignalsForChatSettings then
        local u14 = nil
        local u15 = false

        local function clearUserChatState() -- Line: 171; upvalues: AppChat (upval)
            local GetFriendsChatMetadataStore = require(AppChat.Stores.GetFriendsChatMetadataStore)
            local v1 = require(AppChat.Stores.GetFriendsChatSettingsStore)(false)

            GetFriendsChatMetadataStore(false).clear()
            v1.clearDebugGroupChatToggle()
            v1.setThirdPartyChatRestrictionStatus(v1.getThirdPartyChatRestrictionStatus(false))
        end

        ActionHandlers.register(
            a1,
            "GetMetadata_Succeeded",
            function(a1) -- Line: 180; upvalues: AppChat (upval)
                local GetFriendsChatMetadataStore = require(AppChat.Stores.GetFriendsChatMetadataStore)
                local GetFriendsChatSettingsStore = require(AppChat.Stores.GetFriendsChatSettingsStore)

                GetFriendsChatMetadataStore(false).updateFriendsChatMetadata(a1.responseBody)
                GetFriendsChatSettingsStore(false).clearDebugGroupChatToggle()

                return false
            end
        )

        ActionHandlers.register(
            a1,
            "ThirdPartyChatSettingsLoaded",
            function(a1) -- Line: 187; upvalues: AppChat (upval)
                require(AppChat.Stores.GetFriendsChatSettingsStore)(false).setThirdPartyChatRestrictionStatus(a1.status)
                return false
            end
        )

        ActionHandlers.register(
            a1,
            "Debug_GroupChatEnabledToggled",
            function(a1) -- Line: 192; upvalues: AppChat (upval)
                require(AppChat.Stores.GetFriendsChatSettingsStore)(false).toggleDebugGroupChatEnabled()
                return false
            end
        )

        ActionHandlers.register(
            a1,
            "ClearUserSpecificData",
            function(a1) -- Line: 197; upvalues: u15 (ref), u14 (ref), clearUserChatState (val)
                u15 = true
                u14 = nil

                clearUserChatState()

                return false
            end
        )

        ActionHandlers.register(
            a1,
            "SetLocalUserId",
            function(a1) -- Line: 203; upvalues: u14 (ref), u15 (ref), clearUserChatState (val); types: a1: table
                local v1
                local userId = a1.userId
                local v2 = false

                if u14 ~= nil then
                    v2 = userId ~= u14
                end

                if u15 or v2 then
                    clearUserChatState()
                end

                if typeof(userId) ~= "string" then
                    v1 = false
                elseif userId ~= "" then
                    local v3 = tonumber(userId)
                    v1 = if v3 == nil then true else v3 > 0
                else
                    v1 = false
                end

                if v1 then
                    u14 = userId
                    u15 = false
                elseif u14 ~= nil then
                    u14 = nil
                    u15 = true
                end

                return false
            end
        )
    end

    if FFlagAppChatUseSignalsForModals then
        registerModalsHandlers(a1)
    end
end