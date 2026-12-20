-- Script path: game:GetService("Chat").ChatModules.Utility.DisplayNameHelpers
-- Decompile time: 3.35 ms

local Players = game:GetService("Players")
local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local u20 = require(ClientChatModules:WaitForChild("ChatSettings"))
local u21 = {ChattingToSelf = 1, NoMatches = 2, MultipleMatches = 3}

return {
    CommandErrorCodes = u21,
    getUserNameFromChattedName = function(a1, a2, a3) -- Line: 12; upvalues: u21 (val), Players (val), u20 (val)
        if a2 == a1 then
            return a2, u21.ChattingToSelf
        end

        local Players_2 = Players:GetPlayers()

        for k, v in pairs(Players_2) do
            if (string.lower(v.Name)) == string.lower(a1) then
                return v.Name, nil
            end
        end

        local v1 = 0
        local Name = nil

        if u20.PlayerDisplayNamesEnabled then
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
                return a3, u21.ChattingToSelf
            end

            return a1, u21.NoMatches
        end

        if v1 >= 2 then
            return a1, u21.MultipleMatches
        end
    end,
    getUsersWithDisplayNameString = function(a1, a2) -- Line: 51; upvalues: Players (val)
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