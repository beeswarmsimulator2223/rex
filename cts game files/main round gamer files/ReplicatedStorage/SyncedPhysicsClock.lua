-- Script path: game:GetService("ReplicatedStorage").SyncedPhysicsClock
-- Decompile time: 11.46 ms

local RunService = game:GetService("RunService")
local u5 = {}
local u6 = 0

task.spawn(function() -- Line: 7; upvalues: RunService (val), u6 (ref)
    local v1, v2
    os.clock()

    while RunService:IsRunning() do
        v1 = RunService.PostSimulation:Wait()
        v2 = v1 * (workspace:GetRealPhysicsFPS() / 60) ^ -1
        u6 = if v2 ~= v2 then
            u6 + v1
        else
            if math.abs(v2) == (1 / 0) then u6 + v1 else u6 + v2
    end
end)

if not RunService:IsServer() then
    local Ping = script.Ping

    local function sampleWindowS() -- Line: 31
        return tonumber((script:GetAttribute("SampleWindowS"))) or 60
    end

    local u17 = {}
    local u18 = {}
    local u19 = 1
    local u20 = 0
    u5.OffsetFromServer = 0
    u5.NetworkDelay = 0
    u5.Stability = 0
    u5.PacketLoss = 0
    u5.LastRecieve = os.clock()
    local u28 = 1

    local function getServerTime() -- Line: 48; upvalues: u28 (ref), Ping (val), u5 (val)
        local u2 = u28 % 10000 + 1
        u28 = u2
        local u4 = coroutine.running()
        local u6 = os.clock()
        local u7 = true
        local u8 = nil
        u8 = Ping.OnClientEvent:Connect(function(a1, a2)
            -- Line: 58
            -- upvalues: u2 (val), u8 (ref), u7 (ref), u6 (val), u5 (upval), u4 (val)
            if a1 ~= u2 then
                return
            end

            u8:Disconnect()

            u7 = false
            local v1 = a2 + (os.clock() - u6) * 0.5
            local v2 = u5
            v2.NetworkDelay = v2.NetworkDelay
                + ((os.clock() - u6) * 0.5 - u5.NetworkDelay) * 0.05
            v2 = u5
            v2.PacketLoss = v2.PacketLoss + -u5.PacketLoss * 0.1
            u5.OffsetFromServer = u5:GetTime() - v1
            u5.LastRecieve = os.clock()

            coroutine.resume(u4, v1)
        end)

        task.delay(
            3,
            function() -- Line: 77; upvalues: u7 (ref), u8 (ref), u4 (val), u5 (upval)
                if not u7 then
                    return
                end

                u8:Disconnect()
                coroutine.resume(u4)

                local v1 = u5
                v1.PacketLoss = v1.PacketLoss + (1 - u5.PacketLoss) * 0.1
            end
        )

        Ping:FireServer(u2)

        return (coroutine.yield(u4))
    end

    os.clock()

    local function tuneTime()
        -- Line: 93
        -- upvalues: getServerTime (ref), u17 (val), u6 (ref), u5 (val), u18 (val), u19 (ref), u20 (ref)
        local v1 = getServerTime()

        if not v1 then
            return
        end

        if u17[1] == u6 then
            return
        end

        debug.profilebegin("Physics Clock")
        u5:GetTime()
        table.insert(u17, 1, u6)
        table.insert(u18, 1, v1)

        for i = #u17, 1001, -1 do
            u17[i] = nil
            u18[i] = nil
        end

        local v2 = tonumber((script:GetAttribute("SampleWindowS"))) or 60

        while true do
            if not (#u17 > 3) or not (v2 < u6 - u17[#u17]) then
                break
            end

            u17[#u17] = nil
            u18[#u18] = nil
        end

        v2 = #u17
        v1 = 0

        for j = 1, v2 do
            v1 = v1 + u17[j]
        end

        v1 = v1 / v2
        local v3 = 0

        for k = 1, v2 do
            v3 = v3 + u18[k]
        end

        v3 = v3 / v2
        local v4 = 0

        for n = 1, v2 do
            v4 = v4 + (u17[n] - v1) * (u18[n] - v3)
        end

        local v5 = 0

        for m = 1, v2 do
            v5 = v5 + (u17[m] - v1) ^ 2
        end

        u19 = v4 / v5

        if u19 ~= u19 or math.abs(u19) == (1 / 0) then
            u19 = 1
        end

        u20 = v3 - u19 * v1

        if u20 ~= u20 or math.abs(u20) == (1 / 0) then
            u20 = 0
        end

        v3 = 0
        v2 = #u17

        for i5 = 1, v2 do
            v3 = v3 + math.abs(u18[i5] - (u5:GetTime(u17[i5])))
        end

        u5.Stability = v3 / v2
        debug.profileend()
    end

    function u5.GetTime(a1, a2)
        -- Line: 173
        -- upvalues: u19 (ref), u6 (ref), u20 (ref)
        -- types: a1: table, a2: number?
        return u19 * (a2 or u6) + u20
    end

    local function pingRateSettled() -- Line: 186
        return tonumber((script:GetAttribute("PingRateSettled"))) or 4
    end

    local function warmupPlots() -- Line: 187
        return tonumber((script:GetAttribute("WarmupPlots"))) or 120
    end

    local u37 = os.clock()

    RunService.PostSimulation:Connect(function() -- Line: 190; upvalues: u17 (val), u37 (ref), tuneTime (val)
        local v1 = if not (#u17 < (tonumber((script:GetAttribute("WarmupPlots"))) or 120)) then
            tonumber((script:GetAttribute("PingRateSettled"))) or 4
        else
            60

        if os.clock() - u37 < 1 / v1 then
            return
        end

        u37 = os.clock()
        tuneTime()
    end)

    repeat
        task.wait()
    until #u17 >= 3
else
    function u5.GetTime(a1) -- Line: 24; upvalues: u6 (ref)
        return u6
    end
end

return u5