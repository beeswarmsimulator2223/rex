-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Helpers.getPlayerFromPart
-- Decompile time: 1.06 ms

local Players = game:GetService("Players")
return function(a1) -- Line: 4; upvalues: Players (val)
    local Character

    if not a1 then
        return nil
    end

    for k, v in pairs(Players:GetPlayers()) do
        Character = v.Character

        if Character and a1:IsDescendantOf(Character) then
            return v
        end
    end

    return nil
end