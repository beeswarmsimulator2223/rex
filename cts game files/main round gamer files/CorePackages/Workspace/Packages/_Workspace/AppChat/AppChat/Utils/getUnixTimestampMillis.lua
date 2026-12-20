-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getUnixTimestampMillis
-- Decompile time: 1.07 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local parseIsoDateUnixMillis = require(AppChat.Utils.parseIsoDateUnixMillis)

return function(a1) -- Line: 11; upvalues: parseIsoDateUnixMillis (val)
    if typeof(a1) == "DateTime" then
        return a1.UnixTimestampMillis
    end

    if type(a1) == "string" then
        return parseIsoDateUnixMillis(a1)
    end

    if type(a1) == "table" and a1.GetUnixTimestamp ~= nil then
        return (math.round((a1:GetUnixTimestamp()) * 1000))
    end

    return nil
end