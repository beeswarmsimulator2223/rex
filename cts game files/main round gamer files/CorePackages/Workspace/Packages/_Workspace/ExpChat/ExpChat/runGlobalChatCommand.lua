-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.runGlobalChatCommand
-- Decompile time: 4.69 ms

local v1, v2
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local SharedFlags = require(Parent.SharedFlags)
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)
local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore
local context = ExpChatShared.context
local GlobalCommands = ExpChatShared.GlobalCommands
local u30 = ExpChatShared.Logger:new("ExpChat/" .. script.Name)

return function(a1, a2)
    -- Line: 16
    -- upvalues: context (val), u30 (val), GlobalCommands (val), GetMessagesStore (val)
    -- upvalues: FFlagExpChatUseChannelTabsStore (val), GetChannelTabsStore (val)
    -- types: a1: string, a2: number
    local args, key, translator_2, v1, v2, v3

    if not context.translator then
        u30:warning("context.translator is nil, cannot execute command")
        return false
    end

    for i, v in ipairs(GlobalCommands.getGlobalEnabledCommands()) do
        for i2, i3 in ipairs(v.alias) do
            if v4 ~= i3 and string.find(v4, "^" .. i3 .. "%s") == nil then
                continue
            end

            v1 = v.clientRun(context.store, v5, v4, context)

            if v1 ~= nil then
                key = v1.key
                v2 = nil

                if type(key) ~= "string" then
                    if type(key) == "table" and #key > 0 then
                        v3 = {}

                        for j, k in key do
                            translator_2 = context.translator
                            args = v1.args

                            table.insert(v3, (translator_2:FormatByKey(k, args)))
                        end

                        v2 = table.concat(v3, "\n")
                    end
                elseif key ~= "" then
                    v2 = context.translator:FormatByKey(key, v1.args)
                elseif type(key) == "table" and #key > 0 then
                    v3 = {}

                    for n, m in key do
                        translator_2 = context.translator
                        args = v1.args

                        table.insert(v3, (translator_2:FormatByKey(m, args)))
                    end

                    v2 = table.concat(v3, "\n")
                end

                if v2 then
                    GetMessagesStore(false).addSystemMessage(v2, "RBXGlobal")

                    if FFlagExpChatUseChannelTabsStore then
                        GetChannelTabsStore(false).markChannelUnread("RBXGlobal")
                    end
                end
            end

            return true
        end
    end

    return false
end