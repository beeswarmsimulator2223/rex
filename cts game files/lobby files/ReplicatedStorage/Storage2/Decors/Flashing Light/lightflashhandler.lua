-- Script path: game:GetService("ReplicatedStorage").Storage2.Decors["Flashing Light"].lightflashhandler
-- Decompile time: 0.67 ms

local Parent = script.Parent
local Light = script.Parent.PrimaryPart:WaitForChild("Light")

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