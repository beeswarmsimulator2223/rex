-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.installReducer
-- Decompile time: 1.68 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Rodux = require(Parent.Rodux)
local FFlagAppChatUseSignalsForChatSettings = require(AppChat.Flags.FFlagAppChatUseSignalsForChatSettings)
local FFlagAppChatUseSignalsForModals = require(AppChat.Flags.FFlagAppChatUseSignalsForModals)

return function()
    -- Line: 7
    -- upvalues: Rodux (val), FFlagAppChatUseSignalsForChatSettings (val), AppChat (val)
    -- upvalues: FFlagAppChatUseSignalsForModals (val)
    return Rodux.combineReducers({
        ChatSettings = if not FFlagAppChatUseSignalsForChatSettings then
            require(AppChat.installReducer.ChatSettings)
        else
            nil,
        Conversations = require(AppChat.installReducer.Conversations),
        ConversationsAsync = require(AppChat.installReducer.ConversationsAsync),
        Friends = require(script.Friends),
        Modals = if not FFlagAppChatUseSignalsForModals then require(script.Modals) else nil,
        ParticipantMetadata = require(script.ParticipantMetadata),
        networkStatus = require(AppChat.Http.RoduxNetworking).installReducer(),
    })
end