-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.formatGlobalChatPrefix
-- Decompile time: 2.57 ms

local Players = game:GetService("Players")
local ExpChat = script:FindFirstAncestor("ExpChat")
local isGlobalMessagePrefixEnabled = require(ExpChat.isGlobalMessagePrefixEnabled)
local isGlobalChatMessage = require(ExpChat.isGlobalChatMessage)

return function(a1, a2, a3, a4)
    -- Line: 41
    -- upvalues: Players (val), isGlobalMessagePrefixEnabled (val), isGlobalChatMessage (val)
    -- types: a1: string, a2: table, a3: string?
    local v1 = a4 or Players

    if not isGlobalMessagePrefixEnabled() then
        return a1
    end

    if isGlobalChatMessage(a2) and #a1 ~= 0 then
        if a3 ~= nil and a3 ~= "" then
            local v2 = tonumber(a2.userId)

            if v2 ~= nil and v1:GetPlayerByUserId(v2) ~= nil then
                local LocalPlayer = v1.LocalPlayer

                if LocalPlayer ~= nil and v2 == LocalPlayer.UserId then
                    return a1
                end

                local v3, v4 = string.match(a1, "^(<font[^>]*>)(.*)$")

                if v3 ~= nil and v4 ~= nil then
                    return (("%*%* · %*"):format(v3, a3, v4))
                end

                return (("%* · %*"):format(a3, a1))
            end

            return a1
        end

        return a1
    end

    return a1
end