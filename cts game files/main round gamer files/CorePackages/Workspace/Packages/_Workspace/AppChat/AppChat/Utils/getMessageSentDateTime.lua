-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getMessageSentDateTime
-- Decompile time: 1.34 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local parseIsoDateUnixMillis = require(AppChat.Utils.parseIsoDateUnixMillis)

local function parseIsoDate(a1) -- Line: 16; upvalues: parseIsoDateUnixMillis (val); types: a1: string?
    if type(a1) ~= "string" then
        return nil
    end

    local v1 = parseIsoDateUnixMillis(a1)

    if v1 ~= nil then
        return (DateTime.fromUnixTimestampMillis(v1))
    end

    return nil
end

return function(a1) -- Line: 25; upvalues: parseIsoDateUnixMillis (val); types: a1: table
    local sent = a1.sent

    if sent == nil then
        local created_at = a1.created_at or a1.createdAt

        if type(created_at) ~= "string" then
            return nil
        end

        local v1 = parseIsoDateUnixMillis(created_at)

        if v1 ~= nil then
            return (DateTime.fromUnixTimestampMillis(v1))
        end

        return nil
    end

    if type(sent) ~= "string" then
        return sent
    end

    if type(sent) ~= "string" then
        return nil
    end

    local v2 = parseIsoDateUnixMillis(sent)

    if v2 ~= nil then
        return (DateTime.fromUnixTimestampMillis(v2))
    end

    return nil
end