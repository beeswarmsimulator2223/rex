-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.PlaneControls.ShellEject
-- Decompile time: 12.89 ms

local v1 = {}

local function initCasingCache(a1) -- Line: 5
    if not a1.CasingCache then
        a1.CasingCache = {}
    end
end

local function getCachedCasing(a1, a2) -- Line: 11
    local v1
    debug.profilebegin("getCachedCasing")

    if not a2.CasingCache[a1] then
        a2.CasingCache[a1] = {available = {}, inUse = {}}
    end

    local v2 = a2.CasingCache[a1]

    if #v2.available > 0 then
        v1 = table.remove(v2.available)
        v1.Transparency = 0
        v1.Anchored = false
        v1.CanCollide = true

        table.insert(v2.inUse, v1)
        debug.profileend()

        return v1
    end

    local v3 = a2.CasingTypes[a1]

    if not v3 then
        debug.profileend()
        return nil
    end

    v1 = v3:Clone()
    v1.CollisionGroup = "ShellCasing"
    v1.Parent = workspace.Projectiles
    v1.Anchored = false
    v1.CanCollide = true

    table.insert(v2.inUse, v1)
    debug.profileend()

    return v1
end

local function returnCasingToCache(a1, a2, a3) -- Line: 49
    debug.profilebegin("returnCasingToCache")

    if a3.CasingCache and a3.CasingCache[a2] then
        local v1 = a3.CasingCache[a2]

        for i, v in ipairs(v1.inUse) do
            if v == a1 then
                table.remove(v1.inUse, i)
                break
            end
        end

        a1.CFrame = CFrame.new((Vector3.new(0, 10000, 0)))
        a1.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        a1.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
        a1.Anchored = true
        a1.CanCollide = false

        if a1 and a1:FindFirstChild("Attachment") then
            local Attachment = a1.Attachment and a1.Attachment:FindFirstChild("EjectSmoke")

            if Attachment then
                Attachment.Enabled = false
            end
        end

        table.insert(v1.available, a1)
        debug.profileend()

        return
    end

    debug.profileend()
end

function v1.init(a1) -- Line: 85; upvalues: getCachedCasing (val), returnCasingToCache (val)
    if not a1.CasingCache then
        a1.CasingCache = {}
    end

    local chassis = a1.chassis

    if chassis then
        chassis.Destroying:Once(function() -- Line: 90; upvalues: a1 (val)
            for k, v in pairs(a1.CasingCache) do
                for i, i2 in ipairs(v.available) do
                    i2:Destroy()
                end

                for i3, j in ipairs(v.inUse) do
                    j:Destroy()
                end
            end

            table.clear(a1.CasingCache)
        end)
    end

    function a1.ejectShell(a1_2, a2, a3, a4)
        -- Line: 102
        -- upvalues: a1 (val), getCachedCasing (upval), returnCasingToCache (upval)
        local SecondaryGunBrick
        debug.profilebegin("ejectShell")

        local _next = next
        local v1 = nil

        for k, v in _next, a1_2, v1 do
            SecondaryGunBrick = v:FindFirstChild("SecondaryGunBrick")

            if not SecondaryGunBrick or SecondaryGunBrick and SecondaryGunBrick.Value == a4 then
                local u35 = v:GetAttribute("Velocity") or Vector3.new(0, 0, -20)
                task.delay(
                    v:GetAttribute("Delay") or 1,
                    function()
                        -- Line: 110
                        -- upvalues: a1 (upval), v (val), a3 (val), getCachedCasing (upval), a2 (val), u35 (val)
                        -- upvalues: returnCasingToCache (upval)
                        if a1.chassis and a1.chassis.Parent then
                            local Value
                            debug.profilebegin("ejectShellDelay")

                            if not v:FindFirstChild("ShellCasingType") then
                                Value = a3:GetAttribute("Casing")

                                if not Value then
                                    Value = "Default"
                                end
                            else
                                Value = v.ShellCasingType.Value

                                if not Value then
                                    Value = a3:GetAttribute("Casing")

                                    if not Value then
                                        Value = "Default"
                                    end
                                end
                            end

                            if not Value then
                                warn("no casing")
                                debug.profileend()

                                return
                            end

                            if not a1.CasingTypes[Value] then
                                warn("No casing model found for type: " .. tostring(Value))
                                debug.profileend()

                                return
                            end

                            debug.profilebegin("casingFromCache")

                            local u46 = getCachedCasing(Value, a1)

                            if not u46 then
                                warn("Failed to get casing from cache for type: " .. tostring(Value))
                                debug.profileend()

                                return
                            end

                            u46.CFrame = v.WorldCFrame
                                * CFrame.Angles(math.rad((math.random(-10, 10))), math.rad((math.random(-10, 10))), (math.rad((math.random(-10, 10)))))
                            u46.Size = Vector3.new(a2 / 200, a2 / 200, 4 * a2 / 200)

                            debug.profileend()
                            debug.profilebegin("Velocities")

                            u46.AssemblyLinearVelocity = a1.attachCrosshair.Parent.AssemblyLinearVelocity
                                * 0.8
                            u46.AssemblyAngularVelocity = a1.attachCrosshair.Parent.AssemblyAngularVelocity
                                + (u46:GetAttribute("RelativeAngularVelInitial") or Vector3.new(0, 0, 0))

                            debug.profileend()

                            local CasingSound = u46:FindFirstChild("CasingSound")

                            if not CasingSound then
                                debug.profileend()
                                return
                            end

                            local u117 = Vector3.new(0, 0, 0)

                            if not u46:GetAttribute("TouchHooked") then
                                u46:SetAttribute("TouchHooked", true)

                                u46.Touched:Connect(function(a1)
                                    -- Line: 151
                                    -- upvalues: u46 (val), u117 (ref), CasingSound (val)
                                    debug.profilebegin("ShellCasingTouched")

                                    local AssemblyLinearVelocity = u46.AssemblyLinearVelocity

                                    if 8 < (u117 - AssemblyLinearVelocity).Magnitude
                                        and a1:IsA("BasePart")
                                        and a1 ~= u46 then
                                        CasingSound.PlaybackSpeed = math.random(80, 100) / 100
                                        CasingSound:Play()
                                    end

                                    u117 = AssemblyLinearVelocity
                                    debug.profileend()
                                end)
                            end

                            u46:ApplyImpulse((v.WorldCFrame:VectorToWorldSpace(u35)) * (math.random(90, 110)) / 100 * (u46:GetMass()))

                            task.delay(
                                (math.max(a2 / 10, 1)) - 0.5,
                                function()
                                    -- Line: 172
                                    -- upvalues: u46 (val), returnCasingToCache (upval), Value (val), a1 (upval)
                                    (game:GetService("TweenService")):Create(
                                        u46,
                                        TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                        {Transparency = 1}
                                    ):Play()

                                    task.wait(0.5)
                                    returnCasingToCache(u46, Value, a1)
                                end
                            )

                            local EjectSmoke = u46.Attachment:FindFirstChild("EjectSmoke")

                            if EjectSmoke then
                                task.wait(1)

                                EjectSmoke.Enabled = false
                            end
                        end
                    end
                )
            end
        end

        debug.profileend()
    end
end

return v1