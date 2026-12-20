-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Gun["155mm XM297E2"].Config.CamShakeGun
-- Decompile time: 2.18 ms

local v1 = {}
local RunService = game:GetService("RunService")

function v1.ShakeCam(a1, a2) -- Line: 4; upvalues: RunService (val)
    local v1 = a2 * (shared.CameraShake or 0)

    if v1 > 0 then
        local u20
        local u9 = math.random() * 100
        local u10 = 0
        local u12 = 30 * v1
        local u13 = 0

        if not (a1 <= 130) then
            u20 = 1.3 + (a1 - 130) / 400
        else
            u20 = a1 / 100

            if not u20 then
                u20 = 1.3 + (a1 - 130) / 400
            end
        end

        local gunConns = shared.gunConns
        local u23 = nil
        u23 = (RunService.Heartbeat:Connect(function(a1)
            -- Line: 17
            -- upvalues: u13 (ref), u20 (val), u10 (ref), u9 (val), u12 (val), u23 (ref), gunConns (val)
            local v1

            if not (u13 <= u20) then
                shared.xShake = 0
                shared.yShake = 0

                u23:Disconnect()

                if gunConns then
                    v1 = table.find(gunConns, u23)

                    if v1 then
                        table.remove(gunConns, v1)
                    end
                end

                return
            end

            u10 = u10 + a1 * 4
            v1 = u10 + u9
            local v2 = u12 * (u20 - u13 / u20)
            local v3 = math.noise(v1, 0, 0) * v2 * 4
            local v4 = math.noise(0, v1, 0) * v2 * 4
            v2 = math.max(0.01 * (u20 - u13), 0)
            shared.xShake = v2 * v3
            shared.yShake = v2 * v4
            u13 = u13 + a1
        end))

        if gunConns then
            table.insert(gunConns, u23)
        end
    end
end

return v1