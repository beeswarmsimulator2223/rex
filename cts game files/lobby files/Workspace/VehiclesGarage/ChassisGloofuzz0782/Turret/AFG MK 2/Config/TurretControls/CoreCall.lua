-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.CoreCall
-- Decompile time: 1.63 ms

return function(a1) -- Line: 1
    task.defer(function() -- Line: 2; upvalues: a1 (val)
        local StarterGui = game:GetService("StarterGui")
        local RunService = game:GetService("RunService")

        local function coreCall(a1, ...) -- Line: 11; upvalues: StarterGui (val), RunService (val)
            local v1 = {}

            for i = 1, 8 do
                v1 = {(pcall(StarterGui[a1], StarterGui, ...))}

                if v1[1] then
                    break
                end

                RunService.Stepped:Wait()
            end

            return unpack(v1)
        end

        local BindableEvent = Instance.new("BindableEvent")

        coreCall("SetCore", "ResetButtonCallback", BindableEvent)

        local _shared = shared
        _shared.rb = BindableEvent.Event:Once(function() -- Line: 28; upvalues: a1 (upval), BindableEvent (val)
            a1.bailOut()
            BindableEvent:Destroy()
        end)
    end)
end