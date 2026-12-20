-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Controllers.MoveAssistController
-- Decompile time: 44.08 ms

local Parent_2 = script.Parent.Parent
local Parent_3 = (script:FindFirstAncestor("VirtualCursorModular")).Parent
local SharedFlags = require(Parent_3.SharedFlags)
local FFlagEnableVirtualCursorDebugging = SharedFlags.FFlagEnableVirtualCursorDebugging
local FFlagVirtualCursorMoveAssistIntentRamp = SharedFlags.FFlagVirtualCursorMoveAssistIntentRamp
local Properties = require(Parent_2.Properties)
local MoveAssistMinInputMagnitude = Properties.MoveAssistMinInputMagnitude
local u19 = Properties.CursorRadius * 0.5

local function normalizeSafe(a1) -- Line: 50; types: a1: userdata
    local Magnitude = a1.Magnitude

    if Magnitude > 1e-05 then
        return a1 / Magnitude
    end

    return Vector2.zero
end

local function closestPointOnRect(a1, a2, a3) -- Line: 58; types: a1: userdata, a2: userdata, a3: userdata
    return Vector2.new(math.clamp(a1.X, a2.X, a2.X + a3.X), (math.clamp(a1.Y, a2.Y, a2.Y + a3.Y)))
end

local function smoothStep(a1) -- Line: 67; types: a1: number
    return a1 * a1 * (3 - a1 * 2)
end

local function computeAimPoint(a1, a2, a3, a4) -- Line: 75; types: a1: userdata, a2: userdata, a3: number, a4: number
    local AbsoluteSize = a1.AbsoluteSize
    local AbsolutePosition = a1.AbsolutePosition
    local v1 = AbsolutePosition - Vector2.new(a3, a3)
    local v2 = AbsoluteSize + Vector2.new(a4, a4)
    local X = v1.X
    local Y = v1.Y
    local v3 = v1.X + v2.X
    local v4 = v1.Y + v2.Y
    local v5 = Vector2.new(math.clamp(a2.X, X, v3), (math.clamp(a2.Y, Y, v4)))
    local v6 = AbsolutePosition + AbsoluteSize / 2
    v3 = math.clamp(1 - math.max(AbsoluteSize.X, AbsoluteSize.Y) / a4 / 0.5, 0, 1)
    v4 = v5:Lerp(v6, v3)
    local X_4 = AbsolutePosition.X
    local Y_4 = AbsolutePosition.Y
    local v7 = AbsolutePosition.X + AbsoluteSize.X
    local v8 = AbsolutePosition.Y + AbsoluteSize.Y

    return v4,
        (Vector2.new(math.clamp(a2.X, X_4, v7), (math.clamp(a2.Y, Y_4, v8))):Lerp(v6, v3))
end

local function scoreCandidate(a1, a2, a3, a4, a5)
    -- Line: 111
    -- upvalues: computeAimPoint (val), Properties (val)
    -- types: a1: userdata, a2: userdata, a3: userdata, a4: number, a5: number
    local zero
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = (AbsoluteSize.X * math.abs(a3.Y)
        + AbsoluteSize.Y * math.abs(a3.X))
        / a5

    if v1 >= 1 then
        return nil
    end

    local v2 = math.clamp(1 - v1 ^ 2, 0, 1)
    local v3, v4 = computeAimPoint(a1, a2, a4, a5)
    local v5 = v3 - a2
    local Magnitude = v5.Magnitude
    local Magnitude_2 = v5.Magnitude
    local v6 = a3:Dot(if not (Magnitude_2 > 1e-05) then Vector2.zero else v5 / Magnitude_2)
    local v7 = false

    if Magnitude < Properties.MoveAssistRadius then
        v7 = v6 > 0.25
    end

    local v8 = 0

    if v7 then
        local v9 = math.clamp(1 - Magnitude / Properties.MoveAssistRadius, 0, 1)
        v8 = v9 * v9 * (3 - v9 * 2) * v6 * v2
    end

    return {
        scored = v7,
        influence = v8,
        dirToButton = zero,
        distance = Magnitude,
        dot = v6,
        aimPoint = v4,
    }
end

local function computeAssistStrength(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 164
    -- upvalues: u19 (val)
    -- types: a1: number, a2: number, a3: number, a4: number, a5: boolean, a6: number, a7: number
    local v1
    local v2 = if not a5 then 0.15 else 0.08
    local v3 = math.clamp(((if not (a1 > 0) then 0 else (a1 - a2) / a1) - v2) / (0.4 - v2), 0, 1)
    local v4 = math.clamp((a3 - 0.25) / 0.75, 0, 1)
    local v5 = math.clamp(a4 / u19, 0, 1)

    return {
        assistStrength = math.clamp(a6 * a7 * v3 * v4 * v5, 0, 1),
        confidence = v1,
        confidenceStrength = v3,
        inputFollowStrength = v4,
        arrivalFactor = v5,
    }
end

local u26 = {}
u26.__index = u26

function u26.new() -- Line: 232; upvalues: u26 (val), FFlagEnableVirtualCursorDebugging (val)
    local v1 = setmetatable(
        {},
        u26
    )

    if FFlagEnableVirtualCursorDebugging then
        print("[VirtualCursor] MoveAssistController created")
    end

    return v1
end

function u26.applyMoveAssist(a1, a2, a3)
    -- Line: 248
    -- upvalues: FFlagEnableVirtualCursorDebugging (val), Properties (val), FFlagVirtualCursorMoveAssistIntentRamp (val)
    -- upvalues: MoveAssistMinInputMagnitude (val), scoreCandidate (val), computeAssistStrength (val)
    -- types: a1: table, a2: userdata, a3: table
    local v1
    local cursorPosition = a3.cursorPosition
    local candidates = a3.candidates
    local v2 = math.clamp(a3.strengthMultiplier, 0, 1)
    local v3 = nil

    if FFlagEnableVirtualCursorDebugging then
        local v4 = {}
        v3 = v4
        v1 = {
            active = false,
            intentFactor = 0,
            confidence = 0,
            confidenceStrength = 0,
            inputFollowStrength = 0,
            arrivalFactor = 0,
            assistStrength = 0,
            bestInfluence = 0,
            cursorPosition = cursorPosition,
            radius = Properties.MoveAssistRadius,
        }
        local Magnitude = a2.Magnitude
        v1.inputDir = if not (Magnitude > 1e-05) then Vector2.zero else a2 / Magnitude
        local Magnitude_2 = a2.Magnitude
        v1.finalDir = if not (Magnitude_2 > 1e-05) then Vector2.zero else a2 / Magnitude_2
        v1.inputMagnitude = a2.Magnitude
        v1.candidates = v4
        v1.masterGain = v2
        a1._debugSnapshot = v1
    end

    if not (v2 <= 0) and candidates and #candidates ~= 0 then
        local CursorRadius, Magnitude_4, _debugSnapshot, distance, dot, influence, v5, v6, v7, v8, v9, v10, v11, v12,
            v13, v14, v15, v16, zero_3, zero_4
        local Magnitude_3 = a2.Magnitude

        if Magnitude_3 < 1e-05 then
            a1._assistTarget = nil
            return Vector2.zero
        end

        if FFlagVirtualCursorMoveAssistIntentRamp then
            v1 = math.clamp((Magnitude_3 - MoveAssistMinInputMagnitude) / (0.7 - MoveAssistMinInputMagnitude), 0, 1)

            if v1 <= 0 then
                a1._assistTarget = nil
                return a2
            end

            CursorRadius = Properties.CursorRadius
            v5 = CursorRadius * 2
            v6 = a2 / Magnitude_3
            v7 = 0
            v8 = 0
            zero_3 = Vector2.zero
            distance = 0
            dot = 0
            v9 = nil
            v10 = nil
            v11 = candidates
            v12 = nil
            v13 = nil

            for k, n in v11, v12, v13 do
                v15 = nil

                if v3 then
                    v16 = {
                        influence = 0,
                        state = "skipped",
                        position = n.AbsolutePosition,
                        size = n.AbsoluteSize,
                    }
                    v15 = v16

                    table.insert(v3, v16)
                end

                v16 = scoreCandidate(n, cursorPosition, v6, CursorRadius, v5)

                if v16 then
                    if v15 then
                        v15.aimPoint = v16.aimPoint

                        if v16.scored then
                            v15.influence = v16.influence
                            v15.state = "scored"
                        end
                    end

                    if v16.scored then
                        influence = v16.influence

                        if a1._assistTarget ~= nil and n == a1._assistTarget then
                            influence = influence * 1.25
                        end

                        if v7 < influence then
                            v8 = v7
                            v7 = influence
                            zero_3 = v16.dirToButton
                            distance = v16.distance
                            dot = v16.dot
                            v9 = n
                            v10 = v15
                        elseif v8 < influence then
                            v8 = influence
                        end
                    end
                end
            end

            if v9 and not (v7 < 0.05) then
                v11 = false

                if a1._assistTarget then
                    v11 = v9 == a1._assistTarget
                end

                if dot < (if not v11 then 0.5 else 0.25) then
                    a1._assistTarget = nil
                    return a2
                end

                v13 = computeAssistStrength(v7, v8, dot, distance, v11, v2, v1)

                if v13.assistStrength <= 0 then
                    a1._assistTarget = nil
                    return a2
                end

                a1._assistTarget = v9
                v14 = v6:Lerp(zero_3, v13.assistStrength)
                Magnitude_4 = v14.Magnitude

                if (if not (Magnitude_4 > 1e-05) then Vector2.zero else v14 / Magnitude_4)
                    == Vector2.zero then
                    return a2
                end

                v14 = zero_4 * Magnitude_3

                if FFlagEnableVirtualCursorDebugging then
                    if 0 < (v14 - a2).Magnitude then
                        print("Move input adjusted from", a2, "to", v14)
                    end

                    _debugSnapshot = a1._debugSnapshot

                    if _debugSnapshot then
                        _debugSnapshot.active = true
                        _debugSnapshot.finalDir = zero_4
                        _debugSnapshot.intentFactor = v1
                        _debugSnapshot.confidence = v13.confidence
                        _debugSnapshot.confidenceStrength = v13.confidenceStrength
                        _debugSnapshot.inputFollowStrength = v13.inputFollowStrength
                        _debugSnapshot.arrivalFactor = v13.arrivalFactor
                        _debugSnapshot.assistStrength = v13.assistStrength
                        _debugSnapshot.bestInfluence = v7
                        _debugSnapshot.committed = v9
                    end

                    if v10 then
                        v10.state = "committed"
                    end
                end

                return v14
            end

            a1._assistTarget = nil

            return a2
        end

        if Magnitude_3 < MoveAssistMinInputMagnitude then
            a1._assistTarget = nil
            return a2
        end

        v1 = 1
        CursorRadius = Properties.CursorRadius
        v5 = CursorRadius * 2
        v6 = a2 / Magnitude_3
        v7 = 0
        v8 = 0
        zero_3 = Vector2.zero
        distance = 0
        dot = 0
        v9 = nil
        v10 = nil
        v11 = candidates
        v12 = nil
        v13 = nil

        for i, j in v11, v12, v13 do
            v15 = nil

            if v3 then
                v16 = {
                    influence = 0,
                    state = "skipped",
                    position = j.AbsolutePosition,
                    size = j.AbsoluteSize,
                }
                v15 = v16

                table.insert(v3, v16)
            end

            v16 = scoreCandidate(j, cursorPosition, v6, CursorRadius, v5)

            if v16 then
                if v15 then
                    v15.aimPoint = v16.aimPoint

                    if v16.scored then
                        v15.influence = v16.influence
                        v15.state = "scored"
                    end
                end

                if v16.scored then
                    influence = v16.influence

                    if a1._assistTarget ~= nil and j == a1._assistTarget then
                        influence = influence * 1.25
                    end

                    if v7 < influence then
                        v8 = v7
                        v7 = influence
                        zero_3 = v16.dirToButton
                        distance = v16.distance
                        dot = v16.dot
                        v9 = j
                        v10 = v15
                    elseif v8 < influence then
                        v8 = influence
                    end
                end
            end
        end

        if v9 and not (v7 < 0.05) then
            v11 = false

            if a1._assistTarget then
                v11 = v9 == a1._assistTarget
            end

            if dot < (if not v11 then 0.5 else 0.25) then
                a1._assistTarget = nil
                return a2
            end

            v13 = computeAssistStrength(v7, v8, dot, distance, v11, v2, v1)

            if v13.assistStrength <= 0 then
                a1._assistTarget = nil
                return a2
            end

            a1._assistTarget = v9
            v14 = v6:Lerp(zero_3, v13.assistStrength)
            Magnitude_4 = v14.Magnitude

            if (if not (Magnitude_4 > 1e-05) then Vector2.zero else v14 / Magnitude_4)
                == Vector2.zero then
                return a2
            end

            v14 = zero_4 * Magnitude_3

            if FFlagEnableVirtualCursorDebugging then
                if 0 < (v14 - a2).Magnitude then
                    print("Move input adjusted from", a2, "to", v14)
                end

                _debugSnapshot = a1._debugSnapshot

                if _debugSnapshot then
                    _debugSnapshot.active = true
                    _debugSnapshot.finalDir = zero_4
                    _debugSnapshot.intentFactor = v1
                    _debugSnapshot.confidence = v13.confidence
                    _debugSnapshot.confidenceStrength = v13.confidenceStrength
                    _debugSnapshot.inputFollowStrength = v13.inputFollowStrength
                    _debugSnapshot.arrivalFactor = v13.arrivalFactor
                    _debugSnapshot.assistStrength = v13.assistStrength
                    _debugSnapshot.bestInfluence = v7
                    _debugSnapshot.committed = v9
                end

                if v10 then
                    v10.state = "committed"
                end
            end

            return v14
        end

        a1._assistTarget = nil

        return a2
    end

    a1._assistTarget = nil

    return a2
end

function u26.clearDebugSnapshot(a1) -- Line: 439
    a1._debugSnapshot = nil
end

return u26