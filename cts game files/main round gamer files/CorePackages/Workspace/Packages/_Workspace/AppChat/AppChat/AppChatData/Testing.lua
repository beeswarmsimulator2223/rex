-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.AppChatData.Testing
-- Decompile time: 2.75 ms

local AppChat = script:FindFirstAncestor("AppChat")
local GetConversationMessageListStore = require(AppChat.Stores.GetConversationMessageListStore)
local GetConversationMessageStore = require(AppChat.Stores.GetConversationMessageStore)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local GetUnreadMessageCountStore = require(AppChat.Stores.GetUnreadMessageCountStore)
local searchIntroducedConversationIds = require(AppChat.Stores.searchIntroducedConversationIds)
local Ports = require(AppChat.AppChatData.Ports)
local createHttpPort = require(AppChat.AppChatData.Ports.createHttpPort)
local createFakeRealtime = require(script.createFakeRealtime)
local createFakeServer = require(script.createFakeServer)
local u42 = nil

local function clearStores()
    -- Line: 26
    -- upvalues: GetConversationStore (val), GetConversationMessageStore (val), GetConversationMessageListStore (val)
    -- upvalues: GetUnreadMessageCountStore (val), searchIntroducedConversationIds (val)
    GetConversationStore(false).clear()
    GetConversationMessageStore(false).clear()
    GetConversationMessageListStore(false).clear()
    GetUnreadMessageCountStore(false).reset()
    searchIntroducedConversationIds.clear()
end

return {
    install = function()
        -- Line: 35
        -- upvalues: u42 (ref), Ports (val), createFakeServer (val), createFakeRealtime (val), createHttpPort (val)
        -- upvalues: clearStores (val)
        local restore
        assert(u42 == nil, "AppChatData.Testing.install() called again before restore()")

        local current = Ports.current
        local v1 = createFakeServer()
        local v2 = createFakeRealtime()
        Ports.current = {http = createHttpPort(v1.request), realtime = v2.port}

        clearStores()

        function restore()
            -- Line: 48
            -- upvalues: u42 (upval), restore (val), Ports (upval), current (val), clearStores (upval)
            if u42 ~= restore then
                return
            end

            Ports.current = current
            clearStores()

            u42 = nil
        end

        u42 = restore

        return {server = v1, realtime = v2, restore = restore}
    end,
}