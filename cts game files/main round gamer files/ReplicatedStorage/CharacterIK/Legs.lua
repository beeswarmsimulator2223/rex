-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Legs
-- Decompile time: 15.48 ms

local u0 = {}
local identity = CFrame.identity

local function frame(a1, a2) -- Line: 14; types: a1: vector, a2: vector
    local v1 = a2 - a1 * a1:Dot(a2)

    if v1.Magnitude < 1e-05 then
        v1 = Vector3.new(0, 0, -1) - a1 * -a1.Z

        if v1.Magnitude < 1e-05 then
            v1 = Vector3.new(1, 0, 0) - a1 * a1.X
        end
    end

    local Unit = v1.Unit

    return CFrame.fromMatrix(Vector3.new(0, 0, 0), a1:Cross(Unit), a1, Unit)
end

u0.frame = frame

local function twistOf(a1, a2) -- Line: 28; types: a1: userdata, a2: vector
    local v1, v2 = a1:ToAxisAngle()
    local v3 = math.sin(v2 / 2)

    return math.atan2(v1:Dot(a2) * v3, (math.cos(v2 / 2))) * 2
end

local function levelling(a1) -- Line: 35; upvalues: identity (val); types: a1: vector
    local Unit = a1.Unit
    local v1 = Unit:Cross((Vector3.new(0, 1, 0)))

    if v1.Magnitude < 1e-06 then
        return identity
    end

    return CFrame.fromAxisAngle(v1.Unit, (math.acos((math.clamp(Unit:Dot((Vector3.new(0, 1, 0))), -1, 1)))))
end

function u0.new(a1, a2, a3) -- Line: 46; upvalues: frame (val), identity (val); types: a3: vector?
    local v1
    local v2 = a1:bone(a2.thigh)
    local v3 = a1:bone(a2.shin)
    local v4 = a1:bone(a2.foot)
    local v5 = a2.toe and a1:bone(a2.toe) or nil

    assert(v2 and v3 and v4, "leg bones missing")

    local P = v2.P
    local P_2 = v3.P
    local P_3 = v4.P
    local Unit = (P_3 - P).Unit
    local v6 = P_2 - P - Unit * (P_2 - P):Dot(Unit)
    local Unit_2 = 0.0001 < v6.Magnitude and v6.Unit or Vector3.new(0, 0, -1)
    local v7 = {
        ankleUp = 0.3490658503988659,
        ankleDown = 0.8726646259971648,
        thigh = v2,
        shin = v3,
        foot = v4,
        toe = v5,
        l1 = (P_2 - P).Magnitude,
        l2 = (P_3 - P_2).Magnitude,
        restPole = Unit_2,
        pole = Unit_2,
        restDir = (P_2 - P).Unit,
        restThighInv = frame((P_2 - P).Unit, Unit_2):Inverse(),
        restShinInv = frame((P_3 - P_2).Unit, Unit_2):Inverse(),
    }

    if not a3 then
        v1 = identity
    else
        local Unit_3 = a3.Unit
        v6 = Unit_3:Cross((Vector3.new(0, 1, 0)))
        v1 = (if not (v6.Magnitude < 1e-06) then
            CFrame.fromAxisAngle(v6.Unit, (math.acos((math.clamp(Unit_3:Dot((Vector3.new(0, 1, 0))), -1, 1)))))
        else
            identity)
            or identity
    end

    v7.soleCorr = v1

    return v7
end

function u0.aim(a1, a2) -- Line: 74; types: a2: number?
    if a2 == nil then
        a1.pole = a1.restPole
        return
    end

    local v1 = if not (0 <= a1.thigh.P.X) then -1 else 1
    local v2 = math.rad(a2)
    a1.pole = Vector3.new(v1 * math.sin(v2), 0, -(math.cos(v2)))
end

function u0.hip(a1, a2, a3) -- Line: 85; types: a3: vector?
    local parent = a2.thigh.parent
    a1:fk(parent)

    return parent.Pc + parent.G * a2.thigh.offset
        + (a3 or Vector3.new(0, 0, 0))
end

function u0.solve(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 95
    -- upvalues: u0 (val), frame (val), identity (val)
    -- types: a3: vector, a4: userdata?, a5: vector, a6: number, a7: number?, a8: number?
    local v1, v2, v3, v4

    if a6 <= 0.001 then
        return
    end

    local thigh = a2.thigh
    local shin = a2.shin
    local foot = a2.foot
    local parent = thigh.parent
    local v5 = u0.hip(a1, a2)
    local l1 = a2.l1
    local l2 = a2.l2
    local v6 = a3 - v5
    local Magnitude = v6.Magnitude

    if Magnitude < 0.0001 then
        return
    end

    local u23 = v6 / Magnitude
    v6 = l1 + l2
    local v7 = math.clamp(a7 or 0, 0, 1)

    if v7 > 0.001 then
        v1 = v6 * 0.05 * v7
        v2 = v6 - v1

        if v2 < Magnitude then
            Magnitude = v2 + v1 * (1 - math.exp(-(Magnitude - v2) / v1))
        end
    end

    local v8 = math.clamp(Magnitude, math.abs(l1 - l2) + 0.01, v6 * 0.9995)
    local u67 = math.clamp((l1 * l1 + v8 * v8 - l2 * l2) / (2 * l1 * v8), -1, 1)
    local u72 = math.sqrt(1 - u67 * u67)
    v1 = a5 - u23 * u23:Dot(a5)

    if v1.Magnitude < 0.0001 then
        v1 = a2.restPole - u23 * u23:Dot(a2.restPole)
    end

    local Unit = v1.Unit
    local u99 = parent.G:Inverse()
    local v9 = u23 * u67 + Unit * u72
    v2 = (frame(v9, Unit)) * a2.restThighInv
    local v10 = u99 * v2
    local maxTwist = a2.maxTwist

    if maxTwist then
        local v11
        local restDir = a2.restDir
        v4, v11 = v10:ToAxisAngle()
        local v12 = math.sin(v11 / 2)
        local v13 = math.atan2(v4:Dot(restDir) * v12, (math.cos(v11 / 2))) * 2

        if maxTwist < math.abs(v13) then
            local restDir_3, v14, v15, v16, v17, v18

            local function at(a1)
                -- Line: 138
                -- upvalues: u23 (val), Unit (ref), u67 (val), u72 (val), frame (upval), a2 (val), u99 (val)
                local v1 = (CFrame.fromAxisAngle(u23, a1)) * Unit
                local v2 = u23 * u67 + v1 * u72
                local v3 = (frame(v2, v1)) * a2.restThighInv
                local v4 = u99 * v3
                local restDir = a2.restDir
                local v5, v6 = v4:ToAxisAngle()
                local v7 = math.sin(v6 / 2)

                return math.atan2(v5:Dot(restDir) * v7, (math.cos(v6 / 2))) * 2, v1, v2, v3, v4
            end

            v3 = 0
            v4 = v13
            v11 = math.clamp(-(v13 - math.sign(v13) * maxTwist), -0.7853981633974483, 0.7853981633974483)
            local v19 = CFrame.fromAxisAngle(u23, v11) * Unit
            local v20 = u23 * u67 + v19 * u72
            local v21 = (frame(v20, v19)) * a2.restThighInv
            local v22 = u99 * v21
            local restDir_2 = a2.restDir
            local v23, v24 = v22:ToAxisAngle()
            local v25 = math.sin(v24 / 2)
            v12 = math.atan2(v23:Dot(restDir_2) * v25, (math.cos(v24 / 2))) * 2
            local v26 = v19
            local v27 = v20
            local v28 = v21
            local v29 = v22

            for i = 1, 3 do
                v21 = (math.sign(v12)) * math.min(math.abs(v12), maxTwist)

                if (math.abs(v12 - v21)) < 0.01 then
                    break
                end

                v22 = (v12 - v4) / (v11 - v3)

                if (math.abs(v22)) < 0.1 then
                    break
                end

                v3 = v11
                v4 = v12
                v11 = math.clamp(v11 - (v12 - v21) / v22, -0.7853981633974483, 0.7853981633974483)

                if v11 == v3 then
                    break
                end

                v22 = CFrame.fromAxisAngle(u23, v11) * Unit
                v21 = u23 * u67 + v22 * u72
                v14 = (frame(v21, v22)) * a2.restThighInv
                v15 = u99 * v14
                restDir_3 = a2.restDir
                v16, v17 = v15:ToAxisAngle()
                v18 = math.sin(v17 / 2)
                v12 = math.atan2(v16:Dot(restDir_3) * v18, (math.cos(v17 / 2))) * 2
                v26 = v22
                v27 = v21
                v28 = v14
                v29 = v15
            end

            if (math.abs(v12)) < math.abs(v13) then
                Unit = v26
                v9 = v27
                v2 = v28
                v10 = v29
            end
        end
    end

    local v30 = v5 + v9 * l1
    local Unit_2 = (v5 + u23 * v8 - v30).Unit
    v30 = (frame(Unit_2, Unit)) * a2.restShinInv
    v8 = v2:Inverse() * v30
    v2 = a4 and v30:Inverse() * a4 * a2.soleCorr or identity

    if a4 and a8 and a8 > 0.001 then
        local v31
        v31, v3 = v2:ToAxisAngle()
        v4 = math.sin(v3 / 2)
        v30 = math.atan2(v31:Dot((Vector3.new(1, 0, 0))) * v4, (math.cos(v3 / 2)))
            * 2
        v5 = math.clamp(v30, -a2.ankleDown, a2.ankleUp)

        if v5 ~= v30 then
            v2 = CFrame.fromAxisAngle(Vector3.new(1, 0, 0), (v5 - v30) * math.min(a8, 1))
                * v2
        end
    end

    if a6 < 0.999 then
        v10 = (a1:get(thigh)):Lerp(v10, a6)
        v8 = (a1:get(shin)):Lerp(v8, a6)
        v2 = (a1:get(foot)):Lerp(v2, a6)
    end

    a1:set(thigh, v10)
    a1:set(shin, v8)
    a1:set(foot, v2)
end

return u0