-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.ExperienceDetailsSheet.Join.listenForTeleportFailure
-- Decompile time: 1.07 ms

local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")

return function(a1) -- Line: 15; upvalues: Players (val), TeleportService (val); types: a1: function
    local LocalPlayer = Players.LocalPlayer
    local u3 = nil
    u3 = (TeleportService.TeleportInitFailed:Connect(function(a1_2)
        -- Line: 27
        -- upvalues: LocalPlayer (val), u3 (ref), a1 (val)
        if a1_2 == LocalPlayer then
            if u3 ~= nil then
                u3:Disconnect()

                u3 = nil
            end

            a1()
        end
    end))

    return function() -- Line: 18; upvalues: u3 (ref)
        if u3 ~= nil then
            u3:Disconnect()

            u3 = nil
        end
    end
end