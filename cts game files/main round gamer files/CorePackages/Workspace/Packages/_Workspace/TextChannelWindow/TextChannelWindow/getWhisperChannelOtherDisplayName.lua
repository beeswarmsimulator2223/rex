-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.getWhisperChannelOtherDisplayName
-- Decompile time: 1.08 ms

local Players = game:GetService("Players")
return function(a1, a2) -- Line: 9; upvalues: Players (val); types: a1: userdata, a2: string
    local PlayerByUserId

    for i, j in a1:GetChildren() do
        if j:IsA("TextSource") and tostring(j.UserId) ~= a2 then
            PlayerByUserId = Players:GetPlayerByUserId(j.UserId)

            if PlayerByUserId then
                return PlayerByUserId.DisplayName
            end
        end
    end

    return nil
end