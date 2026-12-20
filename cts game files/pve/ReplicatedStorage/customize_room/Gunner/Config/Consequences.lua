-- Script path: game:GetService("ReplicatedStorage").customize_room.Gunner.Config.Consequences
-- Decompile time: 5.61 ms

local v1 = {}

local function getTankFromDescendant(a1) -- Line: 3
    local _next = next
    local Children, Children_2 = workspace:GetChildren()

    for k, v in _next, Children, Children_2 do
        if a1:IsDescendantOf(v) then
            return v
        end
    end
end

local function setConfigValues(a1, a2) -- Line: 11
    for k, v in next, a2 do
        if a1:FindFirstChild("Config") and a1.Config:FindFirstChild(k) then
            a1.Config[k].Value = v
            print("Setting property: ", k, "'s value back to: ", v)
        end
    end
end

local function moduleDamage(a1, a2, a3, a4) -- Line: 20; upvalues: setConfigValues (val)
    if not a1.Config:FindFirstChild("HP") then
        if a1.Config:FindFirstChild("Time") and not a1.Config.Time.Active.Value then
            local u93
            a1.Config.Time.Active.Value = true
            local _next_2 = next
            local Children_3, Children_4 = workspace:GetChildren()

            for k, v in _next_2, Children_3, Children_4 do
                if a1:IsDescendantOf(v) then
                    u93 = v
                    spawn(function()
                        -- Line: 32
                        -- upvalues: a4 (val), u93 (val), a3 (val), a1 (val), setConfigValues (upval)
                        local v1 = a4(u93, a3, true)
                        wait(a1.Config.Time.Value)
                        setConfigValues(u93, v1)

                        a1.Config.Time.Active.Value = false
                    end)

                    return
                end
            end

            u93 = nil
            spawn(function() -- Line: 32; upvalues: a4 (val), u93 (val), a3 (val), a1 (val), setConfigValues (upval)
                local v1 = a4(u93, a3, true)
                wait(a1.Config.Time.Value)
                setConfigValues(u93, v1)

                a1.Config.Time.Active.Value = false
            end)
        end

        return
    end

    local _next = next
    local Children, Children_2 = workspace:GetChildren()

    for k2, i in _next, Children, Children_2 do
        if a1:IsDescendantOf(i) then
            if 0 < a1.Config.HP.Value and 0 <= a1.Config.HP.Value - a2 then
                a1.Config.HP.Value = a1.Config.HP.Value - a2
                return
            end

            if not (0 < a1.Config.HP.Value) then
                return
            end

            a1.Config.HP.Value = 0
            a4(i, a3)

            return
        end
    end

    if 0 < a1.Config.HP.Value and 0 <= a1.Config.HP.Value - a2 then
        a1.Config.HP.Value = a1.Config.HP.Value - a2
        return
    end

    if not (0 < a1.Config.HP.Value) then
        return
    end

    a1.Config.HP.Value = 0
    a4(nil, a3)
end

local function applyDamageProperties(a1, a2, a3) -- Line: 41
    local v1 = {}

    if a2 then
        local v2

        if a3 then
            for k, v in next, a2 do
                if a1:FindFirstChild("Config") and a1.Config:FindFirstChild(k) then
                    v1[k] = a1.Config[k].Value
                end
            end
        end

        for k2, i in next, a2 do
            if a1:FindFirstChild("Config") and a1.Config:FindFirstChild(k2) then
                v2 = a1.Config[k2]
                v2.Value = a1.Config[k2].Value * i

                print("Setting property: ", k2, "'s value to: ", a1.Config[k2].Value)
            end
        end
    end

    return v1
end

function v1.damage(a1, a2, a3, a4) -- Line: 61; upvalues: moduleDamage (val), applyDamageProperties (val)
    moduleDamage(
        a3,
        a4,
        {TraverseRateHz = 0.25, TraverseRateVt = 0.25},
        applyDamageProperties
    )
end

return v1