-- Script path: game:GetService("ReplicatedStorage").Drones.Normal.Body.lightflashhandler
-- Decompile time: 2.06 ms

local Parent = script.Parent
local Light = script.Parent.NavLights:WaitForChild("Light")

task.defer(function() -- Line: 6; upvalues: Light (val)
    while Light.Parent do
        Light.Shadows = shared.GlobalShadows.Value
        Light.Parent.Material = Enum.Material.Glass
        Light.Enabled = false

        task.wait(1)

        if not Light.Parent then
            break
        end

        Light.Parent.Material = Enum.Material.Neon
        Light.Enabled = shared.MapLights.Value

        task.wait(0.1)
    end
end)

return {}