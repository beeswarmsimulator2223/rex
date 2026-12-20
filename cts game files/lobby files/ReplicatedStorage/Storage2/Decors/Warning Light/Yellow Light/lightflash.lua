-- Script path: game:GetService("ReplicatedStorage").Storage2.Decors["Warning Light"]["Yellow Light"].lightflash
-- Decompile time: 1.20 ms

local Parent = script.Parent
local Light1 = Parent:FindFirstChild("Light1")
local Light2 = Parent:FindFirstChild("Light2")

task.defer(function() -- Line: 7; upvalues: Parent (val), Light1 (val), Light2 (val)
    while Parent do
        if not Light1
            or not Light2
            or not Light1:IsDescendantOf(workspace)
            or not Light2:IsDescendantOf(workspace) then
            break
        end

        Light1.Material = Enum.Material.Neon
        Light1.Light.Enabled = true
        Light2.Material = Enum.Material.Glass
        Light2.Light.Enabled = false

        task.wait(1)

        Light2.Material = Enum.Material.Neon
        Light2.Light.Enabled = true
        Light1.Material = Enum.Material.Glass
        Light1.Light.Enabled = false

        task.wait(1)
    end
end)

return {}