-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.BubbleChatApp.withSignalsData
-- Decompile time: 2.47 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local useSignalState = require(Parent.SignalsReact).useSignalState
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local ExpChatShared = require(Parent.ExpChatShared)
local getFFlagUseCharacterStore = ExpChatShared.Flags.getFFlagUseCharacterStore
local GetFFlagExpChatUseVoiceParticipantsStore = SharedFlags.GetFFlagExpChatUseVoiceParticipantsStore
local GetCharacterStore = require(ExpChat.Stores.GetCharacterStore)

require(ExpChat.Stores.GetCharacterStore.createCharacterStore)

local GetVoiceStore = require(ExpChat.Stores.GetVoiceStore)
require(ExpChat.Stores.GetVoiceStore.createVoiceStore)

local u45 = if not getFFlagUseCharacterStore() then nil else GetCharacterStore(false)
local u53 = if not GetFFlagExpChatUseVoiceParticipantsStore() then nil else GetVoiceStore(false)

return function(a1)
    -- Line: 28
    -- upvalues: getFFlagUseCharacterStore (val), u45 (val), useSignalState (val)
    -- upvalues: GetFFlagExpChatUseVoiceParticipantsStore (val), u53 (val), ExpChatShared (val), React (val)
    return function(a1_2)
        -- Line: 29
        -- upvalues: getFFlagUseCharacterStore (upval), u45 (upval), useSignalState (upval)
        -- upvalues: GetFFlagExpChatUseVoiceParticipantsStore (upval), u53 (upval), ExpChatShared (upval), React (upval)
        -- upvalues: a1 (val)
        -- types: a1_2: table
        local v1 = nil

        if getFFlagUseCharacterStore() and u45 then
            local getCharacters = u45.getCharacters
            v1 = useSignalState(getCharacters)
        end

        local v2 = nil

        if GetFFlagExpChatUseVoiceParticipantsStore() and u53 then
            local getVoiceParticipants = u53.getVoiceParticipants
            v2 = useSignalState(getVoiceParticipants)
        end

        local v3 = nil
        local context = ExpChatShared.context
        local messagesStore = context and context.messagesStore

        if messagesStore then
            local getMockUserIdToPartOrModel = messagesStore.getMockUserIdToPartOrModel
            v3 = useSignalState(getMockUserIdToPartOrModel)
        end

        local v4 = table.clone(a1_2)

        if getFFlagUseCharacterStore() then
            v4.characters = v1
        end

        if GetFFlagExpChatUseVoiceParticipantsStore() then
            v4.voiceParticipants = v2
        end

        if v3 then
            v4.mockUserIdToPartOrModel = v3
        end

        return React.createElement(a1, v4)
    end
end