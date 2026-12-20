-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.AvatarSpin.CalloutLayout
-- Decompile time: 56.85 ms

require(script.Parent.ViewportProjection)

local u5 = {16, 44, 72}

local function rectOverlapArea(a1, a2, a3) -- Line: 73; types: a3: number
    return (math.max(0, (math.min(a1.x + a1.width + a3, a2.x + a2.width + a3)) - (math.max(a1.x - a3, a2.x - a3))))
        * math.max(0, (math.min(a1.y + a1.height + a3, a2.y + a2.height + a3)) - (math.max(a1.y - a3, a2.y - a3)))
end

local function pointInRect(a1, a2, a3, a4) -- Line: 79; types: a1: number, a2: number, a4: number
    local v1 = false

    if a3.x - a4 <= a1 then
        v1 = false

        if a1 <= a3.x + a3.width + a4 then
            v1 = false

            if a3.y - a4 <= a2 then
                v1 = a2 <= a3.y + a3.height + a4
            end
        end
    end

    return v1
end

local function clipEdge(a1, a2, a3, a4) -- Line: 88; types: a1: number, a2: number, a3: number, a4: number
    if a1 == 0 then
        return a2 > 0, a3, a4
    end

    local v1 = a2 / a1

    if not (a1 < 0) then
        a4 = math.min(a4, v1)
    else
        a3 = math.max(a3, v1)
    end

    return a3 < a4, a3, a4
end

local function segmentCrossesRect(a1, a2, a3, a4, a5)
    -- Line: 101
    -- types: a1: number, a2: number, a3: number, a4: number
    local v1, v2, v3, v4
    local v5 = a3 - a1
    local v6 = a4 - a2
    local v7 = -v5
    local v8 = a1 - a5.x
    local v9 = 0
    local v10 = 1

    if v7 ~= 0 then
        v1 = v8 / v7

        if not (v7 < 0) then
            v10 = math.min(v10, v1)
        else
            v9 = math.max(v9, v1)
        end

        v4 = v9 < v10
    else
        v4 = v8 > 0
    end

    local v11 = v9
    local v12 = v10

    if v4 then
        v10 = a5.x + a5.width - a1
        v1 = v11
        v2 = v12

        if v5 ~= 0 then
            v3 = v10 / v5

            if not (v5 < 0) then
                v2 = math.min(v2, v3)
            else
                v1 = math.max(v1, v3)
            end

            v7 = v1 < v2
        else
            v7 = v10 > 0
        end

        v4 = v7
        v11 = v1
        v12 = v2
    end

    if v4 then
        v10 = -v6
        v1 = a2 - a5.y
        v2 = v11
        v3 = v12

        if v10 ~= 0 then
            local v13 = v1 / v10

            if not (v10 < 0) then
                v3 = math.min(v3, v13)
            else
                v2 = math.max(v2, v13)
            end

            v7 = v2 < v3
        else
            v7 = v1 > 0
        end

        v4 = v7
        v11 = v2
        v12 = v3
    end

    if v4 then
        v7 = a5.y + a5.height - a2
        v8 = v11
        v9 = v12

        if v6 == 0 then
            return v7 > 0
        end

        v10 = v7 / v6

        if not (v6 < 0) then
            v9 = math.min(v9, v10)
        else
            v8 = math.max(v8, v10)
        end

        v4 = v8 < v9
    end

    return v4
end

local function orientation(a1, a2, a3, a4, a5, a6)
    -- Line: 116
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: number
    local v1 = (a3 - a1) * (a6 - a2) - (a4 - a2) * (a5 - a1)

    if v1 > 0 then
        return 1
    end

    if v1 < 0 then
        return -1
    end

    return 0
end

local function segmentsCross(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 121
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: number, a7: number, a8: number
    local v1 = false
    local v2 = (a3 - a1) * (a6 - a2) - (a4 - a2) * (a5 - a1)
    local v3 = if not (v2 > 0) then if not (v2 < 0) then 0 else -1 else 1
    local v4 = (a3 - a1) * (a8 - a2) - (a4 - a2) * (a7 - a1)

    if v3 * (if not (v4 > 0) then if not (v4 < 0) then 0 else -1 else 1) < 0 then
        v2 = (a7 - a5) * (a2 - a6) - (a8 - a6) * (a1 - a5)
        v3 = if not (v2 > 0) then if not (v2 < 0) then 0 else -1 else 1
        v4 = (a7 - a5) * (a4 - a6) - (a8 - a6) * (a3 - a5)
        v1 = v3 * (if not (v4 > 0) then if not (v4 < 0) then 0 else -1 else 1) < 0
    end

    return v1
end

local function optionsFor(a1, a2, a3, a4, a5)
    -- Line: 135
    -- upvalues: u5 (val)
    -- types: a1: table, a2: number, a3: number, a4: number, a5: number
    local v1, v2, v3, v4, v5
    local v6 = {}
    local v7 = nil
    local v8 = nil
    local v9, v10, v11, v12, v13 = a4, a1, a3, a5, a2

    for i, j in u5, v7, v8 do
        v1 = {-1, 1}
        v2 = nil
        v3 = nil

        for k, n in v1, v2, v3 do
            v4 = if not (n > 0) then v10.x - j - v13 else v10.x + j
            v5 = if not (n > 0) then v10.x - j * 0.4 - v13 else v10.x + j * 0.4

            table.insert(
                v6,
                {
                    key = ("s%*%*"):format(n, j),
                    directionX = n,
                    x = v4,
                    y = v10.y - v11 / 2,
                }
            )

            table.insert(
                v6,
                {
                    key = ("u%*%*"):format(n, j),
                    directionX = n,
                    x = v5,
                    y = v10.y - v11 - j * 0.7,
                }
            )

            table.insert(
                v6,
                {
                    key = ("d%*%*"):format(n, j),
                    directionX = n,
                    x = v5,
                    y = v10.y + j * 0.7,
                }
            )
        end
    end

    table.insert(
        v6,
        {key = "gl", directionX = -1, x = v9, y = v10.y - v11 / 2}
    )

    table.insert(
        v6,
        {key = "gr", directionX = 1, x = v12, y = v10.y - v11 / 2}
    )

    return v6
end

return {
    findProblems = function(a1, a2)
        -- Line: 172
        -- upvalues: rectOverlapArea (val), segmentsCross (val), segmentCrossesRect (val)
        -- types: a1: table, a2: table
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, x, x_2, y, y_2
        local v10 = {}

        for i, j in a2 do
            v10[j.id] = j
        end

        local v11 = {}
        local v12 = nil
        local v13 = nil
        local v14, v15 = a1, a2

        for k, n in a1, v12, v13 do
            v9 = v10[n.id]
            x_2 = if not v9 then n.anchorX else v9.x
            y_2 = if not v9 then n.anchorY else v9.y
            v3 = {
                anchorX = x_2,
                anchorY = y_2,
                attachX = math.clamp(x_2, n.x, n.x + n.width),
                attachY = math.clamp(y_2, n.y, n.y + n.height),
            }
            v11[k] = v3
        end

        local v16 = {}
        v13 = nil
        local v17 = nil

        for m, i5 in v14, v13, v17 do
            v1 = v11[m]
            v3 = nil
            v4 = nil

            for i6, i7 in v15, v3, v4 do
                v7 = if i7.id ~= i5.id then 4 else 6
                x = i7.x
                y = i7.y
                v8 = false

                if i5.x - v7 <= x then
                    v8 = false

                    if x <= i5.x + i5.width + v7 then
                        v8 = false

                        if i5.y - v7 <= y then
                            v8 = y <= i5.y + i5.height + v7
                        end
                    end
                end

                if v8 then
                    table.insert(v16, "coversPin")
                end
            end

            v4 = m + 1
            v2 = #v14

            for i8 = v4, v2 do
                v5 = v14[i8]
                v6 = v11[i8]

                if 0 < (rectOverlapArea(i5, v5, 0)) then
                    table.insert(v16, "overlap")
                end

                if segmentsCross(v1.anchorX, v1.anchorY, v1.attachX, v1.attachY, v6.anchorX, v6.anchorY, v6.attachX, v6.attachY) then
                    table.insert(v16, "leadersCross")
                end

                if segmentCrossesRect(v1.anchorX, v1.anchorY, v1.attachX, v1.attachY, v5)
                    or segmentCrossesRect(v6.anchorX, v6.anchorY, v6.attachX, v6.attachY, i5) then
                    table.insert(v16, "leaderThroughCard")
                end
            end
        end

        return v16
    end,
    layout = function(a1, a2)
        -- Line: 237
        -- upvalues: optionsFor (val), rectOverlapArea (val), segmentsCross (val), segmentCrossesRect (val)
        -- types: a1: table, a2: table
        local v1, v2, v3, v4
        local u168 = table.clone(a1)

        table.sort(
            u168,
            function(a1, a2_2) -- Line: 239; upvalues: a2 (val)
                local v1 = a1.id == a2.focusId

                if v1 ~= (a2_2.id == a2.focusId) then
                    return v1
                end

                if a1.score ~= a2_2.score then
                    return a2_2.score < a1.score
                end

                return a1.id < a2_2.id
            end
        )

        local v5 = {}

        while true do
            if not (a2.maxCount < #u168) then
                break
            end

            table.insert(v5, 1, (table.remove(u168)))
        end

        local X = a2.cardSize.X
        local Y = a2.cardSize.Y
        local margin = a2.margin
        local u31 = a2.viewportSize.X - a2.margin - X
        local top = a2.top
        local u37 = a2.viewportSize.Y - a2.bottom - Y
        local u40 = a2.viewportSize.X / 2
        local pins = a2.pins

        if not pins then
            pins = {}
        end

        local function place(a1, a2_2, a3)
            -- Line: 265
            -- upvalues: optionsFor (upval), X (val), Y (val), margin (val), u31 (val), top (val), u37 (val)
            -- upvalues: rectOverlapArea (upval), a2 (val), segmentsCross (upval), segmentCrossesRect (upval)
            -- upvalues: pins (val), u40 (val)
            -- types: a1: table, a2_2: table, a3: string?
            local anchorX, anchorY, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, x_4, x_6, y_4, y_6
            local v11 = nil
            local v12, v13, v14 = a3, a1, a2_2

            for i, j in optionsFor(a1, X, Y, margin, u31) do
                if not v12 then
                    v10 = math.clamp(j.x, margin, (math.max(margin, u31)))
                    v1 = math.clamp(j.y, top, (math.max(top, u37)))
                    v2 = {x = v10, y = v1, width = X, height = Y}
                    v3 = math.clamp(v13.x, v10, v10 + X)
                    v4 = math.clamp(v13.y, v1, v1 + Y)
                    v5 = (math.abs(v10 - j.x)) + math.abs(v1 - j.y)
                    x_4 = v13.x
                    y_4 = v13.y
                    v6 = false

                    if v2.x - 6 <= x_4 then
                        v6 = false

                        if x_4 <= v2.x + v2.width + 6 then
                            v6 = false

                            if v2.y - 6 <= y_4 then
                                v6 = y_4 <= v2.y + v2.height + 6
                            end
                        end
                    end

                    if v6 then
                        v5 = v5 + 5000
                    end

                    v6 = math.sign(v10 + X / 2 - v13.x)
                    v7 = nil
                    v8 = nil

                    for k, n in v14, v7, v8 do
                        v5 = v5 + rectOverlapArea(v2, n, a2.gap) * 2400 / (X * Y)

                        if 0 < (rectOverlapArea(v2, n, 0)) then
                            v5 = v5 + 1000
                        end

                        if segmentsCross(v13.x, v13.y, v3, v4, n.anchorX, n.anchorY, n.attachX, n.attachY) then
                            v5 = v5 + 1000
                        end

                        anchorX = n.anchorX
                        anchorY = n.anchorY
                        v9 = false

                        if v2.x - 4 <= anchorX then
                            v9 = false

                            if anchorX <= v2.x + v2.width + 4 then
                                v9 = false

                                if v2.y - 4 <= anchorY then
                                    v9 = anchorY <= v2.y + v2.height + 4
                                end
                            end
                        end

                        if v9 then
                            v5 = v5 + 1000
                        end

                        if segmentCrossesRect(v13.x, v13.y, v3, v4, n)
                            or segmentCrossesRect(n.anchorX, n.anchorY, n.attachX, n.attachY, v2) then
                            v5 = v5 + 1000
                        end

                        if v6 == math.sign(n.x + X / 2 - n.anchorX)
                            and (v13.y - n.anchorY) * (v1 - n.y) < 0 then
                            v5 = v5 + 120
                        end
                    end

                    v7 = nil
                    v8 = nil

                    for m, i5 in pins, v7, v8 do
                        if i5.id ~= v13.id then
                            x_6 = i5.x
                            y_6 = i5.y
                            v9 = false

                            if v2.x - 4 <= x_6 then
                                v9 = false

                                if x_6 <= v2.x + v2.width + 4 then
                                    v9 = false

                                    if v2.y - 4 <= y_6 then
                                        v9 = y_6 <= v2.y + v2.height + 4
                                    end
                                end
                            end

                            if v9 then
                                v5 = v5 + 1000
                            end
                        end
                    end

                    if a2.avatarRect then
                        v5 = v5 + rectOverlapArea(v2, a2.avatarRect, 0) * 200 / (X * Y)
                    end

                    v5 = v5
                        + math.sqrt((v3 - v13.x) ^ 2 + (v4 - v13.y) ^ 2) * 0.5

                    if j.directionX * (v13.x - u40) < -8 then
                        v5 = v5 + 22
                    end

                    if a2.previousKeys and a2.previousKeys[v13.id] == j.key then
                        v5 = v5 - 30
                    end

                    if v11 == nil or v5 < v11.cost then
                        v11 = {
                            id = v13.id,
                            x = v10,
                            y = v1,
                            width = X,
                            height = Y,
                            anchorX = v13.x,
                            anchorY = v13.y,
                            attachX = v3,
                            attachY = v4,
                            key = j.key,
                            cost = v5,
                        }
                    end
                elseif j.key == v12 then
                    v10 = math.clamp(j.x, margin, (math.max(margin, u31)))
                    v1 = math.clamp(j.y, top, (math.max(top, u37)))
                    v2 = {x = v10, y = v1, width = X, height = Y}
                    v3 = math.clamp(v13.x, v10, v10 + X)
                    v4 = math.clamp(v13.y, v1, v1 + Y)
                    v5 = (math.abs(v10 - j.x)) + math.abs(v1 - j.y)
                    x_4 = v13.x
                    y_4 = v13.y
                    v6 = false

                    if v2.x - 6 <= x_4 then
                        v6 = false

                        if x_4 <= v2.x + v2.width + 6 then
                            v6 = false

                            if v2.y - 6 <= y_4 then
                                v6 = y_4 <= v2.y + v2.height + 6
                            end
                        end
                    end

                    if v6 then
                        v5 = v5 + 5000
                    end

                    v6 = math.sign(v10 + X / 2 - v13.x)
                    v7 = nil
                    v8 = nil

                    for i6, i7 in v14, v7, v8 do
                        v5 = v5 + rectOverlapArea(v2, i7, a2.gap) * 2400 / (X * Y)

                        if 0 < (rectOverlapArea(v2, i7, 0)) then
                            v5 = v5 + 1000
                        end

                        if segmentsCross(v13.x, v13.y, v3, v4, i7.anchorX, i7.anchorY, i7.attachX, i7.attachY) then
                            v5 = v5 + 1000
                        end

                        anchorX = i7.anchorX
                        anchorY = i7.anchorY
                        v9 = false

                        if v2.x - 4 <= anchorX then
                            v9 = false

                            if anchorX <= v2.x + v2.width + 4 then
                                v9 = false

                                if v2.y - 4 <= anchorY then
                                    v9 = anchorY <= v2.y + v2.height + 4
                                end
                            end
                        end

                        if v9 then
                            v5 = v5 + 1000
                        end

                        if segmentCrossesRect(v13.x, v13.y, v3, v4, i7)
                            or segmentCrossesRect(i7.anchorX, i7.anchorY, i7.attachX, i7.attachY, v2) then
                            v5 = v5 + 1000
                        end

                        if v6 == math.sign(i7.x + X / 2 - i7.anchorX)
                            and (v13.y - i7.anchorY) * (v1 - i7.y) < 0 then
                            v5 = v5 + 120
                        end
                    end

                    v7 = nil
                    v8 = nil

                    for i8, i9 in pins, v7, v8 do
                        if i9.id ~= v13.id then
                            x_6 = i9.x
                            y_6 = i9.y
                            v9 = false

                            if v2.x - 4 <= x_6 then
                                v9 = false

                                if x_6 <= v2.x + v2.width + 4 then
                                    v9 = false

                                    if v2.y - 4 <= y_6 then
                                        v9 = y_6 <= v2.y + v2.height + 4
                                    end
                                end
                            end

                            if v9 then
                                v5 = v5 + 1000
                            end
                        end
                    end

                    if a2.avatarRect then
                        v5 = v5 + rectOverlapArea(v2, a2.avatarRect, 0) * 200 / (X * Y)
                    end

                    v5 = v5
                        + math.sqrt((v3 - v13.x) ^ 2 + (v4 - v13.y) ^ 2) * 0.5

                    if j.directionX * (v13.x - u40) < -8 then
                        v5 = v5 + 22
                    end

                    if a2.previousKeys and a2.previousKeys[v13.id] == j.key then
                        v5 = v5 - 30
                    end

                    if v11 == nil or v5 < v11.cost then
                        v11 = {
                            id = v13.id,
                            x = v10,
                            y = v1,
                            width = X,
                            height = Y,
                            anchorX = v13.x,
                            anchorY = v13.y,
                            attachX = v3,
                            attachY = v4,
                            key = j.key,
                            cost = v5,
                        }
                    end
                end
            end

            return v11
        end

        local u180 = {}

        for i, j in u168 do
            table.insert(u180, (place(j, u180)))
        end

        local function othersOf(a1) -- Line: 357; upvalues: u180 (val); types: a1: number
            local v1 = {}

            for i, j in u180 do
                if i ~= a1 then
                    table.insert(v1, j)
                end
            end

            return v1
        end

        local function refine() -- Line: 367; upvalues: u180 (val), place (val), u168 (val)
            local v1, v2, v3, v4, v5

            for i = 1, 2 do
                v1 = #u180

                for j = 1, v1 do
                    v4 = u168[j]
                    v5 = {}

                    for k, n in u180 do
                        if k ~= j then
                            table.insert(v5, n)
                        end
                    end

                    u180[j] = (place(v4, v5))
                end
            end

            local v6 = #u180

            for m = 1, v6 do
                v2 = u168[m]
                v3 = {}

                for i5, i6 in u180 do
                    if i5 ~= m then
                        table.insert(v3, i6)
                    end
                end

                u180[m] = (place(v2, v3, u180[m].key))
            end
        end

        refine()

        local function isCoveredByFocus(a1) -- Line: 382; upvalues: u180 (val), a2 (val)
            local anchorX, anchorY, v1
            local v2 = nil
            local v3 = nil
            local v4 = a1

            for i, j in u180, v2, v3 do
                if j.id == a2.focusId and j ~= v4 then
                    anchorX = v4.anchorX
                    anchorY = v4.anchorY
                    v1 = false

                    if j.x - 4 <= anchorX then
                        v1 = false

                        if anchorX <= j.x + j.width + 4 then
                            v1 = false

                            if j.y - 4 <= anchorY then
                                v1 = anchorY <= j.y + j.height + 4
                            end
                        end
                    end

                    if v1 then
                        return true
                    end
                end
            end

            return false
        end

        while true do
            v1 = nil
            v3 = nil
            v4 = nil

            for k, n in u180, v3, v4 do
                if n.id ~= a2.focusId then
                    if 520 < n.cost or isCoveredByFocus(n) then
                        if v1 == nil or u168[k].score <= u168[v1].score then
                            v1 = k
                        end
                    end
                end
            end

            if v1 == nil then
                break
            end

            table.remove(u168, v1)
            table.remove(u180, v1)

            v2 = table.remove(v5, 1)

            if v2 then
                table.insert(u168, v2)
                table.insert(u180, (place(v2, u180)))
            end

            refine()
        end

        v1 = {}

        for m, i5 in u180 do
            table.insert(
                v1,
                {
                    id = i5.id,
                    x = i5.x,
                    y = i5.y,
                    width = i5.width,
                    height = i5.height,
                    anchorX = i5.anchorX,
                    anchorY = i5.anchorY,
                    attachX = i5.attachX,
                    attachY = i5.attachY,
                    key = i5.key,
                }
            )
        end

        return v1
    end,
}