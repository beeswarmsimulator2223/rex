-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.testdriveclient.BotCountermeasures
-- Decompile time: 20.24 ms

local firePresence
local u0 = {
    TYPES = {{key = "APS", label = "APS"}, {key = "IRCM", label = "IRCM"}, {key = "Jammer", label = "JAMMER"}},
}

local function attrName(a1) -- Line: 12
    return "TDCM_" .. a1
end

local u6 = {
    started = false,
    holdScheduled = false,
    sweeping = false,
    enabled = {APS = true, IRCM = true, Jammer = true},
    instances = {APS = {}, IRCM = {}, Jammer = {}},
    watched = {},
    serverPresence = {},
    live = {},
    held = {},
}

local function presentKeys() -- Line: 39; upvalues: u0 (val), u6 (val)
    local key, v1
    local v2 = os.clock()
    local v3 = {}
    local v4 = nil

    for i, v in ipairs(u0.TYPES) do
        key = v.key

        if next(u6.instances[key]) ~= nil then
            u6.live[key] = true
            u6.held[key] = nil

            table.insert(v3, key)
        elseif not u6.serverPresence[key] then
            if u6.live[key] then
                u6.live[key] = nil
                u6.held[key] = v2 + 12
            end

            v1 = u6.held[key]

            if not v1 or not (v2 < v1) then
                u6.held[key] = nil
            else
                table.insert(v3, key)

                v4 = math.min(v4 or v1, v1)
            end
        else
            u6.live[key] = true
            u6.held[key] = nil

            table.insert(v3, key)
        end
    end

    return v3, v4
end

function firePresence(a1) -- Line: 66; upvalues: presentKeys (val), u6 (val), firePresence (val), u0 (val)
    local v1, v2 = presentKeys()

    if v2 and not u6.holdScheduled then
        u6.holdScheduled = true
        task.delay(
            math.max(v2 - os.clock(), 0) + 0.05,
            function() -- Line: 71; upvalues: u6 (upval), firePresence (upval)
                u6.holdScheduled = false
                firePresence(false)
            end
        )
    end

    v2 = table.concat(v1, ",")

    if not a1 and v2 == u6.lastPresentKeys then
        return
    end

    u6.lastPresentKeys = v2

    if u6.onPresenceChanged then
        v2 = {}

        for i, v in ipairs(u0.TYPES) do
            if table.find(v1, v.key) then
                table.insert(v2, v)
            end
        end

        task.spawn(u6.onPresenceChanged, v2)
    end
end

local function register(a1, a2, a3) -- Line: 92; upvalues: u6 (val)
    if u6.instances[a1][a2] ~= nil then
        return false
    end

    u6.instances[a1][a2] = a3

    if a1 == "IRCM" or a1 == "Jammer" then
        local v1 = if a1 ~= "IRCM" then "jammer" else "IRCM"

        if not a2:HasTag(v1) then
            a2:AddTag(v1)
        end
    end

    return true
end

local function isCandidate(a1) -- Line: 107
    local v1

    if a1:IsA("BasePart") then
        v1 = true

        if a1.Name ~= "IRCM" then
            v1 = a1.Name == "Jammer"
        end

        return v1
    end

    if not a1:IsA("ObjectValue") then
        v1 = a1:IsA("Model") and a1.Name == "APS"
    else
        v1 = true

        if a1.Name ~= "zonky" then
            v1 = a1:IsA("Model") and a1.Name == "APS"
        end
    end

    return v1
end

local function scanChassis(a1) -- Line: 115; upvalues: u6 (val)
    if u6.watched[a1] and a1:IsDescendantOf(workspace) then
        local Attribute, Value, v1, v2, v3
        local v4 = false
        local v5 = a1

        for i, v in ipairs(a1:GetChildren()) do
            if v:IsA("ObjectValue") and v.Name == "zonky" then
                Value = v.Value

                if Value and Value:IsA("Model") then
                    v3 = Value:GetAttribute("Charges") or 0

                    if v3 > 0 then
                        if u6.instances.APS[Value] == nil then
                            u6.instances.APS[Value] = v5
                            v3 = true
                        else
                            v3 = false
                        end

                        v4 = v3 or v4
                    end
                end
            end
        end

        for i2, i3 in ipairs(v5:GetDescendants()) do
            if i3:IsA("BasePart") then
                if i3.Name == "IRCM" then
                    Attribute = i3:GetAttribute("Power")

                    if Attribute
                        and i3:GetAttribute("ConeAngle")
                        and i3:GetAttribute("Health")
                        and i3:GetAttribute("TotalHealth") then
                        if i3:GetAttribute("MaxRange") == nil then
                            v1 = (math.sqrt(Attribute * 500)) * 2
                            i3:SetAttribute("MaxRange", v1)
                        end

                        if u6.instances.IRCM[i3] == nil then
                            u6.instances.IRCM[i3] = v5

                            if not i3:HasTag("IRCM") then
                                i3:AddTag("IRCM")
                            end

                            v3 = true
                        else
                            v3 = false
                        end

                        v4 = v3 or v4
                    end
                elseif i3.Name == "Jammer" and i3:GetAttribute("Power") and i3:GetAttribute("FOV") then
                    if u6.instances.Jammer[i3] == nil then
                        u6.instances.Jammer[i3] = v5

                        if not i3:HasTag("jammer") then
                            i3:AddTag("jammer")
                        end

                        v2 = true
                    else
                        v2 = false
                    end

                    v4 = v2 or v4
                end
            end
        end

        return v4
    end

    return false
end

local function runScan(a1) -- Line: 152; upvalues: u6 (val), scanChassis (val), firePresence (val)
    local v1 = u6.watched[a1]

    if not v1 then
        return
    end

    v1.queued = false

    if scanChassis(a1) then
        firePresence(false)
    end
end

local function queueScan(a1) -- Line: 163; upvalues: u6 (val), runScan (val)
    local v1 = u6.watched[a1]

    if v1 and not v1.queued then
        v1.queued = true
        task.delay(0.25, runScan, a1)
    end
end

local function unregisterChassis(a1) -- Line: 172; upvalues: u6 (val), u0 (val), firePresence (val)
    local v1
    local v2 = u6.watched[a1]

    if v2 then
        u6.watched[a1] = nil

        for i, v in ipairs(v2.conns) do
            pcall(function() -- Line: 177; upvalues: v (val)
                v:Disconnect()
            end)
        end
    end

    v2 = false

    for i2, i3 in ipairs(u0.TYPES) do
        v1 = u6.instances[i3.key]

        for k, j in pairs(v1) do
            if j == a1 then
                v1[k] = nil
                v2 = true
            end
        end
    end

    if v2 then
        firePresence(false)
    end
end

local function watchChassis(a1)
    -- Line: 197
    -- upvalues: u6 (val), unregisterChassis (val), isCandidate (val), runScan (val)
    if a1:IsA("Model") and a1.Name:match("^ChassisBOT%d+$") then
        if u6.watched[a1] then
            return
        end

        local v1 = {queued = false, conns = {}}
        u6.watched[a1] = v1

        table.insert(
            v1.conns,
            (a1.AncestryChanged:Connect(function() -- Line: 207; upvalues: a1 (val), unregisterChassis (upval)
                if not a1:IsDescendantOf(workspace) then
                    unregisterChassis(a1)
                end
            end))
        )

        table.insert(
            v1.conns,
            (a1.Destroying:Connect(function() -- Line: 212; upvalues: unregisterChassis (upval), a1 (val)
                unregisterChassis(a1)
            end))
        )

        table.insert(
            v1.conns,
            (a1.DescendantAdded:Connect(function(a1_2)
                -- Line: 216
                -- upvalues: isCandidate (upval), a1 (val), u6 (upval), runScan (upval)
                if isCandidate(a1_2) then
                    local v1 = u6.watched[a1]

                    if v1 then
                        if v1.queued then
                            return
                        end

                        v1.queued = true
                        task.delay(0.25, runScan, a1)
                    end
                end
            end))
        )

        v1 = u6.watched[a1]

        if v1 then
            if v1.queued then
                return
            end

            v1.queued = true
            task.delay(0.25, runScan, a1)
        end
    end
end

local function sweep()
    -- Line: 225
    -- upvalues: u6 (val), watchChassis (val), unregisterChassis (val), runScan (val), u0 (val), firePresence (val)
    local _workspace, _workspace_2, v1, v2

    if u6.vehicles then
        for i, v in ipairs(u6.vehicles:GetChildren()) do
            watchChassis(v)
        end
    end

    for k in pairs(u6.watched) do
        _workspace_2 = workspace

        if k:IsDescendantOf(_workspace_2) then
            v1 = u6.watched[k]

            if v1 and not v1.queued then
                v1.queued = true
                task.delay(0.25, runScan, k)
            end
        else
            unregisterChassis(k)
        end
    end

    local v3 = false

    for i2, i3 in ipairs(u0.TYPES) do
        v2 = u6.instances[i3.key]

        for k2 in pairs(v2) do
            _workspace = workspace

            if not k2:IsDescendantOf(_workspace) then
                v2[k2] = nil
                v3 = true
            end
        end
    end

    if v3 then
        firePresence(false)
    end
end

local function startSweep() -- Line: 254; upvalues: u6 (val), sweep (val)
    if u6.sweeping then
        return
    end

    u6.sweeping = true
    task.spawn(function() -- Line: 259; upvalues: u6 (upval), sweep (upval)
        while u6.onPresenceChanged do
            task.wait(2)

            if not u6.onPresenceChanged then
                break
            end

            sweep()
        end

        u6.sweeping = false
    end)
end

local function reset() -- Line: 271; upvalues: u0 (val), u6 (val), unregisterChassis (val)
    for i, v in ipairs(u0.TYPES) do
        workspace:SetAttribute("TDCM_" .. v.key, nil)
        table.clear(u6.instances[v.key])

        u6.enabled[v.key] = true
    end

    for k in pairs(u6.watched) do
        unregisterChassis(k)
    end

    table.clear(u6.serverPresence)
    table.clear(u6.live)
    table.clear(u6.held)

    u6.lastPresentKeys = nil
    u6.onPresenceChanged = nil
end

function u0.start(a1)
    -- Line: 288
    -- upvalues: u6 (val), watchChassis (val), sweep (val), reset (val), u0 (val), firePresence (val)
    u6.onPresenceChanged = a1

    if u6.started then
        sweep()
    else
        u6.started = true
        task.spawn(function() -- Line: 293; upvalues: u6 (upval), watchChassis (upval), sweep (upval)
            local Vehicles = workspace:WaitForChild("Vehicles", 30)

            if not Vehicles then
                warn("[BotCountermeasures] workspace.Vehicles missing; toggles unavailable")
                return
            end

            u6.vehicles = Vehicles
            Vehicles.ChildAdded:Connect(watchChassis)
            sweep()
        end)

        local onteststop = game.ReplicatedStorage:FindFirstChild("onteststop")

        if onteststop then
            onteststop.Event:Connect(reset)
        end

        task.spawn(function() -- Line: 308; upvalues: u0 (upval), u6 (upval), firePresence (upval)
            local onBotSpawn = game.ReplicatedStorage:WaitForChild("onBotSpawn", 30)

            if not onBotSpawn then
                warn("[BotCountermeasures] ReplicatedStorage.onBotSpawn missing; server presence announcements unavailable")
                return
            end

            onBotSpawn.OnClientEvent:Connect(function(a1)
                -- Line: 314
                -- upvalues: u0 (upval), u6 (upval), firePresence (upval)
                local key, serverPresence, v1

                if typeof(a1) ~= "table" then
                    a1 = {}
                end

                for i, v in ipairs(u0.TYPES) do
                    serverPresence = u6.serverPresence
                    key = v.key
                    v1 = true

                    if a1[v.key] ~= true then
                        v1 = nil
                    end

                    serverPresence[key] = v1
                end

                firePresence(false)
            end)

            onBotSpawn:FireServer()
        end)
    end

    if not u6.sweeping then
        u6.sweeping = true
        task.spawn(function() -- Line: 259; upvalues: u6 (upval), sweep (upval)
            while u6.onPresenceChanged do
                task.wait(2)

                if not u6.onPresenceChanged then
                    break
                end

                sweep()
            end

            u6.sweeping = false
        end)
    end

    firePresence(true)
end

function u0.isEnabled(a1) -- Line: 334; upvalues: u6 (val)
    return u6.enabled[a1] ~= false
end

function u0.setEnabled(a1, a2) -- Line: 338; upvalues: u6 (val)
    local v1 = a2 == true

    if u6.enabled[a1] == v1 then
        return
    end

    u6.enabled[a1] = v1

    if v1 then
        workspace:SetAttribute("TDCM_" .. a1, nil)
        return
    end

    workspace:SetAttribute("TDCM_" .. a1, false)
end

return u0