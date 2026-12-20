-- Script path: game:GetService("ReplicatedStorage").WeatherResources.Modules.SetLights
-- Decompile time: 1.65 ms

function SetLights(a1, a2, a3) -- Line: 1
    local v1, v2 = a3, a1

    for k, v in pairs(a2) do
        for k2, i in pairs(v:GetChildren()) do
            if i.Name == "Light" then
                if i:FindFirstChild("PointLight") then
                    i.PointLight.Enabled = v2
                end

                if v2 ~= true then
                    i.FakeLight.Material = Enum.Material.SmoothPlastic
                else
                    i.FakeLight.Material = Enum.Material.Neon
                end
            end
        end
    end

    for k3, j in pairs(v1) do
        for k4, k5 in pairs(j:GetChildren()) do
            if k5.Name == "Sign" then
                if k5:FindFirstChild("Light1") then
                    k5.Light1.DL.Enabled = v2
                end

                if k5:FindFirstChild("Light2") then
                    k5.Light2.DL.Enabled = v2
                end
            end
        end
    end
end

return SetLights