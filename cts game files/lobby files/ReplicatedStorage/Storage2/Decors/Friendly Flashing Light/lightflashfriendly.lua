-- Script path: game:GetService("ReplicatedStorage").Storage2.Decors["Friendly Flashing Light"].lightflashfriendly
-- Decompile time: 1.49 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
pcall(function() -- Line: 4; upvalues: LocalPlayer (val)
    local Parent = script.Parent
    local Light = (Parent:WaitForChild("yea")):WaitForChild("Light")
    local owner = Parent:WaitForChild("owner")

    task.defer(function() -- Line: 10; upvalues: Parent (val), Light (val), owner (val), LocalPlayer (upval)
        while task.wait(0.1) do
            if script and Parent and Light and owner then
                if owner.Value and owner.Value.Team == LocalPlayer.Team then
                    Light.Parent.Material = Enum.Material.Glass
                    Light.Enabled = false

                    task.wait(1)

                    if not Light.Parent then
                        break
                    end

                    Light.Parent.Material = Enum.Material.Neon
                    task.wait(0.1)
                    continue
                end

                if Light.Enabled then
                    Light.Parent.Material = Enum.Material.Glass
                    Light.Enabled = false
                end
            end
        end
    end)
end)