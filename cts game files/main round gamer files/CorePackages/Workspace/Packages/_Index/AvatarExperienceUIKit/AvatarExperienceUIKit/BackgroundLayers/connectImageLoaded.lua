-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.BackgroundLayers.connectImageLoaded
-- Decompile time: 1.19 ms

local RunService = game:GetService("RunService")
return function(a1, a2, a3) -- Line: 3; upvalues: RunService (val); types: a1: userdata, a2: function, a3: userdata?
    local Heartbeat = a3 or RunService.Heartbeat
    local u6 = nil
    u6 = (Heartbeat:Connect(function() -- Line: 10; upvalues: a1 (val), u6 (ref), a2 (val)
        if not a1.Parent then
            u6:Disconnect()
            return
        end

        if a1.IsLoaded then
            u6:Disconnect()
            a2()
        end
    end))

    return u6
end