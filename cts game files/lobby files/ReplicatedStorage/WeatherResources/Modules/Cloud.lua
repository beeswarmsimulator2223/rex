-- Script path: game:GetService("ReplicatedStorage").WeatherResources.Modules.Cloud
-- Decompile time: 1.18 ms

function CloudVisiblity(a1, a2, a3, a4, a5) -- Line: 1
    local v1, v2
    local v3 = a5 * 10
    local v4 = a5

    for i = 1, v3 do
        v1 = (a3[1].Transparency - a1) / 2 + a1
            + (a3[1].Transparency - a1) / 2
                * math.cos(i * 3.141592653589793 / (v4 * 10))
        v2 = (a4[1].Transparency - a2) / 2 + a2
            + (a4[1].Transparency - a2) / 2
                * math.cos(i * 3.141592653589793 / (v4 * 10))

        for k, v in pairs(a3) do
            v.Transparency = v1
        end

        for k2, j in pairs(a4) do
            j.Transparency = v2
        end

        wait(0.1)
    end

    for k3, k4 in pairs(a3) do
        k4.Transparency = a1
    end

    for k5, n in pairs(a4) do
        n.Transparency = a2
    end
end

return CloudVisiblity