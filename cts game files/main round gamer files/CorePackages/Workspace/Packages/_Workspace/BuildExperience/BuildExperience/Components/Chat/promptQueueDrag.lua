-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.promptQueueDrag
-- Decompile time: 7.48 ms

local u0 = {}

function u0.computeRowTops(a1, a2) -- Line: 28; types: a1: table, a2: number
    local v1 = {}
    local v2 = 0

    for i, j in a1 do
        v1[i] = v2
        v2 = v2 + (j + a2)
    end

    return v1
end

function u0.computeTotalHeight(a1, a2) -- Line: 39; types: a1: table, a2: number
    local v1 = 0

    for i, j in a1 do
        v1 = v1 + j
    end

    return v1 + a2 * math.max(0, #a1 - 1)
end

function u0.computeDragTargetIndex(a1, a2, a3, a4, a5)
    -- Line: 51
    -- types: a1: table, a2: table, a3: number, a4: number, a5: number?
    local v1 = #a2

    if not (a3 < 1) and not (v1 < a3) then
        local v2 = a4 + a2[a3] / 2
        local v3 = a3

        for i = a3 - 1, 1, -1 do
            if not (v2 <= a1[i] + a2[i] / 2) then
                break
            end

            v3 = i
        end

        if v3 == a3 then
            for j = a3 + 1, v1 do
                if not (a1[j] + a2[j] / 2 <= v2) then
                    break
                end

                v3 = j
            end
        end

        return (math.max(v3, (math.min(a5 or 1, a3))))
    end

    return a3
end

function u0.computeDragLayout(a1, a2, a3, a4, a5)
    -- Line: 85
    -- types: a1: table, a2: number, a3: number, a4: number, a5: number
    local v1 = {}
    local v2 = #a1

    for i = 1, v2 do
        if i ~= a3 then
            table.insert(v1, i)
        end
    end

    table.insert(v1, math.clamp(a4, 1, #v1 + 1), a3)

    v2 = {}
    local v3 = 0

    for j, k in v1 do
        v2[k] = v3
        v3 = v3 + (a1[k] + a2)
    end

    v2[a3] = a5

    return v2
end

local function computeDraggedTop(a1, a2) -- Line: 109; upvalues: u0 (val); types: a1: table, a2: number
    return (math.clamp(a1.startTop + (a2 - a1.startPointerY), 0, (math.max(0, (u0.computeTotalHeight(a1.heights, a1.gap)) - a1.heights[a1.draggedIndex]))))
end

function u0.startDrag(a1, a2, a3, a4, a5, a6)
    -- Line: 117
    -- upvalues: u0 (val)
    -- types: a1: table, a2: table, a3: number, a4: string, a5: number, a6: number?
    local v1 = table.find(a1, a4)
    local v2 = a6 or 1

    if v1 ~= nil and not (v1 < v2) and #a1 == #a2 then
        local v3 = u0.computeRowTops(a2, a3)[v1]
        return {
            ids = table.clone(a1),
            heights = table.clone(a2),
            gap = a3,
            draggedIndex = v1,
            minIndex = v2,
            startTop = v3,
            startPointerY = a5,
            draggedTop = v3,
            targetIndex = v1,
        }
    end

    return nil
end

function u0.moveDrag(a1, a2) -- Line: 145; upvalues: u0 (val); types: a1: table, a2: number
    local v1 = table.clone(a1)
    local v2 = a1.heights[a1.draggedIndex]
    local v3 = math.max(0, (u0.computeTotalHeight(a1.heights, a1.gap)) - v2)
    v1.draggedTop = math.clamp(a1.startTop + (a2 - a1.startPointerY), 0, v3)
    v1.targetIndex = u0.computeDragTargetIndex(u0.computeRowTops(a1.heights, a1.gap), a1.heights, a1.draggedIndex, v1.draggedTop, a1.minIndex)

    return v1
end

function u0.matchesList(a1, a2) -- Line: 159; types: a1: table, a2: table
    if #a2 ~= #a1.ids then
        return false
    end

    for i, j in a2 do
        if a1.ids[i] ~= j then
            return false
        end
    end

    return true
end

function u0.finishDrag(a1, a2) -- Line: 173; upvalues: u0 (val); types: a1: table, a2: table
    if u0.matchesList(a1, a2) and a1.targetIndex ~= a1.draggedIndex then
        return a1.ids[a1.draggedIndex], a1.targetIndex
    end

    return nil, nil
end

function u0.isOutsideList(a1, a2, a3, a4) -- Line: 182; types: a1: number, a2: number, a3: number, a4: number
    if a3 <= 0 then
        return false
    end

    local v1 = true

    if not (a1 < a2 - a4) then
        v1 = a2 + a3 + a4 < a1
    end

    return v1
end

return u0