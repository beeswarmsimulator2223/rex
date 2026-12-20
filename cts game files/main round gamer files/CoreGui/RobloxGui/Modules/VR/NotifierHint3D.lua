-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR.NotifierHint3D
-- Decompile time: 1.81 ms

local v1 = {}
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local u42 = require(CorePackages.Workspace.Packages.AppCommonLib).Create("ImageLabel")({
    Name = "NotificationObject",
    BackgroundTransparency = 1,
    Image = "rbxasset://textures/ui/VR/notifier_glow.png",
    ImageTransparency = 0,
    BorderSizePixel = 0,
    Position = UDim2.new(0.5, -860, 1, -301),
    Size = UDim2.new(0, 1700, 0, 1000),
})
v1.DEFAULT_DURATION = 5
local u46 = (function() -- Line: 30; upvalues: RunService (val), u42 (val), RobloxGui (val)
    local v1 = {}
    local u1 = nil

    function v1.Init(a1, a2) -- Line: 39; upvalues: u1 (ref), RunService (upval), u42 (upval), RobloxGui (upval)
        local u3 = tick()
        local u4 = u3 + a2

        if u1 then
            u1:disconnect()

            u1 = nil
        end

        u1 = RunService.RenderStepped:connect(function()
            -- Line: 47
            -- upvalues: u4 (val), a1 (val), u42 (upval), RobloxGui (upval), u3 (val)
            if u4 <= tick() then
                a1:Cancel()
                return
            end

            u42.Parent = RobloxGui
            local v1 = (math.sin(((tick()) - u3) * 2.5 + 1.5707963267948966) + 1) / 2
            u42.ImageTransparency = v1 * 0.5 + 0.5
        end)
    end

    function v1.Cancel(a1) -- Line: 62; upvalues: u1 (ref), u42 (upval)
        if u1 then
            u1:disconnect()

            u1 = nil
        end

        u42.Parent = nil
    end

    return v1
end)()

function v1.BeginNotification(a1, a2) -- Line: 75; upvalues: u46 (val)
    a1:CancelNotification()
    u46:Init(a2 or a1.DEFAULT_DURATION)
end

function v1.CancelNotification(a1) -- Line: 80; upvalues: u46 (val)
    u46:Cancel()
end

return v1