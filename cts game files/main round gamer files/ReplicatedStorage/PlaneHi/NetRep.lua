-- Script path: game:GetService("ReplicatedStorage").PlaneHi.NetRep
-- Decompile time: 113.56 ms

local u0 = {}
u0.__index = u0
u0.REMOTE = "PlaneState"
u0.HEADER = 18
u0.PER_ENGINE = 4
u0.MAX_ENGINES = 8
u0.MAX_LEN = u0.HEADER + u0.PER_ENGINE * u0.MAX_ENGINES
u0.GEAR_TRANSIT_S = 4
u0.F_GEAR = 1
u0.F_LIVE = 2
u0.F_LOAD = 4
u0.F_STOP = 8
u0.F_IDLE = 16
u0.F_DUMP = 32
u0.IDLE_ATTR = "rep_idle"
u0.VIEW_REMOTE = "PlaneView"
u0.copies = {}
u0.localModel = nil
u0.coastModel = nil

function u0.release(a1) -- Line: 80; upvalues: u0 (val)
    local v1 = a1 and u0.copies[a1]

    if v1 then
        u0.copies[a1] = nil
        pcall(v1.Destroy, v1)
    end
end

function u0.claim(a1) -- Line: 90; upvalues: u0 (val)
    u0.localModel = a1
    u0.release(a1)
end

function u0.engineRef(a1) -- Line: 95
    return a1:GetAttribute("PartRef") or a1.Name
end

function u0.engineList(a1) -- Line: 100; upvalues: u0 (val)
    local v1
    local v2 = {}
    local v3 = {}

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and v.Name == "Engine" then
            v1 = u0.engineRef(v)

            if not v2[v1] then
                v2[v1] = true
                table.insert(
                    v3,
                    {ref = v1, part = v}
                )
            end
        end
    end

    table.sort(
        v3,
        function(a1, a2) -- Line: 111
            return (tostring(a1.ref)) < tostring(a2.ref)
        end
    )

    return v3
end

function u0.gearDeploy(a1, a2) -- Line: 119; upvalues: u0 (val)
    local Attribute = a1:GetAttribute("gear_down")

    if Attribute == nil then
        return 1
    end

    local v1 = if not Attribute then 0 else 1
    local v2 = tonumber((a1:GetAttribute("gear_from"))) or v1
    local v3 = (math.max(a2 - ((tonumber((a1:GetAttribute("gear_cmd_at")))) or 0), 0))
        / u0.GEAR_TRANSIT_S

    if v2 < v1 then
        return (math.min(v2 + v3, v1))
    end

    return (math.max(v2 - v3, v1))
end

function u0.valid(a1) -- Line: 136; upvalues: u0 (val)
    if typeof(a1) ~= "buffer" then
        return false
    end

    local v1 = buffer.len(a1)

    if not (v1 < u0.HEADER) and not (u0.MAX_LEN < v1) then
        return v1 == u0.HEADER + (buffer.readu8(a1, 13)) * u0.PER_ENGINE
    end

    return false
end

function u0.decode(a1, a2) -- Line: 145; upvalues: u0 (val)
    local v1, v2, v3, v4, v5
    local v6 = a2 or {}
    local v7 = buffer.readu8(a1, 1)
    v6.seq = buffer.readu8(a1, 0)
    v6.gearDown = bit32.btest(v7, u0.F_GEAR)
    v6.live = bit32.btest(v7, u0.F_LIVE)
    v6.hasLoad = bit32.btest(v7, u0.F_LOAD)
    v6.stopped = bit32.btest(v7, u0.F_STOP)
    v6.idle = bit32.btest(v7, u0.F_IDLE)
    v6.dump = bit32.btest(v7, u0.F_DUMP)
    v6.pitch = buffer.readi8(a1, 2) / 127
    v6.roll = buffer.readi8(a1, 3) / 127
    v6.yaw = buffer.readi8(a1, 4) / 127
    v6.flap = buffer.readu8(a1, 5) / 255
    v6.spoiler = buffer.readu8(a1, 6) / 255
    v6.airbrake = buffer.readu8(a1, 7) / 255
    v6.reverse = buffer.readu8(a1, 8) / 255
    v6.blade = buffer.readu8(a1, 9) / 200
    v6.core = buffer.readu8(a1, 10) / 200
    v6.load = buffer.readu8(a1, 11) / 200
    v6.n1 = buffer.readu8(a1, 12) / 200
    v6.liftL = buffer.readu16(a1, 14) * 100
    v6.liftR = buffer.readu16(a1, 16) * 100
    v7 = buffer.readu8(a1, 13)
    local engines = v6.engines or {}
    v6.engines = engines

    for i = 1, v7 do
        v3 = u0.HEADER + (i - 1) * u0.PER_ENGINE
        v4 = engines[i] or {}
        engines[i] = v4
        v1 = v3 + 3
        v5 = buffer.readu8(v8, v1)
        v4.rpm = buffer.readu8(v8, v3) / 200
        v2 = v3 + 1
        v4.core = buffer.readu8(v8, v2) / 200
        v2 = v3 + 2
        v4.load = buffer.readu8(v8, v2) / 200
        v4.live = bit32.btest(v5, 1)
        v4.failed = bit32.btest(v5, 2)
        v4.hasLoad = bit32.btest(v5, 4)
    end

    local v9 = #engines
    local v10 = v7 + 1

    for j = v9, v10, -1 do
        engines[j] = nil
    end

    return v6
end

function u0.toHex(a1) -- Line: 187
    local v1 = table.create((buffer.len(a1)))
    local v2 = buffer.len(a1) - 1

    for i = 0, v2 do
        v1[i + 1] = (string.format("%02x", (buffer.readu8(a1, i))))
    end

    return table.concat(v1)
end

function u0.fromHex(a1) -- Line: 195; upvalues: u0 (val)
    if type(a1) == "string" and #a1 % 2 == 0 and #a1 ~= 0 then
        local v1
        local v2 = buffer.create(#a1 // 2)
        local v3 = #a1 // 2 - 1

        for i = 0, v3 do
            v1 = tonumber(string.sub(a1, i * 2 + 1, i * 2 + 2), 16)

            if not v1 then
                return nil
            end

            buffer.writeu8(v2, i, v1)
        end

        return u0.valid(v2) and v2 or nil
    end

    return nil
end

function u0.newer(a1, a2) -- Line: 207
    if a2 == nil then
        return true
    end

    local v1 = (a1 - a2) % 256
    local v2 = false

    if v1 > 0 then
        v2 = v1 < 128
    end

    return v2
end

local function shaft(a1) -- Line: 217
    return (math.clamp(math.floor((a1 or 0) * 200 + 0.5), 0, 255))
end

local function frac(a1) -- Line: 218
    return (math.clamp(math.floor((a1 or 0) * 255 + 0.5), 0, 255))
end

local function axis(a1) -- Line: 219
    return (math.clamp(math.floor((a1 or 0) * 127 + 0.5), -127, 127))
end

local function lift(a1) -- Line: 220
    return (math.clamp(math.floor((a1 or 0) / 100 + 0.5), 0, 65535))
end

function u0.new(a1, a2, a3) -- Line: 222; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.hull = a1
    v1.model = a1.Parent
    v1.engine = a3
    v1.states = {}
    v1.seq = 0
    v1.since = (1 / 0)
    v1.remote = (game:GetService("ReplicatedStorage")):FindFirstChild(u0.REMOTE)

    if not v1.remote or not v1.remote:IsA("UnreliableRemoteEvent") then
        warn("[NetRep] ReplicatedStorage." .. u0.REMOTE .. " (UnreliableRemoteEvent) is missing: other players will not see or hear this aircraft move")

        v1.remote = nil
    end

    u0.localModel = v1.model

    return v1
end

function u0:_order(a2) -- Line: 242; upvalues: u0 (val)
    if self._ord and #self._ord == math.min(#a2, u0.MAX_ENGINES) then
        return self._ord
    end

    local v1 = {}
    local v2 = #a2

    for i = 1, v2 do
        v1[i] = i
    end

    table.sort(
        v1,
        function(a1, a2_2) -- Line: 246; upvalues: a2 (val)
            return (tostring(a2[a1].ref)) < tostring(a2[a2_2].ref)
        end
    )

    local v3 = #v1
    v2 = u0.MAX_ENGINES + 1

    for j = v3, v2, -1 do
        v1[j] = nil
    end

    self._ord = v1

    return v1
end

function u0.Update(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12) -- Line: 254; upvalues: u0 (val)
    if a1.remote and not a1._done then
        local seq, v1, v2, v3, v4
        a1.since = a1.since + (a2 or 0)
        local engine = a1.engine
        local EngineStates = engine:GetEngineStates(a1.states)
        local v5 = a1:_order(EngineStates)
        local v6 = #v5
        local v7 = u0.HEADER + v6 * u0.PER_ENGINE
        local _scratch = a1._scratch

        if not _scratch or buffer.len(_scratch) ~= v7 then
            a1._scratch = (buffer.create(v7))
            a1._last = nil
        end

        local OutputFraction = engine:IsPropDriven() and engine:GetOutputFraction() or nil
        local v8 = engine:IsCombusting() or engine:IsStarting()
        local v9 = (a9 and u0.F_GEAR or 0) + (v8 and u0.F_LIVE or 0)
        local v10 = v9 + (OutputFraction and u0.F_LOAD or 0)
        local v11 = v10 + (a11 and u0.F_STOP or 0)
        local v12 = v11 + (a12 and u0.F_DUMP or 0)

        buffer.writeu8(_scratch, 1, v12)

        local v13 = math.clamp(math.floor((a3 or 0) * 127 + 0.5), -127, 127)
        buffer.writei8(_scratch, 2, v13)

        v13 = math.clamp(math.floor((a4 or 0) * 127 + 0.5), -127, 127)
        buffer.writei8(_scratch, 3, v13)

        v13 = math.clamp(math.floor((a5 or 0) * 127 + 0.5), -127, 127)
        buffer.writei8(_scratch, 4, v13)

        v13 = math.clamp(math.floor((a6 or 0) * 255 + 0.5), 0, 255)
        buffer.writeu8(_scratch, 5, v13)

        v13 = math.clamp(math.floor((a7 or 0) * 255 + 0.5), 0, 255)
        buffer.writeu8(_scratch, 6, v13)

        v13 = math.clamp(math.floor((a8 or 0) * 255 + 0.5), 0, 255)
        buffer.writeu8(_scratch, 7, v13)

        v13 = math.clamp(math.floor((a10 or 0) * 255 + 0.5), 0, 255)
        buffer.writeu8(_scratch, 8, v13)

        local v14 = math.clamp(math.floor(((engine:GetMaxRPM()) or 0) * 200 + 0.5), 0, 255)
        buffer.writeu8(_scratch, 9, v14)

        v13 = math.clamp(math.floor((engine:IsTurboprop() and engine:GetNgFraction() or engine:IsPropDriven() and engine:GetMaxRPM() or engine:GetN2Fraction() or 0) * 200 + 0.5), 0, 255)
        buffer.writeu8(_scratch, 10, v13)

        v13 = math.clamp(math.floor((OutputFraction or 0) * 200 + 0.5), 0, 255)
        buffer.writeu8(_scratch, 11, v13)

        v14 = math.clamp(math.floor(((engine:GetN1Fraction()) or 0) * 200 + 0.5), 0, 255)
        buffer.writeu8(_scratch, 12, v14)
        buffer.writeu8(_scratch, 13, v6)

        v11 = 0
        v10 = 0

        if a1.contrails then
            v9, v13 = a1.contrails:SideLift()
            v11 = v9
            v10 = v13
        end

        local v15 = math.clamp(math.floor((v11 or 0) / 100 + 0.5), 0, 65535)
        buffer.writeu16(_scratch, 14, v15)

        v15 = math.clamp(math.floor((v10 or 0) / 100 + 0.5), 0, 65535)
        buffer.writeu16(_scratch, 16, v15)

        for i, v in ipairs(v5) do
            v10 = EngineStates[v]
            v11 = u0.HEADER + (i - 1) * u0.PER_ENGINE
            v4 = math.clamp(math.floor((v10.rpm or 0) * 200 + 0.5), 0, 255)

            buffer.writeu8(_scratch, v11, v4)

            v1 = v11 + 1
            v4 = math.clamp(math.floor((v10.core or 0) * 200 + 0.5), 0, 255)

            buffer.writeu8(_scratch, v1, v4)

            v1 = v11 + 2
            v4 = math.clamp(math.floor((v10.load or 0) * 200 + 0.5), 0, 255)

            buffer.writeu8(_scratch, v1, v4)

            v1 = v11 + 3
            v3 = (if not v10.live then 0 else 1) + (if not v10.failed then 0 else 2)
            v2 = v3 + (if not v10.load then 0 else 4)

            buffer.writeu8(_scratch, v1, v2)
        end

        local _last = a1._last
        local v16 = true

        if _last ~= nil then
            v16 = buffer.readu8(_last, 1) ~= v12
        end

        v12 = v16

        if not v12 then
            v9 = v7 - 1

            for i2 = 2, v9 do
                if i2 >= 14 and i2 <= 17 then
                    continue
                end

                v6 = math.abs((buffer.readu8(_scratch, i2)) - (buffer.readu8(_last, i2)))

                if 2 <= (math.min(v6, 256 - v6)) then
                    v12 = true
                    break
                end
            end
        end

        if not v12 then
            local v17

            for j = 14, 16, 2 do
                v14 = buffer.readu16(_scratch, j)
                v17 = buffer.readu16(_last, j)
                v15 = math.abs(v14 - v17)

                if math.max(v17 * 0.1, 20) < v15 then
                    v12 = true
                    break
                end
            end
        end

        if not v16 then
            if v12 and 0.06666666666666667 <= a1.since then
                a1.seq = (a1.seq + 1) % 256
                seq = a1.seq

                buffer.writeu8(_scratch, 0, seq)

                v12 = buffer.create(v7)
                buffer.copy(v12, 0, _scratch)

                a1._last = v12
                a1.since = 0

                a1.remote:FireServer(v12)

                return
            end

            if not (0.5 <= a1.since) then
                return
            end
        end

        a1.seq = (a1.seq + 1) % 256
        seq = a1.seq

        buffer.writeu8(_scratch, 0, seq)

        v12 = buffer.create(v7)
        buffer.copy(v12, 0, _scratch)

        a1._last = v12
        a1.since = 0

        a1.remote:FireServer(v12)
    end
end

function u0:Destroy() -- Line: 340; upvalues: u0 (val)
    if self._done then
        return
    end

    self._done = true

    if u0.localModel == self.model then
        u0.localModel = nil
    end

    if self.remote and self._last then
        pcall(function() -- Line: 345; upvalues: self (val), u0 (upval)
            local v1 = buffer.create(buffer.len(self._last))
            buffer.copy(v1, 0, self._last)

            self.seq = (self.seq + 1) % 256
            local seq = self.seq

            buffer.writeu8(v1, 0, seq)

            local v2 = bit32.bor(bit32.band(buffer.readu8(v1, 1), u0.F_GEAR), u0.F_STOP)
            buffer.writeu8(v1, 1, v2)
            self.remote:FireServer(v1)
        end)
    end
end

u0.Stop = u0.Destroy
local u41 = {}
u41.__index = u41

function u0.newHeli(a1) -- Line: 360; upvalues: u41 (val), u0 (val)
    local v1 = setmetatable(
        {},
        u41
    )
    v1.hull = a1
    v1.model = a1.Parent
    v1.seq = 0
    v1.since = (1 / 0)
    v1.remote = (game:GetService("ReplicatedStorage")):FindFirstChild(u0.REMOTE)

    if not v1.remote or not v1.remote:IsA("UnreliableRemoteEvent") then
        v1.remote = nil
    end

    u0.localModel = v1.model

    return v1
end

function u41._pack(a1, a2, a3, a4, a5, a6) -- Line: 374; upvalues: u0 (val)
    local v1 = buffer.create(u0.HEADER + u0.PER_ENGINE)
    buffer.writeu8(v1, 1, a2)

    local v2 = math.clamp(math.floor((a3 or 0) * 200 + 0.5), 0, 255)
    buffer.writeu8(v1, 9, v2)

    v2 = math.clamp(math.floor((a4 or 0) * 200 + 0.5), 0, 255)
    buffer.writeu8(v1, 10, v2)

    v2 = math.clamp(math.floor((a5 or 0) * 200 + 0.5), 0, 255)
    buffer.writeu8(v1, 11, v2)
    buffer.writeu8(v1, 13, 1)

    local HEADER = u0.HEADER
    local v3 = math.clamp(math.floor((a3 or 0) * 200 + 0.5), 0, 255)

    buffer.writeu8(v1, HEADER, v3)

    v2 = HEADER + 1
    v3 = math.clamp(math.floor((a4 or 0) * 200 + 0.5), 0, 255)

    buffer.writeu8(v1, v2, v3)

    v2 = HEADER + 2
    v3 = math.clamp(math.floor((a5 or 0) * 200 + 0.5), 0, 255)

    buffer.writeu8(v1, v2, v3)

    v2 = HEADER + 3
    v3 = (if not a6 then 0 else 1) + 4

    buffer.writeu8(v1, v2, v3)

    return v1
end

function u41:_send(a2) -- Line: 389
    self.seq = (self.seq + 1) % 256
    local seq = self.seq

    buffer.writeu8(a2, 0, seq)

    self._last = a2
    self.since = 0

    self.remote:FireServer(a2)
end

function u41.Update(a1, a2, a3, a4, a5, a6) -- Line: 397; upvalues: u0 (val)
    if a1.remote and not a1._done then
        a1.since = a1.since + (a2 or 0)
        local F_GEAR = u0.F_GEAR
        local v1 = F_GEAR + (a6 and u0.F_LIVE or 0) + u0.F_LOAD
        local v2 = a1:_pack(v1, a3, a4, a5, a6)
        local _last = a1._last
        local v3 = true

        if _last ~= nil then
            v3 = buffer.readu8(_last, 1) ~= v1
        end

        v1 = v3

        if not v1 then
            for i = 9, 11 do
                if 2 <= (math.abs((buffer.readu8(v2, i)) - (buffer.readu8(_last, i)))) then
                    v1 = true
                    break
                end
            end
        end

        if not v3 then
            if v1 and 0.06666666666666667 <= a1.since then
                a1:_send(v2)
                return
            end

            if not (0.5 <= a1.since) then
                return
            end
        end

        a1:_send(v2)
    end
end

function u41:Leave(a2, a3) -- Line: 415; upvalues: u0 (val)
    if self._done then
        return
    end

    self._done = true

    if u0.localModel == self.model then
        u0.localModel = nil
    end

    if not self.remote then
        return
    end

    pcall(function() -- Line: 420; upvalues: a2 (val), self (val), u0 (upval), a3 (val)
        if not a2 then
            self:_send((self:_pack(u0.F_GEAR + u0.F_STOP, 0, 0, 0, false)))
            return
        end

        local v1 = a3 or 1
        self:_send((self:_pack(u0.F_GEAR + u0.F_LIVE + u0.F_LOAD + u0.F_IDLE, a2, v1, 0, true)))
    end)
end

function u41:Destroy() -- Line: 429
    self:Leave(nil)
end

u41.Stop = u41.Destroy

function u0:Leave(a2, a3) -- Line: 434; upvalues: u0 (val)
    if self._done then
        return
    end

    if not a2 then
        return self:Destroy()
    end

    self._done = true

    if u0.localModel == self.model then
        u0.localModel = nil
    end

    if not self.remote then
        return
    end

    pcall(function() -- Line: 440; upvalues: a2 (val), self (val), u0 (upval), a3 (val)
        local v1, v2, v3, v4, v5
        local IdleStates = a2:GetIdleStates(self.states)
        local v6 = self:_order(IdleStates)
        local v7 = #v6
        local v8 = u0.HEADER + v7 * u0.PER_ENGINE
        local v9 = buffer.create(v8)
        local v10 = 0
        local v11 = 0
        local v12 = 0

        for i, v in ipairs(v6) do
            v8 = IdleStates[v]
            v1 = u0.HEADER + (i - 1) * u0.PER_ENGINE
            v5 = math.clamp(math.floor((v8.rpm or 0) * 200 + 0.5), 0, 255)

            buffer.writeu8(v9, v1, v5)

            v2 = v1 + 1
            v5 = math.clamp(math.floor((v8.core or 0) * 200 + 0.5), 0, 255)

            buffer.writeu8(v9, v2, v5)

            v2 = v1 + 2
            v5 = math.clamp(math.floor((v8.load or 0) * 200 + 0.5), 0, 255)

            buffer.writeu8(v9, v2, v5)

            v2 = v1 + 3
            v4 = (if not v8.live then 0 else 1) + (if not v8.failed then 0 else 2)
            v3 = v4 + (if not v8.load then 0 else 4)

            buffer.writeu8(v9, v2, v3)

            if v8.live then
                v10 = math.max(v10, v8.rpm or 0)
                v11 = math.max(v11, v8.core or 0)
                v12 = math.max(v12, v8.rpm or 0)
            end
        end

        v6 = if not a2:IsPropDriven() then nil else 0.05
        local v13 = (not (a3 == false) and u0.F_GEAR or 0) + u0.F_LIVE
        local v14 = v13 + (v6 and u0.F_LOAD or 0) + u0.F_IDLE
        self.seq = (self.seq + 1) % 256
        local seq = self.seq

        buffer.writeu8(v9, 0, seq)
        buffer.writeu8(v9, 1, v14)

        v1 = math.clamp(math.floor((v10 or 0) * 200 + 0.5), 0, 255)
        buffer.writeu8(v9, 9, v1)

        v1 = math.clamp(math.floor((v11 or 0) * 200 + 0.5), 0, 255)
        buffer.writeu8(v9, 10, v1)

        local v15 = math.clamp(math.floor((v6 or 0) * 200 + 0.5), 0, 255)
        buffer.writeu8(v9, 11, v15)

        v1 = math.clamp(math.floor(((if not a2:IsPropDriven() then v12 else 0) or 0) * 200 + 0.5), 0, 255)
        buffer.writeu8(v9, 12, v1)
        buffer.writeu8(v9, 13, v7)
        self.remote:FireServer(v9)
    end)
end

return u0