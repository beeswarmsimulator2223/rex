-- Script path: game:GetService("ReplicatedStorage").Hulls["XT4 Fyxen"].Hull.Armour.LoD.lightflashfriendly
-- Decompile time: 7.41 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
pcall(function() -- Line: 4; upvalues: LocalPlayer (val)
    local Parent = script.Parent
    local yea = Parent:WaitForChild("yea")
    local owner = Parent:WaitForChild("owner")
    local u12 = (function() -- Line: 9; upvalues: yea (val)
        local v1 = {}

        for i, v in ipairs(yea:GetChildren()) do
            if v:IsA("Attachment") then
                for i2, i3 in ipairs(v:GetChildren()) do
                    if i3:IsA("Light") then
                        table.insert(v1, i3)
                    end
                end
            end
        end

        return v1
    end)()
    local u15 = nil

    local function setState(a1) -- Line: 26; upvalues: u15 (ref), yea (val), u12 (val)
        if a1 == u15 then
            return
        end

        u15 = a1
        yea.Material = a1 and Enum.Material.Neon or Enum.Material.Glass

        for i, v in ipairs(u12) do
            v.Enabled = a1
        end
    end

    if u15 ~= false then
        u15 = false
        yea.Material = Enum.Material.Glass

        for i, v in ipairs(u12) do
            v.Enabled = false
        end
    end

    task.defer(function() -- Line: 37; upvalues: yea (val), owner (val), LocalPlayer (upval), u15 (ref), u12 (val)
        while task.wait(0.1) do
            if script and yea and owner then
                if owner.Value and owner.Value.Team == LocalPlayer.Team then
                    if u15 ~= false then
                        u15 = false
                        yea.Material = Enum.Material.Glass

                        for i, v in ipairs(u12) do
                            v.Enabled = false
                        end
                    end

                    task.wait(1)

                    if not yea.Parent then
                        break
                    end

                    if u15 ~= true then
                        u15 = true
                        yea.Material = Enum.Material.Neon or Enum.Material.Glass

                        for i2, i3 in ipairs(u12) do
                            i3.Enabled = true
                        end
                    end

                    task.wait(0.1)
                    continue
                end

                if u15 ~= false then
                    u15 = false
                    yea.Material = Enum.Material.Glass

                    for i4, j in ipairs(u12) do
                        j.Enabled = false
                    end
                end
            end
        end
    end)
end)