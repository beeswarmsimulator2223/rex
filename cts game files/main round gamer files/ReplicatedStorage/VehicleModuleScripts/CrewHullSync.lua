-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.CrewHullSync
-- Decompile time: 78.57 ms

local RunService = game:GetService("RunService")
local u5 = {}
local Value = Enum.RenderPriority.First.Value
local u8 = nil
local u9 = false
local u10 = nil

local function finiteNum(a1) -- Line: 39
    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 == a1 then
            v1 = (math.abs(a1)) < 1000000000
        end
    end

    return v1
end

local function finiteVec(a1) -- Line: 43
    local v1 = false

    if typeof(a1) == "Vector3" then
        local X = a1.X
        v1 = false

        if type(X) == "number" then
            v1 = false

            if X == X then
                v1 = (math.abs(X)) < 1000000000
            end
        end

        if v1 then
            local Y = a1.Y
            v1 = false

            if type(Y) == "number" then
                v1 = false

                if Y == Y then
                    v1 = (math.abs(Y)) < 1000000000
                end
            end

            if v1 then
                local Z = a1.Z
                v1 = false

                if type(Z) == "number" then
                    v1 = false

                    if Z == Z then
                        v1 = (math.abs(Z)) < 1000000000
                    end
                end

                if v1 then
                    v1 = a1.Magnitude < 1000000
                end
            end
        end
    end

    return v1
end

local function finiteCF(a1) -- Line: 47
    if typeof(a1) == "CFrame" then
        local Position = a1.Position
        local v1 = false

        if typeof(Position) == "Vector3" then
            local X = Position.X
            v1 = false

            if type(X) == "number" then
                v1 = false

                if X == X then
                    v1 = (math.abs(X)) < 1000000000
                end
            end

            if v1 then
                local Y = Position.Y
                v1 = false

                if type(Y) == "number" then
                    v1 = false

                    if Y == Y then
                        v1 = (math.abs(Y)) < 1000000000
                    end
                end

                if v1 then
                    local Z = Position.Z
                    v1 = false

                    if type(Z) == "number" then
                        v1 = false

                        if Z == Z then
                            v1 = (math.abs(Z)) < 1000000000
                        end
                    end

                    if v1 then
                        v1 = Position.Magnitude < 1000000
                    end
                end
            end
        end

        if v1 then
            local RightVector = a1.RightVector
            local v2 = false

            if typeof(RightVector) == "Vector3" then
                local X_2 = RightVector.X
                v2 = false

                if type(X_2) == "number" then
                    v2 = false

                    if X_2 == X_2 then
                        v2 = (math.abs(X_2)) < 1000000000
                    end
                end

                if v2 then
                    local Y_2 = RightVector.Y
                    v2 = false

                    if type(Y_2) == "number" then
                        v2 = false

                        if Y_2 == Y_2 then
                            v2 = (math.abs(Y_2)) < 1000000000
                        end
                    end

                    if v2 then
                        local Z_2 = RightVector.Z
                        v2 = false

                        if type(Z_2) == "number" then
                            v2 = false

                            if Z_2 == Z_2 then
                                v2 = (math.abs(Z_2)) < 1000000000
                            end
                        end

                        if v2 then
                            v2 = RightVector.Magnitude < 1000000
                        end
                    end
                end
            end

            if v2 then
                v2 = (math.abs(RightVector.Magnitude - 1)) < 0.05
            end

            return v2
        end
    end

    return false
end

local function baseDelay() -- Line: 55
    local Attribute = workspace:GetAttribute("crewhulldelay")

    if type(Attribute) == "number" and Attribute >= 0 and Attribute <= 0.2 then
        return Attribute
    end

    return 0.08
end

local function smoothTau() -- Line: 63
    local Attribute = workspace:GetAttribute("crewhullsmooth")

    if type(Attribute) == "number" and Attribute >= 0 and Attribute <= 0.2 then
        return Attribute
    end

    return 0.03
end

local function enabled() -- Line: 71
    if shared.crewHullSyncDisabled then
        return false
    end

    return workspace:GetAttribute("crewhullsync") ~= false
end

local function hermite(a1, a2, a3, a4, a5, a6) -- Line: 78
    local v1 = a6 * a6
    local v2 = v1 * a6
    local v3 = 2 * v2 - 3 * v1 + 1
    local v4 = v2 - 2 * v1 + a6
    local v5 = -2 * v2 + 3 * v1
    local v6 = v2 - v1

    return a1 * v3 + a2 * (a5 * v4) + a3 * v5 + a4 * (a5 * v6)
end

local function extrapolate(a1, a2) -- Line: 88
    local v1 = a1.cf.Position + a1.lv * a2
    local Rotation = a1.cf.Rotation
    local Magnitude = a1.av.Magnitude

    if Magnitude > 0.0001 then
        Rotation = CFrame.fromAxisAngle(a1.av / Magnitude, Magnitude * a2) * Rotation
    end

    return CFrame.new(v1) * Rotation, a1.lv, a1.av
end

local function between(a1, a2, a3) -- Line: 98
    local v1 = a2.t - a1.t

    if v1 <= 1e-06 then
        return a2.cf, a2.lv, a2.av
    end

    local v2 = math.clamp((a3 - a1.t) / v1, 0, 1)
    local Position = a1.cf.Position
    local lv = a1.lv
    local Position_2 = a2.cf.Position
    local lv_2 = a2.lv
    local v3 = v2 * v2
    local v4 = v3 * v2
    local v5 = 2 * v4 - 3 * v3 + 1
    local v6 = v4 - 2 * v3 + v2
    local v7 = -2 * v4 + 3 * v3
    local v8 = v4 - v3
    local v9 = Position * v5 + lv * (v1 * v6) + Position_2 * v7 + lv_2 * (v1 * v8)
    local v10 = a1.cf.Rotation:Lerp(a2.cf.Rotation, v2)
    v10 = CFrame.new(v9) * v10

    return v10, (a1.lv:Lerp(a2.lv, v2)), a1.av:Lerp(a2.av, v2)
end

local function setShared(a1, a2, a3) -- Line: 109
    shared.crewHullVel = a1
    shared.crewHullAngVel = a2
    shared.crewHullSynced = a3

    if a3 then
        shared.crewGhostActive = os.clock()
    end
end

local function release(a1, a2) -- Line: 119
    if not a1.claimed then
        return
    end

    a1.claimed = false

    for i, v in ipairs(a1.conns) do
        v:Disconnect()
    end

    a1.conns = {}
    local hull = a1.hull

    if hull and hull.Parent then
        a1.asserting = true
        hull.Anchored = a1.serverAnchored == true
        a1.asserting = false

        hull:SetAttribute("SyncVel", nil)
        hull:SetAttribute("SyncAngVel", nil)
    end

    a1.displayed = nil
    a1.corr = CFrame.identity
    a1.playT = nil
    shared.crewHullVel = nil
    shared.crewHullAngVel = nil
    shared.crewHullSynced = false

    if a1.debug then
        print(("[CrewHullSync] released (%s)"):format((tostring(a2))))
    end
end

local function claim(a1) -- Line: 145
    local hull = a1.hull
    a1.serverAnchored = hull.Anchored
    a1.asserting = true
    hull.Anchored = true
    a1.asserting = false
    a1.claimed = true
    a1.displayed = nil
    a1.corr = CFrame.identity
    a1.playT = nil
    a1.claimedAt = os.clock()

    table.insert(
        a1.conns,
        ((hull:GetPropertyChangedSignal("Anchored")):Connect(function() -- Line: 157; upvalues: a1 (val), hull (val)
            if a1.asserting then
                return
            end

            a1.serverAnchored = hull.Anchored

            if not hull.Anchored then
                a1.asserting = true
                hull.Anchored = true
                a1.asserting = false
            end
        end))
    )

    if a1.debug then
        print(("[CrewHullSync] claimed %s (server anchored=%s, %d samples buffered)"):format(hull:GetFullName(), tostring(a1.serverAnchored), #a1.samples))
    end
end

local function bind() -- Line: 173; upvalues: u9 (ref), RunService (val), Value (val), u10 (ref)
    if u9 then
        return
    end

    u9 = true
    RunService:BindToRenderStep(
        "CrewHullSyncFrame",
        Value,
        function(a1) -- Line: 178; upvalues: u10 (upval)
            u10(a1)
        end
    )
end

local function unbind() -- Line: 183; upvalues: u9 (ref), RunService (val)
    if not u9 then
        return
    end

    u9 = false
    RunService:UnbindFromRenderStep("CrewHullSyncFrame")
end

function u5.attach(a1, a2)
    -- Line: 191
    -- upvalues: u8 (ref), u5 (val), u9 (ref), RunService (val), Value (val), u10 (ref)
    if u8 and u8.hull == a1 then
        if a2 then
            u8.opts = a2
        end

        return u8
    end

    u5.detach()

    local v1 = {
        claimed = false,
        lastUnderrun = (-1 / 0),
        underruns = 0,
        extrapolating = false,
        lastT = (-1 / 0),
        lastArrival = (-1 / 0),
        ringN = 0,
        ringI = 0,
        frameId = 0,
        clockErr = 0,
        hull = a1,
    }
    v1.opts = a2 or {}
    v1.samples = {}
    v1.conns = {}
    local Attribute = workspace:GetAttribute("crewhulldelay")
    v1.delay = if type(Attribute) ~= "number" then
        0.08
    else
        if not (Attribute >= 0) then 0.08 else if not (Attribute <= 0.2) then 0.08 else Attribute
    v1.corr = CFrame.identity
    v1.winStart = os.clock()
    v1.ring = table.create(90)
    v1.debug = workspace:GetAttribute("crewhulldebug") == true
    v1.nextDebug = os.clock() + 2

    if not u9 then
        u9 = true
        RunService:BindToRenderStep(
            "CrewHullSyncFrame",
            Value,
            function(a1) -- Line: 178; upvalues: u10 (upval)
                u10(a1)
            end
        )
    end

    return v1
end

function u5.detach() -- Line: 231; upvalues: u8 (ref), release (val), u9 (ref), RunService (val)
    if u8 then
        release(u8, "detach")

        u8 = nil
    end

    if not u9 then
        return
    end

    u9 = false
    RunService:UnbindFromRenderStep("CrewHullSyncFrame")
end

function u5.isAttached(a1) -- Line: 239; upvalues: u8 (ref)
    local v1 = false

    if u8 ~= nil then
        v1 = true

        if a1 ~= nil then
            v1 = u8.hull == a1
        end
    end

    return v1
end

function u5.isSynced(a1) -- Line: 243; upvalues: u8 (ref)
    local claimed = false

    if u8 ~= nil then
        claimed = u8.claimed

        if claimed then
            claimed = true

            if a1 ~= nil then
                claimed = u8.hull == a1
            end
        end
    end

    return claimed
end

function u5.velocityOf(a1) -- Line: 247; upvalues: u8 (ref)
    if u8 and u8.claimed and u8.hull == a1 and u8.lastVel then
        return u8.lastVel, u8.lastAngVel
    end

    return nil
end

function u5.push(a1, a2, a3, a4, a5) -- Line: 254; upvalues: u8 (ref)
    local v1 = u8

    if v1 and v1.hull == a1 then
        local v2, v3

        if typeof(a2) ~= "CFrame" then
            v2 = false
        else
            local Position = a2.Position
            v3 = false

            if typeof(Position) == "Vector3" then
                local X = Position.X
                v3 = false

                if type(X) == "number" then
                    v3 = false

                    if X == X then
                        v3 = (math.abs(X)) < 1000000000
                    end
                end

                if v3 then
                    local Y = Position.Y
                    v3 = false

                    if type(Y) == "number" then
                        v3 = false

                        if Y == Y then
                            v3 = (math.abs(Y)) < 1000000000
                        end
                    end

                    if v3 then
                        local Z = Position.Z
                        v3 = false

                        if type(Z) == "number" then
                            v3 = false

                            if Z == Z then
                                v3 = (math.abs(Z)) < 1000000000
                            end
                        end

                        if v3 then
                            v3 = Position.Magnitude < 1000000
                        end
                    end
                end
            end

            if v3 then
                local RightVector = a2.RightVector
                v2 = false

                if typeof(RightVector) == "Vector3" then
                    local X_2 = RightVector.X
                    v2 = false

                    if type(X_2) == "number" then
                        v2 = false

                        if X_2 == X_2 then
                            v2 = (math.abs(X_2)) < 1000000000
                        end
                    end

                    if v2 then
                        local Y_2 = RightVector.Y
                        v2 = false

                        if type(Y_2) == "number" then
                            v2 = false

                            if Y_2 == Y_2 then
                                v2 = (math.abs(Y_2)) < 1000000000
                            end
                        end

                        if v2 then
                            local Z_2 = RightVector.Z
                            v2 = false

                            if type(Z_2) == "number" then
                                v2 = false

                                if Z_2 == Z_2 then
                                    v2 = (math.abs(Z_2)) < 1000000000
                                end
                            end

                            if v2 then
                                v2 = RightVector.Magnitude < 1000000
                            end
                        end
                    end
                end

                if v2 then
                    v2 = (math.abs(RightVector.Magnitude - 1)) < 0.05
                end
            else
                v2 = false
            end
        end

        if v2 then
            v2 = false

            if typeof(a3) == "Vector3" then
                local X_3 = a3.X
                v2 = false

                if type(X_3) == "number" then
                    v2 = false

                    if X_3 == X_3 then
                        v2 = (math.abs(X_3)) < 1000000000
                    end
                end

                if v2 then
                    local Y_3 = a3.Y
                    v2 = false

                    if type(Y_3) == "number" then
                        v2 = false

                        if Y_3 == Y_3 then
                            v2 = (math.abs(Y_3)) < 1000000000
                        end
                    end

                    if v2 then
                        local Z_3 = a3.Z
                        v2 = false

                        if type(Z_3) == "number" then
                            v2 = false

                            if Z_3 == Z_3 then
                                v2 = (math.abs(Z_3)) < 1000000000
                            end
                        end

                        if v2 then
                            v2 = a3.Magnitude < 1000000
                        end
                    end
                end
            end

            if v2 then
                v2 = false

                if typeof(a4) == "Vector3" then
                    local X_4 = a4.X
                    v2 = false

                    if type(X_4) == "number" then
                        v2 = false

                        if X_4 == X_4 then
                            v2 = (math.abs(X_4)) < 1000000000
                        end
                    end

                    if v2 then
                        local Y_4 = a4.Y
                        v2 = false

                        if type(Y_4) == "number" then
                            v2 = false

                            if Y_4 == Y_4 then
                                v2 = (math.abs(Y_4)) < 1000000000
                            end
                        end

                        if v2 then
                            local Z_4 = a4.Z
                            v2 = false

                            if type(Z_4) == "number" then
                                v2 = false

                                if Z_4 == Z_4 then
                                    v2 = (math.abs(Z_4)) < 1000000000
                                end
                            end

                            if v2 then
                                v2 = a4.Magnitude < 1000000
                            end
                        end
                    end
                end

                if v2 then
                    v2 = false

                    if type(a5) == "number" then
                        v2 = false

                        if a5 == a5 then
                            v2 = (math.abs(a5)) < 1000000000
                        end
                    end

                    if v2 then
                        if a5 <= v1.lastT then
                            return false
                        end

                        v2 = os.clock()
                        v1.lastT = a5
                        v1.lastArrival = v2
                        v3 = v2 - a5

                        if 4 < v2 - v1.winStart then
                            v1.prevWinMin = v1.winMin
                            v1.winMin = nil
                            v1.winStart = v2
                        end

                        local v4 = v1.winMin and math.min(v1.winMin, v3) or v3
                        v1.winMin = v4
                        local winMin_3 = v1.prevWinMin
                            and math.min(v1.prevWinMin, v1.winMin)
                            or v1.winMin
                        v1.offsetTarget = winMin_3

                        if v1.offset == nil or winMin_3 < v1.offset then
                            v1.offset = winMin_3
                        end

                        local samples = v1.samples
                        samples[#samples + 1] = {t = a5, cf = a2, lv = a3, av = a4}

                        return true
                    end
                end
            end
        end

        return false
    end

    return false
end

local function poseAt(a1, a2) -- Line: 286; upvalues: extrapolate (val), between (val)
    local v1
    local samples = a1.samples
    local v2 = #samples
    local v3 = samples[v2]

    if v3.t <= a2 then
        local v4 = a2 - v3.t
        a1.extrapolating = v4 > 0.004

        return extrapolate(v3, (math.min(v4, 0.2)))
    end

    a1.extrapolating = false

    if a2 <= samples[1].t then
        return samples[1].cf, samples[1].lv, samples[1].av
    end

    for i = v2 - 1, 1, -1 do
        v1 = samples[i]

        if v1.t <= a2 then
            return between(v1, samples[i + 1], a2)
        end
    end

    return v3.cf, v3.lv, v3.av
end

local function trim(a1, a2) -- Line: 308
    local samples = a1.samples
    local v1 = a2 - 1
    local v2 = 0
    local v3 = #samples - 2

    for i = 1, v3 do
        if not (samples[i].t < v1) then
            break
        end

        v2 = i
    end

    if v2 > 0 then
        table.move(samples, v2 + 1, #samples, 1)

        local v4 = #samples
        v3 = #samples - v2 + 1

        for j = v4, v3, -1 do
            samples[j] = nil
        end
    end
end

local function ringPush(a1, a2) -- Line: 327
    a1.ringI = a1.ringI % 90 + 1
    a1.ring[a1.ringI] = a2

    if a1.ringN < 90 then
        a1.ringN = a1.ringN + 1
    end
end

local function ringCV(a1) -- Line: 335
    local v1
    local ringN = a1.ringN

    if ringN < 10 then
        return nil
    end

    local v2 = 0
    local v3 = 0

    for i = 1, ringN do
        v1 = a1.ring[i]
        v2 = v2 + v1
        v3 = v3 + v1 * v1
    end

    local v4 = v2 / ringN

    if v4 < 0.0001 then
        return 0
    end

    return math.sqrt((math.max(v3 / ringN - v4 * v4, 0))) / v4
end

function u5.stats() -- Line: 353; upvalues: u8 (ref), ringCV (val)
    local v1 = u8

    if not v1 then
        return "CrewHullSync: idle"
    end

    local v2 = v1.samples[#v1.samples]
    local v3 = ringCV(v1)
    local FullName = v1.hull and v1.hull:GetFullName() or "?"
    local v4 = tostring(v1.claimed)
    local v5 = #v1.samples
    local v6 = v1.delay * 1000
    local Attribute = workspace:GetAttribute("crewhullsmooth")
    local v7 = (if type(Attribute) ~= "number" then
        0.03
    else
        if not (Attribute >= 0) then 0.03 else if not (Attribute <= 0.2) then 0.03 else Attribute)
        * 1000
    local v8 = v1.offset and ("%.0fms"):format(v1.offset * 1000) or "?"
    local v9 = (v1.period or 0) * 1000
    local v10 = v1.clockErr * 1000
    local underruns = v1.underruns
    local v11 = tostring(v1.extrapolating)
    local v12 = v2 and ("%.0fms"):format(((os.clock()) - v1.lastArrival) * 1000) or "-"
    local v13 = v3 and ("%.1f%%"):format(v3 * 100) or "-"

    return ("CrewHullSync: hull=%s claimed=%s buffered=%d delay=%.0fms smooth=%.0fms offset=%s period=%.2fms clockErr=%.2fms underruns=%d extrap=%s ageNewest=%s dispCV=%s"):format(FullName, v4, v5, v6, v7, v8, v9, v10, underruns, v11, v12, v13)
end

function u10(a1) -- Line: 367; upvalues: u8 (ref), u5 (val), release (val), claim (val), poseAt (val), trim (val)
    local v1 = u8

    if not v1 then
        return
    end

    local hull = v1.hull

    if hull and hull.Parent then
        local Attribute, CFrame_2, Magnitude, Magnitude_4, Position, RightVector, X, X_2, Y, Y_2, Z, Z_2, displayed,
            playT_3, v2, v3, v4, v5, v6, v7, v8, v9, v10
        local v11 = os.clock()

        if v1.frameLast then
            v6 = v11 - v1.frameLast

            if v6 > 0.001 and v6 < 0.1 then
                v1.period = v1.period and v1.period + (v6 - v1.period) * 0.1 or v6
            end
        end

        v1.frameLast = v11
        v1.frameId = v1.frameId + 1

        if not (if not shared.crewHullSyncDisabled then
            workspace:GetAttribute("crewhullsync") ~= false
        else
            false) then
            release(v1, "disabled")
            return
        end

        local opts = v1.opts

        if opts.shouldSync and not opts.shouldSync() then
            release(v1, "shouldSync false")
            return
        end

        local samples = v1.samples
        local v12 = #samples

        if v12 == 0 then
            return
        end

        if v11 - v1.lastArrival > 1 then
            release(v1, "stream stale")
            return
        end

        if v1.claimed then
            v12 = v1.period or 0.016666666666666666

            if v1.offsetTarget and v1.offset < v1.offsetTarget then
                v1.offset = math.min(v1.offsetTarget, v1.offset + 0.02 * v12)
            end

            v6 = workspace:GetAttribute("crewhulldelay")
            v7 = if type(v6) ~= "number" then
                0.08
            else
                if not (v6 >= 0) then 0.08 else if not (v6 <= 0.2) then 0.08 else v6

            if v7 < v1.delay then
                v1.delay = math.max(v7, v1.delay - 0.01 * v12)
            elseif v1.delay < v7 then
                v1.delay = v7
            end

            v7 = v11 - v1.offset - v1.delay

            if v1.playT == nil then
                v1.playT = v7
                v1.clockErr = 0
            else
                v8 = math.abs(v7 - v1.playT)

                if not (v8 > 0.05) then
                    v1.playT = v1.playT + v12
                    v8 = v7 - v1.playT
                    v1.clockErr = v8
                    v1.playT = v1.playT + math.clamp(v8 * 0.1, -0.0005, 0.0005)
                else
                    v1.playT = v7
                    v1.clockErr = 0
                end
            end

            playT_3 = v1.playT
            v8, v9, v10 = poseAt(v1, playT_3)

            if v1.extrapolating then
                if 0.25 < v11 - v1.lastUnderrun then
                    v1.underruns = v1.underruns + 1
                    v1.delay = math.min(0.2, v1.delay + 0.01)
                end

                v1.lastUnderrun = v11
            end

            trim(v1, playT_3)

            displayed = v1.displayed

            if not displayed then
                CFrame_2 = hull.CFrame

                if (CFrame_2.Position - v8.Position).Magnitude < 20 then
                    v1.corr = CFrame_2 * v8:Inverse()
                end
            else
                Magnitude = (v8.Position - v1.lastTarget.Position).Magnitude

                if math.max(1, (v1.lastVel and v1.lastVel.Magnitude or 0) * v12 * 3)
                    < Magnitude then
                    if not (Magnitude > 20) then
                        v1.corr = displayed * v8:Inverse()
                    else
                        v1.corr = CFrame.identity
                    end
                end
            end

            if v1.corr ~= CFrame.identity then
                v1.corr = v1.corr:Lerp(CFrame.identity, 1 - (math.exp(-12 * v12)))

                if v1.corr.Position.Magnitude < 0.005 then
                    v1.corr = CFrame.identity
                end
            end

            v2 = v1.corr * v8
            Attribute = workspace:GetAttribute("crewhullsmooth")
            v3 = if type(Attribute) ~= "number" then
                0.03
            else
                if not (Attribute >= 0) then 0.03 else if not (Attribute <= 0.2) then 0.03 else Attribute

            if displayed and v3 > 0 then
                v2 = displayed:Lerp(v2, 1 - (math.exp(-v12 / v3)))
            end

            if typeof(v2) ~= "CFrame" then
                v4 = false
            else
                Position = v2.Position
                v5 = false

                if typeof(Position) == "Vector3" then
                    X = Position.X
                    v5 = false

                    if type(X) == "number" then
                        v5 = false

                        if X == X then
                            v5 = (math.abs(X)) < 1000000000
                        end
                    end

                    if v5 then
                        Y = Position.Y
                        v5 = false

                        if type(Y) == "number" then
                            v5 = false

                            if Y == Y then
                                v5 = (math.abs(Y)) < 1000000000
                            end
                        end

                        if v5 then
                            Z = Position.Z
                            v5 = false

                            if type(Z) == "number" then
                                v5 = false

                                if Z == Z then
                                    v5 = (math.abs(Z)) < 1000000000
                                end
                            end

                            if v5 then
                                v5 = Position.Magnitude < 1000000
                            end
                        end
                    end
                end

                if v5 then
                    RightVector = v2.RightVector
                    v4 = false

                    if typeof(RightVector) == "Vector3" then
                        X_2 = RightVector.X
                        v4 = false

                        if type(X_2) == "number" then
                            v4 = false

                            if X_2 == X_2 then
                                v4 = (math.abs(X_2)) < 1000000000
                            end
                        end

                        if v4 then
                            Y_2 = RightVector.Y
                            v4 = false

                            if type(Y_2) == "number" then
                                v4 = false

                                if Y_2 == Y_2 then
                                    v4 = (math.abs(Y_2)) < 1000000000
                                end
                            end

                            if v4 then
                                Z_2 = RightVector.Z
                                v4 = false

                                if type(Z_2) == "number" then
                                    v4 = false

                                    if Z_2 == Z_2 then
                                        v4 = (math.abs(Z_2)) < 1000000000
                                    end
                                end

                                if v4 then
                                    v4 = RightVector.Magnitude < 1000000
                                end
                            end
                        end
                    end

                    if v4 then
                        v4 = (math.abs(RightVector.Magnitude - 1)) < 0.05
                    end
                else
                    v4 = false
                end
            end

            if not v4 then
                return
            end

            if displayed then
                Magnitude_4 = (v2.Position - displayed.Position).Magnitude
                v1.ringI = v1.ringI % 90 + 1
                v1.ring[v1.ringI] = Magnitude_4

                if v1.ringN < 90 then
                    v1.ringN = v1.ringN + 1
                end
            end

            hull.CFrame = v2
            v1.displayed = v2
            v1.lastTarget = v8
            v1.lastVel = v9
            v1.lastAngVel = v10

            hull:SetAttribute("SyncVel", v9)
            hull:SetAttribute("SyncAngVel", v10)

            shared.crewHullVel = v9
            shared.crewHullAngVel = v10
            shared.crewHullSynced = true
            shared.crewGhostActive = os.clock()

            if v1.debug and v1.nextDebug <= v11 then
                v1.nextDebug = v11 + 2
                print(u5.stats())

                return
            end

            if not v1.debug and workspace:GetAttribute("crewhulldebug") == true then
                v1.debug = true
            end

            return
        end

        if not (v12 < 2) and v1.offset ~= nil and v1.period ~= nil then
            if samples[v12].t - samples[1].t < v1.delay then
                return
            end

            if opts.canClaim and not opts.canClaim() then
                return
            end

            claim(v1)

            v12 = v1.period or 0.016666666666666666

            if v1.offsetTarget and v1.offset < v1.offsetTarget then
                v1.offset = math.min(v1.offsetTarget, v1.offset + 0.02 * v12)
            end

            v6 = workspace:GetAttribute("crewhulldelay")
            v7 = if type(v6) ~= "number" then
                0.08
            else
                if not (v6 >= 0) then 0.08 else if not (v6 <= 0.2) then 0.08 else v6

            if v7 < v1.delay then
                v1.delay = math.max(v7, v1.delay - 0.01 * v12)
            elseif v1.delay < v7 then
                v1.delay = v7
            end

            v7 = v11 - v1.offset - v1.delay

            if v1.playT == nil then
                v1.playT = v7
                v1.clockErr = 0
            else
                v8 = math.abs(v7 - v1.playT)

                if not (v8 > 0.05) then
                    v1.playT = v1.playT + v12
                    v8 = v7 - v1.playT
                    v1.clockErr = v8
                    v1.playT = v1.playT + math.clamp(v8 * 0.1, -0.0005, 0.0005)
                else
                    v1.playT = v7
                    v1.clockErr = 0
                end
            end

            playT_3 = v1.playT
            v8, v9, v10 = poseAt(v1, playT_3)

            if v1.extrapolating then
                if 0.25 < v11 - v1.lastUnderrun then
                    v1.underruns = v1.underruns + 1
                    v1.delay = math.min(0.2, v1.delay + 0.01)
                end

                v1.lastUnderrun = v11
            end

            trim(v1, playT_3)

            displayed = v1.displayed

            if not displayed then
                CFrame_2 = hull.CFrame

                if (CFrame_2.Position - v8.Position).Magnitude < 20 then
                    v1.corr = CFrame_2 * v8:Inverse()
                end
            else
                Magnitude = (v8.Position - v1.lastTarget.Position).Magnitude

                if math.max(1, (v1.lastVel and v1.lastVel.Magnitude or 0) * v12 * 3)
                    < Magnitude then
                    if not (Magnitude > 20) then
                        v1.corr = displayed * v8:Inverse()
                    else
                        v1.corr = CFrame.identity
                    end
                end
            end

            if v1.corr ~= CFrame.identity then
                v1.corr = v1.corr:Lerp(CFrame.identity, 1 - (math.exp(-12 * v12)))

                if v1.corr.Position.Magnitude < 0.005 then
                    v1.corr = CFrame.identity
                end
            end

            v2 = v1.corr * v8
            Attribute = workspace:GetAttribute("crewhullsmooth")
            v3 = if type(Attribute) ~= "number" then
                0.03
            else
                if not (Attribute >= 0) then 0.03 else if not (Attribute <= 0.2) then 0.03 else Attribute

            if displayed and v3 > 0 then
                v2 = displayed:Lerp(v2, 1 - (math.exp(-v12 / v3)))
            end

            if typeof(v2) ~= "CFrame" then
                v4 = false
            else
                Position = v2.Position
                v5 = false

                if typeof(Position) == "Vector3" then
                    X = Position.X
                    v5 = false

                    if type(X) == "number" then
                        v5 = false

                        if X == X then
                            v5 = (math.abs(X)) < 1000000000
                        end
                    end

                    if v5 then
                        Y = Position.Y
                        v5 = false

                        if type(Y) == "number" then
                            v5 = false

                            if Y == Y then
                                v5 = (math.abs(Y)) < 1000000000
                            end
                        end

                        if v5 then
                            Z = Position.Z
                            v5 = false

                            if type(Z) == "number" then
                                v5 = false

                                if Z == Z then
                                    v5 = (math.abs(Z)) < 1000000000
                                end
                            end

                            if v5 then
                                v5 = Position.Magnitude < 1000000
                            end
                        end
                    end
                end

                if v5 then
                    RightVector = v2.RightVector
                    v4 = false

                    if typeof(RightVector) == "Vector3" then
                        X_2 = RightVector.X
                        v4 = false

                        if type(X_2) == "number" then
                            v4 = false

                            if X_2 == X_2 then
                                v4 = (math.abs(X_2)) < 1000000000
                            end
                        end

                        if v4 then
                            Y_2 = RightVector.Y
                            v4 = false

                            if type(Y_2) == "number" then
                                v4 = false

                                if Y_2 == Y_2 then
                                    v4 = (math.abs(Y_2)) < 1000000000
                                end
                            end

                            if v4 then
                                Z_2 = RightVector.Z
                                v4 = false

                                if type(Z_2) == "number" then
                                    v4 = false

                                    if Z_2 == Z_2 then
                                        v4 = (math.abs(Z_2)) < 1000000000
                                    end
                                end

                                if v4 then
                                    v4 = RightVector.Magnitude < 1000000
                                end
                            end
                        end
                    end

                    if v4 then
                        v4 = (math.abs(RightVector.Magnitude - 1)) < 0.05
                    end
                else
                    v4 = false
                end
            end

            if not v4 then
                return
            end

            if displayed then
                Magnitude_4 = (v2.Position - displayed.Position).Magnitude
                v1.ringI = v1.ringI % 90 + 1
                v1.ring[v1.ringI] = Magnitude_4

                if v1.ringN < 90 then
                    v1.ringN = v1.ringN + 1
                end
            end

            hull.CFrame = v2
            v1.displayed = v2
            v1.lastTarget = v8
            v1.lastVel = v9
            v1.lastAngVel = v10

            hull:SetAttribute("SyncVel", v9)
            hull:SetAttribute("SyncAngVel", v10)

            shared.crewHullVel = v9
            shared.crewHullAngVel = v10
            shared.crewHullSynced = true
            shared.crewGhostActive = os.clock()

            if v1.debug and v1.nextDebug <= v11 then
                v1.nextDebug = v11 + 2
                print(u5.stats())

                return
            end

            if not v1.debug and workspace:GetAttribute("crewhulldebug") == true then
                v1.debug = true
            end

            return
        end

        return
    end

    u5.detach()
end

return u5