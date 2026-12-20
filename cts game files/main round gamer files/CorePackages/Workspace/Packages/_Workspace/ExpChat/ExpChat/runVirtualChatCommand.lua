-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.runVirtualChatCommand
-- Decompile time: 4.74 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local SharedFlags = require(Parent.SharedFlags)
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)
local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore
local Analytics = ExpChatShared.Analytics
local FFlagExpChatReportVirtualCommandTelemetry = ExpChatShared.Flags.FFlagExpChatReportVirtualCommandTelemetry
local context = ExpChatShared.context
local u32 = ExpChatShared.Logger:new("ExpChat/" .. script.Name)

return function(a1, a2, a3, a4)
    -- Line: 21
    -- upvalues: context (val), u32 (val), FFlagExpChatReportVirtualCommandTelemetry (val), Analytics (val)
    -- upvalues: GetMessagesStore (val), FFlagExpChatUseChannelTabsStore (val), GetChannelTabsStore (val)
    -- types: a1: string, a2: number, a3: table, a4: string
    if not context.translator then
        u32:warning("context.translator is nil, cannot execute command")
        return false
    end

    for i, v in ipairs(a3) do
        for i2, i3 in ipairs(v.alias) do
            if a1 ~= i3 and string.find(a1, "^" .. i3 .. "%s") == nil then
                continue
            end

            if FFlagExpChatReportVirtualCommandTelemetry then
                Analytics:reportTextChatCommandClientSent(v.name)
            end

            task.spawn(function()
                -- Line: 38
                -- upvalues: v (val), context (upval), a2 (val), a1 (val), GetMessagesStore (upval), a4 (val)
                -- upvalues: FFlagExpChatUseChannelTabsStore (upval), GetChannelTabsStore (upval)
                local v1 = v.clientRun(context.store, a2, a1, context)

                if v1 ~= nil then
                    local args, translator_2, v2
                    local key = v1.key
                    local v3 = nil

                    if type(key) ~= "string" then
                        if type(key) == "table" and #key > 0 then
                            v2 = {}

                            for i, j in key do
                                translator_2 = context.translator
                                args = v1.args

                                table.insert(v2, (translator_2:FormatByKey(j, args)))
                            end

                            v3 = table.concat(v2, "\n")
                        end
                    elseif key ~= "" then
                        v3 = context.translator:FormatByKey(key, v1.args)
                    elseif type(key) == "table" and #key > 0 then
                        v2 = {}

                        for k, n in key do
                            translator_2 = context.translator
                            args = v1.args

                            table.insert(v2, (translator_2:FormatByKey(n, args)))
                        end

                        v3 = table.concat(v2, "\n")
                    end

                    if v3 then
                        GetMessagesStore(false).addSystemMessage(v3, a4, v1.metadata)

                        if FFlagExpChatUseChannelTabsStore then
                            GetChannelTabsStore(false).markChannelUnread(a4)
                        end
                    end
                end
            end)

            return true
        end
    end

    return false
end