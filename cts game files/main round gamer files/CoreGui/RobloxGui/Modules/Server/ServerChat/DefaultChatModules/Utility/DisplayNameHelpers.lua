-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerChat.DefaultChatModules.Utility.DisplayNameHelpers
-- Decompile time: 2.66 ms

local Players = game:GetService("Players")
local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local u20 = {ChattingToSelf = 1, NoMatches = 2, MultipleMatches = 3}

return {
    CommandErrorCodes = u20,
    getUserNameFromChattedName = function(a1, a2, a3) -- Line: 14; upvalues: u20 (val), Players (val), ChatSettings (val)
        if a2 == a1 then
            return a2, u20.ChattingToSelf
        end

        local Players_2 = Players:GetPlayers()

        for k, v in pairs(Players_2) do
            if (string.lower(v.Name)) == string.lower(a1) then
                return v.Name, nil
            end
        end

        local v1 = 0
        local Name = nil

        if ChatSettings.PlayerDisplayNamesEnabled then
            for k2, i in pairs(Players_2) do
                if i.Name ~= a2
                    and (string.lower(i.DisplayName)) == string.lower(a1) then
                    v1 = v1 + 1
                    Name = i.Name
                end
            end
        end

        if v1 == 1 then
            return Name, nil
        end

        if v1 == 0 then
            if a3 == a1 then
                return a3, u20.ChattingToSelf
            end

            return a1, u20.NoMatches
        end

        if v1 >= 2 then
            return a1, u20.MultipleMatches
        end
    end,
    getUsersWithDisplayNameString = function(a1, a2) -- Line: 56; upvalues: Players (val)
        local v1 = {}
        local v2 = ""

        for k, v in pairs((Players:GetPlayers())) do
            if v.Name ~= a2 and (string.lower(v.DisplayName)) == string.lower(a1) then
                table.insert(v1, v.Name)
            end
        end

        for k2, i in pairs(v1) do
            v2 = if k2 == #v1 then v2 .. "@" .. i else v2 .. "@" .. i .. ", "
        end

        return v2
    end,
}