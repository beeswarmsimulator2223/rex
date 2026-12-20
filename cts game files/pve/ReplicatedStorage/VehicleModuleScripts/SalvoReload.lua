-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.SalvoReload
-- Decompile time: 13.41 ms

local u0 = {ATTRIBUTE = "SalvoReload", STATE = "Reloading"}

function u0.isLauncher(a1) -- Line: 13
    local v1 = a1:IsA("BasePart")

    if v1 then
        if a1.Name == "Missile" then
            v1 = false

            if a1:FindFirstChild("GunBrick") ~= nil then
                v1 = a1:FindFirstChild("Config") ~= nil
            end
        else
            v1 = false

            if a1.Name == "Bomb" then
                v1 = false

                if a1:FindFirstChild("GunBrick") ~= nil then
                    v1 = a1:FindFirstChild("Config") ~= nil
                end
            end
        end
    end

    return v1
end

local function ammo(a1) -- Line: 19
    return tonumber((a1:GetAttribute("Ammo"))) or 0
end

function u0.root(a1) -- Line: 23; upvalues: u0 (val)
    local Attribute
    local v1 = nil
    local Parent = a1.Parent

    while Parent do
        if Parent == workspace then
            break
        end

        Attribute = Parent:GetAttribute(u0.ATTRIBUTE)

        if Attribute ~= nil then
            if Attribute == true then
                return Parent
            end

            return nil
        end

        if not v1
            and Parent:IsA("Folder")
            and Parent.Name == "Deploy"
            and Parent:GetAttribute("StowOnReload") == true then
            v1 = Parent
        end

        Parent = Parent.Parent
    end

    return v1
end

function u0.members(a1) -- Line: 39; upvalues: u0 (val)
    local v1
    local v2 = {}

    for i, v in ipairs(a1:GetDescendants()) do
        v1 = v:IsA("BasePart")

        if v1 then
            if v.Name == "Missile" then
                v1 = false

                if v:FindFirstChild("GunBrick") ~= nil then
                    v1 = v:FindFirstChild("Config") ~= nil
                end
            else
                v1 = false

                if v.Name == "Bomb" then
                    v1 = false

                    if v:FindFirstChild("GunBrick") ~= nil then
                        v1 = v:FindFirstChild("Config") ~= nil
                    end
                end
            end
        end

        if v1 and u0.root(v) == a1 then
            table.insert(v2, v)
        end
    end

    return v2
end

function u0.time(a1) -- Line: 49
    local v1 = 0

    for i, v in ipairs(a1) do
        v1 = math.max(v1, (tonumber((v:GetAttribute("ReplenishTime")))) or 0)
    end

    if v1 > 0 then
        return v1
    end

    return 10
end

local u8 = {}
local u9 = {}
local u10 = {}

local function toggled(a1) -- Line: 65
    local v1 = false

    if a1:GetAttribute("StowOnReload") == true then
        v1 = a1:GetAttribute("DeployThing") ~= nil
    end

    return v1
end

local function flagged(a1, a2) -- Line: 69
    local Deploy
    local u2 = {a1}
    local u4 = {[a1] = true}

    local function add(a1) -- Line: 71; upvalues: u4 (val), u2 (val)
        if a1 and a1:IsA("Folder") and not u4[a1] then
            u4[a1] = true
            table.insert(u2, a1)
        end
    end

    for i, v in ipairs(a1:GetDescendants()) do
        if v.Name == "Deploy" and v and v:IsA("Folder") and not u4[v] then
            u4[v] = true
            table.insert(u2, v)
        end
    end

    for i2, i3 in ipairs(a2) do
        Deploy = i3:FindFirstAncestor("Deploy")

        if Deploy and Deploy:IsA("Folder") and not u4[Deploy] then
            u4[Deploy] = true
            table.insert(u2, Deploy)
        end
    end

    return u2
end

local function show(a1) -- Line: 88
    local Attribute
    local v1 = a1

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") then
            Attribute = v:GetAttribute("OrigTransp") or v.Transparency
            v.Transparency = Attribute
        end
    end

    v1.Transparency = 0
    v1.CollisionGroup = "3TURRET"

    v1:SetAttribute("OrigTransp", 0)
end

function u0.start(a1) -- Line: 100; upvalues: u8 (val), u0 (val), flagged (val), u9 (val), u10 (val), show (val)
    local STATE, v1, v2

    if u8[a1] then
        return false
    end

    local u113 = u0.members(a1)
    local v3 = false

    for i, v in ipairs(u113) do
        if 0 < (tonumber((v:GetAttribute("Ammo"))) or 0) then
            v3 = true
            break
        end
    end

    if not v3 then
        return false
    end

    u8[a1] = true
    local u116 = flagged(a1, u113)

    for i2, i3 in ipairs(u116) do
        u9[i3] = (u9[i3] or 0) + 1

        if u9[i3] == 1 then
            v1 = false

            if i3:GetAttribute("StowOnReload") == true then
                v1 = i3:GetAttribute("DeployThing") ~= nil
            end

            if v1 then
                v1 = u10
                v2 = i3:GetAttribute("DeployThing") == true
                v1[i3] = v2

                i3:SetAttribute("DeployThing", false)
            end
        end

        STATE = u0.STATE
        i3:SetAttribute(STATE, true)
    end

    task.delay(
        u0.time(u113),
        function()
            -- Line: 126
            -- upvalues: u8 (upval), a1 (val), u113 (val), show (upval), u116 (val), u9 (upval), u10 (upval), u0 (upval)
            local STATE, v1, v2
            u8[a1] = nil

            for i, v in ipairs(u113) do
                if v.Parent and 0 < (tonumber((v:GetAttribute("Ammo"))) or 0) then
                    show(v)
                end
            end

            for i2, i3 in ipairs(u116) do
                v1 = u9
                v1[i3] = v1[i3] - 1

                if u9[i3] <= 0 then
                    u9[i3] = nil

                    if u10[i3] ~= nil then
                        v2 = u10[i3]
                        i3:SetAttribute("DeployThing", v2)

                        u10[i3] = nil
                    end

                    STATE = u0.STATE
                    i3:SetAttribute(STATE, false)
                end
            end
        end
    )

    return true
end

function u0.client(a1, a2) -- Line: 150; upvalues: u0 (val)
    local v1, v2
    local u39 = {}
    local u3 = {}
    local u40 = {}

    local function rootOf(a1) -- Line: 155; upvalues: u39 (val), u0 (upval)
        local v1 = u39[a1]

        if v1 == nil then
            u39[a1] = u0.root(a1) or false
        end

        return v1 or nil
    end

    local function each(a1_2, a2) -- Line: 164; upvalues: a1 (val), u39 (val), u0 (upval)
        local v1

        for k, v in pairs(a1.secondaryMissileTbl) do
            v1 = u39[v]

            if v1 == nil then
                v1 = u0.root(v) or false
                u39[v] = v1
            end

            if (v1 or nil) == v2 then
                v3(k, v)
            end
        end
    end

    local function loaded(a1_2) -- Line: 172; upvalues: a1 (val), u39 (val), u0 (upval)
        local v1

        for k, v in pairs(a1.secondaryMissileTbl) do
            if a1.secondaryMissileTblReload[k] == false
                and 0 < (tonumber((v:GetAttribute("Ammo"))) or 0) then
                v1 = u39[v]

                if v1 == nil then
                    v1 = u0.root(v) or false
                    u39[v] = v1
                end

                if (v1 or nil) == a1_2 then
                    return true
                end
            end
        end

        return false
    end

    local function reserve(a1_2, a2) -- Line: 182; upvalues: a1 (val), u39 (val), u0 (upval)
        local v1

        for k, v in pairs(a1.secondaryMissileTbl) do
            v1 = u39[v]

            if v1 == nil then
                v1 = u0.root(v) or false
                u39[v] = v1
            end

            if (v1 or nil) == v2
                and 0 < (tonumber((v:GetAttribute("Ammo"))) or 0) - (if v ~= v3 then 0 else 1) then
                return true
            end
        end

        return false
    end

    local function watch(a1_2) -- Line: 191; upvalues: u3 (val), u0 (upval), each (val), a1 (val), u40 (val), a2 (val)
        if u3[a1_2] then
            return
        end

        u3[a1_2] = true
        table.insert(
            a2,
            ((a1_2:GetAttributeChangedSignal(u0.STATE)):Connect(function()
                -- Line: 196
                -- upvalues: a1_2 (val), u0 (upval), each (upval), a1 (upval), u40 (upval)
                if a1_2:GetAttribute(u0.STATE) ~= true then
                    each(
                        a1_2,
                        function(a1_2, a2) -- Line: 205; upvalues: a1 (upval)
                            if 0 < (tonumber((a2:GetAttribute("Ammo"))) or 0) then
                                a1.secondaryMissileTblReload[a1_2] = false
                            end
                        end
                    )
                    return
                end

                each(
                    a1_2,
                    function(a1_2) -- Line: 198; upvalues: a1 (upval)
                        a1.secondaryMissileTblReload[a1_2] = true
                    end
                )

                if not u40.onReload then
                    return
                end

                u40.onReload(u0.time(u0.members(a1_2)))
            end))
        )

        if a1_2:GetAttribute(u0.STATE) == true then
            each(
                a1_2,
                function(a1_2) -- Line: 214; upvalues: a1 (upval)
                    a1.secondaryMissileTblReload[a1_2] = true
                end
            )
        end
    end

    function u40.of(a1_2) -- Line: 220; upvalues: a1 (val), u39 (val), u0 (upval)
        local v1 = a1.secondaryMissileTbl[a1_2]
        local v2 = v1

        if v2 then
            local v3 = u39[v1]

            if v3 == nil then
                u39[v1] = u0.root(v1) or false
            end

            v2 = v3 or nil
        end

        return v2
    end

    function u40.spent(a1_2, a2)
        -- Line: 226
        -- upvalues: u40 (val), watch (val), u0 (upval), loaded (val), reserve (val), a1 (val)
        local v1 = u40.of(a1_2)

        if not v1 then
            return false
        end

        watch(v1)

        if v1:GetAttribute(u0.STATE) ~= true
            and not loaded(v1)
            and reserve(v1, if not a2 then nil else a1.secondaryMissileTbl[a1_2]) then
            game.ReplicatedStorage.yonkshoo:FireServer(v1)
        end

        return true
    end

    for k, v in pairs(a1.secondaryMissileTbl) do
        v2 = u39[v]

        if v2 == nil then
            v2 = u0.root(v) or false
            u39[v] = v2
        end

        v1 = v2 or nil

        if v1 then
            watch(v1)
        end
    end

    return u40
end

return u0