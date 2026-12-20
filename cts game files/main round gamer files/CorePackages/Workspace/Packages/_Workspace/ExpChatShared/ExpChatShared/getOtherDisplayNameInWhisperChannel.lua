-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.getOtherDisplayNameInWhisperChannel
-- Decompile time: 0.82 ms

local Players = game:GetService("Players")
return function(a1, a2) -- Line: 4; upvalues: Players (val); types: a1: userdata, a2: userdata
    local PlayerByUserId

    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("TextSource") then
            PlayerByUserId = Players:GetPlayerByUserId(v.UserId)

            if PlayerByUserId and PlayerByUserId ~= a2 then
                return PlayerByUserId.DisplayName
            end
        end
    end

    return nil
end