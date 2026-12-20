-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Idle
-- Decompile time: 283.79 ms

local u0 = {}
u0.__index = u0
local new = Vector3.new
local identity = CFrame.identity
local u3 = {10, 16}
local u6 = {3, 6}
local u9 = {0.7, 1.4}
local u12 = {[0] = 4.6, 12, 14, 12.5}
local u18 = {[0] = 4.6, 5.4, 5.4, 6.6}
local u24 = {0.6, 1.6}
local u27 = {
    {name = "shift", w = 3, dur = {5, 9}},
    {name = "stretch", w = 1, dur = {3.6, 4.2}},
    {name = "shoulders", w = 1.3, dur = {1.8, 2.3}},
    {name = "neck", w = 1.1, dur = {2.6, 3.2}},
    {name = "look", w = 1.5, dur = {3.2, 4.2}},
    {name = "hips", w = 1.3, dur = {3.5, 6}},
    {name = "behind", w = 1.1, dur = {4, 6.5}},
    {name = "tap", w = 1.1, dur = {2, 2.8}},
    {name = "rock", w = 0.9, dur = {2.6, 3.4}},
    {name = "hand", w = 1, dur = {2.4, 3.2}},
    {name = "sleepy", w = 0.35, dur = {18, 24}},
    {name = "fold", w = 1.2, dur = {5, 9}},
    {name = "knees", w = 1.4, tired = true, dur = {5, 7}},
    {name = "lean", w = 1.4, tired = true, dur = {6, 9}},
    {name = "sidestretch", w = 0.9, tired = true, dur = {4.5, 5.5}},
    {name = "catch", w = 1, tired = true, dur = {5, 7}},
}
u0.NAMES = {}

for i, j in u27 do
    u0.NAMES[i] = j.name
end

table.insert(u0.NAMES, "fret")

u0.FRET_LOOK = u18

local function smoothstep(a1, a2, a3) -- Line: 83
    local v1 = math.clamp((a3 - a1) / (a2 - a1), 0, 1)
    return v1 * v1 * (3 - v1 * 2)
end

local function smoother(a1, a2, a3) -- Line: 89
    local v1 = math.clamp((a3 - a1) / (a2 - a1), 0, 1)
    return v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)
end

local function env(a1, a2, a3, a4) -- Line: 95
    local v1 = math.clamp((a1 - 0) / (a3 - 0), 0, 1)
    local v2 = v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)
    local v3 = a2 - a4
    local v4 = math.clamp((a1 - v3) / (a2 - v3), 0, 1)

    return v2 * (1 - v4 * v4 * v4 * (v4 * (v4 * 6 - 15) + 10))
end

local function settle(a1, a2) -- Line: 100
    local v1 = math.clamp(a1 / a2, 0, 1.6)
    return math.min(v1, 1) ^ 2 * (3 - math.min(v1, 1) * 2)
        + math.sin(3.141592653589793 * (math.clamp((v1 - 0.7) / 0.9, 0, 1))) * 0.12
end

local function lerp(a1, a2, a3) -- Line: 105
    return a1 + (a2 - a1) * a3
end

local function mul(a1, a2, a3) -- Line: 109; upvalues: identity (val)
    if a2 then
        local v1 = a1[a2] or identity
        a1[a2] = v1 * a3
    end
end

function u0.new() -- Line: 115; upvalues: u0 (val)
    return (setmetatable(
        {
            still = 0,
            gap = 3,
            fade = 0,
            t = 0,
            bored = 0,
            frets = 0,
            nextFret = 15,
            meter = 0,
            look = {yaw = 0, pitch = 0},
            hands = {},
            drift = math.random() * 100,
        },
        u0
    ))
end

function u0.step(a1, a2, a3, a4, a5)
    -- Line: 136
    -- upvalues: u24 (val), u12 (val), u3 (val), u18 (val), u27 (val)
    -- types: a1: table, a2: number, a3: boolean, a4: boolean?, a5: boolean?
    local v1, v2, v3, w_2
    a1.t = a1.t + a2
    a1.dt = a2
    a1.ok = a3
    local u464 = 0.3 < (a1.tired or 0)

    if a4 or u464 then
        a1.bored = 0
        a1.frets = 0
        a1.nextFret = 15
    elseif a3 then
        a1.bored = a1.bored + a2
    end

    a1.meter = math.clamp(a1.bored / a1.nextFret, 0, 1)
    local v4 = 1 <= a1.frets
        and math.min(0.45 + 0.18 * (a1.frets - 1) + 0.18 * a1.meter, 1)
        or math.clamp((a1.meter - 0.4) / 0.6, 0, 1) * 0.3
    a1.anger = a1.anger or 0

    if not (a1.anger < v4) then
        a1.anger = math.max(a1.anger - a2 * 0.22, v4)
    else
        a1.anger = math.min(a1.anger + a2 * 0.7, v4)
    end

    if a1.follow then
        local netMeter = a1.netMeter or a1.meter
        a1.meter = netMeter
        local netAnger = a1.netAnger or a1.anger
        a1.anger = netAnger
    end

    if not a3 then
        a1.still = 0
        a1.gap = if not u464 then math.max(a1.gap, 3) else 0.35

        if a1.cur then
            a1.fade = math.max(a1.fade - a2 * 7, 0)

            if a1.fade <= 0 then
                a1.cur = nil
            end
        end

        return
    end

    a1.still = a1.still + a2

    if a1.cur then
        local cur = a1.cur
        local holdAt = a1.holdAt or a1.cur.t + a2
        cur.t = holdAt
        a1.fade = math.min(a1.fade + a2 * 7, 1)

        if a1.cur.dur <= a1.cur.t then
            a1.cur = nil
            a1.still = 0
            v3 = u464 and u24[1] + (math.random()) * (u24[2] - u24[1])
                or 2.5 + math.random() * 3.5
            a1.gap = v3
        end

        return
    end

    if a1.follow then
        return
    end

    if a5 and a1.nextFret <= a1.bored and not u464 then
        local v5
        a1.frets = a1.frets + 1
        local frets = a1.frets <= 3 and a1.frets or 0
        v3 = false

        if frets == 0 then
            v3 = math.random() < 0.75
        end

        a1.nextFret = a1.bored + (if not v3 then u12[frets] else 8.5) + u3[1]
            + (math.random()) * (u3[2] - u3[1])
        a1.last = "fret"
        a1.cur = {
            name = "fret",
            t = 0,
            dur = v5,
            lookEnd = u18[frets],
            level = frets,
            tap = v3,
            turn = math.rad(22 + (math.random()) * 14),
            side = if not (math.random() < 0.5) then "R" else "L",
        }
        a1.fade = 1

        return
    end

    v3 = nil

    if a1.force then
        for i, j in u27 do
            if j.name == a1.force then
                v3 = j
            end
        end

        a1.force = nil
    end

    if a1.still < a1.gap and not v3 then
        return
    end

    local function weight(a1_2) -- Line: 224; upvalues: u464 (val), a1 (val)
        if a1_2.tired == true ~= u464 then
            return 0
        end

        local v1 = a1.weights and a1.weights[a1_2.name]
            or (if a1_2.name ~= "fold" then 1 else 0)
        local w = not (a1_2.name ~= "sleepy") and a1_2.w * (1 + 3 * a1.meter)
            or a1_2.w

        return w * v1
    end

    local v6 = 0
    local v7 = nil
    local v8 = nil

    for k, n in u27, v7, v8 do
        if n.name ~= a1.last then
            v2 = n.tired == true

            if v2 == u464 then
                v2 = a1.weights and a1.weights[n.name]
                    or (if n.name ~= "fold" then 1 else 0)
                w_2 = not (n.name ~= "sleepy") and n.w * (1 + 3 * a1.meter) or n.w
                v1 = w_2 * v2
            else
                v1 = 0
            end

            v6 = v6 + v1
        end
    end

    local v9 = v3
    v7 = math.random() * v6

    if not v9 then
        local v10, w
        local v11 = nil
        local v12 = nil

        for m, i5 in u27, v11, v12 do
            if i5.name ~= a1.last then
                if i5.tired == true == u464 then
                    v6 = a1.weights and a1.weights[i5.name]
                        or (if i5.name ~= "fold" then 1 else 0)
                    w = not (i5.name ~= "sleepy") and i5.w * (1 + 3 * a1.meter)
                        or i5.w
                    v10 = w * v6
                else
                    v10 = 0
                end

                v7 = v7 - v10

                if v7 <= 0 then
                    v9 = i5
                    break
                end
            end
        end
    end

    v9 = v9 or u27[1]
    a1.last = v9.name
    a1.cur = {
        t = 0,
        name = v9.name,
        dur = v9.dur[1] + (math.random()) * (v9.dur[2] - v9.dur[1]),
        side = if not (math.random() < 0.5) then "R" else "L",
    }
    a1.fade = 1
end

local function sideX(a1) -- Line: 260
    if a1 == "L" then
        return -1
    end

    return 1
end

function u0.applyBody(a1, a2, a3) -- Line: 266; upvalues: u6 (val), u9 (val), identity (val), new (val)
    local P, P_2, P_3, arms, arms_2, arms_3, arms_4, arms_5, arms_6, bones, chest, chest_10, chest_11, chest_2,
        chest_3, chest_4, chest_5, chest_6, chest_7, chest_8, chest_9, cur, cur_2, done, dur, fade, feet, feet_2,
        glareAt, hands, hands_2, hands_4, hands_5, head, head_2, head_3, head_4, legs, look, neck, neck_2, offset,
        pelvis, pitch_3, shoulder, shoulder_2, shoulder_3, shoulder_4, shoulder_5, spine1, spine2, spine2_2, spine2_3,
        spine2_4, start, style, t, t_5, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17,
        v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, yaw_2
    local dispatch = 0

    while true do
        if dispatch < 121 then
            if dispatch < 65 then
                if dispatch < 32 then
                    if dispatch < 11 then
                        if dispatch < 5 then
                            if dispatch < 2 then
                                if dispatch < 1 then
                                    look = a1.look
                                    look.yaw = 0
                                    look.pitch = 0
                                    look.cam = 0
                                    look.eyeYaw = 0
                                    look.eyePitch = 0
                                    look.lids = 0
                                    look.glare = 0
                                    v29 = a1.anger or 0
                                    cur = a1.cur
                                    dispatch = if not cur then 5 else 1
                                else
                                    cur = true
                                    dispatch = if a1.cur.name == "fret" then 5 else 2
                                end
                            elseif dispatch < 3 then
                                dispatch = if a1.cur.name == "sleepy" then 4 else 3
                            else
                                cur = not (dispatch < 4)
                                dispatch = 5
                            end
                        elseif dispatch < 8 then
                            dispatch = if dispatch < 6 then
                                if not a1.ok then 14 else 6
                            else
                                if dispatch < 7 then
                                    if not (v29 > 0.3) then 14 else 7
                                else
                                    if cur then 14 else 8
                        elseif dispatch < 9 then
                            glareAt = a1.glareAt
                            dispatch = if not glareAt then 10 else 9
                        elseif dispatch < 10 then
                            t = a1.t
                            dispatch = if not (glareAt.done + 0.5 < t) then 13 else 10
                        else
                            dispatch = if not glareAt then 12 else 11
                        end
                    elseif dispatch < 17 then
                        if dispatch < 14 then
                            if dispatch < 12 then
                                dispatch = if not (glareAt.done < a1.t) then 13 else 12
                            elseif dispatch < 13 then
                                v31 = a1.t
                                    + (u6[1] + (math.random()) * (u6[2] - u6[1]))
                                        * (1.4 - 0.8 * v29)
                                glareAt = {
                                    start = v31,
                                    done = v31 + u9[1] + (math.random()) * (u9[2] - u9[1]),
                                }
                                a1.glareAt = glareAt
                                dispatch = 13
                            else
                                start = glareAt.start
                                v4 = glareAt.start + 0.18
                                v6 = math.clamp((a1.t - start) / (v4 - start), 0, 1)
                                v33 = v6 * v6 * v6 * (v6 * (v6 * 6 - 15) + 10)
                                v5 = glareAt.done - 0.3
                                done = glareAt.done
                                v8 = math.clamp((a1.t - v5) / (done - v5), 0, 1)
                                look.glare = v33
                                    * (1 - v8 * v8 * v8 * (v8 * (v8 * 6 - 15) + 10))
                                    * math.min(v29 * 1.5, 1)
                                dispatch = 14
                            end
                        elseif dispatch < 15 then
                            v30 = {hands = {}, feet = {}}
                            a1.wish = v30
                            bones = a2.bones
                            offset = a2.pose.offset
                            dispatch = if not a1.ok then 16 else 15
                        else
                            v31 = if dispatch < 16 then 1 else 0
                            dispatch = 17
                        end
                    elseif dispatch < 29 then
                        if dispatch < 18 then
                            v32 = (a1.anger or 0) * v31

                            if not (v32 > 0.01) then
                                v1, v13, v2 = a1, a3, a2
                                dispatch = 33
                            else
                                dispatch = 18
                            end
                        elseif dispatch < 28 then
                            arms = a2.arms
                            v3 = nil
                            v4 = nil
                            local dispatchExit = nil
                            v1, v2, v13 = a1, a2, a3

                            for i26, i27 in arms, v3, v4 do
                                local dispatch2 = 19

                                while true do
                                    if dispatch2 < 23 then
                                        if dispatch2 < 21 then
                                            if not (dispatch2 < 20) then
                                                dispatch2 = if i26 ~= "L" then 22 else 21
                                            elseif not i27.shoulder then
                                                break
                                            else
                                                dispatch2 = 20
                                            end
                                        else
                                            v7 = if dispatch2 < 22 then 1 else -1
                                            dispatch2 = 23
                                        end
                                    elseif not (dispatch2 < 25) then
                                        if not (dispatch2 < 26) then
                                            v13[shoulder] = v11 * v9
                                            break
                                        end

                                        v11 = identity
                                        dispatch2 = 26
                                    elseif dispatch2 < 24 then
                                        shoulder = i27.shoulder
                                        v9 = CFrame.fromEulerAnglesYXZ(0, v7 * 2 * v32 * 0.017453292519943295, -v7 * 6 * v32 * 0.017453292519943295)

                                        if not shoulder then
                                            break
                                        else
                                            dispatch2 = 24
                                        end
                                    else
                                        v11 = v13[shoulder]
                                        dispatch2 = if v11 then 26 else 25
                                    end
                                end

                                if dispatchExit then
                                    break
                                end
                            end

                            dispatch = 28
                        else
                            v33 = math.sin(v1.t * 6.283185307179586 / 2.6)
                            chest = v2.bones.chest
                            v4 = CFrame.fromEulerAnglesYXZ((v33 * 3 - 2) * v32 * 0.017453292519943295, 0, 0)
                            dispatch = if not chest then 32 else 29
                        end
                    elseif dispatch < 30 then
                        v6 = v13[chest]
                        dispatch = if v6 then 31 else 30
                    elseif dispatch < 31 then
                        v6 = identity
                        dispatch = 31
                    else
                        v13[chest] = v6 * v4
                        dispatch = 32
                    end
                elseif dispatch < 44 then
                    if dispatch < 38 then
                        if dispatch < 35 then
                            if dispatch < 33 then
                                look.pitch = look.pitch - 0.05235987755982989 * v32
                                dispatch = 33
                            elseif dispatch < 34 then
                                v32 = v1.tired or 0
                                dispatch = if not (v32 > 0.01) then 57 else 34
                            else
                                v1.pantT = (v1.pantT or 0)
                                    + (v1.dt or 0.016666666666666666) * (0.4 + 0.5499999999999999 * v32)
                                v33 = math.sin(v1.pantT * 6.283185307179586)
                                v3 = v33 * 0.5 + 0.5
                                spine2 = bones.spine2
                                v5 = CFrame.fromEulerAnglesYXZ((v33 * 1.5 - 3) * v32 * 0.017453292519943295, 0, 0)
                                dispatch = if not spine2 then 38 else 35
                            end
                        elseif dispatch < 36 then
                            v7 = v13[spine2]
                            dispatch = if v7 then 37 else 36
                        elseif dispatch < 37 then
                            v7 = identity
                            dispatch = 37
                        else
                            v13[spine2] = v7 * v5
                            dispatch = 38
                        end
                    elseif dispatch < 41 then
                        if dispatch < 39 then
                            chest_2 = bones.chest
                            v5 = CFrame.fromEulerAnglesYXZ((v33 * 4 - 4) * v32 * 0.017453292519943295, 0, 0)
                            dispatch = if not chest_2 then 42 else 39
                        elseif dispatch < 40 then
                            v7 = v13[chest_2]
                            dispatch = if v7 then 41 else 40
                        else
                            v7 = identity
                            dispatch = 41
                        end
                    elseif dispatch < 42 then
                        v13[chest_2] = v7 * v5
                        dispatch = 42
                    elseif dispatch < 43 then
                        neck = bones.neck
                        v5 = CFrame.fromEulerAnglesYXZ(v33 * 2 * v32 * 0.017453292519943295, 0, 0)
                        dispatch = if not neck then 46 else 43
                    else
                        v7 = v13[neck]
                        dispatch = if v7 then 45 else 44
                    end
                elseif dispatch < 59 then
                    if dispatch < 56 then
                        if dispatch < 45 then
                            v7 = identity
                            dispatch = 45
                        elseif dispatch < 46 then
                            v13[neck] = v7 * v5
                            dispatch = 46
                        else
                            arms_2 = v2.arms
                            v5 = nil
                            v6 = nil
                            local dispatchExit2 = nil

                            for i28, i29 in arms_2, v5, v6 do
                                local dispatch3 = 47

                                while true do
                                    if dispatch3 < 51 then
                                        if dispatch3 < 49 then
                                            if not (dispatch3 < 48) then
                                                dispatch3 = if i28 ~= "L" then 50 else 49
                                            elseif not i29.shoulder then
                                                break
                                            else
                                                dispatch3 = 48
                                            end
                                        else
                                            v9 = if dispatch3 < 50 then 1 else -1
                                            dispatch3 = 51
                                        end
                                    elseif not (dispatch3 < 53) then
                                        if not (dispatch3 < 54) then
                                            v13[shoulder_2] = v14 * v11
                                            break
                                        end

                                        v14 = identity
                                        dispatch3 = 54
                                    elseif dispatch3 < 52 then
                                        shoulder_2 = i29.shoulder
                                        v11 = CFrame.fromEulerAnglesYXZ(0, 0, -v9 * 5 * v3 * v32 * 0.017453292519943295)

                                        if not shoulder_2 then
                                            break
                                        else
                                            dispatch3 = 52
                                        end
                                    else
                                        v14 = v13[shoulder_2]
                                        dispatch3 = if v14 then 54 else 53
                                    end
                                end

                                if dispatchExit2 then
                                    break
                                end
                            end

                            dispatch = 56
                        end
                    elseif dispatch < 57 then
                        offset = offset + new(0, (v33 * 0.018 - 0.03) * v32, 0)
                        look.pitch = look.pitch - 0.08726646259971647 * v32
                        look.lids = math.max(look.lids, 0.3 * v32)
                        v1.breath = v33
                        dispatch = 58
                    elseif dispatch < 58 then
                        v1.pantT = nil
                        v1.breath = 0
                        dispatch = 58
                    else
                        dispatch = if not (v31 > 0) then 60 else 59
                    end
                elseif dispatch < 62 then
                    if dispatch < 60 then
                        v32 = v1.t + v1.drift
                        offset = offset
                            + new(math.sin(v32 * 6.283185307179586 / 7.3) * 0.035, 0, math.sin(v32 * 6.283185307179586 / 5.1) * 0.02)
                        look.yaw = look.yaw
                            + (0.10471975511965978 * math.sin(v32 * 6.283185307179586 / 6.7)
                                + 0.05235987755982989 * math.sin(v32 * 6.283185307179586 / 2.9))
                        look.pitch = look.pitch
                            + 0.03490658503988659 * math.sin(v32 * 6.283185307179586 / 4.3)
                        dispatch = 60
                    elseif dispatch < 61 then
                        cur_2 = v1.cur
                        dispatch = if not cur_2 then 62 else 61
                    else
                        dispatch = if not (v1.fade <= 0) then 63 else 62
                    end
                elseif dispatch < 63 then
                    v2.pose.offset = offset
                    return
                elseif dispatch < 64 then
                    t_5 = cur_2.t
                    dur = cur_2.dur
                    fade = v1.fade
                    v5 = t_5 / dur
                    dispatch = if cur_2.side ~= "L" then 65 else 64
                else
                    v6 = -1
                    dispatch = 66
                end
            elseif dispatch < 88 then
                if dispatch < 76 then
                    if dispatch < 70 then
                        if dispatch < 67 then
                            if dispatch < 66 then
                                v6 = 1
                                dispatch = 66
                            else
                                arms_3 = v2.stance.arms
                                legs = v2.stance.legs
                                style = v2.style
                                dispatch = if style then 68 else 67
                            end
                        elseif dispatch < 68 then
                            style = {}
                            dispatch = 68
                        elseif dispatch < 69 then
                            v10 = style.HipPop or 1
                            v11 = style.HeadTilt or 1
                            dispatch = if cur_2.name == "shift" then 71 else 69
                        else
                            dispatch = if cur_2.name == "tap" then 71 else 70
                        end
                    elseif dispatch < 73 then
                        if dispatch < 71 then
                            dispatch = if cur_2.name ~= "hips" then 117 else 71
                        elseif dispatch < 72 then
                            dispatch = if cur_2.name ~= "shift" then 73 else 72
                        else
                            v16 = math.clamp(t_5 / 0.9, 0, 1.6)
                            v15 = math.min(v16, 1) ^ 2 * (3 - math.min(v16, 1) * 2)
                                + math.sin(3.141592653589793 * (math.clamp((v16 - 0.7) / 0.9, 0, 1)))
                                    * 0.12
                            dispatch = if v15 then 74 else 73
                        end
                    elseif dispatch < 74 then
                        v16 = math.clamp((t_5 - 0) / 0.6, 0, 1)
                        v15 = v16 * v16 * v16 * (v16 * (v16 * 6 - 15) + 10)
                        dispatch = 74
                    elseif dispatch < 75 then
                        v18 = dur - 0.9
                        v19 = math.clamp((t_5 - v18) / (dur - v18), 0, 1)
                        v12 = v15 * (1 - v19 * v19 * v19 * (v19 * (v19 * 6 - 15) + 10))
                            * fade
                        dispatch = if cur_2.name ~= "tap" then 76 else 75
                    else
                        v14 = 0.6
                        dispatch = 79
                    end
                elseif dispatch < 82 then
                    if dispatch < 79 then
                        if dispatch < 77 then
                            dispatch = if cur_2.name ~= "hips" then 78 else 77
                        else
                            v14 = if dispatch < 78 then 0.8 else 1
                            dispatch = 79
                        end
                    elseif dispatch < 80 then
                        v12 = v12 * v14
                        offset = offset + new((0.05 + 0.09 * v10) * v6 * v12, -0.035 * v12, 0)
                        pelvis = bones.pelvis
                        v15 = CFrame.fromEulerAnglesYXZ(0, 2 * v6 * v12 * v10 * 0.017453292519943295, 6 * v6 * v12 * v10 * 0.017453292519943295)
                        dispatch = if not pelvis then 83 else 80
                    elseif dispatch < 81 then
                        v17 = v13[pelvis]
                        dispatch = if v17 then 82 else 81
                    else
                        v17 = identity
                        dispatch = 82
                    end
                elseif dispatch < 85 then
                    if dispatch < 83 then
                        v13[pelvis] = v17 * v15
                        dispatch = 83
                    elseif dispatch < 84 then
                        spine2_4 = bones.spine2
                        v15 = CFrame.fromEulerAnglesYXZ(0, 0, -2.5 * v6 * v12 * v10 * 0.017453292519943295)
                        dispatch = if not spine2_4 then 87 else 84
                    else
                        v17 = v13[spine2_4]
                        dispatch = if v17 then 86 else 85
                    end
                elseif dispatch < 86 then
                    v17 = identity
                    dispatch = 86
                elseif dispatch < 87 then
                    v13[spine2_4] = v17 * v15
                    dispatch = 87
                else
                    chest_10 = bones.chest
                    v15 = CFrame.fromEulerAnglesYXZ(0, 0, -3 * v6 * v12 * v10 * 0.017453292519943295)
                    dispatch = if not chest_10 then 91 else 88
                end
            elseif dispatch < 100 then
                if dispatch < 94 then
                    if dispatch < 91 then
                        if dispatch < 89 then
                            v17 = v13[chest_10]
                            dispatch = if v17 then 90 else 89
                        elseif dispatch < 90 then
                            v17 = identity
                            dispatch = 90
                        else
                            v13[chest_10] = v17 * v15
                            dispatch = 91
                        end
                    elseif dispatch < 92 then
                        head_4 = bones.head
                        v15 = CFrame.fromEulerAnglesYXZ(0, 0, 3 * v6 * v12 * v11 * 0.017453292519943295)
                        dispatch = if not head_4 then 95 else 92
                    elseif dispatch < 93 then
                        v17 = v13[head_4]
                        dispatch = if v17 then 94 else 93
                    else
                        v17 = identity
                        dispatch = 94
                    end
                elseif dispatch < 97 then
                    if dispatch < 95 then
                        v13[head_4] = v17 * v15
                        dispatch = 95
                    elseif dispatch < 96 then
                        dispatch = if cur_2.side ~= "L" then 97 else 96
                    else
                        v14 = "R"
                        dispatch = 98
                    end
                elseif dispatch < 98 then
                    v14 = "L"
                    dispatch = 98
                elseif dispatch < 99 then
                    dispatch = if cur_2.name ~= "tap" then 100 else 99
                else
                    v17 = math.max(0, (math.sin(13.823007675795091 * t_5)))
                    v20 = math.clamp((t_5 - 0) / 0.4, 0, 1)
                    v19 = v20 * v20 * v20 * (v20 * (v20 * 6 - 15) + 10)
                    v22 = dur - 0.4
                    v23 = math.clamp((t_5 - v22) / (dur - v22), 0, 1)
                    v15 = v17 * (v19 * (1 - v23 * v23 * v23 * (v23 * (v23 * 6 - 15) + 10)))
                        * fade
                    v30.feet[v14] = {pitch = 0.2792526803190927 * v15}
                    dispatch = 101
                end
            elseif dispatch < 115 then
                if dispatch < 112 then
                    if dispatch < 101 then
                        v15 = math.sin(t_5 * 6.283185307179586 / 2.3) * 0.25 + 1
                        v16 = style.RestingKnee or 1
                        v30.feet[v14] = {
                            pitch = -0.24434609527920614 * v12 * v15 * v16,
                            inward = 0.06 * v12 * v16,
                            fwd = 0.1 * v12,
                            lift = 0.03 * v12 * v16,
                        }
                        dispatch = 101
                    elseif dispatch < 102 then
                        dispatch = if cur_2.name ~= "hips" then 276 else 102
                    else
                        v12 = math.clamp((t_5 - 0) / 0.7, 0, 1)
                        v16 = v12 * v12 * v12 * (v12 * (v12 * 6 - 15) + 10)
                        v19 = dur - 0.7
                        v20 = math.clamp((t_5 - v19) / (dur - v19), 0, 1)
                        v14 = v16 * (1 - v20 * v20 * v20 * (v20 * (v20 * 6 - 15) + 10))
                            * fade
                        v15 = {"L", "R"}
                        v16 = nil
                        v17 = nil
                        local dispatchExit3 = nil

                        for i30, i31 in v15, v16, v17 do
                            local dispatch4 = 103

                            while true do
                                if dispatch4 < 107 then
                                    if dispatch4 < 105 then
                                        if dispatch4 < 104 then
                                            v20 = legs[i31]

                                            if not v20 then
                                                break
                                            else
                                                dispatch4 = 104
                                            end
                                        else
                                            P_3 = v20.thigh.P
                                            hands_5 = v30.hands
                                            v23 = {}
                                            dispatch4 = if i31 ~= "L" then 106 else 105
                                        end
                                    else
                                        v27 = if dispatch4 < 106 then -1 else 1
                                        dispatch4 = 107
                                    end
                                elseif not (dispatch4 < 109) then
                                    if not (dispatch4 < 110) then
                                        v23.pole = new(v25, 0.1, 0.5)
                                        v23.w = v14
                                        hands_5[i31] = v23
                                        break
                                    end

                                    v25 = 1
                                    dispatch4 = 110
                                elseif dispatch4 < 108 then
                                    v23.target = P_3 + new(v27 * 0.3, 0.42, 0.08)
                                    dispatch4 = if i31 ~= "L" then 109 else 108
                                else
                                    v25 = -1
                                    dispatch4 = 110
                                end
                            end

                            if dispatchExit3 then
                                break
                            end
                        end

                        dispatch = 112
                    end
                elseif dispatch < 113 then
                    chest_11 = bones.chest
                    v16 = CFrame.fromEulerAnglesYXZ(4 * v14 * 0.017453292519943295, 0, 0)
                    dispatch = if not chest_11 then 116 else 113
                elseif dispatch < 114 then
                    v18 = v13[chest_11]
                    dispatch = if v18 then 115 else 114
                else
                    v18 = identity
                    dispatch = 115
                end
            elseif dispatch < 118 then
                if dispatch < 116 then
                    v13[chest_11] = v18 * v16
                    dispatch = 116
                elseif dispatch < 117 then
                    look.pitch = look.pitch + 0.05235987755982989 * v14
                    dispatch = 276
                else
                    dispatch = if cur_2.name ~= "stretch" then 156 else 118
                end
            elseif dispatch < 119 then
                v18 = math.clamp((t_5 - 0) / 0.45, 0, 1)
                v14 = math.sin(3.141592653589793 * (v18 * v18 * (3 - v18 * 2)))
                dispatch = if not (t_5 < 0.45) then 120 else 119
            else
                v15 = if dispatch < 120 then 1 else 0
                dispatch = 121
            end
        elseif dispatch < 196 then
            if dispatch < 172 then
                if dispatch < 132 then
                    if dispatch < 126 then
                        if dispatch < 123 then
                            if dispatch < 122 then
                                v12 = v14 * v15
                                v15 = math.clamp((t_5 - 0.3) / 1.4, 0, 1)
                                v14 = v15 * v15 * v15 * (v15 * (v15 * 6 - 15) + 10)
                                v17 = math.clamp((t_5 - 1.5) / 0.3999999999999999, 0, 1)
                                v16 = v17 * v17 * v17 * (v17 * (v17 * 6 - 15) + 10)
                                v19 = dur - 1.6
                                v20 = dur - 1
                                v21 = math.clamp((t_5 - v19) / (v20 - v19), 0, 1)
                                v15 = v16 * (1 - v21 * v21 * v21 * (v21 * (v21 * 6 - 15) + 10))
                                v17 = dur - 1.6
                                v18 = dur - 0.3
                                v19 = math.clamp((t_5 - v17) / (v18 - v17), 0, 1)
                                v16 = v19 * v19 * v19 * (v19 * (v19 * 6 - 15) + 10)
                                v21 = dur - 0.5
                                v22 = math.clamp((t_5 - v21) / (dur - v21), 0, 1)
                                v17 = v14 * (1 - v22 * v22 * v22 * (v22 * (v22 * 6 - 15) + 10))
                                    * fade
                                offset = offset
                                    + new(0, -0.1 * v12 * fade + 0.06 * v15 * fade, 0)
                                v14 = math.sin((t_5 - 1.7) * 6.283185307179586 / 1.6) * v15
                                spine1 = bones.spine1
                                v19 = CFrame.fromEulerAnglesYXZ(4 * v17 * 0.017453292519943295, 0, 2 * v14 * fade * 0.017453292519943295)
                                dispatch = if not spine1 then 125 else 122
                            else
                                v21 = v13[spine1]
                                dispatch = if v21 then 124 else 123
                            end
                        elseif dispatch < 124 then
                            v21 = identity
                            dispatch = 124
                        elseif dispatch < 125 then
                            v13[spine1] = v21 * v19
                            dispatch = 125
                        else
                            spine2_2 = bones.spine2
                            v19 = CFrame.fromEulerAnglesYXZ(5 * v17 * 0.017453292519943295, 0, 3 * v14 * fade * 0.017453292519943295)
                            dispatch = if not spine2_2 then 129 else 126
                        end
                    elseif dispatch < 129 then
                        if dispatch < 127 then
                            v21 = v13[spine2_2]
                            dispatch = if v21 then 128 else 127
                        elseif dispatch < 128 then
                            v21 = identity
                            dispatch = 128
                        else
                            v13[spine2_2] = v21 * v19
                            dispatch = 129
                        end
                    elseif dispatch < 130 then
                        chest_3 = bones.chest
                        v19 = CFrame.fromEulerAnglesYXZ((6 * v17 - 4 * v16 * fade) * 0.017453292519943295, 0, 4 * v14 * fade * 0.017453292519943295)
                        dispatch = if not chest_3 then 133 else 130
                    elseif dispatch < 131 then
                        v21 = v13[chest_3]
                        dispatch = if v21 then 132 else 131
                    else
                        v21 = identity
                        dispatch = 132
                    end
                elseif dispatch < 157 then
                    if dispatch < 145 then
                        if dispatch < 133 then
                            v13[chest_3] = v21 * v19
                            dispatch = 133
                        elseif dispatch < 142 then
                            look.pitch = look.pitch
                                + (18 * v17 - 8 * v16) * 0.017453292519943295 * fade
                            v18 = {"L", "R"}
                            v19 = nil
                            v20 = nil
                            local dispatchExit4 = nil

                            for i32, i33 in v18, v19, v20 do
                                local dispatch5 = 134

                                while true do
                                    if dispatch5 < 137 then
                                        if dispatch5 < 135 then
                                            v14 = arms_3
                                            dispatch5 = if not v14 then 136 else 135
                                        elseif dispatch5 < 136 then
                                            v14 = arms_3[i33]
                                            dispatch5 = 136
                                        elseif not v14 then
                                            break
                                        else
                                            dispatch5 = 137
                                        end
                                    elseif not (dispatch5 < 139) then
                                        if not (dispatch5 < 140) then
                                            v25 = P + new(v24 * 0.15, v23 * 0.35, -v23 * 0.55)
                                            v26 = P + new(-v24 * 0.1, v23 * 0.92, 0.05)
                                            v27 = P + new(v24 * v23 * 0.85, v23 * 0.15, 0.1)
                                            v12 = math.clamp((t_5 - 0.6) / 1.1, 0, 1)
                                            v23 = (v25:Lerp(v26, v12 * v12 * v12 * (v12 * (v12 * 6 - 15) + 10))):Lerp(v27, v16)
                                            hands = v30.hands
                                            v28 = {target = v23, pole = new(v24, 0.3, 0.3), w = v17}
                                            hands[i33] = v28
                                            break
                                        end

                                        v24 = 1
                                        dispatch5 = 140
                                    elseif dispatch5 < 138 then
                                        P = v14.thigh.P
                                        v23 = v14.l1 + v14.l2
                                        dispatch5 = if i33 ~= "L" then 139 else 138
                                    else
                                        v24 = -1
                                        dispatch5 = 140
                                    end
                                end

                                if dispatchExit4 then
                                    break
                                end
                            end

                            dispatch = 142
                        else
                            v18 = {"L", "R"}
                            v19 = nil
                            v20 = nil
                            local dispatchExit5 = nil

                            for i34, i35 in v18, v19, v20 do
                                local dispatch6 = 143

                                while true do
                                    feet = v30.feet
                                    v24 = {pitch = -0.20943951023931956 * v15 * fade}
                                    feet[i35] = v24
                                    break
                                end

                                if dispatchExit5 then
                                    break
                                end
                            end

                            dispatch = 145
                        end
                    elseif dispatch < 155 then
                        arms_4 = v2.arms
                        v19 = nil
                        v20 = nil
                        local dispatchExit6 = nil

                        for i36, i37 in arms_4, v19, v20 do
                            local dispatch7 = 146

                            while true do
                                if dispatch7 < 150 then
                                    if dispatch7 < 148 then
                                        if not (dispatch7 < 147) then
                                            dispatch7 = if i36 ~= "L" then 149 else 148
                                        elseif not i37.shoulder then
                                            break
                                        else
                                            dispatch7 = 147
                                        end
                                    else
                                        v15 = if dispatch7 < 149 then 1 else -1
                                        dispatch7 = 150
                                    end
                                elseif not (dispatch7 < 152) then
                                    if not (dispatch7 < 153) then
                                        v13[shoulder_3] = v26 * v24
                                        break
                                    end

                                    v26 = identity
                                    dispatch7 = 153
                                elseif dispatch7 < 151 then
                                    shoulder_3 = i37.shoulder
                                    v24 = CFrame.fromEulerAnglesYXZ(0, 0, (-v15 * 8 * v17 + v15 * 6 * v16) * fade * 0.017453292519943295)

                                    if not shoulder_3 then
                                        break
                                    else
                                        dispatch7 = 151
                                    end
                                else
                                    v26 = v13[shoulder_3]
                                    dispatch7 = if v26 then 153 else 152
                                end
                            end

                            if dispatchExit6 then
                                break
                            end
                        end

                        dispatch = 155
                    else
                        dispatch = if dispatch < 156 then
                            276
                        else
                            if cur_2.name ~= "shoulders" then 172 else 157
                    end
                elseif dispatch < 169 then
                    if dispatch < 167 then
                        v18 = math.clamp((v5 - 0) / 1, 0, 1)
                        v12 = math.sin(3.141592653589793 * (v18 * v18 * v18 * (v18 * (v18 * 6 - 15) + 10)))
                            * fade
                        v19 = math.clamp((v5 - 0) / 1, 0, 1)
                        v14 = math.sin(6.283185307179586 * (v19 * v19 * v19 * (v19 * (v19 * 6 - 15) + 10)))
                            * fade
                        arms_5 = v2.arms
                        v16 = nil
                        v17 = nil
                        local dispatchExit7 = nil

                        for i38, i39 in arms_5, v16, v17 do
                            local dispatch8 = 158

                            while true do
                                if dispatch8 < 162 then
                                    if dispatch8 < 160 then
                                        if not (dispatch8 < 159) then
                                            dispatch8 = if i38 ~= "L" then 161 else 160
                                        elseif not i39.shoulder then
                                            break
                                        else
                                            dispatch8 = 159
                                        end
                                    else
                                        v20 = if dispatch8 < 161 then 1 else -1
                                        dispatch8 = 162
                                    end
                                elseif not (dispatch8 < 164) then
                                    if not (dispatch8 < 165) then
                                        v13[shoulder_4] = v24 * v22
                                        break
                                    end

                                    v24 = identity
                                    dispatch8 = 165
                                elseif dispatch8 < 163 then
                                    shoulder_4 = i39.shoulder
                                    v22 = CFrame.fromEulerAnglesYXZ(0, -v20 * 9 * v14 * 0.017453292519943295, -v20 * 13 * v12 * 0.017453292519943295)

                                    if not shoulder_4 then
                                        break
                                    else
                                        dispatch8 = 163
                                    end
                                else
                                    v24 = v13[shoulder_4]
                                    dispatch8 = if v24 then 165 else 164
                                end
                            end

                            if dispatchExit7 then
                                break
                            end
                        end

                        dispatch = 167
                    elseif dispatch < 168 then
                        chest_4 = bones.chest
                        v16 = CFrame.fromEulerAnglesYXZ(-3 * v14 * 0.017453292519943295, 0, 0)
                        dispatch = if not chest_4 then 171 else 168
                    else
                        v18 = v13[chest_4]
                        dispatch = if v18 then 170 else 169
                    end
                elseif dispatch < 170 then
                    v18 = identity
                    dispatch = 170
                elseif dispatch < 171 then
                    v13[chest_4] = v18 * v16
                    dispatch = 171
                else
                    pitch_3 = look.pitch
                    v14 = math.clamp((v5 - 0.1) / 0.9, 0, 1)
                    look.pitch = pitch_3
                        + math.sin(6.283185307179586 * (v14 * v14 * v14 * (v14 * (v14 * 6 - 15) + 10)))
                            * -4
                            * 0.017453292519943295
                            * fade
                    dispatch = 276
                end
            elseif dispatch < 184 then
                if dispatch < 178 then
                    if dispatch < 175 then
                        if dispatch < 173 then
                            dispatch = if cur_2.name ~= "neck" then 188 else 173
                        elseif dispatch < 174 then
                            v16 = math.clamp((t_5 - 0) / 0.4, 0, 1)
                            v15 = v16 * v16 * v16 * (v16 * (v16 * 6 - 15) + 10)
                            v18 = dur - 0.5
                            v19 = math.clamp((t_5 - v18) / (dur - v18), 0, 1)
                            v12 = v15 * (1 - v19 * v19 * v19 * (v19 * (v19 * 6 - 15) + 10))
                                * fade
                            v21 = math.clamp((v5 - 0) / 1, 0, 1)
                            v16 = math.sin(6.283185307179586 * (v21 * v21 * v21 * (v21 * (v21 * 6 - 15) + 10)))
                                * v12
                            dispatch = if cur_2.side ~= "L" then 175 else 174
                        else
                            v17 = 1
                            dispatch = 176
                        end
                    elseif dispatch < 176 then
                        v17 = -1
                        dispatch = 176
                    elseif dispatch < 177 then
                        v14 = v16 * v17 * (0.4 + 0.6 * v11)
                        neck_2 = bones.neck
                        v16 = CFrame.fromEulerAnglesYXZ(-4 * v12 * 0.017453292519943295, 0, 8 * v14 * 0.017453292519943295)
                        dispatch = if not neck_2 then 180 else 177
                    else
                        v18 = v13[neck_2]
                        dispatch = if v18 then 179 else 178
                    end
                elseif dispatch < 181 then
                    if dispatch < 179 then
                        v18 = identity
                        dispatch = 179
                    elseif dispatch < 180 then
                        v13[neck_2] = v18 * v16
                        dispatch = 180
                    else
                        head = bones.head
                        v16 = CFrame.fromEulerAnglesYXZ(-3 * v12 * 0.017453292519943295, 0, 10 * v14 * 0.017453292519943295)
                        dispatch = if not head then 184 else 181
                    end
                elseif dispatch < 182 then
                    v18 = v13[head]
                    dispatch = if v18 then 183 else 182
                elseif dispatch < 183 then
                    v18 = identity
                    dispatch = 183
                else
                    v13[head] = v18 * v16
                    dispatch = 184
                end
            elseif dispatch < 190 then
                if dispatch < 187 then
                    if dispatch < 185 then
                        chest_5 = bones.chest
                        v16 = CFrame.fromEulerAnglesYXZ(0, 0, -2 * v14 * 0.017453292519943295)
                        dispatch = if not chest_5 then 276 else 185
                    elseif dispatch < 186 then
                        v18 = v13[chest_5]
                        dispatch = if v18 then 187 else 186
                    else
                        v18 = identity
                        dispatch = 187
                    end
                elseif dispatch < 188 then
                    v13[chest_5] = v18 * v16
                    dispatch = 276
                elseif dispatch < 189 then
                    dispatch = if cur_2.name ~= "look" then 200 else 189
                else
                    v16 = math.clamp((t_5 - 0) / 0.6, 0, 1)
                    v15 = v16 * v16 * v16 * (v16 * (v16 * 6 - 15) + 10)
                    v18 = dur - 0.7
                    v19 = math.clamp((t_5 - v18) / (dur - v18), 0, 1)
                    v12 = v15 * (1 - v19 * v19 * v19 * (v19 * (v19 * 6 - 15) + 10)) * fade
                    v19 = math.clamp((v5 - 0) / 1, 0, 1)
                    v15 = math.sin(6.283185307179586 * (v19 * v19 * v19 * (v19 * (v19 * 6 - 15) + 10)))
                    dispatch = if cur_2.side ~= "L" then 191 else 190
                end
            elseif dispatch < 193 then
                if dispatch < 191 then
                    v16 = 1
                    dispatch = 192
                elseif dispatch < 192 then
                    v16 = -1
                    dispatch = 192
                else
                    v14 = v15 * v16
                    v15 = v14 * 55 * 0.017453292519943295 * v12
                    look.yaw = look.yaw + v15
                    offset = offset + new(-0.07 * v14 * v12, 0, 0)
                    spine2_3 = bones.spine2
                    v17 = CFrame.fromEulerAnglesYXZ(0, v15 * 0.12, 0)
                    dispatch = if not spine2_3 then 196 else 193
                end
            elseif dispatch < 194 then
                v19 = v13[spine2_3]
                dispatch = if v19 then 195 else 194
            elseif dispatch < 195 then
                v19 = identity
                dispatch = 195
            else
                v13[spine2_3] = v19 * v17
                dispatch = 196
            end
        elseif dispatch < 240 then
            if dispatch < 226 then
                if dispatch < 211 then
                    if dispatch < 199 then
                        if dispatch < 197 then
                            chest_6 = bones.chest
                            v17 = CFrame.fromEulerAnglesYXZ(0, v15 * 0.2, -2 * v14 * v12 * 0.017453292519943295)
                            dispatch = if not chest_6 then 276 else 197
                        elseif dispatch < 198 then
                            v19 = v13[chest_6]
                            dispatch = if v19 then 199 else 198
                        else
                            v19 = identity
                            dispatch = 199
                        end
                    elseif dispatch < 200 then
                        v13[chest_6] = v19 * v17
                        dispatch = 276
                    elseif dispatch < 201 then
                        dispatch = if cur_2.name ~= "behind" then 226 else 201
                    else
                        v16 = math.clamp((t_5 - 0) / 0.8, 0, 1)
                        v15 = v16 * v16 * v16 * (v16 * (v16 * 6 - 15) + 10)
                        v18 = dur - 0.8
                        v19 = math.clamp((t_5 - v18) / (dur - v18), 0, 1)
                        v12 = v15 * (1 - v19 * v19 * v19 * (v19 * (v19 * 6 - 15) + 10))
                            * fade
                        v14 = {"L", "R"}
                        v15 = nil
                        v16 = nil
                        local dispatchExit8 = nil

                        for i40, i41 in v14, v15, v16 do
                            local dispatch9 = 202

                            while true do
                                if dispatch9 < 206 then
                                    if dispatch9 < 204 then
                                        if dispatch9 < 203 then
                                            v19 = legs[i41]

                                            if not v19 then
                                                break
                                            else
                                                dispatch9 = 203
                                            end
                                        else
                                            P_2 = v19.thigh.P
                                            hands_2 = v30.hands
                                            v22 = {}
                                            dispatch9 = if i41 ~= "L" then 205 else 204
                                        end
                                    else
                                        v25 = if dispatch9 < 205 then -1 else 1
                                        dispatch9 = 206
                                    end
                                elseif not (dispatch9 < 208) then
                                    if not (dispatch9 < 209) then
                                        v22.pole = new(v24, 0.2, 0.6)
                                        v22.w = v12
                                        hands_2[i41] = v22
                                        break
                                    end

                                    v24 = 1
                                    dispatch9 = 209
                                elseif dispatch9 < 207 then
                                    v22.target = new(v25 * 0.08, P_2.Y + 0.38, P_2.Z + 0.62)
                                    dispatch9 = if i41 ~= "L" then 208 else 207
                                else
                                    v24 = -1
                                    dispatch9 = 209
                                end
                            end

                            if dispatchExit8 then
                                break
                            end
                        end

                        dispatch = 211
                    end
                elseif dispatch < 214 then
                    if dispatch < 212 then
                        chest_7 = bones.chest
                        v15 = CFrame.fromEulerAnglesYXZ(5 * v12 * 0.017453292519943295, 0, 0)
                        dispatch = if not chest_7 then 215 else 212
                    elseif dispatch < 213 then
                        v17 = v13[chest_7]
                        dispatch = if v17 then 214 else 213
                    else
                        v17 = identity
                        dispatch = 214
                    end
                elseif dispatch < 215 then
                    v13[chest_7] = v17 * v15
                    dispatch = 215
                elseif dispatch < 225 then
                    arms_6 = v2.arms
                    v15 = nil
                    v16 = nil
                    local dispatchExit9 = nil

                    for i42, i43 in arms_6, v15, v16 do
                        local dispatch10 = 216

                        while true do
                            if dispatch10 < 220 then
                                if dispatch10 < 218 then
                                    if not (dispatch10 < 217) then
                                        dispatch10 = if i42 ~= "L" then 219 else 218
                                    elseif not i43.shoulder then
                                        break
                                    else
                                        dispatch10 = 217
                                    end
                                else
                                    v19 = if dispatch10 < 219 then 1 else -1
                                    dispatch10 = 220
                                end
                            elseif not (dispatch10 < 222) then
                                if not (dispatch10 < 223) then
                                    v13[shoulder_5] = v23 * v21
                                    break
                                end

                                v23 = identity
                                dispatch10 = 223
                            elseif dispatch10 < 221 then
                                shoulder_5 = i43.shoulder
                                v21 = CFrame.fromEulerAnglesYXZ(0, v19 * 7 * v12 * 0.017453292519943295, 0)

                                if not shoulder_5 then
                                    break
                                else
                                    dispatch10 = 221
                                end
                            else
                                v23 = v13[shoulder_5]
                                dispatch10 = if v23 then 223 else 222
                            end
                        end

                        if dispatchExit9 then
                            break
                        end
                    end

                    dispatch = 225
                else
                    offset = offset
                        + new(0, 0, math.sin(t_5 * 6.283185307179586 / 2.2) * 0.03 * v12)
                    look.pitch = look.pitch + 0.06981317007977318 * v12
                    dispatch = 276
                end
            elseif dispatch < 234 then
                if dispatch < 231 then
                    if dispatch < 227 then
                        dispatch = if cur_2.name ~= "rock" then 234 else 227
                    elseif dispatch < 230 then
                        v16 = math.clamp((t_5 - 0) / 0.4, 0, 1)
                        v15 = v16 * v16 * v16 * (v16 * (v16 * 6 - 15) + 10)
                        v18 = dur - 0.5
                        v19 = math.clamp((t_5 - v18) / (dur - v18), 0, 1)
                        v12 = v15 * (1 - v19 * v19 * v19 * (v19 * (v19 * 6 - 15) + 10))
                            * fade
                        v14 = math.sin(t_5 * 6.283185307179586 / 1.1)
                        v15 = math.max(v14, 0)
                        v16 = math.max(-v14, 0)
                        v17 = {"L", "R"}
                        v18 = nil
                        v19 = nil
                        local dispatchExit10 = nil

                        for i44, i45 in v17, v18, v19 do
                            local dispatch11 = 228

                            while true do
                                feet_2 = v30.feet
                                v23 = {
                                    pitch = (v15 * -11 + v16 * 9) * 0.017453292519943295 * v12,
                                }
                                feet_2[i45] = v23
                                break
                            end

                            if dispatchExit10 then
                                break
                            end
                        end

                        dispatch = 230
                    else
                        offset = offset + new(0, v15 * 0.05 * v12, v14 * -0.05 * v12)
                        chest_8 = bones.chest
                        v18 = CFrame.fromEulerAnglesYXZ(v14 * -2 * v12 * 0.017453292519943295, 0, 0)
                        dispatch = if not chest_8 then 276 else 231
                    end
                elseif dispatch < 232 then
                    v20 = v13[chest_8]
                    dispatch = if v20 then 233 else 232
                elseif dispatch < 233 then
                    v20 = identity
                    dispatch = 233
                else
                    v13[chest_8] = v20 * v18
                    dispatch = 276
                end
            elseif dispatch < 237 then
                if dispatch < 235 then
                    dispatch = if cur_2.name ~= "sleepy" then 236 else 235
                elseif dispatch < 236 then
                    offset = offset + v1:sleepy(v2, v13, v30, cur_2, t_5, dur, fade, v6)
                    dispatch = 276
                else
                    dispatch = if cur_2.name ~= "fret" then 238 else 237
                end
            elseif dispatch < 238 then
                offset = offset + v1:fret(v2, v13, v30, cur_2, t_5, dur, fade, v6)
                dispatch = 276
            elseif dispatch < 239 then
                dispatch = if cur_2.name ~= "hand" then 246 else 239
            else
                v16 = math.clamp((t_5 - 0) / 0.95, 0, 1)
                v15 = v16 * v16 * v16 * (v16 * (v16 * 6 - 15) + 10)
                v18 = dur - 0.9
                v19 = math.clamp((t_5 - v18) / (dur - v18), 0, 1)
                v12 = v15 * (1 - v19 * v19 * v19 * (v19 * (v19 * 6 - 15) + 10)) * fade
                head_2 = bones.head
                dispatch = if not head_2 then 241 else 240
            end
        elseif dispatch < 252 then
            if dispatch < 246 then
                if dispatch < 243 then
                    if dispatch < 241 then
                        head_2 = bones.head.P
                        dispatch = 241
                    elseif dispatch < 242 then
                        dispatch = if not head_2 then 276 else 242
                    else
                        v16 = math.sin(t_5 * 6.283185307179586 / 1.4)
                        v18 = math.clamp((t_5 - 0.7) / 0.5, 0, 1)
                        v15 = v16 * (v18 * v18 * v18 * (v18 * (v18 * 6 - 15) + 10))
                        v30.hands[cur_2.side] = {
                            target = head_2 + new(v6 * (0.12 + 0.05 * v15), -0.25, -0.85),
                            pole = new(v6 * 0.4, -1, 0.2),
                            w = v12,
                        }
                        look.yaw = look.yaw + -v6 * 10 * 0.017453292519943295 * v12
                        look.pitch = look.pitch + -0.20943951023931956 * v12
                        head_3 = bones.head
                        v17 = CFrame.fromEulerAnglesYXZ(0, 0, -v6 * 5 * v12 * v11 * 0.017453292519943295)
                        dispatch = if not head_3 then 276 else 243
                    end
                elseif dispatch < 244 then
                    v19 = v13[head_3]
                    dispatch = if v19 then 245 else 244
                elseif dispatch < 245 then
                    v19 = identity
                    dispatch = 245
                else
                    v13[head_3] = v19 * v17
                    dispatch = 276
                end
            elseif dispatch < 249 then
                dispatch = if dispatch < 247 then
                    if cur_2.name == "knees" then 250 else 247
                else
                    if dispatch < 248 then
                        if cur_2.name == "lean" then 250 else 248
                    else
                        if cur_2.name == "sidestretch" then 250 else 249
            elseif dispatch < 250 then
                dispatch = if cur_2.name ~= "catch" then 251 else 250
            elseif dispatch < 251 then
                offset = offset + v1:tiredAct(v2, v13, v30, cur_2, t_5, dur, fade, v6)
                dispatch = 276
            else
                dispatch = if cur_2.name ~= "fold" then 276 else 252
            end
        elseif dispatch < 271 then
            if dispatch < 268 then
                if dispatch < 258 then
                    v16 = math.clamp((t_5 - 0) / 0.9, 0, 1)
                    v15 = v16 * v16 * v16 * (v16 * (v16 * 6 - 15) + 10)
                    v18 = dur - 0.9
                    v19 = math.clamp((t_5 - v18) / (dur - v18), 0, 1)
                    v12 = v15 * (1 - v19 * v19 * v19 * (v19 * (v19 * 6 - 15) + 10)) * fade
                    v14 = 0
                    v15 = 0
                    v16 = 0
                    v17 = {"L", "R"}
                    v18 = nil
                    v19 = nil
                    local dispatchExit11 = nil

                    for i46, i47 in v17, v18, v19 do
                        local dispatch12 = 253

                        while true do
                            if not (dispatch12 < 255) then
                                if not (dispatch12 < 256) then
                                    v14 = v14 + v22.thigh.P.Y
                                    v15 = v15 + v22.thigh.P.Z
                                    v16 = v16 + 1
                                    break
                                end

                                if not v22 then
                                    break
                                else
                                    dispatch12 = 256
                                end
                            elseif dispatch12 < 254 then
                                v22 = arms_3
                                dispatch12 = if not v22 then 255 else 254
                            else
                                v22 = arms_3[i47]
                                dispatch12 = 255
                            end
                        end

                        if dispatchExit11 then
                            break
                        end
                    end

                    dispatch = 258
                elseif dispatch < 259 then
                    dispatch = if v16 ~= 2 then 268 else 259
                else
                    v14 = v14 / 2
                    v15 = v15 / 2
                    v17 = {"L", "R"}
                    v18 = nil
                    v19 = nil
                    local dispatchExit12 = nil

                    for i48, i49 in v17, v18, v19 do
                        local dispatch13 = 260

                        while true do
                            if dispatch13 < 263 then
                                if dispatch13 < 261 then
                                    dispatch13 = if i49 ~= "L" then 262 else 261
                                else
                                    v22 = if dispatch13 < 262 then -1 else 1
                                    dispatch13 = 263
                                end
                            elseif not (dispatch13 < 265) then
                                if not (dispatch13 < 266) then
                                    hands_4 = v30.hands
                                    v25 = {
                                        target = new(-v22 * 0.36, v14 - 0.62 + 0.07 * v23, v15 - 0.48 - 0.06 * v23),
                                        pole = new(v22, -0.55, 0.25),
                                        w = v12,
                                    }
                                    hands_4[i49] = v25
                                    break
                                end

                                v23 = 0
                                dispatch13 = 266
                            elseif dispatch13 < 264 then
                                dispatch13 = if i49 ~= "L" then 265 else 264
                            else
                                v23 = 1
                                dispatch13 = 266
                            end
                        end

                        if dispatchExit12 then
                            break
                        end
                    end

                    if not dispatchExit12 then end

                    dispatch = 268
                end
            elseif dispatch < 269 then
                chest_9 = bones.chest
                v18 = CFrame.fromEulerAnglesYXZ(3 * v12 * 0.017453292519943295, 0, 0)
                dispatch = if not chest_9 then 272 else 269
            elseif dispatch < 270 then
                v20 = v13[chest_9]
                dispatch = if v20 then 271 else 270
            else
                v20 = identity
                dispatch = 271
            end
        elseif dispatch < 274 then
            if dispatch < 272 then
                v13[chest_9] = v20 * v18
                dispatch = 272
            elseif dispatch < 273 then
                look.pitch = look.pitch + 0.03490658503988659 * v12
                yaw_2 = look.yaw
                v20 = 0.2792526803190927 * v12
                v16 = math.clamp((v5 - 0.35) / 0.5, 0, 1)
                v19 = v20
                    * math.sin(3.141592653589793 * (v16 * v16 * v16 * (v16 * (v16 * 6 - 15) + 10)))
                dispatch = if cur_2.side ~= "L" then 274 else 273
            else
                v20 = 1
                dispatch = 275
            end
        elseif dispatch < 275 then
            v20 = -1
            dispatch = 275
        else
            if not (dispatch < 276) then
                v2.pose.offset = offset
                return
            end

            look.yaw = yaw_2 + v19 * v20
            dispatch = 276
        end
    end
end

function u0:spring(a2, a3, a4, a5, a6)
    -- Line: 521
    -- types: self: table, a3: string, a4: number, a5: number?, a6: number?
    local sp = a2.sp or {}
    a2.sp = sp
    local v1 = a2.sp[a3]

    if not v1 then
        a2.sp[a3] = {x = 0, v = 0}
    end

    local v2 = self.dt or 0.016666666666666666
    local v3 = 6.283185307179586 * (a5 or 1.5)
    v1.v = v1.v
        + (v3 * v3 * (a4 - v1.x) - 2 * (a6 or 0.5) * v3 * v1.v) * v2
    v1.x = v1.x + v1.v * v2

    return v1.x
end

function u0:sleepy(a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 540; upvalues: identity (val), new (val)
    local hands, shoulder, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local bones = a2.bones
    local look = self.look
    local arms = a2.stance.arms
    local v12 = Vector3.new(0, 0, 0)
    local P = bones.head and bones.head.P or Vector3.new(0, 1.7999999523162842, 0)
    a5.dur0 = a5.dur0 or a7
    local v13 = 2.4 + (a5.dur0 - 3.4 - 2.4) * 0.6

    if self.isLocal then
        if not a5.wake and v13 + 1.5 < a6 then
            a5.asleepNow = true
            a5.dur = math.max(a5.dur, a6 + 3.5)
            a7 = a5.dur
        end
    elseif a5.netAsleep and not a5.wake and v13 + 1.5 < a6 then
        a5.asleepNow = true
        a5.dur = math.max(a5.dur, a6 + 3.5)
        a7 = a5.dur
    end

    local v14 = a6 - (a7 - 3.4)
    local v15 = v14 >= 0

    local function v16(a1, a2, a3, a4) -- Line: 559; upvalues: self (val), a5 (val)
        return self:spring(a5, a1, a2, a3, a4)
    end

    local v17 = math.clamp((a6 - 0.3) / 0.8, 0, 1)
    local v18 = v17 * v17 * v17 * (v17 * (v17 * 6 - 15) + 10)
    local v19 = math.clamp((a6 - 1.9) / 0.8000000000000003, 0, 1)
    local v20 = self:spring(a5, "yawn", v18 * (1 - v19 * v19 * v19 * (v19 * (v19 * 6 - 15) + 10)) * a8, 1.3, 0.55)

    if not v15 then
        v3 = math.clamp((a6 - 2.4) / (v13 - 2.4), 0, 1)
        v2 = v3 * v3 * v3 * (v3 * (v3 * 6 - 15) + 10)
    else
        v2 = 0
    end

    if not v15 then
        v18 = v13 - 0.5
        v17 = v13 + 1.5
        v4 = math.clamp((a6 - v18) / (v17 - v18), 0, 1)
        v3 = v4 * v4 * v4 * (v4 * (v4 * 6 - 15) + 10)
    else
        v3 = 0
    end

    v18 = (math.exp(-((a6 - (2.4 + (v13 - 2.4) * 0.45)) / 0.25) ^ 2))
        + math.exp(-((a6 - (2.4 + (v13 - 2.4) * 0.8)) / 0.22) ^ 2) * 0.8
    v13 = v3 * 0.08 * math.sin(self.t * 6.283185307179586 / 9.5)
    v19 = if not v15 then 0.9 else 4.5
    local v21 = if not v15 then 0.85 else 0.32
    v18 = self:spring(a5, "nod", (if not v15 then math.clamp(v2 ^ 1.3 - v18 * 0.45 * v2 + 0.1 * v3 + v13, 0, 1.15) else 0) * a8, v19, v21)
    v19 = if not v15 then 0.8 else 3.5
    v21 = if not v15 then 0.9 else 0.4
    v17 = self:spring(a5, "slump", v2 * a8, v19, v21)
    v4 = v15 and v14 < 0.22 and a8 or 0
    v13 = self:spring(a5, "startle", v4, 4, 0.42)

    if not v15 then
        v4 = 0
    else
        v21 = math.clamp((v14 - 1.1) / 0.19999999999999996, 0, 1)
        v19 = v21 * v21 * v21 * (v21 * (v21 * 6 - 15) + 10)
        v5 = math.clamp((v14 - 1.8) / 0.30000000000000004, 0, 1)
        v4 = v19 * (1 - v5 * v5 * v5 * (v5 * (v5 * 6 - 15) + 10)) or 0
    end

    if not v15 then
        v21 = 0
    else
        v6 = math.clamp((v14 - 1.7) / 0.5000000000000002, 0, 1)
        v5 = v6 * v6 * v6 * (v6 * (v6 * 6 - 15) + 10)
        v7 = math.clamp((v14 - 2.8) / 0.5, 0, 1)
        v21 = v5 * (1 - v7 * v7 * v7 * (v7 * (v7 * 6 - 15) + 10)) * a8 or 0
    end

    v19 = self:spring(a5, "rub", v21, 1.6, 0.6)
    local chest = bones.chest
    local v22 = CFrame.fromEulerAnglesYXZ((6 * v20 - 5 * v17 + 5 * v13) * 0.017453292519943295, 0, 0)

    if chest then
        v6 = a3[chest] or identity
        a3[chest] = v6 * v22
    end

    local spine2 = bones.spine2
    v22 = CFrame.fromEulerAnglesYXZ((2 * v20 - 3 * v17 + 2 * v13) * 0.017453292519943295, 0, 0)

    if spine2 then
        v6 = a3[spine2] or identity
        a3[spine2] = v6 * v22
    end

    local neck = bones.neck
    v22 = CFrame.fromEulerAnglesYXZ((9 * v20 - 20 * v18) * 0.017453292519943295, 0, 0)

    if neck then
        v6 = a3[neck] or identity
        a3[neck] = v6 * v22
    end

    local head = bones.head
    v22 = CFrame.fromEulerAnglesYXZ((7 * v20 - 12 * v18) * 0.017453292519943295, 0, a9 * 4 * v17 * 0.017453292519943295)

    if head then
        v6 = a3[head] or identity
        a3[head] = v6 * v22
    end

    local t_2 = self.t
    v16 = math.sin(t_2 * 6.283185307179586 / 4.6) * v3
    local chest_2 = bones.chest
    v22 = CFrame.fromEulerAnglesYXZ(3 * v16 * 0.017453292519943295, 0, 0)

    if chest_2 then
        v6 = a3[chest_2] or identity
        a3[chest_2] = v6 * v22
    end

    local spine2_2 = bones.spine2
    v22 = CFrame.fromEulerAnglesYXZ(1.5 * v16 * 0.017453292519943295, 0, 0)

    if spine2_2 then
        v6 = a3[spine2_2] or identity
        a3[spine2_2] = v6 * v22
    end

    v12 = v12 + new(0, 0.012 * v16, 0)
    v12 = v12
        + new(math.sin(t_2 * 6.283185307179586 / 3.1) * 0.03 * v17, 0.03 * v20 - 0.06 * v17 + 0.07 * v13, 0)
    v22 = nil
    v5 = nil

    for i, j in a2.arms, v22, v5 do
        if j.shoulder then
            shoulder = j.shoulder
            v8 = CFrame.fromEulerAnglesYXZ(0, 0, -(if i ~= "L" then -1 else 1) * (9 * v20 - 5 * v17 + 14 * v13) * 0.017453292519943295)

            if shoulder then
                v10 = a3[shoulder] or identity
                a3[shoulder] = v10 * v8
            end
        end
    end

    look.yaw = look.yaw
        + math.sin(v14 * 6.283185307179586 * 2.8) * 10 * 0.017453292519943295 * v4
    v4 = math.max(0, (math.sin(t_2 * 1.9))) ^ 10 * v2 * (1 - v3)
    v21 = math.max(0.9 * v20, 0.3 + 0.62 * v2 + 0.08 * v3 - 0.35 * v4)
    look.lids = math.max(look.lids or 0, if not v15 then v21 * a8 else 0)
    look.eyePitch = look.eyePitch + 0.17453292519943295 * v2 * a8

    if v15 and v14 > 0.15 and v14 < 1.1 then
        local eyeYaw = look.eyeYaw
        look.eyeYaw = eyeYaw
            + (if not (0 <= (math.sin(v14 * 8))) then -1 else 1) * 18 * 0.017453292519943295 * a8
    end

    if v15 and not a5.blinked and v14 > 1.15 then
        a5.blinked = true
        look.blink = "double"
    end

    v21 = {"L", "R"}
    v22 = nil
    v5 = nil

    for k, n in v21, v22, v5 do
        v4 = arms and arms[n]

        if v4 then
            v17 = if n ~= "L" then 1 else -1
            v3 = v4.l1 + v4.l2
            v14 = n == a5.side and v20 or 0
            v15 = v2 and v19 or 0
            v2 = math.max(v13, 0) * 0.75
            v1 = v14 + v15 + v2

            if v1 > 0.01 then
                v7 = new(math.cos(t_2 * 14) * 0.025, math.sin(t_2 * 14) * 0.025, 0)
                v7 = (P + new(v17 * 0.03, -0.1, -0.52)) * v14
                    + (P + new(v17 * 0.11, 0.13, -0.44) + v7) * v15
                    + (v4.thigh.P + new(v17 * v3 * 0.55, -v3 * 0.62, -0.2)) * v2
                v11 = (new(v17 * 0.5, -1, 0.3)) * (v14 + v15) + new(v17, -0.6, 0.4) * v2
                hands = a4.hands
                v9 = {
                    zeta = 0.5,
                    target = v7 / v1,
                    pole = v11 / v1,
                    w = math.min(v1, 1),
                    hz = if not (v2 > 0.2) then 1.8 else 3.2,
                }
                hands[n] = v9
            end
        end
    end

    if v13 > 0.05 then
        local feet

        for m, i5 in {"L", "R"} do
            feet = a4.feet
            v8 = {pitch = -0.13962634015954636 * v13}
            feet[i5] = v8
        end
    end

    return v12
end

function u0:fret(a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 645; upvalues: identity (val), new (val)
    local shoulder_3, v1, v2, v3, v4, v5, v6
    local u10 = self.dt or 0.016666666666666666
    local sp = a5.sp or {}
    a5.sp = sp

    local function sp_2(a1, a2, a3, a4) -- Line: 648; upvalues: a5 (val), u10 (val)
        local v1 = a5.sp[a1]

        if not v1 then
            a5.sp[a1] = {x = 0, v = 0}
        end

        local v2 = 6.283185307179586 * (a3 or 1.5)
        v1.v = v1.v
            + (v2 * v2 * (a2 - v1.x) - 2 * (a4 or 0.5) * v2 * v1.v) * u10
        v1.x = v1.x + v1.v * u10

        return v1.x
    end

    local bones = a2.bones
    local look = self.look
    local arms = a2.stance.arms
    local legs = a2.stance.legs
    local v7 = Vector3.new(0, 0, 0)
    local v8 = math.clamp((a6 - 0) / 0.5, 0, 1)
    local v9 = v8 * v8 * v8 * (v8 * (v8 * 6 - 15) + 10)
    local v10 = a7 - 0.9
    local v11 = math.clamp((a6 - v10) / (a7 - v10), 0, 1)
    local v12 = v9 * (1 - v11 * v11 * v11 * (v11 * (v11 * 6 - 15) + 10)) * a8
    local v13 = a5.lookEnd or a7
    v10 = math.clamp((a6 - 0.15) / 0.5499999999999999, 0, 1)
    local v14 = v10 * v10 * v10 * (v10 * (v10 * 6 - 15) + 10)
    local v15 = v13 - 1
    local v16 = v13 - 0.2
    local v17 = math.clamp((a6 - v15) / (v16 - v15), 0, 1)
    look.cam = v14 * (1 - v17 * v17 * v17 * (v17 * (v17 * 6 - 15) + 10)) * a8
    v9 = if not (1 <= a5.level) then 0 else 1
    v16 = math.clamp((a6 - 0.6) / 0.7999999999999999, 0, 1)
    v15 = v16 * v16 * v16 * (v16 * (v16 * 6 - 15) + 10)
    local v18 = math.clamp((a6 - 1.4) / 0.8000000000000003, 0, 1)
    v8 = sp_2("inhale", v15 * (1 - v18 * v18 * v18 * (v18 * (v18 * 6 - 15) + 10)) * v9, 1.5, 0.5)
    v17 = math.clamp((a6 - 1.4) / 0.8000000000000003, 0, 1)
    v16 = v17 * v17 * v17 * (v17 * (v17 * 6 - 15) + 10)
    local v19 = a7 - 1.2
    local v20 = a7 - 0.3
    local v21 = math.clamp((a6 - v19) / (v20 - v19), 0, 1)
    v14 = sp_2("out", v16 * (1 - v21 * v21 * v21 * (v21 * (v21 * 6 - 15) + 10)) * v9, 1.3, 0.55)
    local chest = bones.chest
    v11 = CFrame.fromEulerAnglesYXZ((8 * v8 - 5.5 * v14) * 0.017453292519943295 * a8, 0, 0)

    if chest then
        v16 = a3[chest] or identity
        a3[chest] = v16 * v11
    end

    local spine2 = bones.spine2
    v11 = CFrame.fromEulerAnglesYXZ((3 * v8 - 4 * v14) * 0.017453292519943295 * a8, 0, 0)

    if spine2 then
        v16 = a3[spine2] or identity
        a3[spine2] = v16 * v11
    end

    v7 = v7 + new(0, (0.045 * v8 - 0.05 * v14) * a8, 0)
    look.pitch = look.pitch + (5 * v8 - 4 * v14) * 0.017453292519943295 * a8
    local arms_2 = a2.arms
    v11 = nil
    v15 = nil
    local v22, v23, v24, v25, v26, v27, v28 = a9, a6, a3, a8, a7, self, a4

    for i, j in arms_2, v11, v15 do
        if j.shoulder then
            shoulder_3 = j.shoulder
            v20 = CFrame.fromEulerAnglesYXZ(0, 0, -(if i ~= "L" then -1 else 1) * (14 * v8 - 5 * v14) * v25 * 0.017453292519943295)

            if shoulder_3 then
                v1 = v24[shoulder_3] or identity
                v24[shoulder_3] = v1 * v20
            end
        end
    end

    local head = bones.head
    local fromEulerAnglesYXZ_3 = CFrame.fromEulerAnglesYXZ
    v19 = v22 * 7
    v14 = math.clamp((v23 - 1) / 0.8999999999999999, 0, 1)
    v11 = fromEulerAnglesYXZ_3(0, 0, v19 * sp_2("cock", v14 * v14 * v14 * (v14 * (v14 * 6 - 15) + 10) * v12, 1.6, 0.42) * 0.017453292519943295)

    if head then
        v16 = v24[head] or identity
        v24[head] = v16 * v11
    end

    if not a5.blinked and v23 > 0.75 then
        a5.blinked = true
        look.blink = "slow"
    end

    v8 = math.clamp((v23 - 0.95) / 1.05, 0, 1)
    v12 = math.sin(3.141592653589793 * v8) * v25 * v9
    look.eyePitch = look.eyePitch + 0.4188790204786391 * v12
    look.eyeYaw = look.eyeYaw
        + -v22 * 22 * 0.017453292519943295 * math.cos(3.141592653589793 * v8) * v12
    v9 = math.clamp((v23 - 2) / 0.6000000000000001, 0, 1)
    v11 = v9 * v9 * v9 * (v9 * (v9 * 6 - 15) + 10)
    v17 = v13 - 0.6
    v18 = v13 + 0.4
    v12 = math.clamp((v23 - v17) / (v18 - v17), 0, 1)
    v8 = v11 * (1 - v12 * v12 * v12 * (v12 * (v12 * 6 - 15) + 10)) * v25
    v13 = 0

    if a5.level == 3 then
        v11 = math.clamp((v23 - 1.8) / 0.30000000000000004, 0, 1)
        v10 = v11 * v11 * v11 * (v11 * (v11 * 6 - 15) + 10)
        v16 = math.clamp((v23 - 4.2) / 0.5999999999999996, 0, 1)
        v13 = v10 * (1 - v16 * v16 * v16 * (v16 * (v16 * 6 - 15) + 10))

        if not a5.blinked2 and v23 > 2.35 then
            a5.blinked2 = true
            look.blink = "double"
        end
    elseif a5.level == 2 and not a5.blinked2 and v26 * 0.62 < v23 then
        a5.blinked2 = true
        look.blink = "slow"
    end

    look.lids = (if a5.level ~= 2 then if a5.level ~= 0 then 0.45 else 0.38 else 0.55)
        * (0.7 + 0.45 * (v27.anger or 0))
        * v8
        * (1 - v13)
    v19 = if a5.level ~= 0 then 1.7 else 0.6
    v20 = if a5.level ~= 0 then 2.5 else 1.4
    v13 = math.clamp((v23 - v19) / (v20 - v19), 0, 1)
    v18 = v13 * v13 * v13 * (v13 * (v13 * 6 - 15) + 10)
    v21 = v26 - 1.1
    v1 = v26 - 0.25
    local v29 = math.clamp((v23 - v21) / (v1 - v21), 0, 1)
    v17 = if a5.level ~= 0 then 1 else 0.45
    v8 = sp_2("g", v18 * (1 - v29 * v29 * v29 * (v29 * (v29 * 6 - 15) + 10)) * v25 * v17)
    v10 = if a5.side ~= "L" then "L" else "R"
    v7 = v7 + new(0.12 * v22 * v8, -0.03 * v8, 0)
    local pelvis = bones.pelvis
    v15 = CFrame.fromEulerAnglesYXZ(0, 2 * v22 * v8 * 0.017453292519943295, 6 * v22 * v8 * 0.017453292519943295)

    if pelvis then
        v17 = v24[pelvis] or identity
        v24[pelvis] = v17 * v15
    end

    local chest_2 = bones.chest
    v15 = CFrame.fromEulerAnglesYXZ(0, 0, -3 * v22 * v8 * 0.017453292519943295)

    if chest_2 then
        v17 = v24[chest_2] or identity
        v24[chest_2] = v17 * v15
    end

    v11 = not (a5.level ~= 1) and v8 or 0

    if a5.level == 3 then
        local P, hands, shoulder, v30, v31
        v21 = math.clamp((v23 - 1.8) / 0.4999999999999998, 0, 1)
        v20 = v21 * v21 * v21 * (v21 * (v21 * 6 - 15) + 10)
        v29 = math.clamp((v23 - 4.2) / 0.5, 0, 1)
        v15 = math.max(sp_2("out3", v20 * (1 - v29 * v29 * v29 * (v29 * (v29 * 6 - 15) + 10)) * v25, 1.9), 0)
        v1 = math.clamp((v23 - 4.2) / 0.5, 0, 1)
        v21 = v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)
        v2 = math.clamp((v23 - 5) / 0.5999999999999996, 0, 1)
        v16 = math.max(sp_2("slap", v21 * (1 - v2 * v2 * v2 * (v2 * (v2 * 6 - 15) + 10)) * v25, 2.2), 0)
        v29 = math.clamp((v23 - 5) / 0.5999999999999996, 0, 1)
        v1 = v29 * v29 * v29 * (v29 * (v29 * 6 - 15) + 10)
        v3 = v26 - 1.1
        v4 = v26 - 0.25
        local v32 = math.clamp((v23 - v3) / (v4 - v3), 0, 1)
        v17 = math.max(sp_2("hips3", v1 * (1 - v32 * v32 * v32 * (v32 * (v32 * 6 - 15) + 10)) * v25), 0)
        v18 = {"L", "R"}
        v19 = nil
        v20 = nil

        for i6, i7 in v18, v19, v20 do
            v29 = arms and arms[i7]
            v2 = legs[i7]

            if v29 and v2 then
                v3 = if i7 ~= "L" then 1 else -1
                P = v29.thigh.P
                v32 = v29.l1 + v29.l2
                v5 = v15 + v16 + v17

                if v5 > 0.001 then
                    v30 = (P + new(v3 * v32 * 0.5, -v32 * 0.38, -v32 * 0.48)) * v15
                        + (v2.thigh.P + new(v3 * 0.42, -0.35, -0.12)) * v16
                        + (v2.thigh.P + new(v3 * 0.3, 0.42, 0.08)) * v17
                    v6 = new(v3, -0.9, 0.5) * v15 + new(v3 * 0.6, -0.2, 1) * v16
                        + new(v3, 0.1, 0.5) * v17
                    hands = v28.hands
                    v31 = {
                        hz = 1.9,
                        zeta = 0.5,
                        target = v30 / v5,
                        pole = v6 / v5,
                        w = math.min(v5, 1),
                    }
                    hands[i7] = v31
                end

                if v29.shoulder then
                    shoulder = v29.shoulder
                    v6 = CFrame.fromEulerAnglesYXZ(0, 0, -(if i7 ~= "L" then -1 else 1) * 9 * v15 * 0.017453292519943295)

                    if shoulder then
                        v31 = v24[shoulder] or identity
                        v24[shoulder] = v31 * v6
                    end
                end
            end
        end

        local head_2 = bones.head
        v19 = CFrame.fromEulerAnglesYXZ(0, 0, v22 * 6 * v15 * 0.017453292519943295)

        if head_2 then
            v21 = v24[head_2] or identity
            v24[head_2] = v21 * v19
        end

        local chest_3 = bones.chest
        v19 = CFrame.fromEulerAnglesYXZ(v17 * 3 * 0.017453292519943295, 0, 0)

        if chest_3 then
            v21 = v24[chest_3] or identity
            v24[chest_3] = v21 * v19
        end

        local yaw = look.yaw
        v1 = math.sin(v23 * 6.283185307179586 * 2.6) * 7 * 0.017453292519943295
        v17 = math.clamp((v23 - 2.4) / 0.30000000000000027, 0, 1)
        v21 = v1 * (v17 * v17 * v17 * (v17 * (v17 * 6 - 15) + 10))
        v16 = math.clamp((v23 - 3.6) / 0.3999999999999999, 0, 1)
        look.yaw = yaw + v21 * (1 - v16 * v16 * v16 * (v16 * (v16 * 6 - 15) + 10)) * v25
    elseif a5.level == 2 then
        v15 = 0
        v16 = 0
        v17 = 0
        v18 = {"L", "R"}
        v19 = nil
        v20 = nil

        for k, n in v18, v19, v20 do
            v29 = arms and arms[n]

            if v29 then
                v15 = v15 + v29.thigh.P.Y
                v16 = v16 + v29.thigh.P.Z
                v17 = v17 + 1
            end
        end

        if v17 == 2 then
            local hands_2, shoulder_2
            v15 = v15 / 2
            v16 = v16 / 2
            v18 = {"L", "R"}
            v19 = nil
            v20 = nil

            for m, i5 in v18, v19, v20 do
                v2 = arms[i5]
                v3 = if i5 ~= "L" then 0 else 1
                v4 = new(-(if i5 ~= "L" then 1 else -1) * 0.36, v15 - 0.62 + 0.07 * v3, v16 - 0.48 - 0.06 * v3)
                hands_2 = v28.hands
                v5 = {
                    hz = 1.9,
                    zeta = 0.5,
                    target = v4,
                    pole = new(v29, -0.55, 0.25),
                    w = math.clamp(v8, 0, 1),
                }
                hands_2[i5] = v5

                if v2.shoulder then
                    shoulder_2 = v2.shoulder
                    v5 = CFrame.fromEulerAnglesYXZ(0, -v29 * 5 * v8 * 0.017453292519943295, 0)

                    if shoulder_2 then
                        v6 = v24[shoulder_2] or identity
                        v24[shoulder_2] = v6 * v5
                    end
                end
            end
        end

        v16 = math.clamp((math.sin((v23 - 2.5) * 6.283185307179586 / 6.5 + 1.2) - -0.25) / 0.6, 0, 1)
        v17 = v16 * v16 * v16 * (v16 * (v16 * 6 - 15) + 10)
        v20 = math.max(0, (math.sin(6.283185307179586 * (2.4 + (v27.anger or 0)) * (v23 - 2.5))))
            * v17
        v1 = math.clamp((v23 - 2.6) / 0.3999999999999999, 0, 1)
        v19 = v20 * (v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10))
        v1 = v26 - 1.4
        v29 = v26 - 0.9
        v2 = math.clamp((v23 - v1) / (v29 - v1), 0, 1)
        v15 = v19 * (1 - v2 * v2 * v2 * (v2 * (v2 * 6 - 15) + 10)) * v25
        v28.feet[v10] = {pitch = 0.2792526803190927 * v15}
    end

    if v11 > 0.01 then
        local P_2, hands_3, v33
        v15 = {"L", "R"}
        v16 = nil
        v17 = nil

        for i8, i9 in v15, v16, v17 do
            v33 = legs[i9]

            if v33 and not v28.hands[i9] then
                hands_3 = v28.hands
                v21 = {hz = 1.9, zeta = 0.5}
                P_2 = v33.thigh.P
                v21.target = P_2 + new((if i9 ~= "L" then 1 else -1) * 0.3, 0.42, 0.08)
                v21.pole = new(if i9 ~= "L" then 1 else -1, 0.1, 0.5)
                v21.w = math.clamp(v11, 0, 1)
                hands_3[i9] = v21
            end
        end

        local chest_4 = bones.chest
        v16 = CFrame.fromEulerAnglesYXZ(3 * v11 * 0.017453292519943295, 0, 0)

        if chest_4 then
            v18 = v24[chest_4] or identity
            v24[chest_4] = v18 * v16
        end
    end

    if a5.level == 0 and a5.tap then
        local v34 = math.clamp((math.sin((v23 - 1) * 6.283185307179586 / 6 + 1.2) - -0.25) / 0.6, 0, 1)
        v11 = v34 * v34 * v34 * (v34 * (v34 * 6 - 15) + 10)
        v17 = math.max(0, (math.sin(6.283185307179586 * (2.4 + (v27.anger or 0)) * (v23 - 1))))
            * v11
        local v35 = math.clamp((v23 - 1) / 0.3999999999999999, 0, 1)
        v16 = v17 * (v35 * v35 * v35 * (v35 * (v35 * 6 - 15) + 10))
        v19 = v26 - 1.4
        v20 = v26 - 0.9
        local v36 = math.clamp((v23 - v19) / (v20 - v19), 0, 1)
        local v37 = v16 * (1 - v36 * v36 * v36 * (v36 * (v36 * 6 - 15) + 10)) * v25
        v28.feet[v10] = {pitch = 0.2792526803190927 * v37}

        return v7
    end

    if a5.level ~= 2 then
        v28.feet[v10] = {
            pitch = -0.20943951023931956 * v8,
            inward = 0.05 * v8,
            fwd = 0.08 * v8,
            lift = 0.02 * v8,
        }
    end

    return v7
end

function u0:tiredAct(a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 801; upvalues: new (val), identity (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
    local bones = a2.bones
    local look = self.look
    local arms = a2.stance.arms
    local legs = a2.stance.legs
    local v14 = Vector3.new(0, 0, 0)
    local v15 = self.breath or 0
    local v16 = if a5.side ~= "L" then "L" else "R"

    local function hipHand(a1, a2) -- Line: 809; upvalues: legs (val), a4 (val), new (upval)
        local v1 = legs[a1]

        if v1 and a2 > 0.01 then
            local hands = a4.hands
            local v2 = {}
            local P = v1.thigh.P
            local v3 = (if a1 ~= "L" then 1 else -1) * 0.3
            v2.target = P + new(v3, 0.42, 0.08)
            local v4 = if a1 ~= "L" then 1 else -1
            v2.pole = new(v4, 0.1, 0.5)
            v2.w = a2
            hands[a1] = v2
        end
    end

    if a5.name == "knees" then
        local P, feet, hands, v17
        v8 = math.clamp((a6 - 0) / 0.7, 0, 1)
        v7 = v8 * v8 * v8 * (v8 * (v8 * 6 - 15) + 10)
        v10 = a7 - 1.2
        v11 = a7 - 0.3
        v12 = math.clamp((a6 - v10) / (v11 - v10), 0, 1)
        v1 = self:spring(a5, "bend", v7 * (1 - v12 * v12 * v12 * (v12 * (v12 * 6 - 15) + 10)) * a8, 1.4, 0.7)
        v4 = math.clamp((math.sin((a6 - 1.5) * 6.283185307179586 / 3.4) - -0.3) / 0.6, 0, 1)
        v2 = v4 * v4 * v4 * (v4 * (v4 * 6 - 15) + 10)
        v5 = -0.3 * v1
        v6 = 0.24 * v1
        v14 = v14 + new(0, v5, v6)
        local pelvis = bones.pelvis
        v4 = CFrame.fromEulerAnglesYXZ(-16 * v1 * 0.017453292519943295, 0, 0)

        if pelvis then
            v6 = a3[pelvis] or identity
            a3[pelvis] = v6 * v4
        end

        local spine1 = bones.spine1
        v4 = CFrame.fromEulerAnglesYXZ((-10 + 1.5 * v15) * v1 * 0.017453292519943295, 0, 0)

        if spine1 then
            v6 = a3[spine1] or identity
            a3[spine1] = v6 * v4
        end

        local spine2 = bones.spine2
        v4 = CFrame.fromEulerAnglesYXZ((-10 + 2 * v15) * v1 * 0.017453292519943295, 0, 0)

        if spine2 then
            v6 = a3[spine2] or identity
            a3[spine2] = v6 * v4
        end

        local chest = bones.chest
        v4 = CFrame.fromEulerAnglesYXZ(-6 * v1 * 0.017453292519943295, 0, 0)

        if chest then
            v6 = a3[chest] or identity
            a3[chest] = v6 * v4
        end

        look.pitch = look.pitch + (-12 + 34 * v2) * 0.017453292519943295 * v1
        v3 = {"L", "R"}
        v4 = nil
        v5 = nil
        local v18, v19, v20, v21 = a7, a6, a8, a3

        for i, j in v3, v4, v5 do
            v2 = legs[j]

            if v2 then
                v8 = if j ~= "L" then 1 else -1
                hands = a4.hands
                v10 = {}
                P = v2.thigh.P
                v13 = v8 * 0.06
                v17 = -(v2.l1 or 1.2) * 0.7
                v10.target = P + new(v13, v17, -0.42)
                v10.pole = new(v8, 0.2, 0.5)
                v10.w = math.clamp(v1, 0, 1)
                hands[j] = v10
            end

            feet = a4.feet
            v9 = {inward = -0.04 * v1}
            feet[j] = v9
        end

        v7 = v18 - 1.3
        v8 = v18 - 0.1
        v9 = math.clamp((v19 - v7) / (v8 - v7), 0, 1)
        v1 = math.sin(3.141592653589793 * (v9 * v9 * v9 * (v9 * (v9 * 6 - 15) + 10)))
            * v20
        local chest_2 = bones.chest
        v4 = CFrame.fromEulerAnglesYXZ(6 * v1 * 0.017453292519943295, 0, 0)

        if chest_2 then
            v6 = v21[chest_2] or identity
            v21[chest_2] = v6 * v4
        end

        look.pitch = look.pitch + 0.10471975511965978 * v1

        return v14
    end

    if a5.name == "lean" then
        v8 = math.clamp((a6 - 0) / 0.8, 0, 1)
        v7 = v8 * v8 * v8 * (v8 * (v8 * 6 - 15) + 10)
        v10 = a7 - 1
        v11 = a7 - 0.1
        v12 = math.clamp((a6 - v10) / (v11 - v10), 0, 1)
        v1 = self:spring(a5, "e", v7 * (1 - v12 * v12 * v12 * (v12 * (v12 * 6 - 15) + 10)) * a8, 1.3, 0.6)
        v5 = math.clamp((a6 - 0.1) / 0.6, 0, 1)
        v4 = v5 * v5 * v5 * (v5 * (v5 * 6 - 15) + 10)
        v7 = a7 - 0.9
        v8 = a7 - 0.25
        v9 = math.clamp((a6 - v7) / (v8 - v7), 0, 1)
        v2 = v4 * (1 - v9 * v9 * v9 * (v9 * (v9 * 6 - 15) + 10)) * a8

        if not (a6 < 0.8) then
            v4 = 0
        else
            v8 = math.clamp((a6 - 0.1) / 0.6, 0, 1)
            v4 = math.sin(3.141592653589793 * (v8 * v8 * (3 - v8 * 2))) or 0
        end

        if not (a7 - 1 < a6) then
            v5 = 0
        else
            v9 = a7 - 0.9
            v10 = a7 - 0.25
            v11 = math.clamp((a6 - v9) / (v10 - v9), 0, 1)
            v5 = math.sin(3.141592653589793 * (v11 * v11 * (3 - v11 * 2))) or 0
        end

        v3 = v4 + v5
        a4.feet[v16] = {
            inward = -1.1 * v2,
            fwd = 0.18 * v2,
            lift = 0.14 * v3 * a8,
            pitch = -0.20943951023931956 * v2,
        }
        v5 = 0.26 * a9 * v1
        v6 = -0.14 * v1
        v14 = v14 + new(v5, v6, 0)
        local pelvis_2 = bones.pelvis
        v5 = CFrame.fromEulerAnglesYXZ(0, 4 * a9 * v1 * 0.017453292519943295, 8 * a9 * v1 * 0.017453292519943295)

        if pelvis_2 then
            v7 = a3[pelvis_2] or identity
            a3[pelvis_2] = v7 * v5
        end

        local spine2_2 = bones.spine2
        v5 = CFrame.fromEulerAnglesYXZ(0, 0, -3 * a9 * v1 * 0.017453292519943295)

        if spine2_2 then
            v7 = a3[spine2_2] or identity
            a3[spine2_2] = v7 * v5
        end

        local chest_3 = bones.chest
        v5 = CFrame.fromEulerAnglesYXZ(0, -4 * a9 * v1 * 0.017453292519943295, -5 * a9 * v1 * 0.017453292519943295)

        if chest_3 then
            v7 = a3[chest_3] or identity
            a3[chest_3] = v7 * v5
        end

        local head = bones.head
        v5 = CFrame.fromEulerAnglesYXZ(0, 0, 6 * a9 * v1 * 0.017453292519943295)

        if head then
            v7 = a3[head] or identity
            a3[head] = v7 * v5
        end

        hipHand(a5.side, (math.clamp(v1, 0, 1)))

        look.pitch = look.pitch + (10 + 3 * v15) * 0.017453292519943295 * v1
        local yaw = look.yaw
        v6 = -a9 * 14 * 0.017453292519943295 * v1
        v11 = a7 - 1.2
        v3 = math.clamp((a6 - 1.2) / (v11 - 1.2), 0, 1)
        look.yaw = yaw
            + v6
                * math.sin(3.141592653589793 * (v3 * v3 * v3 * (v3 * (v3 * 6 - 15) + 10)))

        return v14
    end

    if a5.name ~= "sidestretch" then
        if a5.name == "catch" then
            v8 = math.clamp((a6 - 0) / 0.8, 0, 1)
            v7 = v8 * v8 * v8 * (v8 * (v8 * 6 - 15) + 10)
            v10 = a7 - 0.9
            v11 = a7 - 0.1
            v12 = math.clamp((a6 - v10) / (v11 - v10), 0, 1)
            v1 = self:spring(a5, "e", v7 * (1 - v12 * v12 * v12 * (v12 * (v12 * 6 - 15) + 10)) * a8, 1.4, 0.7)

            hipHand("L", (math.clamp(v1, 0, 1)))
            hipHand("R", (math.clamp(v1, 0, 1)))

            v3 = math.sin((a6 - 0.8) * 6.283185307179586 / 4.2)
            v5 = math.clamp((a6 - 0.8) / 0.8, 0, 1)
            v2 = v3 * (v5 * v5 * v5 * (v5 * (v5 * 6 - 15) + 10))
            v4 = 0.06 * a9 * v2 * v1
            v14 = v14 + new(v4, 0, 0)
            local pelvis_3 = bones.pelvis
            v4 = CFrame.fromEulerAnglesYXZ(0, 0, 3 * a9 * v2 * v1 * 0.017453292519943295)

            if pelvis_3 then
                v6 = a3[pelvis_3] or identity
                a3[pelvis_3] = v6 * v4
            end

            local chest_5 = bones.chest
            v4 = CFrame.fromEulerAnglesYXZ((5 + 2 * v15) * v1 * 0.017453292519943295, 0, 0)

            if chest_5 then
                v6 = a3[chest_5] or identity
                a3[chest_5] = v6 * v4
            end

            local neck = bones.neck
            v4 = CFrame.fromEulerAnglesYXZ(6 * v1 * 0.017453292519943295, 0, 0)

            if neck then
                v6 = a3[neck] or identity
                a3[neck] = v6 * v4
            end

            look.pitch = look.pitch + (16 + 3 * v15) * 0.017453292519943295 * v1
            local side_2 = 0 < v2 * a9 and v16 or a5.side
            a4.feet[side_2] = {
                pitch = -0.17453292519943295 * math.abs(v2) * v1,
                inward = math.abs(v2) * 0.04 * v1,
                fwd = math.abs(v2) * 0.06 * v1,
            }
        end

        return v14
    end

    v8 = math.clamp((a6 - 0.2) / 1.1, 0, 1)
    v7 = v8 * v8 * v8 * (v8 * (v8 * 6 - 15) + 10)
    v10 = a7 - 1.3
    v11 = a7 - 0.3
    v12 = math.clamp((a6 - v10) / (v11 - v10), 0, 1)
    v1 = self:spring(a5, "e", v7 * (1 - v12 * v12 * v12 * (v12 * (v12 * 6 - 15) + 10)) * a8, 1.2, 0.7)
    v2 = 25 * v1 * 0.017453292519943295
    local spine1_2 = bones.spine1
    v4 = CFrame.fromEulerAnglesYXZ(0, 0, 7 * a9 * v1 * 0.017453292519943295)

    if spine1_2 then
        v6 = a3[spine1_2] or identity
        a3[spine1_2] = v6 * v4
    end

    local spine2_3 = bones.spine2
    v4 = CFrame.fromEulerAnglesYXZ(0, 0, 8 * a9 * v1 * 0.017453292519943295)

    if spine2_3 then
        v6 = a3[spine2_3] or identity
        a3[spine2_3] = v6 * v4
    end

    local chest_4 = bones.chest
    v4 = CFrame.fromEulerAnglesYXZ((2 + v15) * v1 * 0.017453292519943295, 0, 10 * a9 * v1 * 0.017453292519943295)

    if chest_4 then
        v6 = a3[chest_4] or identity
        a3[chest_4] = v6 * v4
    end

    v4 = 0.1 * a9 * v1
    v14 = v14 + new(v4, 0, 0)
    v3 = arms and arms[a5.side]
    v4 = legs[a5.side]

    if v3 and v4 then
        v5 = v3.l1 + v3.l2
        local P_2 = v3.thigh.P
        v9 = -a9 * 0.12
        v10 = v5 * 0.95
        v7 = P_2 + new(v9, v10, -0.12)
        local Y = v4.thigh.P.Y
        v8 = new(0, Y, 0)
        v9 = v8 + (CFrame.Angles(0, 0, a9 * v2)) * (v7 - v8)
        v11 = a9 * 0.1
        v12 = v5 * 0.3
        local v22 = -v5 * 0.5
        v8 = P_2 + new(v11, v12, v22)
        v6 = math.clamp((a6 - 0.1) / 0.7000000000000001, 0, 1)
        v11 = v6 * v6 * v6 * (v6 * (v6 * 6 - 15) + 10)
        v13 = a7 - 0.5
        v5 = math.clamp((a6 - v13) / (a7 - v13), 0, 1)
        v7 = v11 * (1 - v5 * v5 * v5 * (v5 * (v5 * 6 - 15) + 10)) * a8
        local hands_2 = a4.hands
        local side = a5.side
        v12 = {}
        local v23 = math.clamp((a6 - 0.4) / 0.9, 0, 1)
        v12.target = v8:Lerp(v9, v23 * v23 * v23 * (v23 * (v23 * 6 - 15) + 10))
        v12.pole = new(a9, 0.4, 0.3)
        v12.w = v7
        hands_2[side] = v12
    end

    hipHand(v16, (math.clamp(v1, 0, 1)))

    look.pitch = look.pitch + 0.10471975511965978 * v1
    look.yaw = look.yaw + a9 * 8 * 0.017453292519943295 * v1

    return v14
end

function u0.applyLimbs(a1, a2, a3, a4, a5) -- Line: 897; upvalues: new (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local wish = a1.wish

    if not wish then
        return
    end

    local offset = a2.pose.offset
    local v12 = a2.space:cf(a2.root.CFrame)
    local params = a2.stance.params
    local arms = a2.stance.arms

    for i, j in a1.hands do
        if not wish.hands[i] then
            v3 = (j.w or 0) - 4 * a5
            j.w = math.max(v3, 0)
        end
    end

    local v13 = nil
    local v14 = nil

    for k, n in wish.hands, v13, v14 do
        v2 = arms and arms[k]

        if v2 then
            if not v15[k] or not (0.01 < v15[k].weight) then
                v3 = v16.hands[k]

                if not v3 or (v3.w or 0) <= 0.001 then
                    v3 = {v = Vector3.new(0, 0, 0), w = 0, p = n.target}
                    v16.hands[k] = v3
                end

                v4 = 6.283185307179586 * (n.hz or 1.5)
                v3.v = v3.v
                    + (v4 * v4 * (n.target - v3.p)
                        - 2 * (n.zeta or 0.8) * v4 * v3.v)
                        * v9
                v3.p = v3.p + v3.v * v9
                v3.w = n.w
                v4 = v3.p + offset
                v5 = v2.thigh.P + offset
                v6 = v4 - v5

                if 0.001 < v6.Magnitude and params then
                    v7 = v6.Magnitude + 0.35
                    v8 = v1.space:raycast(v12:PointToWorldSpace(v5), v12:VectorToWorldSpace(v6.Unit * v7), params)

                    if v8 then
                        v4 = v5 + v6.Unit * math.max(v8.Distance - 0.4, 0.3)
                    end
                end

                if 0.01 < v3.w then
                    v7 = {weight = v3.w, target = v4, pole = n.pole}
                    v15[k] = v7
                end
            end
        end
    end

    v13 = nil
    v14 = nil

    for m, i5 in wish.feet, v13, v14 do
        v11 = a3[m]

        if v11 and v11.pos then
            v10 = if m ~= "L" then 1 else -1
            v11.pitch = (v11.pitch or 0) + (i5.pitch or 0)
            v11.pos = v11.pos + new(-v10 * (i5.inward or 0), 0, -(i5.fwd or 0))
            v11.lift = (v11.lift or 0) + (i5.lift or 0)
        end
    end
end

return u0