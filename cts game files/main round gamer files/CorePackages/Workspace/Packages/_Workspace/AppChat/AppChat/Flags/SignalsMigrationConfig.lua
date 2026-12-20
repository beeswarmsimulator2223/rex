-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Flags.SignalsMigrationConfig
-- Decompile time: 1.38 ms

local FFlagAppChatReadMessageListFromSignalsStore = require(script.Parent.FFlagAppChatReadMessageListFromSignalsStore)
local FFlagAppChatUseViewRecyclerMessageList = require(script.Parent.FFlagAppChatUseViewRecyclerMessageList)
local FFlagAppChatIncrementalPaginationProjection = require(script.Parent.FFlagAppChatIncrementalPaginationProjection)

return {
    shouldReadMessageListFromSignalsStore = FFlagAppChatReadMessageListFromSignalsStore,
    shouldUseViewRecyclerMessageList = FFlagAppChatUseViewRecyclerMessageList
        and FFlagAppChatIncrementalPaginationProjection and FFlagAppChatReadMessageListFromSignalsStore,
}