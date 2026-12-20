-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.shouldSendHighFrequencyTelemetry
-- Decompile time: 0.71 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
return function(a1) -- Line: 3; upvalues: LocalPlayer (val)
    if LocalPlayer and LocalPlayer.UserId % 10000 < a1 then
        return true
    end

    return false
end