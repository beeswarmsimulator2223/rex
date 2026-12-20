-- Script path: game:GetService("ReplicatedStorage").PlaneHi.LandingScore
-- Decompile time: 50.77 ms

local u0 = {}
u0.__index = u0
local Players = game:GetService("Players")
local u6 = {}
local v1 = {96, "BUTTER", Color3.fromRGB(255, 215, 90)}
local v2 = {88, "GREASER", Color3.fromRGB(150, 255, 150)}
local v3 = {74, "SMOOTH", Color3.fromRGB(120, 230, 170)}
local v4 = {58, "RESPECTABLE", Color3.fromRGB(160, 220, 255)}
local v5 = {42, "FIRM", Color3.fromRGB(255, 210, 120)}
local v6 = {24, "HARD", Color3.fromRGB(255, 140, 90)}
local v7 = {-1, "ARRIVAL", Color3.fromRGB(255, 90, 90)}
u6[1] = v1
u6[2] = v2
u6[3] = v3
u6[4] = v4
u6[5] = v5
u6[6] = v6
u6[7] = v7

local function band(a1, a2, a3) -- Line: 32
    local v1 = math.abs(a1)

    if v1 <= a2 then
        return 1
    end

    if a3 <= v1 then
        return 0
    end

    local v2 = 1 - (v1 - a2) / (a3 - a2)

    return v2 * v2 * (3 - 2 * v2)
end

local function attitudeScore(a1, a2, a3) -- Line: 40
    local v1, v2

    if a2 <= a1 and a1 <= a3 then
        return 1
    end

    if not (a1 < a2) then
        v1 = math.abs(a1 - a3)

        if v1 <= 0 then
            return 1
        end

        if v1 >= 8 then
            return 0
        end

        v2 = 1 - (v1 - 0) / 8

        return v2 * v2 * (3 - 2 * v2)
    end

    local v3 = a2 - a1
    v1 = a2 + 6
    v2 = math.abs(v3)

    if v2 <= 0 then
        return 1
    end

    if v1 <= v2 then
        return 0
    end

    local v4 = 1 - (v2 - 0) / (v1 - 0)

    return v4 * v4 * (3 - 2 * v4)
end

function u0.new(a1) -- Line: 46; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.config = a1
    v1.spm = a1.STUDS_PER_METER or 3.57
    v1.enabled = a1.LANDING_SCORE_ENABLED ~= false
    v1.pitchLo = a1.LANDING_PITCH_MIN_DEG or 2
    v1.pitchHi = a1.LANDING_PITCH_MAX_DEG or 9
    local LANDING_TAILSTRIKE_DEG = a1.LANDING_TAILSTRIKE_DEG or v1.pitchHi + 4
    v1.tailStrikeDeg = LANDING_TAILSTRIKE_DEG
    v1.holdS = a1.LANDING_CARD_HOLD_S or 14
    v1._airborne = false
    v1._flightTime = 0
    v1._peakHeightM = 0
    v1._prev = nil
    v1._pending = nil
    v1._wasGrounded = false
    v1.best = nil
    v1.last = nil
    v1.streak = 0
    v1.lifetime = {
        points = 0,
        best = 0,
        landings = 0,
        bestStreak = 0,
        flightTime = 0,
    }

    v1:_loadProfile()

    return v1
end

function u0.GetLast(a1) -- Line: 75
    return a1.last
end

function u0.GetBest(a1) -- Line: 76
    return a1.best
end

function u0.GetLifetime(a1) -- Line: 77
    return a1.lifetime
end

function u0:_remote() -- Line: 81
    if self._remoteRef and self._remoteRef.Parent then
        return self._remoteRef
    end

    self._remoteRef = (game:GetService("ReplicatedStorage")):FindFirstChild("LandingScoreRemote")

    return self._remoteRef
end

function u0._loadProfile(a1) -- Line: 88
    task.spawn(function() -- Line: 89; upvalues: a1 (val)
        local u3 = a1:_remote()

        if not u3 then
            return
        end

        local success, err = pcall(function() -- Line: 92; upvalues: u3 (val)
            return u3:InvokeServer("get")
        end)

        if success and type(err) == "table" then
            a1.lifetime = {
                points = tonumber(err.points) or 0,
                best = tonumber(err.best) or 0,
                landings = tonumber(err.landings) or 0,
                bestStreak = tonumber(err.bestStreak) or 0,
                flightTime = tonumber(err.flightTime) or 0,
            }
        end
    end)
end

function u0._submit(a1, a2) -- Line: 105
    task.spawn(function() -- Line: 106; upvalues: a1 (val), a2 (val)
        local u3 = a1:_remote()

        if not u3 then
            return
        end

        local success, err = pcall(function() -- Line: 109; upvalues: a2 (upval), u3 (val), a1 (upval)
            local v1 = if not a2.gearUp then
                if not a2.touchAndGo then "fullStop" else "touchAndGo"
            else
                "gearUp"
            return u3:InvokeServer("submit", a2.total, a1.streak, v1, a2.grade)
        end)

        if success and type(err) == "table" then
            local v1 = a1
            local v2 = {}
            local points_2 = tonumber(err.points) or a1.lifetime.points
            v2.points = points_2
            local best_2 = tonumber(err.best) or a1.lifetime.best
            v2.best = best_2
            local landings_2 = tonumber(err.landings) or a1.lifetime.landings
            v2.landings = landings_2
            local bestStreak_2 = tonumber(err.bestStreak) or a1.lifetime.bestStreak
            v2.bestStreak = bestStreak_2
            local flightTime_2 = tonumber(err.flightTime) or a1.lifetime.flightTime
            v2.flightTime = flightTime_2
            v1.lifetime = v2

            if a1.frame and a1.frame.Visible and a1._lastResult == a2 then
                a1:_footer(a2)
            end
        end
    end)
end

function u0:_logFlight(a2) -- Line: 131
    self._lastFlightS = a2
    task.spawn(function() -- Line: 133; upvalues: self (val), a2 (val)
        local u3 = self:_remote()

        if not u3 then
            return
        end

        local success, err = pcall(function() -- Line: 136; upvalues: u3 (val), a2 (upval)
            return u3:InvokeServer("flight", a2)
        end)

        if success and type(err) == "table" and tonumber(err.flightTime) then
            self.lifetime.flightTime = tonumber(err.flightTime)
        end
    end)
end

function u0.LogCrash(a1) -- Line: 143
    task.spawn(function() -- Line: 144; upvalues: a1 (val)
        local u3 = a1:_remote()

        if not u3 then
            return
        end

        pcall(function() -- Line: 147; upvalues: u3 (val)
            u3:InvokeServer("crash")
        end)
    end)
end

function u0.GetFlightTime(a1) -- Line: 151
    if not a1._wasGrounded and not a1._pending and 0 < a1._flightTime then
        return a1._flightTime, true
    end

    return a1._lastFlightS, false
end

function u0.FormatDuration(a1) -- Line: 158
    local v1 = math.floor(a1 or 0)
    local v2 = v1 // 3600
    local v3 = v1 // 60 % 60

    return v2 > 0 and string.format("%d:%02d:%02d", v2, v3, v1 % 60)
        or string.format("%d:%02d", v3, v1 % 60)
end

function u0.Update(a1, a2, a3) -- Line: 165
    if not a1.enabled then
        return
    end

    local v1 = not not a3.grounded
    local v2 = (a3.heightAGL or 0) / a1.spm
    local v3 = v2 < 270

    if not v1 then
        a1._flightTime = a1._flightTime + a2

        if a1._peakHeightM < v2 then
            a1._peakHeightM = v2
        end
    end

    local v4 = false

    if 8 <= a1._peakHeightM then
        v4 = 3 <= a1._flightTime
    end

    if v1 and not a1._wasGrounded then
        local v5

        if a1._pending then
            local _pending = a1._pending
            _pending.bounces = _pending.bounces + 1
            v5 = a1:_snapshot(a3)

            if v5 and a1._pending.snap.sinkMps < v5.sinkMps then
                a1._pending.snap = v5
            end
        elseif v4 then
            a1:_logFlight(a1._flightTime)

            v5 = a1:_snapshot(a3)

            if v5 then
                a1._pending = {
                    bounces = 0,
                    groundS = 0,
                    airS = 0,
                    snap = v5,
                    gearUp = not a3.gearDown,
                }
            end
        end
    end

    if a1._pending then
        local _pending_2 = a1._pending

        if not v1 then
            _pending_2.airS = _pending_2.airS + a2

            if 0.25 < _pending_2.airS then
                _pending_2.groundS = 0
            end
        else
            _pending_2.groundS = _pending_2.groundS + a2
            _pending_2.airS = 0
        end

        if 1.5 <= _pending_2.groundS then
            a1:_finish(_pending_2)

            a1._pending = nil
            a1._peakHeightM = 0
            a1._flightTime = 0
        elseif not v1 then
            if 2 <= _pending_2.airS or v3 and v2 >= 15 then
                _pending_2.touchAndGo = true
                a1:_finish(_pending_2)

                a1._pending = nil
                a1._peakHeightM = v3 and v2 or 0
                a1._flightTime = _pending_2.airS
            end
        end
    elseif v1 then
        a1._peakHeightM = 0
        a1._flightTime = 0
    end

    if not v1 then
        a1._prev = a1:_capture(a3)
    end

    a1._wasGrounded = v1
end

function u0:_capture(a2) -- Line: 240
    local cf = a2.cf
    local worldVel = a2.worldVel
    local LookVector = cf.LookVector
    local UpVector = cf.UpVector
    local RightVector = cf.RightVector
    local v1 = Vector3.new(worldVel.X, 0, worldVel.Z)
    local v2 = Vector3.new(LookVector.X, 0, LookVector.Z)
    local v3 = 0

    if 1 < v1.Magnitude and 0.001 < v2.Magnitude then
        local Unit = v1.Unit
        local Unit_2 = v2.Unit
        v3 = math.deg((math.atan2((Unit_2:Cross(Unit)).Y, (Unit_2:Dot(Unit)))))
    end

    v1 = a2.windWorld or Vector3.new(0, 0, 0)
    local v4 = Vector3.new(v1.X, 0, v1.Z)
    v1 = (math.abs((v4:Dot((Vector3.new(RightVector.X, 0, RightVector.Z)).Unit))))
        / self.spm
    local v5 = 0

    if 0.001 < v2.Magnitude then
        v5 = (math.max(0, (v4:Dot(v2.Unit)))) / self.spm
    end

    return {
        sinkMps = (math.max(0, -worldVel.Y)) / self.spm,
        tailMps = v5,
        pitchDeg = math.deg((math.asin((math.clamp(LookVector.Y, -1, 1))))),
        bankDeg = math.deg((math.atan2(RightVector.Y, UpVector.Y))),
        driftDeg = v3,
        speedKts = Vector3.new(worldVel.X, 0, worldVel.Z).Magnitude / self.spm * 1.94384,
        crossMps = v1,
        turbSigma = a2.turbSigma or 0,
        shear = a2.shear or 0,
    }
end

function u0:_snapshot(a2) -- Line: 277
    return self._prev or self:_capture(a2)
end

function u0:_finish(a2) -- Line: 282; upvalues: u6 (val)
    local v1, v2, v3, v4, v5, v6, v7, v8
    local snap = a2.snap
    local v9 = math.abs(snap.sinkMps)

    if v9 <= 0.3 then
        v5 = 1
    elseif not (v9 >= 2) then
        v7 = 1 - (v9 - 0.3) / 1.7
        v5 = v7 * v7 * (3 - 2 * v7)
    else
        v5 = 0
    end

    v7 = math.abs(snap.driftDeg)

    if v7 <= 1 then
        v6 = 1
    elseif not (v7 >= 9) then
        v8 = 1 - (v7 - 1) / 8
        v6 = v8 * v8 * (3 - 2 * v8)
    else
        v6 = 0
    end

    v8 = math.abs(snap.bankDeg)

    if v8 <= 1 then
        v9 = 1
    elseif not (v8 >= 8) then
        local v10 = 1 - (v8 - 1) / 7
        v9 = v10 * v10 * (3 - 2 * v10)
    else
        v9 = 0
    end

    local pitchDeg = snap.pitchDeg
    local pitchLo = self.pitchLo
    local pitchHi = self.pitchHi

    if not (pitchLo <= pitchDeg) then
        if not (pitchDeg < pitchLo) then
            v2 = math.abs(pitchDeg - pitchHi)

            if v2 <= 0 then
                v7 = 1
            elseif not (v2 >= 8) then
                v3 = 1 - (v2 - 0) / 8
                v7 = v3 * v3 * (3 - 2 * v3)
            else
                v7 = 0
            end
        else
            v1 = pitchLo - pitchDeg
            v2 = pitchLo + 6
            v3 = math.abs(v1)

            if v3 <= 0 then
                v7 = 1
            elseif not (v2 <= v3) then
                v4 = 1 - (v3 - 0) / (v2 - 0)
                v7 = v4 * v4 * (3 - 2 * v4)
            else
                v7 = 0
            end
        end
    elseif pitchDeg <= pitchHi then
        v7 = 1
    elseif not (pitchDeg < pitchLo) then
        v2 = math.abs(pitchDeg - pitchHi)

        if v2 <= 0 then
            v7 = 1
        elseif not (v2 >= 8) then
            v3 = 1 - (v2 - 0) / 8
            v7 = v3 * v3 * (3 - 2 * v3)
        else
            v7 = 0
        end
    else
        v1 = pitchLo - pitchDeg
        v2 = pitchLo + 6
        v3 = math.abs(v1)

        if v3 <= 0 then
            v7 = 1
        elseif not (v2 <= v3) then
            v4 = 1 - (v3 - 0) / (v2 - 0)
            v7 = v4 * v4 * (3 - 2 * v4)
        else
            v7 = 0
        end
    end

    local u97 = {}

    local function entry(a1, a2, a3, a4) -- Line: 291; upvalues: u97 (val)
        table.insert(
            u97,
            {label = a1, reading = a2, pts = a3, kind = a4}
        )
    end

    table.insert(
        u97,
        {
            label = "Sink",
            reading = ("%.0f fpm"):format(snap.sinkMps * 196.850394),
            pts = v5 * 46,
            kind = if not (v5 < 0.5) then "ok" else "warn",
        }
    )

    table.insert(
        u97,
        {
            label = "Drift",
            reading = ("%+.1f°"):format(snap.driftDeg),
            pts = v6 * 20,
            kind = if not (v6 < 0.5) then "ok" else "warn",
        }
    )

    table.insert(
        u97,
        {
            label = "Bank",
            reading = ("%+.1f°"):format(snap.bankDeg),
            pts = v9 * 18,
            kind = if not (v9 < 0.5) then "ok" else "warn",
        }
    )

    table.insert(
        u97,
        {
            label = "Attitude",
            reading = ("%+.1f°"):format(snap.pitchDeg),
            pts = v7 * 16,
            kind = if not (v7 < 0.5) then "ok" else "warn",
        }
    )

    local v11 = v5 * 46 + v6 * 20 + v9 * 18 + v7 * 16

    if 0 < a2.bounces then
        v7 = math.max(v11 - a2.bounces * 14, 0)
        table.insert(
            u97,
            {
                reading = "",
                kind = "penalty",
                label = ("Bounce ×%d"):format(a2.bounces),
                pts = v7 - v11,
            }
        )

        v11 = v7
    end

    v11 = math.max(v11, 0)
    v9 = math.min(v11, 40 + 60 * v5)

    if v9 < v11 - 0.5 then
        table.insert(
            u97,
            {label = "Hard arrival", reading = "ceiling", kind = "penalty", pts = v9 - v11}
        )
    end

    v11 = v9
    v1 = v11
    v2 = nil

    if snap.pitchDeg < 0 then
        v1 = math.min(v11, 55 + snap.pitchDeg * 5)
        v2 = "Nose first"
    elseif self.tailStrikeDeg < snap.pitchDeg then
        v1 = math.min(v11, 45 - (snap.pitchDeg - self.tailStrikeDeg) * 5)
        v2 = "Tail strike"
    end

    v1 = math.max(v1, 0)

    if v2 and v1 < v11 - 0.5 then
        table.insert(
            u97,
            {reading = "ceiling", kind = "penalty", label = v2, pts = v1 - v11}
        )
    end

    v11 = math.max(v1, 0)
    v6 = math.clamp((snap.crossMps - 3) / 8, 0, 1)
    v5 = math.clamp(snap.turbSigma / 2.5, 0, 1)
    v1 = math.clamp(snap.shear, 0, 1)
    v2 = math.clamp((snap.tailMps or 0) / 5, 0, 1)
    v3 = math.min(v6 * 0.26 + 1 + v5 * 0.13 + v1 * 0.11 + v2 * 0.1, 1.55)
    v4 = math.clamp(v11 / 100, 0, 1)
    v4 = math.min(v11 * ((v3 - 1) * v4 + 1) - v11, (math.max(0, 100 - v11)))
    local v12 = {
        {"Crosswind", ("%.0f kt"):format(snap.crossMps * 1.94384), v6 * 0.26},
        {"Turbulence", ("%.1f m/s"):format(snap.turbSigma), v5 * 0.13},
        {"Wind shear", ("%.0f%%"):format(snap.shear * 100), v1 * 0.11},
        {"Downwind", ("%.0f kt"):format((snap.tailMps or 0) * 1.94384), v2 * 0.1},
    }
    v2 = 0

    for i, v in ipairs(v12) do
        v2 = v2 + v[3]
    end

    if v4 > 0.5 and v2 > 1e-06 then
        for i2, i3 in ipairs(v12) do
            if 0.005 < i3[3] then
                table.insert(
                    u97,
                    {
                        kind = "bonus",
                        label = i3[1],
                        reading = i3[2],
                        pts = v4 * (i3[3] / v2),
                    }
                )
            end
        end
    end

    v12 = v11 + v4
    v4 = if not a2.gearUp then v12 else 0

    if a2.gearUp then
        table.insert(
            u97,
            {label = "Gear up", reading = "no mark", kind = "penalty", pts = -v12}
        )
    end

    local v13 = v11 > 0.5 and v12 / v11 or 1
    local v14 = math.round(v4)
    local v15 = 0

    for i4, j in ipairs(u97) do
        j.shown = math.round(j.pts)
        v15 = v15 + j.shown
    end

    v12 = v14 - v15

    if v12 ~= 0 and #u97 > 0 then
        local u522 = if not (v12 > 0) then -1 else 1
        local v16 = {}
        local v17 = #u97

        for k = 1, v17 do
            v16[k] = k
        end

        table.sort(
            v16,
            function(a1, a2) -- Line: 388; upvalues: u97 (val), u522 (val)
                local v1 = (u97[a1].pts - u97[a1].shown) * u522
                return (u97[a2].pts - u97[a2].shown) * u522 < v1
            end
        )

        for n = 1, (math.abs(v12)) do
            v15 = u97[v16[(n - 1) % #u97 + 1]]
            v15.shown = v15.shown + u522
        end
    end

    v14 = "ARRIVAL"
    v15 = u6[#u6][3]

    for i5, m in ipairs(u6) do
        if m[1] <= v4 then
            v14 = m[2]
            v15 = m[3]
            break
        end
    end

    v1 = math.max(self.lifetime and self.lifetime.best or 0, self.best and self.best.total or 0)
        < v4
    v2 = {}
    v2.total = v4
    v2.grade = v14
    v2.colour = v15
    v2.bounces = a2.bounces
    v2.gearUp = a2.gearUp
    v2.touchAndGo = a2.touchAndGo == true
    v2.mult = v13
    v2.rawMult = v3
    v2.newBest = v1 and v4 > 0
    v2.snap = snap
    v2.ledger = u97
    self.last = v2

    if not self.best or self.best.total < v4 then
        self.best = v2
    end

    self.streak = v4 >= 58 and self.streak + 1 or 0
    self:_show(v2)
    self:_submit(v2)
end

local u84 = Color3.fromRGB(250, 250, 252)
local u89 = Color3.fromRGB(190, 195, 202)
local u94 = Color3.fromRGB(140, 145, 152)
local u99 = Color3.fromRGB(255, 186, 110)
local u104 = Color3.fromRGB(150, 235, 180)
local u109 = Color3.fromRGB(12, 13, 16)
local u114 = Color3.fromRGB(58, 61, 68)
local u119 = Color3.fromRGB(92, 96, 104)

function u0:_ensureGui()
    -- Line: 442
    -- upvalues: Players (val), u109 (val), u119 (val), u84 (val), u114 (val), u99 (val), u89 (val)
    local cell, rows

    if self.gui and self.gui.Parent then
        return
    end

    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
    local LandingScore = PlayerGui:FindFirstChild("LandingScore")

    if LandingScore then
        LandingScore:Destroy()
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "LandingScore"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.Parent = PlayerGui
    local v1 = Instance.new("CanvasGroup")
    v1.Size = UDim2.fromOffset(348, 0)
    v1.AutomaticSize = Enum.AutomaticSize.Y
    v1.Position = UDim2.new(0.5, -174, 0.15, 0)
    v1.BackgroundColor3 = u109
    v1.BackgroundTransparency = 0
    v1.BorderSizePixel = 0
    v1.GroupTransparency = 1
    v1.Visible = false
    v1.Parent = ScreenGui
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = u119
    UIStroke.Thickness = 1
    UIStroke.Transparency = 0.35
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Parent = v1
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.FillDirection = Enum.FillDirection.Vertical
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = v1
    local Frame_2 = Instance.new("Frame")
    Frame_2.BorderSizePixel = 0
    Frame_2.LayoutOrder = 1
    Frame_2.Size = UDim2.new(1, 0, 0, 4)
    Frame_2.Parent = v1
    self.accent = Frame_2
    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.LayoutOrder = 2
    Frame.Size = UDim2.new(1, 0, 0, 0)
    Frame.AutomaticSize = Enum.AutomaticSize.Y
    Frame.Parent = v1
    local UIPadding = Instance.new("UIPadding")
    local v2 = UDim.new(0, 20)
    local v3 = UDim.new(0, 20)
    UIPadding.PaddingLeft = v2
    UIPadding.PaddingRight = v3
    v2 = UDim.new(0, 16)
    v3 = UDim.new(0, 16)
    UIPadding.PaddingTop = v2
    UIPadding.PaddingBottom = v3
    UIPadding.Parent = Frame
    local UIListLayout_2 = Instance.new("UIListLayout")
    UIListLayout_2.FillDirection = Enum.FillDirection.Vertical
    UIListLayout_2.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout_2.Parent = Frame
    local u106 = 0

    local function nextOrder() -- Line: 498; upvalues: u106 (ref)
        u106 = u106 + 1
        return u106
    end

    local function text(a1, a2, a3, a4, a5, a6) -- Line: 500; upvalues: u106 (ref), u84 (upval)
        local TextLabel = Instance.new("TextLabel")
        TextLabel.BackgroundTransparency = 1
        TextLabel.Size = UDim2.new(1, 0, 0, a2)
        u106 = u106 + 1
        TextLabel.LayoutOrder = u106
        TextLabel.Font = a4
        TextLabel.TextSize = a3
        TextLabel.TextXAlignment = a5
        TextLabel.TextColor3 = a6 or u84
        TextLabel.Parent = a1

        return TextLabel
    end

    local function rule(a1, a2) -- Line: 511; upvalues: u106 (ref), Frame (val), u114 (upval)
        local Frame_2 = Instance.new("Frame")
        Frame_2.BackgroundTransparency = 1
        Frame_2.BorderSizePixel = 0
        u106 = u106 + 1
        Frame_2.LayoutOrder = u106
        Frame_2.Size = UDim2.new(1, 0, 0, a1 + a2 + 1)
        Frame_2.Parent = Frame
        local Frame_3 = Instance.new("Frame")
        Frame_3.BorderSizePixel = 0
        Frame_3.BackgroundColor3 = u114
        Frame_3.Position = UDim2.new(0, 0, 0, a1)
        Frame_3.Size = UDim2.new(1, 0, 0, 1)
        Frame_3.Parent = Frame_2

        return Frame_2
    end

    self.gui = ScreenGui
    self.frame = v1
    local v4 = Instance.new("Frame")
    v4.BackgroundTransparency = 1
    v4.BorderSizePixel = 0
    u106 = u106 + 1
    v4.LayoutOrder = u106
    v4.Size = UDim2.new(1, 0, 0, 40)
    v4.Parent = Frame
    self.lGrade = Instance.new("TextLabel")
    self.lGrade.BackgroundTransparency = 1
    self.lGrade.Size = UDim2.new(0.62, 0, 1, 0)
    local lGrade = self.lGrade
    local lGrade_2 = self.lGrade
    lGrade.Font = Enum.Font.GothamBold
    lGrade_2.TextSize = 33
    self.lGrade.TextXAlignment = Enum.TextXAlignment.Left
    self.lGrade.Parent = v4
    self.lTotal = Instance.new("TextLabel")
    self.lTotal.BackgroundTransparency = 1
    self.lTotal.Position = UDim2.new(0.62, 0, 0, 0)
    self.lTotal.Size = UDim2.new(0.38, 0, 1, 0)
    local lTotal = self.lTotal
    local lTotal_2 = self.lTotal
    lTotal.Font = Enum.Font.Code
    lTotal_2.TextSize = 38
    self.lTotal.TextXAlignment = Enum.TextXAlignment.Right
    self.lTotal.Parent = v4
    local GothamBold = Enum.Font.GothamBold
    local Left = Enum.TextXAlignment.Left
    local v5 = Instance.new("TextLabel")
    v5.BackgroundTransparency = 1
    v5.Size = UDim2.new(1, 0, 0, 18)
    u106 = u106 + 1
    v5.LayoutOrder = u106
    v5.Font = GothamBold
    v5.TextSize = 14
    v5.TextXAlignment = Left
    local v6 = u99 or u84
    v5.TextColor3 = v6
    v5.Parent = Frame
    self.lBadge = v5
    self.lBadge.TextWrapped = true
    self.lBadge.AutomaticSize = Enum.AutomaticSize.Y
    self.lBadge.Size = UDim2.new(1, 0, 0, 0)

    rule(8, 8)

    self.rows = {}

    for i = 1, 12 do
        local u217 = Instance.new("Frame")
        u217.BackgroundTransparency = 1
        u217.BorderSizePixel = 0
        u106 = u106 + 1
        u217.LayoutOrder = u106
        u217.Size = UDim2.new(1, 0, 0, 26)
        u217.Visible = false
        u217.Parent = Frame

        function cell(a1, a2, a3, a4, a5, a6) -- Line: 568; upvalues: u217 (val)
            local TextLabel = Instance.new("TextLabel")
            TextLabel.BackgroundTransparency = 1
            local v1 = UDim2.new(a1, 0, 0, 0)
            local v2 = UDim2.new(a2, 0, 1, 0)
            TextLabel.Position = v1
            TextLabel.Size = v2
            TextLabel.Font = a4
            TextLabel.TextSize = a3
            TextLabel.TextXAlignment = a5
            TextLabel.TextColor3 = a6
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
            TextLabel.ClipsDescendants = true
            TextLabel.Parent = u217

            return TextLabel
        end

        rows = self.rows
        v6 = {
            frame = u217,
            label = cell(0, 0.42, 16, Enum.Font.Gotham, Enum.TextXAlignment.Left, u89),
            read = cell(0.42, 0.32, 16, Enum.Font.Code, Enum.TextXAlignment.Right, u84),
            pts = cell(0.74, 0.26, 17, Enum.Font.Code, Enum.TextXAlignment.Right, u84),
        }
        rows[i] = v6
    end

    rule(8, 8)

    local Gotham = Enum.Font.Gotham
    local Left_2 = Enum.TextXAlignment.Left
    v5 = Instance.new("TextLabel")
    v5.BackgroundTransparency = 1
    v5.Size = UDim2.new(1, 0, 0, 20)
    u106 = u106 + 1
    v5.LayoutOrder = u106
    v5.Font = Gotham
    v5.TextSize = 13
    v5.TextXAlignment = Left_2
    v5.TextColor3 = u89 or u84
    v5.Parent = Frame
    self.lFoot = v5
    self.lFoot.TextWrapped = true
    self.lFoot.AutomaticSize = Enum.AutomaticSize.Y
    self.lFoot.Size = UDim2.new(1, 0, 0, 0)
end

local function comma(a1) -- Line: 596
    return (("%d"):format((math.floor(a1 or 0))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end

function u0:_footer(a2) -- Line: 602; upvalues: u0 (val)
    if not self.lFoot then
        return
    end

    local v1 = {("TOUCHDOWN %.0f KT"):format(a2.snap.speedKts)}

    if 1.005 < a2.mult then
        table.insert(v1, (("WEATHER ×%.2f"):format(a2.mult)))
    end

    if self.lifetime and 0 < self.lifetime.points then
        table.insert(v1, (("%s PTS"):format((("%d"):format((math.floor(self.lifetime.points or 0))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")))))
    end

    local v2 = math.max(self.lifetime and self.lifetime.best or 0, self.best and self.best.total or 0)

    if v2 > 0 then
        table.insert(v1, (("BEST %.0f"):format(v2)))
    end

    if 3 <= self.streak then
        table.insert(v1, (("%d IN A ROW"):format(self.streak)))
    end

    if self.lifetime and 0 < (self.lifetime.flightTime or 0) then
        table.insert(v1, (("LOGGED %s"):format((u0.FormatDuration(self.lifetime.flightTime)))))
    end

    self.lFoot.Text = table.concat(v1, " · ")
end

function u0:_show(a2) -- Line: 632; upvalues: u84 (val), u99 (val), u104 (val), u89 (val), u94 (val)
    local v1, v2
    self:_ensureGui()

    self._lastResult = a2
    self._showToken = (self._showToken or 0) + 1
    local _showToken = self._showToken
    self.lGrade.Text = a2.grade
    self.lGrade.TextColor3 = a2.colour
    self.accent.BackgroundColor3 = a2.colour
    self.lTotal.TextColor3 = a2.colour
    local v3 = {}

    for i, v in ipairs(a2.ledger) do
        if v.kind ~= "bonus" or v.shown ~= 0 then
            table.insert(v3, v)
        end
    end

    for i2, i3 in ipairs(self.rows) do
        v2 = v3[i2]

        if v2 then
            i3.frame.Visible = true
            i3.label.Text = v2.label:upper()
            i3.read.Text = v2.reading or ""
            i3.pts.Text = ("%+d"):format(v2.shown)
            v1 = u84

            if v2.kind == "warn" or v2.kind == "penalty" then
                v1 = u99
            elseif v2.kind == "bonus" then
                v1 = u104
            end

            i3.pts.TextColor3 = v1
            i3.label.TextColor3 = not (v2.kind ~= "penalty") and u99 or u89
            i3.read.TextColor3 = not (v2.kind ~= "bonus") and u94 or u84
        else
            i3.frame.Visible = false
        end
    end

    v3 = {}

    if a2.gearUp then
        table.insert(v3, "GEAR UP")
    end

    if a2.newBest then
        table.insert(v3, "NEW BEST")
    end

    if a2.touchAndGo then
        table.insert(v3, "TOUCH & GO")
    end

    if 0 < a2.bounces then
        table.insert(v3, (("%d BOUNCE%s"):format(a2.bounces, if not (1 < a2.bounces) then "" else "S")))
    end

    self.lBadge.Text = table.concat(v3, "   ·   ")
    self.lBadge.TextColor3 = if a2.gearUp then
        u99 or a2.newBest and u104 or u89
    else
        0 < a2.bounces and u99 or a2.newBest and u104 or u89

    self:_footer(a2)

    self.frame.Visible = true
    local TweenService = game:GetService("TweenService")
    local v4 = UDim2.new(0.5, -174, 0.15, 0)
    self.frame.Position = v4 + UDim2.fromOffset(0, 14)
    self.frame.GroupTransparency = 1

    TweenService:Create(
        self.frame,
        TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {GroupTransparency = 0, Position = v4}
    ):Play()

    task.spawn(function() -- Line: 694; upvalues: self (val), _showToken (val), a2 (val)
        local v1, v2
        local v3 = os.clock()

        while self._showToken == _showToken do
            if not self.lTotal then
                break
            end

            v1 = math.min((os.clock() - v3) / 0.55, 1)
            v2 = 1 - (1 - v1) ^ 3
            self.lTotal.Text = ("%.0f"):format(a2.total * v2)

            if v1 >= 1 then
                self.lTotal.Text = ("%.0f"):format(a2.total)
                return
            else
                task.wait()
            end
        end
    end)

    self._hideAt = os.clock() + self.holdS
    task.delay(
        self.holdS,
        function() -- Line: 708; upvalues: self (val)
            if self._hideAt then
                local v1 = os.clock()

                if self._hideAt - 0.05 <= v1 and self.frame then
                    self.frame.Visible = false
                end
            end
        end
    )
end

function u0:Destroy() -- Line: 715
    if self.gui then
        self.gui:Destroy()
    end

    self.gui = nil
    self.frame = nil
end

return u0