-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Lists.VirtualizeUtils
-- Decompile time: 10.93 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Error = (require(Parent.LuauPolyfill)).Error
local HttpService = game:GetService("HttpService")
local v1 = {}
local invariant = require(Parent_2.jsUtils.invariant)

local function elementsThatOverlapOffsets(a1, a2, a3)
    -- Line: 26
    -- upvalues: invariant (val), HttpService (val)
    -- types: a2: number, a3: function
    local v1, v2, v3
    local v4 = {}
    local v5 = 0
    local v6, v7 = a3, a1

    for i = 1, a2 do
        v2 = v6(i)
        v3 = v2.offset + v2.length
        v1 = #v7

        for j = 1, v1 do
            if v4[j] == nil and v7[j] <= v3 then
                v4[j] = i
                v5 = v5 + 1

                if j == #v7 then
                    if v5 ~= #v7 then
                        invariant(v5 == #v7, "bad offsets input, should be in increasing order: %s", HttpService:JSONEncode(v7))
                    end

                    return v4
                end
            end
        end
    end

    return v4
end

v1.elementsThatOverlapOffsets = elementsThatOverlapOffsets

function v1.newRangeCount(a1, a2) -- Line: 65
    return a2.last - a2.first + 1
        - math.max(0, math.min(a2.last, a1.last) + 1 - (math.max(a2.first, a1.first)))
end

function v1.computeWindowedRenderLimits(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 82
    -- upvalues: elementsThatOverlapOffsets (val), Error (val), HttpService (val)
    -- types: a2: function, a3: number, a4: number, a5: table, a6: function
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = a2(a1)

    if v8 == 0 then
        return a5
    end

    local offset = a7.offset
    local velocity = a7.velocity
    local visibleLength = a7.visibleLength
    local v9 = math.max(0, offset)
    local v10 = v9 + visibleLength
    local v11 = (a4 - 1) * visibleLength
    local v12 = if not (velocity > 1) then if not (velocity < -1) then "none" else "before" else "after"
    local v13 = math.max(0, v9 - 0.5 * v11)
    local v14 = math.max(0, v10 + 0.5 * v11)

    if a6(v8).offset < v13 then
        return {first = math.max(1, v8 - a3), last = v8}
    end

    local v15, v16, v17, v18 = table.unpack(
        elementsThatOverlapOffsets(
            {v13, v9, v10, v14},
            v8,
            a6
        ),
        1,
        4
    )

    if v15 == nil then
        v15 = 1
    end

    if v16 == nil then
        v16 = math.max(1, v15)
    end

    if v18 == nil then
        v18 = v8
    end

    if v17 == nil then
        v17 = math.min(v18, v16 + a3 - 1)
    end

    local v19 = {first = v16, last = v17}
    local v20 = v19.last - v19.first + 1
        - math.max(0, math.min(v19.last, a5.last) + 1 - (math.max(v19.first, a5.first)))

    while true do
        if v16 <= v15 then
            if v18 <= v17 then
                break
            end
        end

        v2 = v1 <= v20
        v3 = true

        if not (v16 <= v7.first) then
            v3 = v7.last < v16
        end

        v4 = false

        if v15 < v16 then
            v4 = not v2 or not v3
        end

        v5 = true

        if not (v7.last <= v17) then
            v5 = v17 < v7.first
        end

        v6 = false

        if v17 < v18 then
            v6 = not v2 or not v5
        end

        if v2 and not v4 and not v6 then
            break
        end

        if v4 then
            if v12 ~= "after" or not v6 or not v5 then
                if v3 then
                    v20 = v20 + 1
                end

                v16 = v16 - 1
            end
        end

        if v6 then
            if v12 ~= "before" or not v4 or not v3 then
                if v5 then
                    v20 = v20 + 1
                end

                v17 = v17 + 1
            end
        end
    end

    if not (v16 <= v17)
        or not (v16 >= 1)
        or not (v17 <= v8)
        or not (v15 <= v16)
        or not (v17 <= v18)
        or not (v16 <= v19.first)
        or not (v19.last <= v17) then
        error(
            Error.new(
                "Bad window calculation "
                    .. HttpService:JSONEncode({
                        first = v16,
                        last = v17,
                        itemCount = v8,
                        overscanFirst = v15,
                        overscanLast = v18,
                        visible = v19,
                    })
            )
        )
    end

    return {first = v16, last = v17}
end

function v1.keyExtractor(a1, a2) -- Line: 204; types: a2: number
    if typeof(a1) == "table" and a1.key ~= nil then
        return a1.key
    end

    if typeof(a1) == "table" and a1.id ~= nil then
        return a1.id
    end

    return (tostring(a2))
end

return v1