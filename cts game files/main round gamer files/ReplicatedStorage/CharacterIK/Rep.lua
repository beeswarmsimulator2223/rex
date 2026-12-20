-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Rep
-- Decompile time: 86.12 ms

local u0 = {}
local Idle = require(script.Parent.Idle)
local ZeroG = script.Parent:FindFirstChild("ZeroG")
local u15 = ZeroG

if u15 then
    u15 = require(ZeroG)
end

local v1 = script.Parent:FindFirstChild("Mantle")
local u26 = v1

if u26 then
    u26 = require(v1)
end

u0.MIN_LEN = 6
u0.MAX_LEN = 82
local u31 = {"L", "R"}
local u34 = {free = 0, hold = 1, reach = 2}
local u35 = {[0] = "free", "hold", "reach"}
local NAMES = Idle.NAMES
local u43 = {}

for i, j in NAMES do
    u43[j] = i
end

local function q8(a1) -- Line: 56; types: a1: number
    return (math.clamp(math.floor(a1 * 255 + 0.5), 0, 255))
end

local function i16(a1) -- Line: 60; types: a1: number
    return (math.clamp(math.floor(a1 * 100 + 0.5), -32767, 32767))
end

function u0.encode(a1) -- Line: 67; upvalues: u31 (val), u26 (val), u43 (val), u34 (val)
    local v1, v2, v3, v4, v5
    local v6 = 0
    local v7 = 6

    if a1.prep then
        v6 = v6 + 1
        v7 = v7 + 1
    end

    if a1.yaw then
        v6 = v6 + 2
        v7 = v7 + 4
    end

    if a1.cam then
        v6 = v6 + 4
        v7 = v7 + 6
    end

    local act = a1.act

    if act then
        v6 = v6 + 8
        v7 = v7 + 8

        if a1.seated then
            v6 = v6 + 16
        end

        if a1.asleep then
            v6 = v6 + 32
        end

        if a1.wake then
            v6 = v6 + 64
        end
    end

    local zero = a1.zero

    if not zero then
        v1 = a1
    else
        v6 = v6 + 128
        v7 = v7 + 1
        v3 = nil
        v4 = nil
        v1 = a1

        for i, j in u31, v3, v4 do
            v2 = zero[j]

            if v2 and v2.mode ~= "free" then
                v7 = v7 + (if v2.mode ~= "reach" then 12 else 13)
            end
        end
    end

    local mantle = u26 and v1.mantle

    if mantle then
        v7 = v7 + 30
    end

    v3 = buffer.create(v7)
    buffer.writeu8(v3, 0, v6)

    local v8 = math.clamp(math.floor((v1.crouch or 0) * 255 + 0.5), 0, 255)
    buffer.writeu8(v3, 1, v8)

    v8 = math.clamp(math.floor((v1.resist or 0) * 255 + 0.5), 0, 255)
    buffer.writeu8(v3, 2, v8)

    v8 = math.clamp(math.floor((v1.meter or 0) * 255 + 0.5), 0, 255)
    buffer.writeu8(v3, 3, v8)

    v8 = math.clamp(math.floor((v1.anger or 0) * 255 + 0.5), 0, 255)
    buffer.writeu8(v3, 4, v8)

    v8 = math.clamp(math.floor((v1.tired or 0) * 255 + 0.5), 0, 255)
    buffer.writeu8(v3, 5, v8)

    v7 = 6

    if v1.prep then
        v2 = math.clamp(math.floor(v1.prep * 100 + 0.5), 1, 255)
        buffer.writeu8(v3, v7, v2)

        v7 = v7 + 1
    end

    if v1.yaw then
        v2 = math.floor(v1.yaw % 6.283185307179586 / 6.283185307179586 * 65535 + 0.5)
        buffer.writeu16(v3, v7, v2)

        v5 = v7 + 2
        v2 = math.clamp(math.floor(v1.pitch * 10000 + 0.5), -32767, 32767)

        buffer.writei16(v3, v5, v2)

        v7 = v7 + 4
    end

    if v1.cam then
        local cam = v1.cam
        v2 = math.clamp(math.floor(cam.X * 50 + 0.5), -32767, 32767)

        buffer.writei16(v3, v7, v2)

        v5 = v7 + 2
        v2 = math.clamp(math.floor(cam.Y * 50 + 0.5), -32767, 32767)

        buffer.writei16(v3, v5, v2)

        v5 = v7 + 4
        v2 = math.clamp(math.floor(cam.Z * 50 + 0.5), -32767, 32767)

        buffer.writei16(v3, v5, v2)

        v7 = v7 + 6
    end

    if act then
        v2 = act.seq % 256
        buffer.writeu8(v3, v7, v2)

        v5 = v7 + 1
        local v9 = u43[act.name]

        buffer.writeu8(v3, v5, v9 or 0)

        v5 = v7 + 2
        v2 = math.clamp(math.floor(act.t * 100 + 0.5), 0, 65535)

        buffer.writeu16(v3, v5, v2)

        v5 = v7 + 4
        v2 = act.dur and math.clamp(math.floor(act.dur * 100 + 0.5), 1, 65535)
            or 0

        buffer.writeu16(v3, v5, v2)

        v4 = (if act.side ~= "R" then 0 else 1) + (if not act.tap then 0 else 2)
            + math.clamp(act.level or 0, 0, 3) * 4
        v2 = v7 + 6

        buffer.writeu8(v3, v2, v4)

        v2 = v7 + 7
        v9 = math.clamp(math.floor((math.deg(act.turn or 0)) + 0.5), 0, 255)

        buffer.writeu8(v3, v2, v9)

        v7 = v7 + 8
    end

    if zero then
        local X_2, Y_2, Z_2, v10, v11
        local v12 = 0
        local v13 = nil
        v5 = nil

        for k2, n in u31, v13, v5 do
            v8 = zero[n]
            v12 = v12 + (v8 and u34[v8.mode] or 0) * (if k2 ~= 1 then 4 else 1)
        end

        buffer.writeu8(v3, v7, v12)

        v7 = v7 + 1

        for m, i5 in u31 do
            v12 = zero[i5]

            if v12 and v12.mode ~= "free" then
                X_2 = v12.p.X
                buffer.writef32(v3, v7, X_2)

                v10 = v7 + 4
                Y_2 = v12.p.Y

                buffer.writef32(v3, v10, Y_2)

                v10 = v7 + 8
                Z_2 = v12.p.Z

                buffer.writef32(v3, v10, Z_2)

                v7 = v7 + 12

                if v12.mode == "reach" then
                    v11 = math.clamp(math.floor((v12.k or 0) * 255 + 0.5), 0, 255)
                    buffer.writeu8(v3, v7, v11)

                    v7 = v7 + 1
                end
            end
        end
    end

    if mantle then
        local v14 = mantle.edge - mantle.r0
        v2 = mantle.seq % 256

        buffer.writeu8(v3, v7, v2)

        v5 = v7 + 1
        v2 = (u26.KINDS[mantle.kind] or 1) + 4 * (u26.FROMS[mantle.from] or 1)

        buffer.writeu8(v3, v5, v2)

        v5 = v7 + 2
        local X_3 = mantle.r0.X

        buffer.writef32(v3, v5, X_3)

        v5 = v7 + 6
        local Y_3 = mantle.r0.Y

        buffer.writef32(v3, v5, Y_3)

        v5 = v7 + 10
        local Z_3 = mantle.r0.Z

        buffer.writef32(v3, v5, Z_3)

        v5 = v7 + 14
        v8 = math.clamp(math.floor(v14.X * 100 + 0.5), -32767, 32767)

        buffer.writei16(v3, v5, v8)

        v5 = v7 + 16
        v8 = math.clamp(math.floor(v14.Y * 100 + 0.5), -32767, 32767)

        buffer.writei16(v3, v5, v8)

        v5 = v7 + 18
        v8 = math.clamp(math.floor(v14.Z * 100 + 0.5), -32767, 32767)

        buffer.writei16(v3, v5, v8)

        v5 = v7 + 20
        v2 = math.floor(mantle.yaw % 6.283185307179586 / 6.283185307179586 * 65535 + 0.5)

        buffer.writeu16(v3, v5, v2)

        v5 = v7 + 22
        v8 = math.clamp(math.floor(mantle.endDist * 100 + 0.5), -32767, 32767)

        buffer.writei16(v3, v5, v8)

        v5 = v7 + 24
        v8 = math.clamp(math.floor(mantle.endDy * 100 + 0.5), -32767, 32767)

        buffer.writei16(v3, v5, v8)

        v5 = v7 + 26
        v2 = math.clamp(math.floor(mantle.wall * 100 + 0.5), 0, 255)

        buffer.writeu8(v3, v5, v2)

        v5 = v7 + 27
        v2 = math.clamp(math.floor(mantle.t * 100 + 0.5), 0, 65535)

        buffer.writeu16(v3, v5, v2)

        v5 = v7 + 29
        v2 = math.clamp(math.floor((mantle.v0 or 0) * 10 + 0.5), 0, 255)

        buffer.writeu8(v3, v5, v2)

        v7 = v7 + 30
    end

    return v3
end

function u0.decode(a1)
    -- Line: 189
    -- upvalues: u0 (val), NAMES (val), u31 (val), u35 (val), u26 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local v13 = buffer.len(a1)
    local v14 = false

    if u0.MIN_LEN <= v13 then
        v14 = v13 <= u0.MAX_LEN
    end

    assert(v14, "bad length")

    local v15 = buffer.readu8(a1, 0)
    v14 = {}
    v14.crouch = buffer.readu8(a1, 1) / 255
    v14.resist = buffer.readu8(a1, 2) / 255
    v14.meter = buffer.readu8(a1, 3) / 255
    v14.anger = buffer.readu8(a1, 4) / 255
    v14.tired = buffer.readu8(a1, 5) / 255
    local v16 = 6

    if bit32.btest(v15, 1) then
        v14.prep = buffer.readu8(a1, v16) / 100
        v16 = v16 + 1
    end

    if bit32.btest(v15, 2) then
        v14.yaw = buffer.readu16(a1, v16) / 65535 * 2 * 3.141592653589793
        v12 = v16 + 2
        v14.pitch = math.clamp(buffer.readi16(a1, v12) / 10000, -1.5, 1.5)
        v16 = v16 + 4
    end

    if bit32.btest(v15, 4) then
        v10 = buffer.readi16(a1, v16)
        v2 = v16 + 2
        v11 = buffer.readi16(a1, v2)
        v3 = v16 + 4
        v14.cam = Vector3.new(v10, v11, (buffer.readi16(a1, v3))) / 50
        v16 = v16 + 6
    end

    if bit32.btest(v15, 8) then
        v12 = v16 + 1
        v8 = NAMES[buffer.readu8(a1, v12)]
        v11 = v16 + 4
        v9 = buffer.readu16(a1, v11)
        v12 = v16 + 6
        v10 = buffer.readu8(a1, v12)

        if v8 then
            v11 = {seq = buffer.readu8(a1, v16), name = v8}
            v4 = v16 + 2
            v11.t = buffer.readu16(a1, v4) / 100
            v11.dur = v9 > 0 and v9 / 100 or nil
            v11.side = if not bit32.btest(v10, 1) then "L" else "R"
            v11.tap = bit32.btest(v10, 2)
            v11.level = bit32.extract(v10, 2, 2)
            v4 = v16 + 7
            v11.turn = math.rad((buffer.readu8(a1, v4)))
            v14.act = v11
        end

        v14.seated = bit32.btest(v15, 16)
        v14.asleep = bit32.btest(v15, 32)
        v14.wake = bit32.btest(v15, 64)
        v16 = v16 + 8
    end

    if not bit32.btest(v15, 128) then
        v1 = a1
    else
        local v17, v18, v19
        v8 = buffer.readu8(a1, v16)
        v16 = v16 + 1
        v9 = {}
        v11 = nil
        v12 = nil
        v1 = a1

        for i, j in u31, v11, v12 do
            v4 = u35[bit32.extract(v8, (i - 1) * 2, 2)]
            assert(v4, "bad hand")

            v5 = {mode = v4}

            if v4 ~= "free" then
                v6 = buffer.readf32(v1, v16)
                v19 = v16 + 4
                v7 = buffer.readf32(v1, v19)
                v18 = v16 + 8
                v17 = buffer.readf32(v1, v18)
                v18 = false

                if (math.abs(v6)) < 1000000 then
                    v18 = false

                    if (math.abs(v7)) < 1000000 then
                        v18 = (math.abs(v17)) < 1000000
                    end
                end

                assert(v18, "bad hand")

                v5.p = Vector3.new(v6, v7, v17)
                v16 = v16 + 12

                if v4 ~= "reach" then
                    v5.k = 1
                else
                    v5.k = buffer.readu8(v1, v16) / 255
                    v16 = v16 + 1
                end
            end

            v9[j] = v5
        end

        v14.zero = v9
    end

    if v13 - v16 == 30 then
        v10 = v16 + 1
        v15 = buffer.readu8(v1, v10)
        v8 = u26 and u26.KIND_NAMES[v15 % 4]
        v9 = u26 and u26.FROM_NAMES[v15 // 4]
        v2 = v16 + 2
        v11 = buffer.readf32(v1, v2)
        v3 = v16 + 6
        v12 = buffer.readf32(v1, v3)
        v4 = v16 + 10
        v15 = Vector3.new(v11, v12, (buffer.readf32(v1, v4)))
        v11 = false

        if (math.abs(v15.X)) < 1000000 then
            v11 = false

            if (math.abs(v15.Y)) < 1000000 then
                v11 = (math.abs(v15.Z)) < 1000000
            end
        end

        assert(v11, "bad mantle")

        if v8 and v9 then
            v10 = {seq = buffer.readu8(v1, v16), kind = v8, from = v9, r0 = v15}
            v5 = v16 + 14
            v3 = buffer.readi16(v1, v5)
            v6 = v16 + 16
            v4 = buffer.readi16(v1, v6)
            v7 = v16 + 18
            v10.edge = v15 + Vector3.new(v3, v4, (buffer.readi16(v1, v7))) / 100
            v5 = v16 + 20
            v10.yaw = buffer.readu16(v1, v5) / 65535 * 2 * 3.141592653589793
            v3 = v16 + 22
            v10.endDist = buffer.readi16(v1, v3) / 100
            v3 = v16 + 24
            v10.endDy = buffer.readi16(v1, v3) / 100
            v3 = v16 + 26
            v10.wall = buffer.readu8(v1, v3) / 100
            v3 = v16 + 27
            v10.t = buffer.readu16(v1, v3) / 100
            v3 = v16 + 29
            v10.v0 = buffer.readu8(v1, v3) / 10
            v14.mantle = v10
        end

        v16 = v16 + 30
    end

    assert(v16 == v13, "bad length")

    return v14
end

local function gather(a1) -- Line: 288; upvalues: u43 (val), u15 (val), u26 (val)
    local model = a1.model
    local v1 = {
        crouch = model:GetAttribute("IKCrouch") or 0,
        resist = model:GetAttribute("IKEdgeResist") or 0,
        prep = model:GetAttribute("IKJumpPrep"),
        tired = model:GetAttribute("IKTired") or 0,
    }
    local idle = a1.idle

    if idle then
        local v2 = idle.meter or 0
        local anger = idle.anger
        v1.meter = v2
        v1.anger = anger or 0
    end

    if typeof(v1.prep) ~= "number" then
        v1.prep = nil
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        local LookVector = CurrentCamera.CFrame.LookVector
        v1.yaw = math.atan2(-LookVector.X, -LookVector.Z)
        v1.pitch = math.asin((math.clamp(LookVector.Y, -1, 1)))
    end

    local cur = nil
    local v3 = false

    if a1.seated then
        cur = a1.chairSleep and a1.chairSleep.cur
        v3 = true
    elseif idle then
        cur = idle.cur
    end

    if cur and u43[cur.name] then
        local netOut = a1.netOut

        if netOut.cur ~= cur then
            netOut.cur = cur
            netOut.seq = (netOut.seq + 1) % 256
        end

        local asleepNow = false

        if cur.name == "sleepy" then
            asleepNow = cur.asleepNow and not cur.wake
        end

        local v4 = {seq = netOut.seq, name = cur.name, t = cur.t}
        v4.dur = not asleepNow and cur.dur or nil
        v4.side = cur.side
        v4.tap = cur.tap
        v4.level = cur.level
        v4.turn = cur.turn
        v1.act = v4
        v4 = cur.wake == true
        v1.seated = v3
        v1.asleep = asleepNow
        v1.wake = v4
    end

    if CurrentCamera and idle then
        if not cur then
            if 0.02 < (idle.anger or 0) then
                v1.cam = CurrentCamera.CFrame.Position - a1.root.Position
            end
        elseif cur.name == "fret" or 0.02 < (idle.anger or 0) then
            v1.cam = CurrentCamera.CFrame.Position - a1.root.Position
        end
    end

    v1.zero = u15 and u15.share(model)
    v1.mantle = u26 and u26.share(model)

    return v1
end

local function key(a1) -- Line: 348; upvalues: u31 (val)
    local act = a1.act
    local v1 = "-"

    if a1.zero then
        local v2
        v1 = ""
        local v3 = nil
        local v4 = nil

        for i, j in u31, v3, v4 do
            v2 = a1.zero[j]
            v1 = v1
                .. (if v2.mode ~= "free" then
                    string.format("%s%d,%d,%d", v2.mode, v2.p.X * 20 // 1, v2.p.Y * 20 // 1, v2.p.Z * 20 // 1)
                else
                    "f")
        end
    end

    return string.format("%d %d %d %d %d %d %s %s %s %s %s %s %s", math.clamp(math.floor(a1.crouch * 255 + 0.5), 0, 255), math.clamp(math.floor(a1.resist * 255 + 0.5), 0, 255), math.clamp(math.floor(a1.meter * 255 + 0.5), 0, 255) // 16, math.clamp(math.floor(a1.anger * 255 + 0.5), 0, 255) // 8, math.clamp(math.floor(a1.tired * 255 + 0.5), 0, 255) // 16, a1.prep and math.floor(a1.prep * 100) or -1, act and act.seq .. act.name or "-", act and act.dur and math.floor(act.dur * 10) or "h", tostring(a1.asleep), tostring(a1.wake), if not a1.cam then "-" else "c", v1, a1.mantle and tostring(a1.mantle.seq) or "-")
end

local function angle(a1, a2) -- Line: 364; types: a1: number, a2: number
    return (math.abs((a1 - a2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793))
end

function u0.send(a1, a2, a3) -- Line: 369; upvalues: gather (val), key (val), u0 (val); types: a3: number
    local netOut = a1.netOut

    if not netOut then
        a1.netOut = {seq = 0, at = (-1 / 0), beat = (-1 / 0)}
    end

    if a3 - netOut.at < 0.06666666666666667 then
        return
    end

    local v1 = gather(a1)
    local v2 = key(v1)
    local last = netOut.last
    local v3 = true

    if v2 == netOut.key then
        v3 = 2 <= a3 - netOut.beat
    end

    if not v3 and 0.16666666666666666 <= a3 - netOut.at and last then
        if not v1.yaw then
            if v1.cam then
                if not last.cam or 0.6 < (v1.cam - last.cam).Magnitude then
                    v3 = true
                end
            end
        elseif not last.yaw
            or 0.04363323129985824
                < math.abs((v1.yaw - last.yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)
            or 0.04363323129985824 < (math.abs(v1.pitch - last.pitch)) then
            v3 = true
        elseif v1.cam then
            if not last.cam or 0.6 < (v1.cam - last.cam).Magnitude then
                v3 = true
            end
        end
    end

    if not v3 then
        return
    end

    if v2 ~= netOut.key or 2 <= a3 - netOut.beat then
        netOut.beat = a3
    end

    a2:FireServer((u0.encode(v1)))

    netOut.at = a3
    netOut.key = v2
    netOut.last = v1
end

local function setAttr(a1, a2, a3) -- Line: 401
    if a1:GetAttribute(a2) ~= a3 then
        a1:SetAttribute(a2, a3)
    end
end

function u0.apply(a1, a2) -- Line: 408; upvalues: u15 (val), u26 (val), Idle (val)
    local model = a1.model
    local v1 = 0.004 < a2.crouch and math.floor(a2.crouch * 100 + 0.5) / 100 or nil

    if model:GetAttribute("IKCrouch") ~= v1 then
        model:SetAttribute("IKCrouch", v1)
    end

    v1 = 0.004 < a2.resist and math.floor(a2.resist * 20 + 0.5) / 20 or nil

    if model:GetAttribute("IKEdgeResist") ~= v1 then
        model:SetAttribute("IKEdgeResist", v1)
    end

    local prep = a2.prep

    if model:GetAttribute("IKJumpPrep") ~= prep then
        model:SetAttribute("IKJumpPrep", prep)
    end

    v1 = 0.004 < a2.tired and math.floor(a2.tired * 20 + 0.5) / 20 or nil

    if model:GetAttribute("IKTired") ~= v1 then
        model:SetAttribute("IKTired", v1)
    end

    if a2.prep then
        local u91 = os.clock()
        a1.netPrepAt = u91

        task.delay(
            a2.prep + 0.4,
            function() -- Line: 418; upvalues: a1 (val), u91 (val), model (val)
                if a1.netPrepAt == u91 and model:GetAttribute("IKJumpPrep") then
                    model:SetAttribute("IKJumpPrep", nil)
                end
            end
        )
    end

    local net = a1.net

    if not net then
        a1.net = {}
    end

    net.at = os.clock()

    if a2.yaw then
        net.look = Vector3.new(-math.sin(a2.yaw) * math.cos(a2.pitch), math.sin(a2.pitch), -math.cos(a2.yaw) * (math.cos(a2.pitch)))
    end

    net.cam = a2.cam

    if u15 then
        u15.net(model, a2.zero)
    end

    if u26 then
        u26.net(a1, a2.mantle)
    end

    local idle = a1.idle

    if not idle then
        return
    end

    idle.follow = true
    local meter = a2.meter
    local anger = a2.anger
    idle.netMeter = meter
    idle.netAnger = anger
    local act = a2.act
    local chairSleep = a1.chairSleep

    if not chairSleep and a2.seated then
        a1.chairSleep = {next = (1 / 0)}
    end

    local cur = act and (a2.seated and chairSleep.cur or idle.cur)
    local v2 = not cur and (not act or not act.dur or act.t < act.dur - 0.5)

    if act then
        if net.seq ~= act.seq or v2 or cur and cur.name ~= act.name then
            net.seq = act.seq
            local v3 = {name = act.name, t = act.t}
            local dur = act.dur or math.max(act.t + 3.5, 6)
            v3.dur = dur
            v3.side = act.side
            v3.tap = act.tap
            v3.level = not (act.name ~= "fret") and act.level or nil
            v3.lookEnd = not (act.name ~= "fret") and Idle.FRET_LOOK[act.level] or nil
            v3.turn = act.turn
            cur = v3

            if not a2.seated then
                idle.cur = cur
                idle.last = act.name
                idle.fade = 1
            else
                chairSleep.cur = cur
                idle.cur = nil
            end
        end
    end

    if act and cur then
        if act.dur and not cur.wake then
            cur.dur = math.max(act.dur, cur.t + 0.05)
        end

        cur.netAsleep = a2.asleep or nil

        if a2.wake and not cur.wake then
            cur.wake = true
            cur.dur = cur.t + 3.4

            return
        end

        return
    end

    if not act then
        for i, j in {idle.cur, chairSleep and chairSleep.cur} do
            if j and not j.wake and j.t < j.dur - 0.4 then
                j.dur = j.t + 0.4
            end
        end
    end
end

return u0