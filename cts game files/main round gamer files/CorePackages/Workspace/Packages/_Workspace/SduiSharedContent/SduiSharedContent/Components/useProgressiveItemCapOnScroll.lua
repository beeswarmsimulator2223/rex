-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.useProgressiveItemCapOnScroll
-- Decompile time: 282.98 ms

local v1
local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local React = require(Parent.React)
local FFlagSduiProgressiveScrollMathFix = require(SduiSharedContent.Flags.FFlagSduiProgressiveScrollMathFix)

local function itemCountForRowCap(a1, a2) -- Line: 10; types: a1: table, a2: number
    if a2 <= 0 then
        return 0
    end

    local v1 = 0
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        v1 = v1 + (if not (j > 0) then 1 else j)

        if v4 <= v1 then
            return i
        end
    end

    return #a1
end

local function rowCountsEqual(a1, a2) -- Line: 25; types: a1: table, a2: table
    if a1 == a2 then
        return true
    end

    if #a1 ~= #a2 then
        return false
    end

    local v1 = #a1

    for i = 1, v1 do
        if a1[i] ~= a2[i] then
            return false
        end
    end

    return true
end

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 53
    -- upvalues: React (val), FFlagSduiProgressiveScrollMathFix (val)
    -- types: a1: table, a2: number, a3: number, a4: table?, a5: table?, a6: number, a7: number
    local current, u120, u124, u128, u173, v1, v2
    local v3 = math.max(0, a2)
    local u242 = math.max(1, a3)
    local u179 = 0
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        v1 = if not (j > 0) then 1 else j
        u179 = u179 + v1
    end

    local v6 = #a1
    v4, u173 = React.useState(v3)
    local u39 = if not FFlagSduiProgressiveScrollMathFix then nil else React.useRef(0)
    local u45 = if not FFlagSduiProgressiveScrollMathFix then nil else React.useRef(false)
    local u53 = if not FFlagSduiProgressiveScrollMathFix then nil else React.useRef(a1)
    local v7 = math.min(v4, u179)

    if not (v7 <= 0) then
        local v8 = 0
        local v9 = nil
        local v10 = nil

        for k, n in a1, v9, v10 do
            v8 = v8 + (if not (n > 0) then 1 else n)

            if v7 <= v8 then
                current = k

                if FFlagSduiProgressiveScrollMathFix and v6 > 0 then
                    if v6 < u39.current then
                        u39.current = v6
                    end

                    if not (current < u39.current) then
                        u39.current = current
                    else
                        current = u39.current
                    end
                end

                u120 = current < v6
                u124 = React.useRef(nil)
                u128 = React.useRef(nil)
                v2 = {u120, u242, u179, a4, a5, a6, a1, a7}

                React.useEffect(
                    function()
                        -- Line: 103
                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), u53 (val), a1 (val), u124 (val)
                        -- upvalues: u128 (val), a4 (val), u120 (val), a5 (val), u39 (val), u173 (val), u179 (ref)
                        -- upvalues: u242 (val), u45 (val), a6 (val), a7 (val)
                        local Y, Y_2, Y_3, current, current_2, current_4, decideUnderfill, readContentHeight,
                            scheduleUnderfillDecision, showNextBatch, showNextBatchIfNearEnd, u141, u41, u71, v1, v2
                        local v3 = nil

                        if FFlagSduiProgressiveScrollMathFix then
                            local v4
                            local current_3 = u53.current
                            local v5 = a1

                            if current_3 == v5 then
                                v4 = true
                            elseif #current_3 == #v5 then
                                local v6 = #current_3

                                for i = 1, v6 do
                                    if current_3[i] ~= v5[i] then
                                        if true then
                                            u53.current = a1

                                            if u124.current ~= nil then
                                                u124.current = nil
                                                u128.current = nil
                                                v3 = true
                                            end
                                        end

                                        current = if not a4 then nil else a4.current

                                        if u120 and current ~= nil then
                                            u41 = false

                                            function readContentHeight() -- Line: 128; upvalues: a5 (upval)
                                                local current

                                                if (if not a5 then nil else a5.current) == nil then
                                                    return nil
                                                end

                                                return current.AbsoluteContentSize.Y
                                            end

                                            Y = nil
                                            Y_2 = nil
                                            Y_3 = nil

                                            if FFlagSduiProgressiveScrollMathFix then
                                                Y = current.AbsoluteCanvasSize.Y
                                                Y_2 = current.AbsoluteWindowSize.Y
                                                current_4 = if not a5 then nil else a5.current
                                                Y_3 = if current_4 == nil then
                                                    nil
                                                else
                                                    current_4.AbsoluteContentSize.Y
                                            end

                                            function showNextBatch()
                                                -- Line: 150
                                                -- upvalues: u128 (upval), FFlagSduiProgressiveScrollMathFix (upval)
                                                -- upvalues: Y_3 (ref), Y (ref), a5 (upval), current (val), u39 (upval)
                                                -- upvalues: u173 (upval), a1 (upval), u179 (upval), u242 (upval)
                                                local Y_2
                                                local v1 = u128

                                                if not FFlagSduiProgressiveScrollMathFix then
                                                    local current_3 = if not a5 then nil else a5.current
                                                    Y_2 = (if current_3 ~= nil then
                                                        current_3.AbsoluteContentSize.Y
                                                    else
                                                        nil)
                                                        or current.AbsoluteCanvasSize.Y
                                                else
                                                    Y_2 = Y_3 or Y
                                                end

                                                v1.current = Y_2
                                                local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                    nil
                                                else
                                                    u39.current

                                                u173(function(a1_2)
                                                    -- Line: 160
                                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval)
                                                    -- upvalues: u179 (upval), current_2 (val), u242 (upval)
                                                    -- types: a1_2: number
                                                    local v1, v2, v3, v4, v5, v6, v7

                                                    if not FFlagSduiProgressiveScrollMathFix then
                                                        v2 = a1
                                                        v3 = math.min(a1_2, u179)

                                                        if not (v3 <= 0) then
                                                            v4 = 0
                                                            v5 = nil
                                                            v6 = nil

                                                            for i, j in v2, v5, v6 do
                                                                v4 = v4 + (if not (j > 0) then 1 else j)

                                                                if v3 <= v4 then
                                                                    v2 = 0

                                                                    for k = 1, i do
                                                                        v5 = a1[k]
                                                                        v2 = v2
                                                                            + (if not (v5 > 0) then 1 else v5)
                                                                    end

                                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                                end
                                                            end

                                                            v1 = #v2
                                                        else
                                                            v1 = 0
                                                        end

                                                        v2 = 0

                                                        for n = 1, v1 do
                                                            v5 = a1[n]
                                                            v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                        end

                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                    end

                                                    v2 = a1
                                                    v3 = math.min(a1_2, u179)

                                                    if not (v3 <= 0) then
                                                        v4 = 0
                                                        v5 = nil
                                                        v6 = nil

                                                        for m, i5 in v2, v5, v6 do
                                                            v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                            if v3 <= v4 then
                                                                v1 = m
                                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                v3 = if not (v1 < current_2) then 1 else u242
                                                                v4 = 0

                                                                for i6 = 1, v2 do
                                                                    v7 = a1[i6]
                                                                    v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                                end

                                                                return (math.max(a1_2 + u242, v4 + v3))
                                                            end
                                                        end

                                                        v1 = #v2
                                                    else
                                                        v1 = 0
                                                    end

                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                    v3 = if not (v1 < current_2) then 1 else u242
                                                    v4 = 0

                                                    for i7 = 1, v2 do
                                                        v7 = a1[i7]
                                                        v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                    end

                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                end)
                                            end

                                            function showNextBatchIfNearEnd()
                                                -- Line: 187
                                                -- upvalues: u41 (ref), FFlagSduiProgressiveScrollMathFix (upval)
                                                -- upvalues: u45 (upval), current (val), Y (ref), Y_2 (ref), Y_3 (ref)
                                                -- upvalues: a5 (upval), u128 (upval), a6 (upval), u124 (upval)
                                                -- upvalues: u39 (upval), u173 (upval), a1 (upval), u179 (upval)
                                                -- upvalues: u242 (upval)
                                                local Y_5, Y_8, current_2, current_4, current_5, current_6, v1, v2, v3

                                                if u41 then
                                                    return
                                                end

                                                if FFlagSduiProgressiveScrollMathFix then
                                                    u45.current = true
                                                end

                                                local Y_4 = current.CanvasPosition.Y

                                                if FFlagSduiProgressiveScrollMathFix then
                                                    Y_5 = Y
                                                    v1 = Y_3 or Y_5

                                                    if v1 <= 0 then
                                                        return
                                                    end

                                                    current_4 = u128.current

                                                    if current_4 ~= nil and v1 == current_4 then
                                                        return
                                                    end

                                                    v2 = Y_5 - Y_2 - Y_4

                                                    if math.max(0, a6) < v2 then
                                                        return
                                                    end

                                                    current_5 = u124.current

                                                    if current_5 ~= nil and Y_4 <= current_5 then
                                                        return
                                                    end

                                                    if FFlagSduiProgressiveScrollMathFix then
                                                        u45.current = false
                                                    end

                                                    u124.current = Y_4
                                                    v3 = u128

                                                    if not FFlagSduiProgressiveScrollMathFix then
                                                        current_6 = if not a5 then nil else a5.current
                                                        Y_8 = (if current_6 ~= nil then
                                                            current_6.AbsoluteContentSize.Y
                                                        else
                                                            nil)
                                                            or current.AbsoluteCanvasSize.Y
                                                    else
                                                        Y_8 = Y_3 or Y
                                                    end

                                                    v3.current = Y_8
                                                    current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                        nil
                                                    else
                                                        u39.current

                                                    u173(function(a1_2)
                                                        -- Line: 160
                                                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                        -- upvalues: a1 (upval), u179 (upval), current_2 (val)
                                                        -- upvalues: u242 (upval)
                                                        -- types: a1_2: number
                                                        local v1, v2, v3, v4, v5, v6, v7

                                                        if not FFlagSduiProgressiveScrollMathFix then
                                                            v2 = a1
                                                            v3 = math.min(a1_2, u179)

                                                            if not (v3 <= 0) then
                                                                v4 = 0
                                                                v5 = nil
                                                                v6 = nil

                                                                for i, j in v2, v5, v6 do
                                                                    v4 = v4 + (if not (j > 0) then 1 else j)

                                                                    if v3 <= v4 then
                                                                        v2 = 0

                                                                        for k = 1, i do
                                                                            v5 = a1[k]
                                                                            v2 = v2
                                                                                + (if not (v5 > 0) then 1 else v5)
                                                                        end

                                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                                    end
                                                                end

                                                                v1 = #v2
                                                            else
                                                                v1 = 0
                                                            end

                                                            v2 = 0

                                                            for n = 1, v1 do
                                                                v5 = a1[n]
                                                                v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                            end

                                                            return (math.max(a1_2 + u242, v2 + 1))
                                                        end

                                                        v2 = a1
                                                        v3 = math.min(a1_2, u179)

                                                        if not (v3 <= 0) then
                                                            v4 = 0
                                                            v5 = nil
                                                            v6 = nil

                                                            for m, i5 in v2, v5, v6 do
                                                                v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                                if v3 <= v4 then
                                                                    v1 = m
                                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                    v3 = if not (v1 < current_2) then
                                                                        1
                                                                    else
                                                                        u242
                                                                    v4 = 0

                                                                    for i6 = 1, v2 do
                                                                        v7 = a1[i6]
                                                                        v4 = v4
                                                                            + (if not (v7 > 0) then 1 else v7)
                                                                    end

                                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                                end
                                                            end

                                                            v1 = #v2
                                                        else
                                                            v1 = 0
                                                        end

                                                        v2 = math.min(#a1, (math.max(v1, current_2)))
                                                        v3 = if not (v1 < current_2) then 1 else u242
                                                        v4 = 0

                                                        for i7 = 1, v2 do
                                                            v7 = a1[i7]
                                                            v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                        end

                                                        return (math.max(a1_2 + u242, v4 + v3))
                                                    end)

                                                    return
                                                end

                                                Y_5 = current.AbsoluteCanvasSize.Y
                                                local Y_6 = current.AbsoluteWindowSize.Y
                                                local current_3 = if not a5 then nil else a5.current
                                                v1 = (if current_3 ~= nil then
                                                    current_3.AbsoluteContentSize.Y
                                                else
                                                    nil)
                                                    or Y_5
                                                current_4 = u128.current

                                                if current_4 ~= nil and v1 == current_4 then
                                                    return
                                                end

                                                v2 = Y_5 - Y_6 - Y_4

                                                if math.max(0, a6) < v2 then
                                                    return
                                                end

                                                current_5 = u124.current

                                                if current_5 ~= nil and Y_4 <= current_5 then
                                                    return
                                                end

                                                if FFlagSduiProgressiveScrollMathFix then
                                                    u45.current = false
                                                end

                                                u124.current = Y_4
                                                v3 = u128

                                                if not FFlagSduiProgressiveScrollMathFix then
                                                    current_6 = if not a5 then nil else a5.current
                                                    Y_8 = (if current_6 ~= nil then
                                                        current_6.AbsoluteContentSize.Y
                                                    else
                                                        nil)
                                                        or current.AbsoluteCanvasSize.Y
                                                else
                                                    Y_8 = Y_3 or Y
                                                end

                                                v3.current = Y_8
                                                current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                    nil
                                                else
                                                    u39.current

                                                u173(function(a1_2)
                                                    -- Line: 160
                                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval)
                                                    -- upvalues: u179 (upval), current_2 (val), u242 (upval)
                                                    -- types: a1_2: number
                                                    local v1, v2, v3, v4, v5, v6, v7

                                                    if not FFlagSduiProgressiveScrollMathFix then
                                                        v2 = a1
                                                        v3 = math.min(a1_2, u179)

                                                        if not (v3 <= 0) then
                                                            v4 = 0
                                                            v5 = nil
                                                            v6 = nil

                                                            for i, j in v2, v5, v6 do
                                                                v4 = v4 + (if not (j > 0) then 1 else j)

                                                                if v3 <= v4 then
                                                                    v2 = 0

                                                                    for k = 1, i do
                                                                        v5 = a1[k]
                                                                        v2 = v2
                                                                            + (if not (v5 > 0) then 1 else v5)
                                                                    end

                                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                                end
                                                            end

                                                            v1 = #v2
                                                        else
                                                            v1 = 0
                                                        end

                                                        v2 = 0

                                                        for n = 1, v1 do
                                                            v5 = a1[n]
                                                            v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                        end

                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                    end

                                                    v2 = a1
                                                    v3 = math.min(a1_2, u179)

                                                    if not (v3 <= 0) then
                                                        v4 = 0
                                                        v5 = nil
                                                        v6 = nil

                                                        for m, i5 in v2, v5, v6 do
                                                            v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                            if v3 <= v4 then
                                                                v1 = m
                                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                v3 = if not (v1 < current_2) then 1 else u242
                                                                v4 = 0

                                                                for i6 = 1, v2 do
                                                                    v7 = a1[i6]
                                                                    v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                                end

                                                                return (math.max(a1_2 + u242, v4 + v3))
                                                            end
                                                        end

                                                        v1 = #v2
                                                    else
                                                        v1 = 0
                                                    end

                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                    v3 = if not (v1 < current_2) then 1 else u242
                                                    v4 = 0

                                                    for i7 = 1, v2 do
                                                        v7 = a1[i7]
                                                        v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                    end

                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                end)
                                            end

                                            function decideUnderfill()
                                                -- Line: 236
                                                -- upvalues: u41 (ref), FFlagSduiProgressiveScrollMathFix (upval)
                                                -- upvalues: Y_3 (ref), a5 (upval), Y_2 (ref), current (val)
                                                -- upvalues: u128 (upval), Y (ref), u39 (upval), u173 (upval)
                                                -- upvalues: a1 (upval), u179 (upval), u242 (upval)
                                                local Y_4

                                                if u41 then
                                                    return
                                                end

                                                if not FFlagSduiProgressiveScrollMathFix then
                                                    local current_3 = if not a5 then nil else a5.current
                                                    Y_4 = if current_3 ~= nil then
                                                        current_3.AbsoluteContentSize.Y
                                                    else
                                                        nil
                                                else
                                                    Y_4 = Y_3
                                                end

                                                if Y_4 ~= nil and not (Y_4 <= 0) then
                                                    local Y_6

                                                    if (if not FFlagSduiProgressiveScrollMathFix then
                                                        current.AbsoluteWindowSize.Y
                                                    else
                                                        Y_2)
                                                        <= Y_4 then
                                                        return
                                                    end

                                                    local current_4 = u128.current

                                                    if current_4 ~= nil and Y_4 == current_4 then
                                                        return
                                                    end

                                                    u128.current = Y_4
                                                    local v1 = u128

                                                    if not FFlagSduiProgressiveScrollMathFix then
                                                        local current_5 = if not a5 then nil else a5.current
                                                        Y_6 = (if current_5 ~= nil then
                                                            current_5.AbsoluteContentSize.Y
                                                        else
                                                            nil)
                                                            or current.AbsoluteCanvasSize.Y
                                                    else
                                                        Y_6 = Y_3 or Y
                                                    end

                                                    v1.current = Y_6
                                                    local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                        nil
                                                    else
                                                        u39.current

                                                    u173(function(a1_2)
                                                        -- Line: 160
                                                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                        -- upvalues: a1 (upval), u179 (upval), current_2 (val)
                                                        -- upvalues: u242 (upval)
                                                        -- types: a1_2: number
                                                        local v1, v2, v3, v4, v5, v6, v7

                                                        if not FFlagSduiProgressiveScrollMathFix then
                                                            v2 = a1
                                                            v3 = math.min(a1_2, u179)

                                                            if not (v3 <= 0) then
                                                                v4 = 0
                                                                v5 = nil
                                                                v6 = nil

                                                                for i, j in v2, v5, v6 do
                                                                    v4 = v4 + (if not (j > 0) then 1 else j)

                                                                    if v3 <= v4 then
                                                                        v2 = 0

                                                                        for k = 1, i do
                                                                            v5 = a1[k]
                                                                            v2 = v2
                                                                                + (if not (v5 > 0) then 1 else v5)
                                                                        end

                                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                                    end
                                                                end

                                                                v1 = #v2
                                                            else
                                                                v1 = 0
                                                            end

                                                            v2 = 0

                                                            for n = 1, v1 do
                                                                v5 = a1[n]
                                                                v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                            end

                                                            return (math.max(a1_2 + u242, v2 + 1))
                                                        end

                                                        v2 = a1
                                                        v3 = math.min(a1_2, u179)

                                                        if not (v3 <= 0) then
                                                            v4 = 0
                                                            v5 = nil
                                                            v6 = nil

                                                            for m, i5 in v2, v5, v6 do
                                                                v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                                if v3 <= v4 then
                                                                    v1 = m
                                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                    v3 = if not (v1 < current_2) then
                                                                        1
                                                                    else
                                                                        u242
                                                                    v4 = 0

                                                                    for i6 = 1, v2 do
                                                                        v7 = a1[i6]
                                                                        v4 = v4
                                                                            + (if not (v7 > 0) then 1 else v7)
                                                                    end

                                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                                end
                                                            end

                                                            v1 = #v2
                                                        else
                                                            v1 = 0
                                                        end

                                                        v2 = math.min(#a1, (math.max(v1, current_2)))
                                                        v3 = if not (v1 < current_2) then 1 else u242
                                                        v4 = 0

                                                        for i7 = 1, v2 do
                                                            v7 = a1[i7]
                                                            v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                        end

                                                        return (math.max(a1_2 + u242, v4 + v3))
                                                    end)
                                                end
                                            end

                                            u71 = nil

                                            function scheduleUnderfillDecision()
                                                -- Line: 265
                                                -- upvalues: u71 (ref), a7 (upval), u41 (ref)
                                                -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref)
                                                -- upvalues: a5 (upval), Y_2 (ref), current (val), u128 (upval), Y (ref)
                                                -- upvalues: u39 (upval), u173 (upval), a1 (upval), u179 (upval)
                                                -- upvalues: u242 (upval)
                                                if u71 then
                                                    task.cancel(u71)
                                                end

                                                u71 = task.delay(
                                                    a7 / 1000,
                                                    function()
                                                        -- Line: 269
                                                        -- upvalues: u71 (upval), u41 (upval)
                                                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                        -- upvalues: Y_3 (upval), a5 (upval), Y_2 (upval)
                                                        -- upvalues: current (upval), u128 (upval), Y (upval)
                                                        -- upvalues: u39 (upval), u173 (upval), a1 (upval), u179 (upval)
                                                        -- upvalues: u242 (upval)
                                                        u71 = nil

                                                        if not u41 then
                                                            local Y_4

                                                            if u41 then
                                                                return
                                                            end

                                                            if not FFlagSduiProgressiveScrollMathFix then
                                                                local current_3 = if not a5 then
                                                                    nil
                                                                else
                                                                    a5.current
                                                                Y_4 = if current_3 ~= nil then
                                                                    current_3.AbsoluteContentSize.Y
                                                                else
                                                                    nil
                                                            else
                                                                Y_4 = Y_3
                                                            end

                                                            if Y_4 ~= nil then
                                                                local Y_6

                                                                if Y_4 <= 0
                                                                    or (if not FFlagSduiProgressiveScrollMathFix then
                                                                        current.AbsoluteWindowSize.Y
                                                                    else
                                                                        Y_2)
                                                                        <= Y_4 then
                                                                    return
                                                                end

                                                                local current_4 = u128.current

                                                                if current_4 ~= nil and Y_4 == current_4 then
                                                                    return
                                                                end

                                                                u128.current = Y_4
                                                                local v1 = u128

                                                                if not FFlagSduiProgressiveScrollMathFix then
                                                                    local current_5 = if not a5 then
                                                                        nil
                                                                    else
                                                                        a5.current
                                                                    Y_6 = (if current_5 ~= nil then
                                                                        current_5.AbsoluteContentSize.Y
                                                                    else
                                                                        nil)
                                                                        or current.AbsoluteCanvasSize.Y
                                                                else
                                                                    Y_6 = Y_3 or Y
                                                                end

                                                                v1.current = Y_6
                                                                local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                                    nil
                                                                else
                                                                    u39.current

                                                                u173(function(a1_2)
                                                                    -- Line: 160
                                                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                                    -- upvalues: a1 (upval), u179 (upval)
                                                                    -- upvalues: current_2 (val), u242 (upval)
                                                                    -- types: a1_2: number
                                                                    local v1, v2, v3, v4, v5, v6, v7

                                                                    if not FFlagSduiProgressiveScrollMathFix then
                                                                        v2 = a1
                                                                        v3 = math.min(a1_2, u179)

                                                                        if not (v3 <= 0) then
                                                                            v4 = 0
                                                                            v5 = nil
                                                                            v6 = nil

                                                                            for i, j in v2, v5, v6 do
                                                                                v4 = v4
                                                                                    + (if not (j > 0) then
                                                                                        1
                                                                                    else
                                                                                        j)

                                                                                if v3 <= v4 then
                                                                                    v2 = 0

                                                                                    for k = 1, i do
                                                                                        v5 = a1[k]
                                                                                        v2 = v2
                                                                                            + (if not (v5 > 0) then
                                                                                                1
                                                                                            else
                                                                                                v5)
                                                                                    end

                                                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                                                end
                                                                            end

                                                                            v1 = #v2
                                                                        else
                                                                            v1 = 0
                                                                        end

                                                                        v2 = 0

                                                                        for n = 1, v1 do
                                                                            v5 = a1[n]
                                                                            v2 = v2
                                                                                + (if not (v5 > 0) then 1 else v5)
                                                                        end

                                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                                    end

                                                                    v2 = a1
                                                                    v3 = math.min(a1_2, u179)

                                                                    if not (v3 <= 0) then
                                                                        v4 = 0
                                                                        v5 = nil
                                                                        v6 = nil

                                                                        for m, i5 in v2, v5, v6 do
                                                                            v4 = v4
                                                                                + (if not (i5 > 0) then 1 else i5)

                                                                            if v3 <= v4 then
                                                                                v1 = m
                                                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                                v3 = if not (v1 < current_2) then
                                                                                    1
                                                                                else
                                                                                    u242
                                                                                v4 = 0

                                                                                for i6 = 1, v2 do
                                                                                    v7 = a1[i6]
                                                                                    v4 = v4
                                                                                        + (if not (v7 > 0) then
                                                                                            1
                                                                                        else
                                                                                            v7)
                                                                                end

                                                                                return (math.max(a1_2 + u242, v4 + v3))
                                                                            end
                                                                        end

                                                                        v1 = #v2
                                                                    else
                                                                        v1 = 0
                                                                    end

                                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                    v3 = if not (v1 < current_2) then
                                                                        1
                                                                    else
                                                                        u242
                                                                    v4 = 0

                                                                    for i7 = 1, v2 do
                                                                        v7 = a1[i7]
                                                                        v4 = v4
                                                                            + (if not (v7 > 0) then 1 else v7)
                                                                    end

                                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                                end)
                                                            end
                                                        end
                                                    end
                                                )
                                            end

                                            if not FFlagSduiProgressiveScrollMathFix then
                                                u141 = {(current:GetPropertyChangedSignal("CanvasPosition")):Connect(showNextBatchIfNearEnd), ((current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(scheduleUnderfillDecision))}

                                                if a5 ~= nil and a5.current ~= nil then
                                                    v2 = (a5.current:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(scheduleUnderfillDecision)
                                                    table.insert(u141, v2)
                                                end
                                            else
                                                v1 = {(current:GetPropertyChangedSignal("CanvasPosition")):Connect(showNextBatchIfNearEnd), (current:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(function()
                                                    -- Line: 281
                                                    -- upvalues: Y (ref), current (val), u45 (upval)
                                                    -- upvalues: showNextBatchIfNearEnd (val), u71 (ref), a7 (upval)
                                                    -- upvalues: u41 (ref), FFlagSduiProgressiveScrollMathFix (upval)
                                                    -- upvalues: Y_3 (ref), a5 (upval), Y_2 (ref), u128 (upval)
                                                    -- upvalues: u39 (upval), u173 (upval), a1 (upval), u179 (upval)
                                                    -- upvalues: u242 (upval)
                                                    Y = current.AbsoluteCanvasSize.Y

                                                    if u45.current then
                                                        showNextBatchIfNearEnd()
                                                    end

                                                    if u71 then
                                                        task.cancel(u71)
                                                    end

                                                    u71 = task.delay(
                                                        a7 / 1000,
                                                        function()
                                                            -- Line: 269
                                                            -- upvalues: u71 (upval), u41 (upval)
                                                            -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                            -- upvalues: Y_3 (upval), a5 (upval), Y_2 (upval)
                                                            -- upvalues: current (upval), u128 (upval), Y (upval)
                                                            -- upvalues: u39 (upval), u173 (upval), a1 (upval)
                                                            -- upvalues: u179 (upval), u242 (upval)
                                                            u71 = nil

                                                            if not u41 then
                                                                local Y_4

                                                                if u41 then
                                                                    return
                                                                end

                                                                if not FFlagSduiProgressiveScrollMathFix then
                                                                    local current_3 = if not a5 then
                                                                        nil
                                                                    else
                                                                        a5.current
                                                                    Y_4 = if current_3 ~= nil then
                                                                        current_3.AbsoluteContentSize.Y
                                                                    else
                                                                        nil
                                                                else
                                                                    Y_4 = Y_3
                                                                end

                                                                if Y_4 ~= nil then
                                                                    local Y_6

                                                                    if Y_4 <= 0
                                                                        or (if not FFlagSduiProgressiveScrollMathFix then
                                                                            current.AbsoluteWindowSize.Y
                                                                        else
                                                                            Y_2)
                                                                            <= Y_4 then
                                                                        return
                                                                    end

                                                                    local current_4 = u128.current

                                                                    if current_4 ~= nil and Y_4 == current_4 then
                                                                        return
                                                                    end

                                                                    u128.current = Y_4
                                                                    local v1 = u128

                                                                    if not FFlagSduiProgressiveScrollMathFix then
                                                                        local current_5 = if not a5 then
                                                                            nil
                                                                        else
                                                                            a5.current
                                                                        Y_6 = (if current_5 ~= nil then
                                                                            current_5.AbsoluteContentSize.Y
                                                                        else
                                                                            nil)
                                                                            or current.AbsoluteCanvasSize.Y
                                                                    else
                                                                        Y_6 = Y_3 or Y
                                                                    end

                                                                    v1.current = Y_6
                                                                    local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                                        nil
                                                                    else
                                                                        u39.current

                                                                    u173(function(a1_2)
                                                                        -- Line: 160
                                                                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                                        -- upvalues: a1 (upval), u179 (upval)
                                                                        -- upvalues: current_2 (val), u242 (upval)
                                                                        -- types: a1_2: number
                                                                        local v1, v2, v3, v4, v5, v6, v7

                                                                        if not FFlagSduiProgressiveScrollMathFix then
                                                                            v2 = a1
                                                                            v3 = math.min(a1_2, u179)

                                                                            if not (v3 <= 0) then
                                                                                v4 = 0
                                                                                v5 = nil
                                                                                v6 = nil

                                                                                for i, j in v2, v5, v6 do
                                                                                    v4 = v4
                                                                                        + (if not (j > 0) then
                                                                                            1
                                                                                        else
                                                                                            j)

                                                                                    if v3 <= v4 then
                                                                                        v2 = 0

                                                                                        for k = 1, i do
                                                                                            v5 = a1[k]
                                                                                            v2 = v2
                                                                                                + (if not (v5
                                                                                                    > 0) then
                                                                                                    1
                                                                                                else
                                                                                                    v5)
                                                                                        end

                                                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                                                    end
                                                                                end

                                                                                v1 = #v2
                                                                            else
                                                                                v1 = 0
                                                                            end

                                                                            v2 = 0

                                                                            for n = 1, v1 do
                                                                                v5 = a1[n]
                                                                                v2 = v2
                                                                                    + (if not (v5 > 0) then
                                                                                        1
                                                                                    else
                                                                                        v5)
                                                                            end

                                                                            return (math.max(a1_2 + u242, v2 + 1))
                                                                        end

                                                                        v2 = a1
                                                                        v3 = math.min(a1_2, u179)

                                                                        if not (v3 <= 0) then
                                                                            v4 = 0
                                                                            v5 = nil
                                                                            v6 = nil

                                                                            for m, i5 in v2, v5, v6 do
                                                                                v4 = v4
                                                                                    + (if not (i5 > 0) then
                                                                                        1
                                                                                    else
                                                                                        i5)

                                                                                if v3 <= v4 then
                                                                                    v1 = m
                                                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                                    v3 = if not (v1
                                                                                        < current_2) then
                                                                                        1
                                                                                    else
                                                                                        u242
                                                                                    v4 = 0

                                                                                    for i6 = 1, v2 do
                                                                                        v7 = a1[i6]
                                                                                        v4 = v4
                                                                                            + (if not (v7 > 0) then
                                                                                                1
                                                                                            else
                                                                                                v7)
                                                                                    end

                                                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                                                end
                                                                            end

                                                                            v1 = #v2
                                                                        else
                                                                            v1 = 0
                                                                        end

                                                                        v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                        v3 = if not (v1 < current_2) then
                                                                            1
                                                                        else
                                                                            u242
                                                                        v4 = 0

                                                                        for i7 = 1, v2 do
                                                                            v7 = a1[i7]
                                                                            v4 = v4
                                                                                + (if not (v7 > 0) then 1 else v7)
                                                                        end

                                                                        return (math.max(a1_2 + u242, v4 + v3))
                                                                    end)
                                                                end
                                                            end
                                                        end
                                                    )
                                                end), ((current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(function()
                                                    -- Line: 289
                                                    -- upvalues: Y_2 (ref), current (val), u124 (upval), Y (ref)
                                                    -- upvalues: u128 (upval), showNextBatchIfNearEnd (val), u71 (ref)
                                                    -- upvalues: a7 (upval), u41 (ref)
                                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref)
                                                    -- upvalues: a5 (upval), u39 (upval), u173 (upval), a1 (upval)
                                                    -- upvalues: u179 (upval), u242 (upval)
                                                    Y_2 = current.AbsoluteWindowSize.Y
                                                    local current_2 = u124.current

                                                    if current_2 ~= nil and Y - Y_2 < current_2 then
                                                        u124.current = nil
                                                        u128.current = nil

                                                        showNextBatchIfNearEnd()
                                                    end

                                                    if u71 then
                                                        task.cancel(u71)
                                                    end

                                                    u71 = task.delay(
                                                        a7 / 1000,
                                                        function()
                                                            -- Line: 269
                                                            -- upvalues: u71 (upval), u41 (upval)
                                                            -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                            -- upvalues: Y_3 (upval), a5 (upval), Y_2 (upval)
                                                            -- upvalues: current (upval), u128 (upval), Y (upval)
                                                            -- upvalues: u39 (upval), u173 (upval), a1 (upval)
                                                            -- upvalues: u179 (upval), u242 (upval)
                                                            u71 = nil

                                                            if not u41 then
                                                                local Y_4

                                                                if u41 then
                                                                    return
                                                                end

                                                                if not FFlagSduiProgressiveScrollMathFix then
                                                                    local current_3 = if not a5 then
                                                                        nil
                                                                    else
                                                                        a5.current
                                                                    Y_4 = if current_3 ~= nil then
                                                                        current_3.AbsoluteContentSize.Y
                                                                    else
                                                                        nil
                                                                else
                                                                    Y_4 = Y_3
                                                                end

                                                                if Y_4 ~= nil then
                                                                    local Y_6

                                                                    if Y_4 <= 0
                                                                        or (if not FFlagSduiProgressiveScrollMathFix then
                                                                            current.AbsoluteWindowSize.Y
                                                                        else
                                                                            Y_2)
                                                                            <= Y_4 then
                                                                        return
                                                                    end

                                                                    local current_4 = u128.current

                                                                    if current_4 ~= nil and Y_4 == current_4 then
                                                                        return
                                                                    end

                                                                    u128.current = Y_4
                                                                    local v1 = u128

                                                                    if not FFlagSduiProgressiveScrollMathFix then
                                                                        local current_5 = if not a5 then
                                                                            nil
                                                                        else
                                                                            a5.current
                                                                        Y_6 = (if current_5 ~= nil then
                                                                            current_5.AbsoluteContentSize.Y
                                                                        else
                                                                            nil)
                                                                            or current.AbsoluteCanvasSize.Y
                                                                    else
                                                                        Y_6 = Y_3 or Y
                                                                    end

                                                                    v1.current = Y_6
                                                                    local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                                        nil
                                                                    else
                                                                        u39.current

                                                                    u173(function(a1_2)
                                                                        -- Line: 160
                                                                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                                        -- upvalues: a1 (upval), u179 (upval)
                                                                        -- upvalues: current_2 (val), u242 (upval)
                                                                        -- types: a1_2: number
                                                                        local v1, v2, v3, v4, v5, v6, v7

                                                                        if not FFlagSduiProgressiveScrollMathFix then
                                                                            v2 = a1
                                                                            v3 = math.min(a1_2, u179)

                                                                            if not (v3 <= 0) then
                                                                                v4 = 0
                                                                                v5 = nil
                                                                                v6 = nil

                                                                                for i, j in v2, v5, v6 do
                                                                                    v4 = v4
                                                                                        + (if not (j > 0) then
                                                                                            1
                                                                                        else
                                                                                            j)

                                                                                    if v3 <= v4 then
                                                                                        v2 = 0

                                                                                        for k = 1, i do
                                                                                            v5 = a1[k]
                                                                                            v2 = v2
                                                                                                + (if not (v5
                                                                                                    > 0) then
                                                                                                    1
                                                                                                else
                                                                                                    v5)
                                                                                        end

                                                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                                                    end
                                                                                end

                                                                                v1 = #v2
                                                                            else
                                                                                v1 = 0
                                                                            end

                                                                            v2 = 0

                                                                            for n = 1, v1 do
                                                                                v5 = a1[n]
                                                                                v2 = v2
                                                                                    + (if not (v5 > 0) then
                                                                                        1
                                                                                    else
                                                                                        v5)
                                                                            end

                                                                            return (math.max(a1_2 + u242, v2 + 1))
                                                                        end

                                                                        v2 = a1
                                                                        v3 = math.min(a1_2, u179)

                                                                        if not (v3 <= 0) then
                                                                            v4 = 0
                                                                            v5 = nil
                                                                            v6 = nil

                                                                            for m, i5 in v2, v5, v6 do
                                                                                v4 = v4
                                                                                    + (if not (i5 > 0) then
                                                                                        1
                                                                                    else
                                                                                        i5)

                                                                                if v3 <= v4 then
                                                                                    v1 = m
                                                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                                    v3 = if not (v1
                                                                                        < current_2) then
                                                                                        1
                                                                                    else
                                                                                        u242
                                                                                    v4 = 0

                                                                                    for i6 = 1, v2 do
                                                                                        v7 = a1[i6]
                                                                                        v4 = v4
                                                                                            + (if not (v7 > 0) then
                                                                                                1
                                                                                            else
                                                                                                v7)
                                                                                    end

                                                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                                                end
                                                                            end

                                                                            v1 = #v2
                                                                        else
                                                                            v1 = 0
                                                                        end

                                                                        v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                        v3 = if not (v1 < current_2) then
                                                                            1
                                                                        else
                                                                            u242
                                                                        v4 = 0

                                                                        for i7 = 1, v2 do
                                                                            v7 = a1[i7]
                                                                            v4 = v4
                                                                                + (if not (v7 > 0) then 1 else v7)
                                                                        end

                                                                        return (math.max(a1_2 + u242, v4 + v3))
                                                                    end)
                                                                end
                                                            end
                                                        end
                                                    )
                                                end))}
                                                current_2 = a5

                                                if current_2 then
                                                    current_2 = a5.current
                                                end

                                                if current_2 ~= nil then
                                                    table.insert(
                                                        v1,
                                                        ((current_2:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
                                                            -- Line: 305
                                                            -- upvalues: Y_3 (ref), current_2 (val), u45 (upval)
                                                            -- upvalues: showNextBatchIfNearEnd (val), u71 (ref)
                                                            -- upvalues: a7 (upval), u41 (ref)
                                                            -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                            -- upvalues: a5 (upval), Y_2 (ref), current (val)
                                                            -- upvalues: u128 (upval), Y (ref), u39 (upval)
                                                            -- upvalues: u173 (upval), a1 (upval), u179 (upval)
                                                            -- upvalues: u242 (upval)
                                                            Y_3 = current_2.AbsoluteContentSize.Y

                                                            if u45.current then
                                                                showNextBatchIfNearEnd()
                                                            end

                                                            if u71 then
                                                                task.cancel(u71)
                                                            end

                                                            u71 = task.delay(
                                                                a7 / 1000,
                                                                function()
                                                                    -- Line: 269
                                                                    -- upvalues: u71 (upval), u41 (upval)
                                                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                                    -- upvalues: Y_3 (upval), a5 (upval), Y_2 (upval)
                                                                    -- upvalues: current (upval), u128 (upval)
                                                                    -- upvalues: Y (upval), u39 (upval), u173 (upval)
                                                                    -- upvalues: a1 (upval), u179 (upval), u242 (upval)
                                                                    u71 = nil

                                                                    if not u41 then
                                                                        local Y_4

                                                                        if u41 then
                                                                            return
                                                                        end

                                                                        if not FFlagSduiProgressiveScrollMathFix then
                                                                            local current_3 = if not a5 then
                                                                                nil
                                                                            else
                                                                                a5.current
                                                                            Y_4 = if current_3 ~= nil then
                                                                                current_3.AbsoluteContentSize.Y
                                                                            else
                                                                                nil
                                                                        else
                                                                            Y_4 = Y_3
                                                                        end

                                                                        if Y_4 ~= nil then
                                                                            local Y_6

                                                                            if Y_4 <= 0
                                                                                or (if not FFlagSduiProgressiveScrollMathFix then
                                                                                    current.AbsoluteWindowSize.Y
                                                                                else
                                                                                    Y_2)
                                                                                    <= Y_4 then
                                                                                return
                                                                            end

                                                                            local current_4 = u128.current

                                                                            if current_4 ~= nil
                                                                                and Y_4 == current_4 then
                                                                                return
                                                                            end

                                                                            u128.current = Y_4
                                                                            local v1 = u128

                                                                            if not FFlagSduiProgressiveScrollMathFix then
                                                                                local current_5 = if not a5 then
                                                                                    nil
                                                                                else
                                                                                    a5.current
                                                                                Y_6 = (if current_5 ~= nil then
                                                                                    current_5.AbsoluteContentSize.Y
                                                                                else
                                                                                    nil)
                                                                                    or current.AbsoluteCanvasSize.Y
                                                                            else
                                                                                Y_6 = Y_3 or Y
                                                                            end

                                                                            v1.current = Y_6
                                                                            local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                                                nil
                                                                            else
                                                                                u39.current

                                                                            u173(function(a1_2)
                                                                                -- Line: 160
                                                                                -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                                                -- upvalues: a1 (upval), u179 (upval)
                                                                                -- upvalues: current_2 (val)
                                                                                -- upvalues: u242 (upval)
                                                                                -- types: a1_2: number
                                                                                local v1, v2, v3, v4, v5, v6, v7

                                                                                if not FFlagSduiProgressiveScrollMathFix then
                                                                                    v2 = a1
                                                                                    v3 = math.min(a1_2, u179)

                                                                                    if not (v3 <= 0) then
                                                                                        v4 = 0
                                                                                        v5 = nil
                                                                                        v6 = nil

                                                                                        for i, j in v2, v5, v6 do
                                                                                            v4 = v4
                                                                                                + (if not (j
                                                                                                    > 0) then
                                                                                                    1
                                                                                                else
                                                                                                    j)

                                                                                            if v3 <= v4 then
                                                                                                v2 = 0

                                                                                                for k = 1, i do
                                                                                                    v5 = a1[k]
                                                                                                    v2 = v2
                                                                                                        + (if not (v5
                                                                                                            > 0) then
                                                                                                            1
                                                                                                        else
                                                                                                            v5)
                                                                                                end

                                                                                                return (math.max(a1_2 + u242, v2 + 1))
                                                                                            end
                                                                                        end

                                                                                        v1 = #v2
                                                                                    else
                                                                                        v1 = 0
                                                                                    end

                                                                                    v2 = 0

                                                                                    for n = 1, v1 do
                                                                                        v5 = a1[n]
                                                                                        v2 = v2
                                                                                            + (if not (v5 > 0) then
                                                                                                1
                                                                                            else
                                                                                                v5)
                                                                                    end

                                                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                                                end

                                                                                v2 = a1
                                                                                v3 = math.min(a1_2, u179)

                                                                                if not (v3 <= 0) then
                                                                                    v4 = 0
                                                                                    v5 = nil
                                                                                    v6 = nil

                                                                                    for m, i5 in v2, v5, v6 do
                                                                                        v4 = v4
                                                                                            + (if not (i5 > 0) then
                                                                                                1
                                                                                            else
                                                                                                i5)

                                                                                        if v3 <= v4 then
                                                                                            v1 = m
                                                                                            v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                                            v3 = if not (v1
                                                                                                < current_2) then
                                                                                                1
                                                                                            else
                                                                                                u242
                                                                                            v4 = 0

                                                                                            for i6 = 1, v2 do
                                                                                                v7 = a1[i6]
                                                                                                v4 = v4
                                                                                                    + (if not (v7
                                                                                                        > 0) then
                                                                                                        1
                                                                                                    else
                                                                                                        v7)
                                                                                            end

                                                                                            return (math.max(a1_2 + u242, v4 + v3))
                                                                                        end
                                                                                    end

                                                                                    v1 = #v2
                                                                                else
                                                                                    v1 = 0
                                                                                end

                                                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                                v3 = if not (v1 < current_2) then
                                                                                    1
                                                                                else
                                                                                    u242
                                                                                v4 = 0

                                                                                for i7 = 1, v2 do
                                                                                    v7 = a1[i7]
                                                                                    v4 = v4
                                                                                        + (if not (v7 > 0) then
                                                                                            1
                                                                                        else
                                                                                            v7)
                                                                                end

                                                                                return (math.max(a1_2 + u242, v4 + v3))
                                                                            end)
                                                                        end
                                                                    end
                                                                end
                                                            )
                                                        end))
                                                    )
                                                end
                                            end

                                            if u71 then
                                                task.cancel(u71)
                                            end

                                            u71 = task.delay(
                                                a7 / 1000,
                                                function()
                                                    -- Line: 269
                                                    -- upvalues: u71 (ref), u41 (ref)
                                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref)
                                                    -- upvalues: a5 (upval), Y_2 (ref), current (val), u128 (upval)
                                                    -- upvalues: Y (ref), u39 (upval), u173 (upval), a1 (upval)
                                                    -- upvalues: u179 (upval), u242 (upval)
                                                    u71 = nil

                                                    if not u41 then
                                                        local Y_4

                                                        if u41 then
                                                            return
                                                        end

                                                        if not FFlagSduiProgressiveScrollMathFix then
                                                            local current_3 = if not a5 then
                                                                nil
                                                            else
                                                                a5.current
                                                            Y_4 = if current_3 ~= nil then
                                                                current_3.AbsoluteContentSize.Y
                                                            else
                                                                nil
                                                        else
                                                            Y_4 = Y_3
                                                        end

                                                        if Y_4 ~= nil then
                                                            local Y_6

                                                            if Y_4 <= 0
                                                                or (if not FFlagSduiProgressiveScrollMathFix then
                                                                    current.AbsoluteWindowSize.Y
                                                                else
                                                                    Y_2)
                                                                    <= Y_4 then
                                                                return
                                                            end

                                                            local current_4 = u128.current

                                                            if current_4 ~= nil and Y_4 == current_4 then
                                                                return
                                                            end

                                                            u128.current = Y_4
                                                            local v1 = u128

                                                            if not FFlagSduiProgressiveScrollMathFix then
                                                                local current_5 = if not a5 then
                                                                    nil
                                                                else
                                                                    a5.current
                                                                Y_6 = (if current_5 ~= nil then
                                                                    current_5.AbsoluteContentSize.Y
                                                                else
                                                                    nil)
                                                                    or current.AbsoluteCanvasSize.Y
                                                            else
                                                                Y_6 = Y_3 or Y
                                                            end

                                                            v1.current = Y_6
                                                            local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                                nil
                                                            else
                                                                u39.current

                                                            u173(function(a1_2)
                                                                -- Line: 160
                                                                -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                                -- upvalues: a1 (upval), u179 (upval), current_2 (val)
                                                                -- upvalues: u242 (upval)
                                                                -- types: a1_2: number
                                                                local v1, v2, v3, v4, v5, v6, v7

                                                                if not FFlagSduiProgressiveScrollMathFix then
                                                                    v2 = a1
                                                                    v3 = math.min(a1_2, u179)

                                                                    if not (v3 <= 0) then
                                                                        v4 = 0
                                                                        v5 = nil
                                                                        v6 = nil

                                                                        for i, j in v2, v5, v6 do
                                                                            v4 = v4
                                                                                + (if not (j > 0) then 1 else j)

                                                                            if v3 <= v4 then
                                                                                v2 = 0

                                                                                for k = 1, i do
                                                                                    v5 = a1[k]
                                                                                    v2 = v2
                                                                                        + (if not (v5 > 0) then
                                                                                            1
                                                                                        else
                                                                                            v5)
                                                                                end

                                                                                return (math.max(a1_2 + u242, v2 + 1))
                                                                            end
                                                                        end

                                                                        v1 = #v2
                                                                    else
                                                                        v1 = 0
                                                                    end

                                                                    v2 = 0

                                                                    for n = 1, v1 do
                                                                        v5 = a1[n]
                                                                        v2 = v2
                                                                            + (if not (v5 > 0) then 1 else v5)
                                                                    end

                                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                                end

                                                                v2 = a1
                                                                v3 = math.min(a1_2, u179)

                                                                if not (v3 <= 0) then
                                                                    v4 = 0
                                                                    v5 = nil
                                                                    v6 = nil

                                                                    for m, i5 in v2, v5, v6 do
                                                                        v4 = v4
                                                                            + (if not (i5 > 0) then 1 else i5)

                                                                        if v3 <= v4 then
                                                                            v1 = m
                                                                            v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                            v3 = if not (v1 < current_2) then
                                                                                1
                                                                            else
                                                                                u242
                                                                            v4 = 0

                                                                            for i6 = 1, v2 do
                                                                                v7 = a1[i6]
                                                                                v4 = v4
                                                                                    + (if not (v7 > 0) then
                                                                                        1
                                                                                    else
                                                                                        v7)
                                                                            end

                                                                            return (math.max(a1_2 + u242, v4 + v3))
                                                                        end
                                                                    end

                                                                    v1 = #v2
                                                                else
                                                                    v1 = 0
                                                                end

                                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                v3 = if not (v1 < current_2) then 1 else u242
                                                                v4 = 0

                                                                for i7 = 1, v2 do
                                                                    v7 = a1[i7]
                                                                    v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                                end

                                                                return (math.max(a1_2 + u242, v4 + v3))
                                                            end)
                                                        end
                                                    end
                                                end
                                            )

                                            if FFlagSduiProgressiveScrollMathFix then
                                                if v3 or u45.current then
                                                    showNextBatchIfNearEnd()
                                                end
                                            end

                                            return function() -- Line: 335; upvalues: u41 (ref), u71 (ref), u141 (ref)
                                                u41 = true

                                                if u71 then
                                                    task.cancel(u71)
                                                end

                                                for i, j in u141 do
                                                    j:Disconnect()
                                                end
                                            end
                                        end

                                        return nil
                                    end
                                end

                                v4 = true
                            else
                                v4 = false
                            end

                            if not v4 then
                                u53.current = a1

                                if u124.current ~= nil then
                                    u124.current = nil
                                    u128.current = nil
                                    v3 = true
                                end
                            end
                        end

                        current = if not a4 then nil else a4.current

                        if u120 and current ~= nil then
                            u41 = false

                            function readContentHeight() -- Line: 128; upvalues: a5 (upval)
                                local current

                                if (if not a5 then nil else a5.current) == nil then
                                    return nil
                                end

                                return current.AbsoluteContentSize.Y
                            end

                            Y = nil
                            Y_2 = nil
                            Y_3 = nil

                            if FFlagSduiProgressiveScrollMathFix then
                                Y = current.AbsoluteCanvasSize.Y
                                Y_2 = current.AbsoluteWindowSize.Y
                                current_4 = if not a5 then nil else a5.current
                                Y_3 = if current_4 == nil then nil else current_4.AbsoluteContentSize.Y
                            end

                            function showNextBatch()
                                -- Line: 150
                                -- upvalues: u128 (upval), FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref), Y (ref)
                                -- upvalues: a5 (upval), current (val), u39 (upval), u173 (upval), a1 (upval)
                                -- upvalues: u179 (upval), u242 (upval)
                                local Y_2
                                local v1 = u128

                                if not FFlagSduiProgressiveScrollMathFix then
                                    local current_3 = if not a5 then nil else a5.current
                                    Y_2 = (if current_3 ~= nil then
                                        current_3.AbsoluteContentSize.Y
                                    else
                                        nil)
                                        or current.AbsoluteCanvasSize.Y
                                else
                                    Y_2 = Y_3 or Y
                                end

                                v1.current = Y_2
                                local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                    nil
                                else
                                    u39.current

                                u173(function(a1_2)
                                    -- Line: 160
                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval), u179 (upval)
                                    -- upvalues: current_2 (val), u242 (upval)
                                    -- types: a1_2: number
                                    local v1, v2, v3, v4, v5, v6, v7

                                    if not FFlagSduiProgressiveScrollMathFix then
                                        v2 = a1
                                        v3 = math.min(a1_2, u179)

                                        if not (v3 <= 0) then
                                            v4 = 0
                                            v5 = nil
                                            v6 = nil

                                            for i, j in v2, v5, v6 do
                                                v4 = v4 + (if not (j > 0) then 1 else j)

                                                if v3 <= v4 then
                                                    v2 = 0

                                                    for k = 1, i do
                                                        v5 = a1[k]
                                                        v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                    end

                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                end
                                            end

                                            v1 = #v2
                                        else
                                            v1 = 0
                                        end

                                        v2 = 0

                                        for n = 1, v1 do
                                            v5 = a1[n]
                                            v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                        end

                                        return (math.max(a1_2 + u242, v2 + 1))
                                    end

                                    v2 = a1
                                    v3 = math.min(a1_2, u179)

                                    if not (v3 <= 0) then
                                        v4 = 0
                                        v5 = nil
                                        v6 = nil

                                        for m, i5 in v2, v5, v6 do
                                            v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                            if v3 <= v4 then
                                                v1 = m
                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                v3 = if not (v1 < current_2) then 1 else u242
                                                v4 = 0

                                                for i6 = 1, v2 do
                                                    v7 = a1[i6]
                                                    v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                end

                                                return (math.max(a1_2 + u242, v4 + v3))
                                            end
                                        end

                                        v1 = #v2
                                    else
                                        v1 = 0
                                    end

                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                    v3 = if not (v1 < current_2) then 1 else u242
                                    v4 = 0

                                    for i7 = 1, v2 do
                                        v7 = a1[i7]
                                        v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                    end

                                    return (math.max(a1_2 + u242, v4 + v3))
                                end)
                            end

                            function showNextBatchIfNearEnd()
                                -- Line: 187
                                -- upvalues: u41 (ref), FFlagSduiProgressiveScrollMathFix (upval), u45 (upval)
                                -- upvalues: current (val), Y (ref), Y_2 (ref), Y_3 (ref), a5 (upval), u128 (upval)
                                -- upvalues: a6 (upval), u124 (upval), u39 (upval), u173 (upval), a1 (upval)
                                -- upvalues: u179 (upval), u242 (upval)
                                local Y_5, Y_8, current_2, current_4, current_5, current_6, v1, v2, v3

                                if u41 then
                                    return
                                end

                                if FFlagSduiProgressiveScrollMathFix then
                                    u45.current = true
                                end

                                local Y_4 = current.CanvasPosition.Y

                                if FFlagSduiProgressiveScrollMathFix then
                                    Y_5 = Y
                                    v1 = Y_3 or Y_5

                                    if v1 <= 0 then
                                        return
                                    end

                                    current_4 = u128.current

                                    if current_4 ~= nil and v1 == current_4 then
                                        return
                                    end

                                    v2 = Y_5 - Y_2 - Y_4

                                    if math.max(0, a6) < v2 then
                                        return
                                    end

                                    current_5 = u124.current

                                    if current_5 ~= nil and Y_4 <= current_5 then
                                        return
                                    end

                                    if FFlagSduiProgressiveScrollMathFix then
                                        u45.current = false
                                    end

                                    u124.current = Y_4
                                    v3 = u128

                                    if not FFlagSduiProgressiveScrollMathFix then
                                        current_6 = if not a5 then nil else a5.current
                                        Y_8 = (if current_6 ~= nil then
                                            current_6.AbsoluteContentSize.Y
                                        else
                                            nil)
                                            or current.AbsoluteCanvasSize.Y
                                    else
                                        Y_8 = Y_3 or Y
                                    end

                                    v3.current = Y_8
                                    current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                        nil
                                    else
                                        u39.current

                                    u173(function(a1_2)
                                        -- Line: 160
                                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval), u179 (upval)
                                        -- upvalues: current_2 (val), u242 (upval)
                                        -- types: a1_2: number
                                        local v1, v2, v3, v4, v5, v6, v7

                                        if not FFlagSduiProgressiveScrollMathFix then
                                            v2 = a1
                                            v3 = math.min(a1_2, u179)

                                            if not (v3 <= 0) then
                                                v4 = 0
                                                v5 = nil
                                                v6 = nil

                                                for i, j in v2, v5, v6 do
                                                    v4 = v4 + (if not (j > 0) then 1 else j)

                                                    if v3 <= v4 then
                                                        v2 = 0

                                                        for k = 1, i do
                                                            v5 = a1[k]
                                                            v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                        end

                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                    end
                                                end

                                                v1 = #v2
                                            else
                                                v1 = 0
                                            end

                                            v2 = 0

                                            for n = 1, v1 do
                                                v5 = a1[n]
                                                v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                            end

                                            return (math.max(a1_2 + u242, v2 + 1))
                                        end

                                        v2 = a1
                                        v3 = math.min(a1_2, u179)

                                        if not (v3 <= 0) then
                                            v4 = 0
                                            v5 = nil
                                            v6 = nil

                                            for m, i5 in v2, v5, v6 do
                                                v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                if v3 <= v4 then
                                                    v1 = m
                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                    v3 = if not (v1 < current_2) then 1 else u242
                                                    v4 = 0

                                                    for i6 = 1, v2 do
                                                        v7 = a1[i6]
                                                        v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                    end

                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                end
                                            end

                                            v1 = #v2
                                        else
                                            v1 = 0
                                        end

                                        v2 = math.min(#a1, (math.max(v1, current_2)))
                                        v3 = if not (v1 < current_2) then 1 else u242
                                        v4 = 0

                                        for i7 = 1, v2 do
                                            v7 = a1[i7]
                                            v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                        end

                                        return (math.max(a1_2 + u242, v4 + v3))
                                    end)

                                    return
                                end

                                Y_5 = current.AbsoluteCanvasSize.Y
                                local Y_6 = current.AbsoluteWindowSize.Y
                                local current_3 = if not a5 then nil else a5.current
                                v1 = (if current_3 ~= nil then current_3.AbsoluteContentSize.Y else nil)
                                    or Y_5
                                current_4 = u128.current

                                if current_4 ~= nil and v1 == current_4 then
                                    return
                                end

                                v2 = Y_5 - Y_6 - Y_4

                                if math.max(0, a6) < v2 then
                                    return
                                end

                                current_5 = u124.current

                                if current_5 ~= nil and Y_4 <= current_5 then
                                    return
                                end

                                if FFlagSduiProgressiveScrollMathFix then
                                    u45.current = false
                                end

                                u124.current = Y_4
                                v3 = u128

                                if not FFlagSduiProgressiveScrollMathFix then
                                    current_6 = if not a5 then nil else a5.current
                                    Y_8 = (if current_6 ~= nil then
                                        current_6.AbsoluteContentSize.Y
                                    else
                                        nil)
                                        or current.AbsoluteCanvasSize.Y
                                else
                                    Y_8 = Y_3 or Y
                                end

                                v3.current = Y_8
                                current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                    nil
                                else
                                    u39.current

                                u173(function(a1_2)
                                    -- Line: 160
                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval), u179 (upval)
                                    -- upvalues: current_2 (val), u242 (upval)
                                    -- types: a1_2: number
                                    local v1, v2, v3, v4, v5, v6, v7

                                    if not FFlagSduiProgressiveScrollMathFix then
                                        v2 = a1
                                        v3 = math.min(a1_2, u179)

                                        if not (v3 <= 0) then
                                            v4 = 0
                                            v5 = nil
                                            v6 = nil

                                            for i, j in v2, v5, v6 do
                                                v4 = v4 + (if not (j > 0) then 1 else j)

                                                if v3 <= v4 then
                                                    v2 = 0

                                                    for k = 1, i do
                                                        v5 = a1[k]
                                                        v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                    end

                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                end
                                            end

                                            v1 = #v2
                                        else
                                            v1 = 0
                                        end

                                        v2 = 0

                                        for n = 1, v1 do
                                            v5 = a1[n]
                                            v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                        end

                                        return (math.max(a1_2 + u242, v2 + 1))
                                    end

                                    v2 = a1
                                    v3 = math.min(a1_2, u179)

                                    if not (v3 <= 0) then
                                        v4 = 0
                                        v5 = nil
                                        v6 = nil

                                        for m, i5 in v2, v5, v6 do
                                            v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                            if v3 <= v4 then
                                                v1 = m
                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                v3 = if not (v1 < current_2) then 1 else u242
                                                v4 = 0

                                                for i6 = 1, v2 do
                                                    v7 = a1[i6]
                                                    v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                end

                                                return (math.max(a1_2 + u242, v4 + v3))
                                            end
                                        end

                                        v1 = #v2
                                    else
                                        v1 = 0
                                    end

                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                    v3 = if not (v1 < current_2) then 1 else u242
                                    v4 = 0

                                    for i7 = 1, v2 do
                                        v7 = a1[i7]
                                        v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                    end

                                    return (math.max(a1_2 + u242, v4 + v3))
                                end)
                            end

                            function decideUnderfill()
                                -- Line: 236
                                -- upvalues: u41 (ref), FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref), a5 (upval)
                                -- upvalues: Y_2 (ref), current (val), u128 (upval), Y (ref), u39 (upval), u173 (upval)
                                -- upvalues: a1 (upval), u179 (upval), u242 (upval)
                                local Y_4

                                if u41 then
                                    return
                                end

                                if not FFlagSduiProgressiveScrollMathFix then
                                    local current_3 = if not a5 then nil else a5.current
                                    Y_4 = if current_3 ~= nil then
                                        current_3.AbsoluteContentSize.Y
                                    else
                                        nil
                                else
                                    Y_4 = Y_3
                                end

                                if Y_4 ~= nil and not (Y_4 <= 0) then
                                    local Y_6

                                    if (if not FFlagSduiProgressiveScrollMathFix then
                                        current.AbsoluteWindowSize.Y
                                    else
                                        Y_2)
                                        <= Y_4 then
                                        return
                                    end

                                    local current_4 = u128.current

                                    if current_4 ~= nil and Y_4 == current_4 then
                                        return
                                    end

                                    u128.current = Y_4
                                    local v1 = u128

                                    if not FFlagSduiProgressiveScrollMathFix then
                                        local current_5 = if not a5 then nil else a5.current
                                        Y_6 = (if current_5 ~= nil then
                                            current_5.AbsoluteContentSize.Y
                                        else
                                            nil)
                                            or current.AbsoluteCanvasSize.Y
                                    else
                                        Y_6 = Y_3 or Y
                                    end

                                    v1.current = Y_6
                                    local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                        nil
                                    else
                                        u39.current

                                    u173(function(a1_2)
                                        -- Line: 160
                                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval), u179 (upval)
                                        -- upvalues: current_2 (val), u242 (upval)
                                        -- types: a1_2: number
                                        local v1, v2, v3, v4, v5, v6, v7

                                        if not FFlagSduiProgressiveScrollMathFix then
                                            v2 = a1
                                            v3 = math.min(a1_2, u179)

                                            if not (v3 <= 0) then
                                                v4 = 0
                                                v5 = nil
                                                v6 = nil

                                                for i, j in v2, v5, v6 do
                                                    v4 = v4 + (if not (j > 0) then 1 else j)

                                                    if v3 <= v4 then
                                                        v2 = 0

                                                        for k = 1, i do
                                                            v5 = a1[k]
                                                            v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                        end

                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                    end
                                                end

                                                v1 = #v2
                                            else
                                                v1 = 0
                                            end

                                            v2 = 0

                                            for n = 1, v1 do
                                                v5 = a1[n]
                                                v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                            end

                                            return (math.max(a1_2 + u242, v2 + 1))
                                        end

                                        v2 = a1
                                        v3 = math.min(a1_2, u179)

                                        if not (v3 <= 0) then
                                            v4 = 0
                                            v5 = nil
                                            v6 = nil

                                            for m, i5 in v2, v5, v6 do
                                                v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                if v3 <= v4 then
                                                    v1 = m
                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                    v3 = if not (v1 < current_2) then 1 else u242
                                                    v4 = 0

                                                    for i6 = 1, v2 do
                                                        v7 = a1[i6]
                                                        v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                    end

                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                end
                                            end

                                            v1 = #v2
                                        else
                                            v1 = 0
                                        end

                                        v2 = math.min(#a1, (math.max(v1, current_2)))
                                        v3 = if not (v1 < current_2) then 1 else u242
                                        v4 = 0

                                        for i7 = 1, v2 do
                                            v7 = a1[i7]
                                            v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                        end

                                        return (math.max(a1_2 + u242, v4 + v3))
                                    end)
                                end
                            end

                            u71 = nil

                            function scheduleUnderfillDecision()
                                -- Line: 265
                                -- upvalues: u71 (ref), a7 (upval), u41 (ref), FFlagSduiProgressiveScrollMathFix (upval)
                                -- upvalues: Y_3 (ref), a5 (upval), Y_2 (ref), current (val), u128 (upval), Y (ref)
                                -- upvalues: u39 (upval), u173 (upval), a1 (upval), u179 (upval), u242 (upval)
                                if u71 then
                                    task.cancel(u71)
                                end

                                u71 = task.delay(
                                    a7 / 1000,
                                    function()
                                        -- Line: 269
                                        -- upvalues: u71 (upval), u41 (upval), FFlagSduiProgressiveScrollMathFix (upval)
                                        -- upvalues: Y_3 (upval), a5 (upval), Y_2 (upval), current (upval), u128 (upval)
                                        -- upvalues: Y (upval), u39 (upval), u173 (upval), a1 (upval), u179 (upval)
                                        -- upvalues: u242 (upval)
                                        u71 = nil

                                        if not u41 then
                                            local Y_4

                                            if u41 then
                                                return
                                            end

                                            if not FFlagSduiProgressiveScrollMathFix then
                                                local current_3 = if not a5 then nil else a5.current
                                                Y_4 = if current_3 ~= nil then
                                                    current_3.AbsoluteContentSize.Y
                                                else
                                                    nil
                                            else
                                                Y_4 = Y_3
                                            end

                                            if Y_4 ~= nil then
                                                local Y_6

                                                if Y_4 <= 0
                                                    or (if not FFlagSduiProgressiveScrollMathFix then
                                                        current.AbsoluteWindowSize.Y
                                                    else
                                                        Y_2)
                                                        <= Y_4 then
                                                    return
                                                end

                                                local current_4 = u128.current

                                                if current_4 ~= nil and Y_4 == current_4 then
                                                    return
                                                end

                                                u128.current = Y_4
                                                local v1 = u128

                                                if not FFlagSduiProgressiveScrollMathFix then
                                                    local current_5 = if not a5 then nil else a5.current
                                                    Y_6 = (if current_5 ~= nil then
                                                        current_5.AbsoluteContentSize.Y
                                                    else
                                                        nil)
                                                        or current.AbsoluteCanvasSize.Y
                                                else
                                                    Y_6 = Y_3 or Y
                                                end

                                                v1.current = Y_6
                                                local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                    nil
                                                else
                                                    u39.current

                                                u173(function(a1_2)
                                                    -- Line: 160
                                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval)
                                                    -- upvalues: u179 (upval), current_2 (val), u242 (upval)
                                                    -- types: a1_2: number
                                                    local v1, v2, v3, v4, v5, v6, v7

                                                    if not FFlagSduiProgressiveScrollMathFix then
                                                        v2 = a1
                                                        v3 = math.min(a1_2, u179)

                                                        if not (v3 <= 0) then
                                                            v4 = 0
                                                            v5 = nil
                                                            v6 = nil

                                                            for i, j in v2, v5, v6 do
                                                                v4 = v4 + (if not (j > 0) then 1 else j)

                                                                if v3 <= v4 then
                                                                    v2 = 0

                                                                    for k = 1, i do
                                                                        v5 = a1[k]
                                                                        v2 = v2
                                                                            + (if not (v5 > 0) then 1 else v5)
                                                                    end

                                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                                end
                                                            end

                                                            v1 = #v2
                                                        else
                                                            v1 = 0
                                                        end

                                                        v2 = 0

                                                        for n = 1, v1 do
                                                            v5 = a1[n]
                                                            v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                        end

                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                    end

                                                    v2 = a1
                                                    v3 = math.min(a1_2, u179)

                                                    if not (v3 <= 0) then
                                                        v4 = 0
                                                        v5 = nil
                                                        v6 = nil

                                                        for m, i5 in v2, v5, v6 do
                                                            v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                            if v3 <= v4 then
                                                                v1 = m
                                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                v3 = if not (v1 < current_2) then 1 else u242
                                                                v4 = 0

                                                                for i6 = 1, v2 do
                                                                    v7 = a1[i6]
                                                                    v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                                end

                                                                return (math.max(a1_2 + u242, v4 + v3))
                                                            end
                                                        end

                                                        v1 = #v2
                                                    else
                                                        v1 = 0
                                                    end

                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                    v3 = if not (v1 < current_2) then 1 else u242
                                                    v4 = 0

                                                    for i7 = 1, v2 do
                                                        v7 = a1[i7]
                                                        v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                    end

                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                end)
                                            end
                                        end
                                    end
                                )
                            end

                            if not FFlagSduiProgressiveScrollMathFix then
                                u141 = {
                                    (current:GetPropertyChangedSignal("CanvasPosition")):Connect(showNextBatchIfNearEnd),
                                    ((current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(scheduleUnderfillDecision)),
                                }

                                if a5 ~= nil and a5.current ~= nil then
                                    v2 = (a5.current:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(scheduleUnderfillDecision)
                                    table.insert(u141, v2)
                                end
                            else
                                v1 = {
                                    (current:GetPropertyChangedSignal("CanvasPosition")):Connect(showNextBatchIfNearEnd),
                                    (current:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(function()
                                        -- Line: 281
                                        -- upvalues: Y (ref), current (val), u45 (upval), showNextBatchIfNearEnd (val)
                                        -- upvalues: u71 (ref), a7 (upval), u41 (ref)
                                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref), a5 (upval)
                                        -- upvalues: Y_2 (ref), u128 (upval), u39 (upval), u173 (upval), a1 (upval)
                                        -- upvalues: u179 (upval), u242 (upval)
                                        Y = current.AbsoluteCanvasSize.Y

                                        if u45.current then
                                            showNextBatchIfNearEnd()
                                        end

                                        if u71 then
                                            task.cancel(u71)
                                        end

                                        u71 = task.delay(
                                            a7 / 1000,
                                            function()
                                                -- Line: 269
                                                -- upvalues: u71 (upval), u41 (upval)
                                                -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), Y_3 (upval)
                                                -- upvalues: a5 (upval), Y_2 (upval), current (upval), u128 (upval)
                                                -- upvalues: Y (upval), u39 (upval), u173 (upval), a1 (upval)
                                                -- upvalues: u179 (upval), u242 (upval)
                                                u71 = nil

                                                if not u41 then
                                                    local Y_4

                                                    if u41 then
                                                        return
                                                    end

                                                    if not FFlagSduiProgressiveScrollMathFix then
                                                        local current_3 = if not a5 then nil else a5.current
                                                        Y_4 = if current_3 ~= nil then
                                                            current_3.AbsoluteContentSize.Y
                                                        else
                                                            nil
                                                    else
                                                        Y_4 = Y_3
                                                    end

                                                    if Y_4 ~= nil then
                                                        local Y_6

                                                        if Y_4 <= 0
                                                            or (if not FFlagSduiProgressiveScrollMathFix then
                                                                current.AbsoluteWindowSize.Y
                                                            else
                                                                Y_2)
                                                                <= Y_4 then
                                                            return
                                                        end

                                                        local current_4 = u128.current

                                                        if current_4 ~= nil and Y_4 == current_4 then
                                                            return
                                                        end

                                                        u128.current = Y_4
                                                        local v1 = u128

                                                        if not FFlagSduiProgressiveScrollMathFix then
                                                            local current_5 = if not a5 then
                                                                nil
                                                            else
                                                                a5.current
                                                            Y_6 = (if current_5 ~= nil then
                                                                current_5.AbsoluteContentSize.Y
                                                            else
                                                                nil)
                                                                or current.AbsoluteCanvasSize.Y
                                                        else
                                                            Y_6 = Y_3 or Y
                                                        end

                                                        v1.current = Y_6
                                                        local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                            nil
                                                        else
                                                            u39.current

                                                        u173(function(a1_2)
                                                            -- Line: 160
                                                            -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                            -- upvalues: a1 (upval), u179 (upval), current_2 (val)
                                                            -- upvalues: u242 (upval)
                                                            -- types: a1_2: number
                                                            local v1, v2, v3, v4, v5, v6, v7

                                                            if not FFlagSduiProgressiveScrollMathFix then
                                                                v2 = a1
                                                                v3 = math.min(a1_2, u179)

                                                                if not (v3 <= 0) then
                                                                    v4 = 0
                                                                    v5 = nil
                                                                    v6 = nil

                                                                    for i, j in v2, v5, v6 do
                                                                        v4 = v4
                                                                            + (if not (j > 0) then 1 else j)

                                                                        if v3 <= v4 then
                                                                            v2 = 0

                                                                            for k = 1, i do
                                                                                v5 = a1[k]
                                                                                v2 = v2
                                                                                    + (if not (v5 > 0) then
                                                                                        1
                                                                                    else
                                                                                        v5)
                                                                            end

                                                                            return (math.max(a1_2 + u242, v2 + 1))
                                                                        end
                                                                    end

                                                                    v1 = #v2
                                                                else
                                                                    v1 = 0
                                                                end

                                                                v2 = 0

                                                                for n = 1, v1 do
                                                                    v5 = a1[n]
                                                                    v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                                end

                                                                return (math.max(a1_2 + u242, v2 + 1))
                                                            end

                                                            v2 = a1
                                                            v3 = math.min(a1_2, u179)

                                                            if not (v3 <= 0) then
                                                                v4 = 0
                                                                v5 = nil
                                                                v6 = nil

                                                                for m, i5 in v2, v5, v6 do
                                                                    v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                                    if v3 <= v4 then
                                                                        v1 = m
                                                                        v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                        v3 = if not (v1 < current_2) then
                                                                            1
                                                                        else
                                                                            u242
                                                                        v4 = 0

                                                                        for i6 = 1, v2 do
                                                                            v7 = a1[i6]
                                                                            v4 = v4
                                                                                + (if not (v7 > 0) then 1 else v7)
                                                                        end

                                                                        return (math.max(a1_2 + u242, v4 + v3))
                                                                    end
                                                                end

                                                                v1 = #v2
                                                            else
                                                                v1 = 0
                                                            end

                                                            v2 = math.min(#a1, (math.max(v1, current_2)))
                                                            v3 = if not (v1 < current_2) then 1 else u242
                                                            v4 = 0

                                                            for i7 = 1, v2 do
                                                                v7 = a1[i7]
                                                                v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                            end

                                                            return (math.max(a1_2 + u242, v4 + v3))
                                                        end)
                                                    end
                                                end
                                            end
                                        )
                                    end),
                                    ((current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(function()
                                        -- Line: 289
                                        -- upvalues: Y_2 (ref), current (val), u124 (upval), Y (ref), u128 (upval)
                                        -- upvalues: showNextBatchIfNearEnd (val), u71 (ref), a7 (upval), u41 (ref)
                                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref), a5 (upval)
                                        -- upvalues: u39 (upval), u173 (upval), a1 (upval), u179 (upval), u242 (upval)
                                        Y_2 = current.AbsoluteWindowSize.Y
                                        local current_2 = u124.current

                                        if current_2 ~= nil and Y - Y_2 < current_2 then
                                            u124.current = nil
                                            u128.current = nil

                                            showNextBatchIfNearEnd()
                                        end

                                        if u71 then
                                            task.cancel(u71)
                                        end

                                        u71 = task.delay(
                                            a7 / 1000,
                                            function()
                                                -- Line: 269
                                                -- upvalues: u71 (upval), u41 (upval)
                                                -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), Y_3 (upval)
                                                -- upvalues: a5 (upval), Y_2 (upval), current (upval), u128 (upval)
                                                -- upvalues: Y (upval), u39 (upval), u173 (upval), a1 (upval)
                                                -- upvalues: u179 (upval), u242 (upval)
                                                u71 = nil

                                                if not u41 then
                                                    local Y_4

                                                    if u41 then
                                                        return
                                                    end

                                                    if not FFlagSduiProgressiveScrollMathFix then
                                                        local current_3 = if not a5 then nil else a5.current
                                                        Y_4 = if current_3 ~= nil then
                                                            current_3.AbsoluteContentSize.Y
                                                        else
                                                            nil
                                                    else
                                                        Y_4 = Y_3
                                                    end

                                                    if Y_4 ~= nil then
                                                        local Y_6

                                                        if Y_4 <= 0
                                                            or (if not FFlagSduiProgressiveScrollMathFix then
                                                                current.AbsoluteWindowSize.Y
                                                            else
                                                                Y_2)
                                                                <= Y_4 then
                                                            return
                                                        end

                                                        local current_4 = u128.current

                                                        if current_4 ~= nil and Y_4 == current_4 then
                                                            return
                                                        end

                                                        u128.current = Y_4
                                                        local v1 = u128

                                                        if not FFlagSduiProgressiveScrollMathFix then
                                                            local current_5 = if not a5 then
                                                                nil
                                                            else
                                                                a5.current
                                                            Y_6 = (if current_5 ~= nil then
                                                                current_5.AbsoluteContentSize.Y
                                                            else
                                                                nil)
                                                                or current.AbsoluteCanvasSize.Y
                                                        else
                                                            Y_6 = Y_3 or Y
                                                        end

                                                        v1.current = Y_6
                                                        local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                            nil
                                                        else
                                                            u39.current

                                                        u173(function(a1_2)
                                                            -- Line: 160
                                                            -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                            -- upvalues: a1 (upval), u179 (upval), current_2 (val)
                                                            -- upvalues: u242 (upval)
                                                            -- types: a1_2: number
                                                            local v1, v2, v3, v4, v5, v6, v7

                                                            if not FFlagSduiProgressiveScrollMathFix then
                                                                v2 = a1
                                                                v3 = math.min(a1_2, u179)

                                                                if not (v3 <= 0) then
                                                                    v4 = 0
                                                                    v5 = nil
                                                                    v6 = nil

                                                                    for i, j in v2, v5, v6 do
                                                                        v4 = v4
                                                                            + (if not (j > 0) then 1 else j)

                                                                        if v3 <= v4 then
                                                                            v2 = 0

                                                                            for k = 1, i do
                                                                                v5 = a1[k]
                                                                                v2 = v2
                                                                                    + (if not (v5 > 0) then
                                                                                        1
                                                                                    else
                                                                                        v5)
                                                                            end

                                                                            return (math.max(a1_2 + u242, v2 + 1))
                                                                        end
                                                                    end

                                                                    v1 = #v2
                                                                else
                                                                    v1 = 0
                                                                end

                                                                v2 = 0

                                                                for n = 1, v1 do
                                                                    v5 = a1[n]
                                                                    v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                                end

                                                                return (math.max(a1_2 + u242, v2 + 1))
                                                            end

                                                            v2 = a1
                                                            v3 = math.min(a1_2, u179)

                                                            if not (v3 <= 0) then
                                                                v4 = 0
                                                                v5 = nil
                                                                v6 = nil

                                                                for m, i5 in v2, v5, v6 do
                                                                    v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                                    if v3 <= v4 then
                                                                        v1 = m
                                                                        v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                        v3 = if not (v1 < current_2) then
                                                                            1
                                                                        else
                                                                            u242
                                                                        v4 = 0

                                                                        for i6 = 1, v2 do
                                                                            v7 = a1[i6]
                                                                            v4 = v4
                                                                                + (if not (v7 > 0) then 1 else v7)
                                                                        end

                                                                        return (math.max(a1_2 + u242, v4 + v3))
                                                                    end
                                                                end

                                                                v1 = #v2
                                                            else
                                                                v1 = 0
                                                            end

                                                            v2 = math.min(#a1, (math.max(v1, current_2)))
                                                            v3 = if not (v1 < current_2) then 1 else u242
                                                            v4 = 0

                                                            for i7 = 1, v2 do
                                                                v7 = a1[i7]
                                                                v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                            end

                                                            return (math.max(a1_2 + u242, v4 + v3))
                                                        end)
                                                    end
                                                end
                                            end
                                        )
                                    end)),
                                }
                                current_2 = a5

                                if current_2 then
                                    current_2 = a5.current
                                end

                                if current_2 ~= nil then
                                    table.insert(
                                        v1,
                                        ((current_2:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
                                            -- Line: 305
                                            -- upvalues: Y_3 (ref), current_2 (val), u45 (upval)
                                            -- upvalues: showNextBatchIfNearEnd (val), u71 (ref), a7 (upval), u41 (ref)
                                            -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a5 (upval)
                                            -- upvalues: Y_2 (ref), current (val), u128 (upval), Y (ref), u39 (upval)
                                            -- upvalues: u173 (upval), a1 (upval), u179 (upval), u242 (upval)
                                            Y_3 = current_2.AbsoluteContentSize.Y

                                            if u45.current then
                                                showNextBatchIfNearEnd()
                                            end

                                            if u71 then
                                                task.cancel(u71)
                                            end

                                            u71 = task.delay(
                                                a7 / 1000,
                                                function()
                                                    -- Line: 269
                                                    -- upvalues: u71 (upval), u41 (upval)
                                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), Y_3 (upval)
                                                    -- upvalues: a5 (upval), Y_2 (upval), current (upval), u128 (upval)
                                                    -- upvalues: Y (upval), u39 (upval), u173 (upval), a1 (upval)
                                                    -- upvalues: u179 (upval), u242 (upval)
                                                    u71 = nil

                                                    if not u41 then
                                                        local Y_4

                                                        if u41 then
                                                            return
                                                        end

                                                        if not FFlagSduiProgressiveScrollMathFix then
                                                            local current_3 = if not a5 then
                                                                nil
                                                            else
                                                                a5.current
                                                            Y_4 = if current_3 ~= nil then
                                                                current_3.AbsoluteContentSize.Y
                                                            else
                                                                nil
                                                        else
                                                            Y_4 = Y_3
                                                        end

                                                        if Y_4 ~= nil then
                                                            local Y_6

                                                            if Y_4 <= 0
                                                                or (if not FFlagSduiProgressiveScrollMathFix then
                                                                    current.AbsoluteWindowSize.Y
                                                                else
                                                                    Y_2)
                                                                    <= Y_4 then
                                                                return
                                                            end

                                                            local current_4 = u128.current

                                                            if current_4 ~= nil and Y_4 == current_4 then
                                                                return
                                                            end

                                                            u128.current = Y_4
                                                            local v1 = u128

                                                            if not FFlagSduiProgressiveScrollMathFix then
                                                                local current_5 = if not a5 then
                                                                    nil
                                                                else
                                                                    a5.current
                                                                Y_6 = (if current_5 ~= nil then
                                                                    current_5.AbsoluteContentSize.Y
                                                                else
                                                                    nil)
                                                                    or current.AbsoluteCanvasSize.Y
                                                            else
                                                                Y_6 = Y_3 or Y
                                                            end

                                                            v1.current = Y_6
                                                            local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                                nil
                                                            else
                                                                u39.current

                                                            u173(function(a1_2)
                                                                -- Line: 160
                                                                -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                                -- upvalues: a1 (upval), u179 (upval), current_2 (val)
                                                                -- upvalues: u242 (upval)
                                                                -- types: a1_2: number
                                                                local v1, v2, v3, v4, v5, v6, v7

                                                                if not FFlagSduiProgressiveScrollMathFix then
                                                                    v2 = a1
                                                                    v3 = math.min(a1_2, u179)

                                                                    if not (v3 <= 0) then
                                                                        v4 = 0
                                                                        v5 = nil
                                                                        v6 = nil

                                                                        for i, j in v2, v5, v6 do
                                                                            v4 = v4
                                                                                + (if not (j > 0) then 1 else j)

                                                                            if v3 <= v4 then
                                                                                v2 = 0

                                                                                for k = 1, i do
                                                                                    v5 = a1[k]
                                                                                    v2 = v2
                                                                                        + (if not (v5 > 0) then
                                                                                            1
                                                                                        else
                                                                                            v5)
                                                                                end

                                                                                return (math.max(a1_2 + u242, v2 + 1))
                                                                            end
                                                                        end

                                                                        v1 = #v2
                                                                    else
                                                                        v1 = 0
                                                                    end

                                                                    v2 = 0

                                                                    for n = 1, v1 do
                                                                        v5 = a1[n]
                                                                        v2 = v2
                                                                            + (if not (v5 > 0) then 1 else v5)
                                                                    end

                                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                                end

                                                                v2 = a1
                                                                v3 = math.min(a1_2, u179)

                                                                if not (v3 <= 0) then
                                                                    v4 = 0
                                                                    v5 = nil
                                                                    v6 = nil

                                                                    for m, i5 in v2, v5, v6 do
                                                                        v4 = v4
                                                                            + (if not (i5 > 0) then 1 else i5)

                                                                        if v3 <= v4 then
                                                                            v1 = m
                                                                            v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                            v3 = if not (v1 < current_2) then
                                                                                1
                                                                            else
                                                                                u242
                                                                            v4 = 0

                                                                            for i6 = 1, v2 do
                                                                                v7 = a1[i6]
                                                                                v4 = v4
                                                                                    + (if not (v7 > 0) then
                                                                                        1
                                                                                    else
                                                                                        v7)
                                                                            end

                                                                            return (math.max(a1_2 + u242, v4 + v3))
                                                                        end
                                                                    end

                                                                    v1 = #v2
                                                                else
                                                                    v1 = 0
                                                                end

                                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                v3 = if not (v1 < current_2) then 1 else u242
                                                                v4 = 0

                                                                for i7 = 1, v2 do
                                                                    v7 = a1[i7]
                                                                    v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                                end

                                                                return (math.max(a1_2 + u242, v4 + v3))
                                                            end)
                                                        end
                                                    end
                                                end
                                            )
                                        end))
                                    )
                                end
                            end

                            if u71 then
                                task.cancel(u71)
                            end

                            u71 = task.delay(
                                a7 / 1000,
                                function()
                                    -- Line: 269
                                    -- upvalues: u71 (ref), u41 (ref), FFlagSduiProgressiveScrollMathFix (upval)
                                    -- upvalues: Y_3 (ref), a5 (upval), Y_2 (ref), current (val), u128 (upval), Y (ref)
                                    -- upvalues: u39 (upval), u173 (upval), a1 (upval), u179 (upval), u242 (upval)
                                    u71 = nil

                                    if not u41 then
                                        local Y_4

                                        if u41 then
                                            return
                                        end

                                        if not FFlagSduiProgressiveScrollMathFix then
                                            local current_3 = if not a5 then nil else a5.current
                                            Y_4 = if current_3 ~= nil then
                                                current_3.AbsoluteContentSize.Y
                                            else
                                                nil
                                        else
                                            Y_4 = Y_3
                                        end

                                        if Y_4 ~= nil then
                                            local Y_6

                                            if Y_4 <= 0
                                                or (if not FFlagSduiProgressiveScrollMathFix then
                                                    current.AbsoluteWindowSize.Y
                                                else
                                                    Y_2)
                                                    <= Y_4 then
                                                return
                                            end

                                            local current_4 = u128.current

                                            if current_4 ~= nil and Y_4 == current_4 then
                                                return
                                            end

                                            u128.current = Y_4
                                            local v1 = u128

                                            if not FFlagSduiProgressiveScrollMathFix then
                                                local current_5 = if not a5 then nil else a5.current
                                                Y_6 = (if current_5 ~= nil then
                                                    current_5.AbsoluteContentSize.Y
                                                else
                                                    nil)
                                                    or current.AbsoluteCanvasSize.Y
                                            else
                                                Y_6 = Y_3 or Y
                                            end

                                            v1.current = Y_6
                                            local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                nil
                                            else
                                                u39.current

                                            u173(function(a1_2)
                                                -- Line: 160
                                                -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval)
                                                -- upvalues: u179 (upval), current_2 (val), u242 (upval)
                                                -- types: a1_2: number
                                                local v1, v2, v3, v4, v5, v6, v7

                                                if not FFlagSduiProgressiveScrollMathFix then
                                                    v2 = a1
                                                    v3 = math.min(a1_2, u179)

                                                    if not (v3 <= 0) then
                                                        v4 = 0
                                                        v5 = nil
                                                        v6 = nil

                                                        for i, j in v2, v5, v6 do
                                                            v4 = v4 + (if not (j > 0) then 1 else j)

                                                            if v3 <= v4 then
                                                                v2 = 0

                                                                for k = 1, i do
                                                                    v5 = a1[k]
                                                                    v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                                end

                                                                return (math.max(a1_2 + u242, v2 + 1))
                                                            end
                                                        end

                                                        v1 = #v2
                                                    else
                                                        v1 = 0
                                                    end

                                                    v2 = 0

                                                    for n = 1, v1 do
                                                        v5 = a1[n]
                                                        v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                    end

                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                end

                                                v2 = a1
                                                v3 = math.min(a1_2, u179)

                                                if not (v3 <= 0) then
                                                    v4 = 0
                                                    v5 = nil
                                                    v6 = nil

                                                    for m, i5 in v2, v5, v6 do
                                                        v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                        if v3 <= v4 then
                                                            v1 = m
                                                            v2 = math.min(#a1, (math.max(v1, current_2)))
                                                            v3 = if not (v1 < current_2) then 1 else u242
                                                            v4 = 0

                                                            for i6 = 1, v2 do
                                                                v7 = a1[i6]
                                                                v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                            end

                                                            return (math.max(a1_2 + u242, v4 + v3))
                                                        end
                                                    end

                                                    v1 = #v2
                                                else
                                                    v1 = 0
                                                end

                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                v3 = if not (v1 < current_2) then 1 else u242
                                                v4 = 0

                                                for i7 = 1, v2 do
                                                    v7 = a1[i7]
                                                    v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                end

                                                return (math.max(a1_2 + u242, v4 + v3))
                                            end)
                                        end
                                    end
                                end
                            )

                            if FFlagSduiProgressiveScrollMathFix then
                                if v3 or u45.current then
                                    showNextBatchIfNearEnd()
                                end
                            end

                            return function() -- Line: 335; upvalues: u41 (ref), u71 (ref), u141 (ref)
                                u41 = true

                                if u71 then
                                    task.cancel(u71)
                                end

                                for i, j in u141 do
                                    j:Disconnect()
                                end
                            end
                        end

                        return nil
                    end,
                    v2
                )

                return current, u120
            end
        end

        current = #a1
    else
        current = 0
    end

    if FFlagSduiProgressiveScrollMathFix and v6 > 0 then
        if v6 < u39.current then
            u39.current = v6
        end

        if not (current < u39.current) then
            u39.current = current
        else
            current = u39.current
        end
    end

    u120 = current < v6
    u124 = React.useRef(nil)
    u128 = React.useRef(nil)
    v2 = {u120, u242, u179, a4, a5, a6, a1, a7}

    React.useEffect(
        function()
            -- Line: 103
            -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), u53 (val), a1 (val), u124 (val), u128 (val)
            -- upvalues: a4 (val), u120 (val), a5 (val), u39 (val), u173 (val), u179 (ref), u242 (val), u45 (val)
            -- upvalues: a6 (val), a7 (val)
            local Y, Y_2, Y_3, current, current_2, current_4, decideUnderfill, readContentHeight,
                scheduleUnderfillDecision, showNextBatch, showNextBatchIfNearEnd, u141, u41, u71, v1, v2
            local v3 = nil

            if FFlagSduiProgressiveScrollMathFix then
                local v4
                local current_3 = u53.current
                local v5 = a1

                if current_3 == v5 then
                    v4 = true
                elseif #current_3 == #v5 then
                    local v6 = #current_3

                    for i = 1, v6 do
                        if current_3[i] ~= v5[i] then
                            if true then
                                u53.current = a1

                                if u124.current ~= nil then
                                    u124.current = nil
                                    u128.current = nil
                                    v3 = true
                                end
                            end

                            current = if not a4 then nil else a4.current

                            if u120 and current ~= nil then
                                u41 = false

                                function readContentHeight() -- Line: 128; upvalues: a5 (upval)
                                    local current

                                    if (if not a5 then nil else a5.current) == nil then
                                        return nil
                                    end

                                    return current.AbsoluteContentSize.Y
                                end

                                Y = nil
                                Y_2 = nil
                                Y_3 = nil

                                if FFlagSduiProgressiveScrollMathFix then
                                    Y = current.AbsoluteCanvasSize.Y
                                    Y_2 = current.AbsoluteWindowSize.Y
                                    current_4 = if not a5 then nil else a5.current
                                    Y_3 = if current_4 == nil then
                                        nil
                                    else
                                        current_4.AbsoluteContentSize.Y
                                end

                                function showNextBatch()
                                    -- Line: 150
                                    -- upvalues: u128 (upval), FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref)
                                    -- upvalues: Y (ref), a5 (upval), current (val), u39 (upval), u173 (upval)
                                    -- upvalues: a1 (upval), u179 (upval), u242 (upval)
                                    local Y_2
                                    local v1 = u128

                                    if not FFlagSduiProgressiveScrollMathFix then
                                        local current_3 = if not a5 then nil else a5.current
                                        Y_2 = (if current_3 ~= nil then
                                            current_3.AbsoluteContentSize.Y
                                        else
                                            nil)
                                            or current.AbsoluteCanvasSize.Y
                                    else
                                        Y_2 = Y_3 or Y
                                    end

                                    v1.current = Y_2
                                    local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                        nil
                                    else
                                        u39.current

                                    u173(function(a1_2)
                                        -- Line: 160
                                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval), u179 (upval)
                                        -- upvalues: current_2 (val), u242 (upval)
                                        -- types: a1_2: number
                                        local v1, v2, v3, v4, v5, v6, v7

                                        if not FFlagSduiProgressiveScrollMathFix then
                                            v2 = a1
                                            v3 = math.min(a1_2, u179)

                                            if not (v3 <= 0) then
                                                v4 = 0
                                                v5 = nil
                                                v6 = nil

                                                for i, j in v2, v5, v6 do
                                                    v4 = v4 + (if not (j > 0) then 1 else j)

                                                    if v3 <= v4 then
                                                        v2 = 0

                                                        for k = 1, i do
                                                            v5 = a1[k]
                                                            v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                        end

                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                    end
                                                end

                                                v1 = #v2
                                            else
                                                v1 = 0
                                            end

                                            v2 = 0

                                            for n = 1, v1 do
                                                v5 = a1[n]
                                                v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                            end

                                            return (math.max(a1_2 + u242, v2 + 1))
                                        end

                                        v2 = a1
                                        v3 = math.min(a1_2, u179)

                                        if not (v3 <= 0) then
                                            v4 = 0
                                            v5 = nil
                                            v6 = nil

                                            for m, i5 in v2, v5, v6 do
                                                v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                if v3 <= v4 then
                                                    v1 = m
                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                    v3 = if not (v1 < current_2) then 1 else u242
                                                    v4 = 0

                                                    for i6 = 1, v2 do
                                                        v7 = a1[i6]
                                                        v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                    end

                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                end
                                            end

                                            v1 = #v2
                                        else
                                            v1 = 0
                                        end

                                        v2 = math.min(#a1, (math.max(v1, current_2)))
                                        v3 = if not (v1 < current_2) then 1 else u242
                                        v4 = 0

                                        for i7 = 1, v2 do
                                            v7 = a1[i7]
                                            v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                        end

                                        return (math.max(a1_2 + u242, v4 + v3))
                                    end)
                                end

                                function showNextBatchIfNearEnd()
                                    -- Line: 187
                                    -- upvalues: u41 (ref), FFlagSduiProgressiveScrollMathFix (upval), u45 (upval)
                                    -- upvalues: current (val), Y (ref), Y_2 (ref), Y_3 (ref), a5 (upval), u128 (upval)
                                    -- upvalues: a6 (upval), u124 (upval), u39 (upval), u173 (upval), a1 (upval)
                                    -- upvalues: u179 (upval), u242 (upval)
                                    local Y_5, Y_8, current_2, current_4, current_5, current_6, v1, v2, v3

                                    if u41 then
                                        return
                                    end

                                    if FFlagSduiProgressiveScrollMathFix then
                                        u45.current = true
                                    end

                                    local Y_4 = current.CanvasPosition.Y

                                    if FFlagSduiProgressiveScrollMathFix then
                                        Y_5 = Y
                                        v1 = Y_3 or Y_5

                                        if v1 <= 0 then
                                            return
                                        end

                                        current_4 = u128.current

                                        if current_4 ~= nil and v1 == current_4 then
                                            return
                                        end

                                        v2 = Y_5 - Y_2 - Y_4

                                        if math.max(0, a6) < v2 then
                                            return
                                        end

                                        current_5 = u124.current

                                        if current_5 ~= nil and Y_4 <= current_5 then
                                            return
                                        end

                                        if FFlagSduiProgressiveScrollMathFix then
                                            u45.current = false
                                        end

                                        u124.current = Y_4
                                        v3 = u128

                                        if not FFlagSduiProgressiveScrollMathFix then
                                            current_6 = if not a5 then nil else a5.current
                                            Y_8 = (if current_6 ~= nil then
                                                current_6.AbsoluteContentSize.Y
                                            else
                                                nil)
                                                or current.AbsoluteCanvasSize.Y
                                        else
                                            Y_8 = Y_3 or Y
                                        end

                                        v3.current = Y_8
                                        current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                            nil
                                        else
                                            u39.current

                                        u173(function(a1_2)
                                            -- Line: 160
                                            -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval)
                                            -- upvalues: u179 (upval), current_2 (val), u242 (upval)
                                            -- types: a1_2: number
                                            local v1, v2, v3, v4, v5, v6, v7

                                            if not FFlagSduiProgressiveScrollMathFix then
                                                v2 = a1
                                                v3 = math.min(a1_2, u179)

                                                if not (v3 <= 0) then
                                                    v4 = 0
                                                    v5 = nil
                                                    v6 = nil

                                                    for i, j in v2, v5, v6 do
                                                        v4 = v4 + (if not (j > 0) then 1 else j)

                                                        if v3 <= v4 then
                                                            v2 = 0

                                                            for k = 1, i do
                                                                v5 = a1[k]
                                                                v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                            end

                                                            return (math.max(a1_2 + u242, v2 + 1))
                                                        end
                                                    end

                                                    v1 = #v2
                                                else
                                                    v1 = 0
                                                end

                                                v2 = 0

                                                for n = 1, v1 do
                                                    v5 = a1[n]
                                                    v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                end

                                                return (math.max(a1_2 + u242, v2 + 1))
                                            end

                                            v2 = a1
                                            v3 = math.min(a1_2, u179)

                                            if not (v3 <= 0) then
                                                v4 = 0
                                                v5 = nil
                                                v6 = nil

                                                for m, i5 in v2, v5, v6 do
                                                    v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                    if v3 <= v4 then
                                                        v1 = m
                                                        v2 = math.min(#a1, (math.max(v1, current_2)))
                                                        v3 = if not (v1 < current_2) then 1 else u242
                                                        v4 = 0

                                                        for i6 = 1, v2 do
                                                            v7 = a1[i6]
                                                            v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                        end

                                                        return (math.max(a1_2 + u242, v4 + v3))
                                                    end
                                                end

                                                v1 = #v2
                                            else
                                                v1 = 0
                                            end

                                            v2 = math.min(#a1, (math.max(v1, current_2)))
                                            v3 = if not (v1 < current_2) then 1 else u242
                                            v4 = 0

                                            for i7 = 1, v2 do
                                                v7 = a1[i7]
                                                v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                            end

                                            return (math.max(a1_2 + u242, v4 + v3))
                                        end)

                                        return
                                    end

                                    Y_5 = current.AbsoluteCanvasSize.Y
                                    local Y_6 = current.AbsoluteWindowSize.Y
                                    local current_3 = if not a5 then nil else a5.current
                                    v1 = (if current_3 ~= nil then
                                        current_3.AbsoluteContentSize.Y
                                    else
                                        nil)
                                        or Y_5
                                    current_4 = u128.current

                                    if current_4 ~= nil and v1 == current_4 then
                                        return
                                    end

                                    v2 = Y_5 - Y_6 - Y_4

                                    if math.max(0, a6) < v2 then
                                        return
                                    end

                                    current_5 = u124.current

                                    if current_5 ~= nil and Y_4 <= current_5 then
                                        return
                                    end

                                    if FFlagSduiProgressiveScrollMathFix then
                                        u45.current = false
                                    end

                                    u124.current = Y_4
                                    v3 = u128

                                    if not FFlagSduiProgressiveScrollMathFix then
                                        current_6 = if not a5 then nil else a5.current
                                        Y_8 = (if current_6 ~= nil then
                                            current_6.AbsoluteContentSize.Y
                                        else
                                            nil)
                                            or current.AbsoluteCanvasSize.Y
                                    else
                                        Y_8 = Y_3 or Y
                                    end

                                    v3.current = Y_8
                                    current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                        nil
                                    else
                                        u39.current

                                    u173(function(a1_2)
                                        -- Line: 160
                                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval), u179 (upval)
                                        -- upvalues: current_2 (val), u242 (upval)
                                        -- types: a1_2: number
                                        local v1, v2, v3, v4, v5, v6, v7

                                        if not FFlagSduiProgressiveScrollMathFix then
                                            v2 = a1
                                            v3 = math.min(a1_2, u179)

                                            if not (v3 <= 0) then
                                                v4 = 0
                                                v5 = nil
                                                v6 = nil

                                                for i, j in v2, v5, v6 do
                                                    v4 = v4 + (if not (j > 0) then 1 else j)

                                                    if v3 <= v4 then
                                                        v2 = 0

                                                        for k = 1, i do
                                                            v5 = a1[k]
                                                            v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                        end

                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                    end
                                                end

                                                v1 = #v2
                                            else
                                                v1 = 0
                                            end

                                            v2 = 0

                                            for n = 1, v1 do
                                                v5 = a1[n]
                                                v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                            end

                                            return (math.max(a1_2 + u242, v2 + 1))
                                        end

                                        v2 = a1
                                        v3 = math.min(a1_2, u179)

                                        if not (v3 <= 0) then
                                            v4 = 0
                                            v5 = nil
                                            v6 = nil

                                            for m, i5 in v2, v5, v6 do
                                                v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                if v3 <= v4 then
                                                    v1 = m
                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                    v3 = if not (v1 < current_2) then 1 else u242
                                                    v4 = 0

                                                    for i6 = 1, v2 do
                                                        v7 = a1[i6]
                                                        v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                    end

                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                end
                                            end

                                            v1 = #v2
                                        else
                                            v1 = 0
                                        end

                                        v2 = math.min(#a1, (math.max(v1, current_2)))
                                        v3 = if not (v1 < current_2) then 1 else u242
                                        v4 = 0

                                        for i7 = 1, v2 do
                                            v7 = a1[i7]
                                            v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                        end

                                        return (math.max(a1_2 + u242, v4 + v3))
                                    end)
                                end

                                function decideUnderfill()
                                    -- Line: 236
                                    -- upvalues: u41 (ref), FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref)
                                    -- upvalues: a5 (upval), Y_2 (ref), current (val), u128 (upval), Y (ref)
                                    -- upvalues: u39 (upval), u173 (upval), a1 (upval), u179 (upval), u242 (upval)
                                    local Y_4

                                    if u41 then
                                        return
                                    end

                                    if not FFlagSduiProgressiveScrollMathFix then
                                        local current_3 = if not a5 then nil else a5.current
                                        Y_4 = if current_3 ~= nil then
                                            current_3.AbsoluteContentSize.Y
                                        else
                                            nil
                                    else
                                        Y_4 = Y_3
                                    end

                                    if Y_4 ~= nil and not (Y_4 <= 0) then
                                        local Y_6

                                        if (if not FFlagSduiProgressiveScrollMathFix then
                                            current.AbsoluteWindowSize.Y
                                        else
                                            Y_2)
                                            <= Y_4 then
                                            return
                                        end

                                        local current_4 = u128.current

                                        if current_4 ~= nil and Y_4 == current_4 then
                                            return
                                        end

                                        u128.current = Y_4
                                        local v1 = u128

                                        if not FFlagSduiProgressiveScrollMathFix then
                                            local current_5 = if not a5 then nil else a5.current
                                            Y_6 = (if current_5 ~= nil then
                                                current_5.AbsoluteContentSize.Y
                                            else
                                                nil)
                                                or current.AbsoluteCanvasSize.Y
                                        else
                                            Y_6 = Y_3 or Y
                                        end

                                        v1.current = Y_6
                                        local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                            nil
                                        else
                                            u39.current

                                        u173(function(a1_2)
                                            -- Line: 160
                                            -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval)
                                            -- upvalues: u179 (upval), current_2 (val), u242 (upval)
                                            -- types: a1_2: number
                                            local v1, v2, v3, v4, v5, v6, v7

                                            if not FFlagSduiProgressiveScrollMathFix then
                                                v2 = a1
                                                v3 = math.min(a1_2, u179)

                                                if not (v3 <= 0) then
                                                    v4 = 0
                                                    v5 = nil
                                                    v6 = nil

                                                    for i, j in v2, v5, v6 do
                                                        v4 = v4 + (if not (j > 0) then 1 else j)

                                                        if v3 <= v4 then
                                                            v2 = 0

                                                            for k = 1, i do
                                                                v5 = a1[k]
                                                                v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                            end

                                                            return (math.max(a1_2 + u242, v2 + 1))
                                                        end
                                                    end

                                                    v1 = #v2
                                                else
                                                    v1 = 0
                                                end

                                                v2 = 0

                                                for n = 1, v1 do
                                                    v5 = a1[n]
                                                    v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                end

                                                return (math.max(a1_2 + u242, v2 + 1))
                                            end

                                            v2 = a1
                                            v3 = math.min(a1_2, u179)

                                            if not (v3 <= 0) then
                                                v4 = 0
                                                v5 = nil
                                                v6 = nil

                                                for m, i5 in v2, v5, v6 do
                                                    v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                    if v3 <= v4 then
                                                        v1 = m
                                                        v2 = math.min(#a1, (math.max(v1, current_2)))
                                                        v3 = if not (v1 < current_2) then 1 else u242
                                                        v4 = 0

                                                        for i6 = 1, v2 do
                                                            v7 = a1[i6]
                                                            v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                        end

                                                        return (math.max(a1_2 + u242, v4 + v3))
                                                    end
                                                end

                                                v1 = #v2
                                            else
                                                v1 = 0
                                            end

                                            v2 = math.min(#a1, (math.max(v1, current_2)))
                                            v3 = if not (v1 < current_2) then 1 else u242
                                            v4 = 0

                                            for i7 = 1, v2 do
                                                v7 = a1[i7]
                                                v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                            end

                                            return (math.max(a1_2 + u242, v4 + v3))
                                        end)
                                    end
                                end

                                u71 = nil

                                function scheduleUnderfillDecision()
                                    -- Line: 265
                                    -- upvalues: u71 (ref), a7 (upval), u41 (ref)
                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref), a5 (upval)
                                    -- upvalues: Y_2 (ref), current (val), u128 (upval), Y (ref), u39 (upval)
                                    -- upvalues: u173 (upval), a1 (upval), u179 (upval), u242 (upval)
                                    if u71 then
                                        task.cancel(u71)
                                    end

                                    u71 = task.delay(
                                        a7 / 1000,
                                        function()
                                            -- Line: 269
                                            -- upvalues: u71 (upval), u41 (upval)
                                            -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), Y_3 (upval)
                                            -- upvalues: a5 (upval), Y_2 (upval), current (upval), u128 (upval)
                                            -- upvalues: Y (upval), u39 (upval), u173 (upval), a1 (upval), u179 (upval)
                                            -- upvalues: u242 (upval)
                                            u71 = nil

                                            if not u41 then
                                                local Y_4

                                                if u41 then
                                                    return
                                                end

                                                if not FFlagSduiProgressiveScrollMathFix then
                                                    local current_3 = if not a5 then nil else a5.current
                                                    Y_4 = if current_3 ~= nil then
                                                        current_3.AbsoluteContentSize.Y
                                                    else
                                                        nil
                                                else
                                                    Y_4 = Y_3
                                                end

                                                if Y_4 ~= nil then
                                                    local Y_6

                                                    if Y_4 <= 0
                                                        or (if not FFlagSduiProgressiveScrollMathFix then
                                                            current.AbsoluteWindowSize.Y
                                                        else
                                                            Y_2)
                                                            <= Y_4 then
                                                        return
                                                    end

                                                    local current_4 = u128.current

                                                    if current_4 ~= nil and Y_4 == current_4 then
                                                        return
                                                    end

                                                    u128.current = Y_4
                                                    local v1 = u128

                                                    if not FFlagSduiProgressiveScrollMathFix then
                                                        local current_5 = if not a5 then nil else a5.current
                                                        Y_6 = (if current_5 ~= nil then
                                                            current_5.AbsoluteContentSize.Y
                                                        else
                                                            nil)
                                                            or current.AbsoluteCanvasSize.Y
                                                    else
                                                        Y_6 = Y_3 or Y
                                                    end

                                                    v1.current = Y_6
                                                    local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                        nil
                                                    else
                                                        u39.current

                                                    u173(function(a1_2)
                                                        -- Line: 160
                                                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                        -- upvalues: a1 (upval), u179 (upval), current_2 (val)
                                                        -- upvalues: u242 (upval)
                                                        -- types: a1_2: number
                                                        local v1, v2, v3, v4, v5, v6, v7

                                                        if not FFlagSduiProgressiveScrollMathFix then
                                                            v2 = a1
                                                            v3 = math.min(a1_2, u179)

                                                            if not (v3 <= 0) then
                                                                v4 = 0
                                                                v5 = nil
                                                                v6 = nil

                                                                for i, j in v2, v5, v6 do
                                                                    v4 = v4 + (if not (j > 0) then 1 else j)

                                                                    if v3 <= v4 then
                                                                        v2 = 0

                                                                        for k = 1, i do
                                                                            v5 = a1[k]
                                                                            v2 = v2
                                                                                + (if not (v5 > 0) then 1 else v5)
                                                                        end

                                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                                    end
                                                                end

                                                                v1 = #v2
                                                            else
                                                                v1 = 0
                                                            end

                                                            v2 = 0

                                                            for n = 1, v1 do
                                                                v5 = a1[n]
                                                                v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                            end

                                                            return (math.max(a1_2 + u242, v2 + 1))
                                                        end

                                                        v2 = a1
                                                        v3 = math.min(a1_2, u179)

                                                        if not (v3 <= 0) then
                                                            v4 = 0
                                                            v5 = nil
                                                            v6 = nil

                                                            for m, i5 in v2, v5, v6 do
                                                                v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                                if v3 <= v4 then
                                                                    v1 = m
                                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                    v3 = if not (v1 < current_2) then
                                                                        1
                                                                    else
                                                                        u242
                                                                    v4 = 0

                                                                    for i6 = 1, v2 do
                                                                        v7 = a1[i6]
                                                                        v4 = v4
                                                                            + (if not (v7 > 0) then 1 else v7)
                                                                    end

                                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                                end
                                                            end

                                                            v1 = #v2
                                                        else
                                                            v1 = 0
                                                        end

                                                        v2 = math.min(#a1, (math.max(v1, current_2)))
                                                        v3 = if not (v1 < current_2) then 1 else u242
                                                        v4 = 0

                                                        for i7 = 1, v2 do
                                                            v7 = a1[i7]
                                                            v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                        end

                                                        return (math.max(a1_2 + u242, v4 + v3))
                                                    end)
                                                end
                                            end
                                        end
                                    )
                                end

                                if not FFlagSduiProgressiveScrollMathFix then
                                    u141 = {
                                        (current:GetPropertyChangedSignal("CanvasPosition")):Connect(showNextBatchIfNearEnd),
                                        ((current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(scheduleUnderfillDecision)),
                                    }

                                    if a5 ~= nil and a5.current ~= nil then
                                        v2 = (a5.current:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(scheduleUnderfillDecision)
                                        table.insert(u141, v2)
                                    end
                                else
                                    v1 = {
                                        (current:GetPropertyChangedSignal("CanvasPosition")):Connect(showNextBatchIfNearEnd),
                                        (current:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(function()
                                            -- Line: 281
                                            -- upvalues: Y (ref), current (val), u45 (upval)
                                            -- upvalues: showNextBatchIfNearEnd (val), u71 (ref), a7 (upval), u41 (ref)
                                            -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref)
                                            -- upvalues: a5 (upval), Y_2 (ref), u128 (upval), u39 (upval), u173 (upval)
                                            -- upvalues: a1 (upval), u179 (upval), u242 (upval)
                                            Y = current.AbsoluteCanvasSize.Y

                                            if u45.current then
                                                showNextBatchIfNearEnd()
                                            end

                                            if u71 then
                                                task.cancel(u71)
                                            end

                                            u71 = task.delay(
                                                a7 / 1000,
                                                function()
                                                    -- Line: 269
                                                    -- upvalues: u71 (upval), u41 (upval)
                                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), Y_3 (upval)
                                                    -- upvalues: a5 (upval), Y_2 (upval), current (upval), u128 (upval)
                                                    -- upvalues: Y (upval), u39 (upval), u173 (upval), a1 (upval)
                                                    -- upvalues: u179 (upval), u242 (upval)
                                                    u71 = nil

                                                    if not u41 then
                                                        local Y_4

                                                        if u41 then
                                                            return
                                                        end

                                                        if not FFlagSduiProgressiveScrollMathFix then
                                                            local current_3 = if not a5 then
                                                                nil
                                                            else
                                                                a5.current
                                                            Y_4 = if current_3 ~= nil then
                                                                current_3.AbsoluteContentSize.Y
                                                            else
                                                                nil
                                                        else
                                                            Y_4 = Y_3
                                                        end

                                                        if Y_4 ~= nil then
                                                            local Y_6

                                                            if Y_4 <= 0
                                                                or (if not FFlagSduiProgressiveScrollMathFix then
                                                                    current.AbsoluteWindowSize.Y
                                                                else
                                                                    Y_2)
                                                                    <= Y_4 then
                                                                return
                                                            end

                                                            local current_4 = u128.current

                                                            if current_4 ~= nil and Y_4 == current_4 then
                                                                return
                                                            end

                                                            u128.current = Y_4
                                                            local v1 = u128

                                                            if not FFlagSduiProgressiveScrollMathFix then
                                                                local current_5 = if not a5 then
                                                                    nil
                                                                else
                                                                    a5.current
                                                                Y_6 = (if current_5 ~= nil then
                                                                    current_5.AbsoluteContentSize.Y
                                                                else
                                                                    nil)
                                                                    or current.AbsoluteCanvasSize.Y
                                                            else
                                                                Y_6 = Y_3 or Y
                                                            end

                                                            v1.current = Y_6
                                                            local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                                nil
                                                            else
                                                                u39.current

                                                            u173(function(a1_2)
                                                                -- Line: 160
                                                                -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                                -- upvalues: a1 (upval), u179 (upval), current_2 (val)
                                                                -- upvalues: u242 (upval)
                                                                -- types: a1_2: number
                                                                local v1, v2, v3, v4, v5, v6, v7

                                                                if not FFlagSduiProgressiveScrollMathFix then
                                                                    v2 = a1
                                                                    v3 = math.min(a1_2, u179)

                                                                    if not (v3 <= 0) then
                                                                        v4 = 0
                                                                        v5 = nil
                                                                        v6 = nil

                                                                        for i, j in v2, v5, v6 do
                                                                            v4 = v4
                                                                                + (if not (j > 0) then 1 else j)

                                                                            if v3 <= v4 then
                                                                                v2 = 0

                                                                                for k = 1, i do
                                                                                    v5 = a1[k]
                                                                                    v2 = v2
                                                                                        + (if not (v5 > 0) then
                                                                                            1
                                                                                        else
                                                                                            v5)
                                                                                end

                                                                                return (math.max(a1_2 + u242, v2 + 1))
                                                                            end
                                                                        end

                                                                        v1 = #v2
                                                                    else
                                                                        v1 = 0
                                                                    end

                                                                    v2 = 0

                                                                    for n = 1, v1 do
                                                                        v5 = a1[n]
                                                                        v2 = v2
                                                                            + (if not (v5 > 0) then 1 else v5)
                                                                    end

                                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                                end

                                                                v2 = a1
                                                                v3 = math.min(a1_2, u179)

                                                                if not (v3 <= 0) then
                                                                    v4 = 0
                                                                    v5 = nil
                                                                    v6 = nil

                                                                    for m, i5 in v2, v5, v6 do
                                                                        v4 = v4
                                                                            + (if not (i5 > 0) then 1 else i5)

                                                                        if v3 <= v4 then
                                                                            v1 = m
                                                                            v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                            v3 = if not (v1 < current_2) then
                                                                                1
                                                                            else
                                                                                u242
                                                                            v4 = 0

                                                                            for i6 = 1, v2 do
                                                                                v7 = a1[i6]
                                                                                v4 = v4
                                                                                    + (if not (v7 > 0) then
                                                                                        1
                                                                                    else
                                                                                        v7)
                                                                            end

                                                                            return (math.max(a1_2 + u242, v4 + v3))
                                                                        end
                                                                    end

                                                                    v1 = #v2
                                                                else
                                                                    v1 = 0
                                                                end

                                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                v3 = if not (v1 < current_2) then 1 else u242
                                                                v4 = 0

                                                                for i7 = 1, v2 do
                                                                    v7 = a1[i7]
                                                                    v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                                end

                                                                return (math.max(a1_2 + u242, v4 + v3))
                                                            end)
                                                        end
                                                    end
                                                end
                                            )
                                        end),
                                        ((current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(function()
                                            -- Line: 289
                                            -- upvalues: Y_2 (ref), current (val), u124 (upval), Y (ref), u128 (upval)
                                            -- upvalues: showNextBatchIfNearEnd (val), u71 (ref), a7 (upval), u41 (ref)
                                            -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref)
                                            -- upvalues: a5 (upval), u39 (upval), u173 (upval), a1 (upval), u179 (upval)
                                            -- upvalues: u242 (upval)
                                            Y_2 = current.AbsoluteWindowSize.Y
                                            local current_2 = u124.current

                                            if current_2 ~= nil and Y - Y_2 < current_2 then
                                                u124.current = nil
                                                u128.current = nil

                                                showNextBatchIfNearEnd()
                                            end

                                            if u71 then
                                                task.cancel(u71)
                                            end

                                            u71 = task.delay(
                                                a7 / 1000,
                                                function()
                                                    -- Line: 269
                                                    -- upvalues: u71 (upval), u41 (upval)
                                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), Y_3 (upval)
                                                    -- upvalues: a5 (upval), Y_2 (upval), current (upval), u128 (upval)
                                                    -- upvalues: Y (upval), u39 (upval), u173 (upval), a1 (upval)
                                                    -- upvalues: u179 (upval), u242 (upval)
                                                    u71 = nil

                                                    if not u41 then
                                                        local Y_4

                                                        if u41 then
                                                            return
                                                        end

                                                        if not FFlagSduiProgressiveScrollMathFix then
                                                            local current_3 = if not a5 then
                                                                nil
                                                            else
                                                                a5.current
                                                            Y_4 = if current_3 ~= nil then
                                                                current_3.AbsoluteContentSize.Y
                                                            else
                                                                nil
                                                        else
                                                            Y_4 = Y_3
                                                        end

                                                        if Y_4 ~= nil then
                                                            local Y_6

                                                            if Y_4 <= 0
                                                                or (if not FFlagSduiProgressiveScrollMathFix then
                                                                    current.AbsoluteWindowSize.Y
                                                                else
                                                                    Y_2)
                                                                    <= Y_4 then
                                                                return
                                                            end

                                                            local current_4 = u128.current

                                                            if current_4 ~= nil and Y_4 == current_4 then
                                                                return
                                                            end

                                                            u128.current = Y_4
                                                            local v1 = u128

                                                            if not FFlagSduiProgressiveScrollMathFix then
                                                                local current_5 = if not a5 then
                                                                    nil
                                                                else
                                                                    a5.current
                                                                Y_6 = (if current_5 ~= nil then
                                                                    current_5.AbsoluteContentSize.Y
                                                                else
                                                                    nil)
                                                                    or current.AbsoluteCanvasSize.Y
                                                            else
                                                                Y_6 = Y_3 or Y
                                                            end

                                                            v1.current = Y_6
                                                            local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                                nil
                                                            else
                                                                u39.current

                                                            u173(function(a1_2)
                                                                -- Line: 160
                                                                -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                                -- upvalues: a1 (upval), u179 (upval), current_2 (val)
                                                                -- upvalues: u242 (upval)
                                                                -- types: a1_2: number
                                                                local v1, v2, v3, v4, v5, v6, v7

                                                                if not FFlagSduiProgressiveScrollMathFix then
                                                                    v2 = a1
                                                                    v3 = math.min(a1_2, u179)

                                                                    if not (v3 <= 0) then
                                                                        v4 = 0
                                                                        v5 = nil
                                                                        v6 = nil

                                                                        for i, j in v2, v5, v6 do
                                                                            v4 = v4
                                                                                + (if not (j > 0) then 1 else j)

                                                                            if v3 <= v4 then
                                                                                v2 = 0

                                                                                for k = 1, i do
                                                                                    v5 = a1[k]
                                                                                    v2 = v2
                                                                                        + (if not (v5 > 0) then
                                                                                            1
                                                                                        else
                                                                                            v5)
                                                                                end

                                                                                return (math.max(a1_2 + u242, v2 + 1))
                                                                            end
                                                                        end

                                                                        v1 = #v2
                                                                    else
                                                                        v1 = 0
                                                                    end

                                                                    v2 = 0

                                                                    for n = 1, v1 do
                                                                        v5 = a1[n]
                                                                        v2 = v2
                                                                            + (if not (v5 > 0) then 1 else v5)
                                                                    end

                                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                                end

                                                                v2 = a1
                                                                v3 = math.min(a1_2, u179)

                                                                if not (v3 <= 0) then
                                                                    v4 = 0
                                                                    v5 = nil
                                                                    v6 = nil

                                                                    for m, i5 in v2, v5, v6 do
                                                                        v4 = v4
                                                                            + (if not (i5 > 0) then 1 else i5)

                                                                        if v3 <= v4 then
                                                                            v1 = m
                                                                            v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                            v3 = if not (v1 < current_2) then
                                                                                1
                                                                            else
                                                                                u242
                                                                            v4 = 0

                                                                            for i6 = 1, v2 do
                                                                                v7 = a1[i6]
                                                                                v4 = v4
                                                                                    + (if not (v7 > 0) then
                                                                                        1
                                                                                    else
                                                                                        v7)
                                                                            end

                                                                            return (math.max(a1_2 + u242, v4 + v3))
                                                                        end
                                                                    end

                                                                    v1 = #v2
                                                                else
                                                                    v1 = 0
                                                                end

                                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                v3 = if not (v1 < current_2) then 1 else u242
                                                                v4 = 0

                                                                for i7 = 1, v2 do
                                                                    v7 = a1[i7]
                                                                    v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                                end

                                                                return (math.max(a1_2 + u242, v4 + v3))
                                                            end)
                                                        end
                                                    end
                                                end
                                            )
                                        end)),
                                    }
                                    current_2 = a5

                                    if current_2 then
                                        current_2 = a5.current
                                    end

                                    if current_2 ~= nil then
                                        table.insert(
                                            v1,
                                            ((current_2:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
                                                -- Line: 305
                                                -- upvalues: Y_3 (ref), current_2 (val), u45 (upval)
                                                -- upvalues: showNextBatchIfNearEnd (val), u71 (ref), a7 (upval)
                                                -- upvalues: u41 (ref), FFlagSduiProgressiveScrollMathFix (upval)
                                                -- upvalues: a5 (upval), Y_2 (ref), current (val), u128 (upval), Y (ref)
                                                -- upvalues: u39 (upval), u173 (upval), a1 (upval), u179 (upval)
                                                -- upvalues: u242 (upval)
                                                Y_3 = current_2.AbsoluteContentSize.Y

                                                if u45.current then
                                                    showNextBatchIfNearEnd()
                                                end

                                                if u71 then
                                                    task.cancel(u71)
                                                end

                                                u71 = task.delay(
                                                    a7 / 1000,
                                                    function()
                                                        -- Line: 269
                                                        -- upvalues: u71 (upval), u41 (upval)
                                                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                        -- upvalues: Y_3 (upval), a5 (upval), Y_2 (upval)
                                                        -- upvalues: current (upval), u128 (upval), Y (upval)
                                                        -- upvalues: u39 (upval), u173 (upval), a1 (upval), u179 (upval)
                                                        -- upvalues: u242 (upval)
                                                        u71 = nil

                                                        if not u41 then
                                                            local Y_4

                                                            if u41 then
                                                                return
                                                            end

                                                            if not FFlagSduiProgressiveScrollMathFix then
                                                                local current_3 = if not a5 then
                                                                    nil
                                                                else
                                                                    a5.current
                                                                Y_4 = if current_3 ~= nil then
                                                                    current_3.AbsoluteContentSize.Y
                                                                else
                                                                    nil
                                                            else
                                                                Y_4 = Y_3
                                                            end

                                                            if Y_4 ~= nil then
                                                                local Y_6

                                                                if Y_4 <= 0
                                                                    or (if not FFlagSduiProgressiveScrollMathFix then
                                                                        current.AbsoluteWindowSize.Y
                                                                    else
                                                                        Y_2)
                                                                        <= Y_4 then
                                                                    return
                                                                end

                                                                local current_4 = u128.current

                                                                if current_4 ~= nil and Y_4 == current_4 then
                                                                    return
                                                                end

                                                                u128.current = Y_4
                                                                local v1 = u128

                                                                if not FFlagSduiProgressiveScrollMathFix then
                                                                    local current_5 = if not a5 then
                                                                        nil
                                                                    else
                                                                        a5.current
                                                                    Y_6 = (if current_5 ~= nil then
                                                                        current_5.AbsoluteContentSize.Y
                                                                    else
                                                                        nil)
                                                                        or current.AbsoluteCanvasSize.Y
                                                                else
                                                                    Y_6 = Y_3 or Y
                                                                end

                                                                v1.current = Y_6
                                                                local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                                    nil
                                                                else
                                                                    u39.current

                                                                u173(function(a1_2)
                                                                    -- Line: 160
                                                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval)
                                                                    -- upvalues: a1 (upval), u179 (upval)
                                                                    -- upvalues: current_2 (val), u242 (upval)
                                                                    -- types: a1_2: number
                                                                    local v1, v2, v3, v4, v5, v6, v7

                                                                    if not FFlagSduiProgressiveScrollMathFix then
                                                                        v2 = a1
                                                                        v3 = math.min(a1_2, u179)

                                                                        if not (v3 <= 0) then
                                                                            v4 = 0
                                                                            v5 = nil
                                                                            v6 = nil

                                                                            for i, j in v2, v5, v6 do
                                                                                v4 = v4
                                                                                    + (if not (j > 0) then
                                                                                        1
                                                                                    else
                                                                                        j)

                                                                                if v3 <= v4 then
                                                                                    v2 = 0

                                                                                    for k = 1, i do
                                                                                        v5 = a1[k]
                                                                                        v2 = v2
                                                                                            + (if not (v5 > 0) then
                                                                                                1
                                                                                            else
                                                                                                v5)
                                                                                    end

                                                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                                                end
                                                                            end

                                                                            v1 = #v2
                                                                        else
                                                                            v1 = 0
                                                                        end

                                                                        v2 = 0

                                                                        for n = 1, v1 do
                                                                            v5 = a1[n]
                                                                            v2 = v2
                                                                                + (if not (v5 > 0) then 1 else v5)
                                                                        end

                                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                                    end

                                                                    v2 = a1
                                                                    v3 = math.min(a1_2, u179)

                                                                    if not (v3 <= 0) then
                                                                        v4 = 0
                                                                        v5 = nil
                                                                        v6 = nil

                                                                        for m, i5 in v2, v5, v6 do
                                                                            v4 = v4
                                                                                + (if not (i5 > 0) then 1 else i5)

                                                                            if v3 <= v4 then
                                                                                v1 = m
                                                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                                v3 = if not (v1 < current_2) then
                                                                                    1
                                                                                else
                                                                                    u242
                                                                                v4 = 0

                                                                                for i6 = 1, v2 do
                                                                                    v7 = a1[i6]
                                                                                    v4 = v4
                                                                                        + (if not (v7 > 0) then
                                                                                            1
                                                                                        else
                                                                                            v7)
                                                                                end

                                                                                return (math.max(a1_2 + u242, v4 + v3))
                                                                            end
                                                                        end

                                                                        v1 = #v2
                                                                    else
                                                                        v1 = 0
                                                                    end

                                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                    v3 = if not (v1 < current_2) then
                                                                        1
                                                                    else
                                                                        u242
                                                                    v4 = 0

                                                                    for i7 = 1, v2 do
                                                                        v7 = a1[i7]
                                                                        v4 = v4
                                                                            + (if not (v7 > 0) then 1 else v7)
                                                                    end

                                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                                end)
                                                            end
                                                        end
                                                    end
                                                )
                                            end))
                                        )
                                    end
                                end

                                if u71 then
                                    task.cancel(u71)
                                end

                                u71 = task.delay(
                                    a7 / 1000,
                                    function()
                                        -- Line: 269
                                        -- upvalues: u71 (ref), u41 (ref), FFlagSduiProgressiveScrollMathFix (upval)
                                        -- upvalues: Y_3 (ref), a5 (upval), Y_2 (ref), current (val), u128 (upval)
                                        -- upvalues: Y (ref), u39 (upval), u173 (upval), a1 (upval), u179 (upval)
                                        -- upvalues: u242 (upval)
                                        u71 = nil

                                        if not u41 then
                                            local Y_4

                                            if u41 then
                                                return
                                            end

                                            if not FFlagSduiProgressiveScrollMathFix then
                                                local current_3 = if not a5 then nil else a5.current
                                                Y_4 = if current_3 ~= nil then
                                                    current_3.AbsoluteContentSize.Y
                                                else
                                                    nil
                                            else
                                                Y_4 = Y_3
                                            end

                                            if Y_4 ~= nil then
                                                local Y_6

                                                if Y_4 <= 0
                                                    or (if not FFlagSduiProgressiveScrollMathFix then
                                                        current.AbsoluteWindowSize.Y
                                                    else
                                                        Y_2)
                                                        <= Y_4 then
                                                    return
                                                end

                                                local current_4 = u128.current

                                                if current_4 ~= nil and Y_4 == current_4 then
                                                    return
                                                end

                                                u128.current = Y_4
                                                local v1 = u128

                                                if not FFlagSduiProgressiveScrollMathFix then
                                                    local current_5 = if not a5 then nil else a5.current
                                                    Y_6 = (if current_5 ~= nil then
                                                        current_5.AbsoluteContentSize.Y
                                                    else
                                                        nil)
                                                        or current.AbsoluteCanvasSize.Y
                                                else
                                                    Y_6 = Y_3 or Y
                                                end

                                                v1.current = Y_6
                                                local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                    nil
                                                else
                                                    u39.current

                                                u173(function(a1_2)
                                                    -- Line: 160
                                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval)
                                                    -- upvalues: u179 (upval), current_2 (val), u242 (upval)
                                                    -- types: a1_2: number
                                                    local v1, v2, v3, v4, v5, v6, v7

                                                    if not FFlagSduiProgressiveScrollMathFix then
                                                        v2 = a1
                                                        v3 = math.min(a1_2, u179)

                                                        if not (v3 <= 0) then
                                                            v4 = 0
                                                            v5 = nil
                                                            v6 = nil

                                                            for i, j in v2, v5, v6 do
                                                                v4 = v4 + (if not (j > 0) then 1 else j)

                                                                if v3 <= v4 then
                                                                    v2 = 0

                                                                    for k = 1, i do
                                                                        v5 = a1[k]
                                                                        v2 = v2
                                                                            + (if not (v5 > 0) then 1 else v5)
                                                                    end

                                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                                end
                                                            end

                                                            v1 = #v2
                                                        else
                                                            v1 = 0
                                                        end

                                                        v2 = 0

                                                        for n = 1, v1 do
                                                            v5 = a1[n]
                                                            v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                        end

                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                    end

                                                    v2 = a1
                                                    v3 = math.min(a1_2, u179)

                                                    if not (v3 <= 0) then
                                                        v4 = 0
                                                        v5 = nil
                                                        v6 = nil

                                                        for m, i5 in v2, v5, v6 do
                                                            v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                            if v3 <= v4 then
                                                                v1 = m
                                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                v3 = if not (v1 < current_2) then 1 else u242
                                                                v4 = 0

                                                                for i6 = 1, v2 do
                                                                    v7 = a1[i6]
                                                                    v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                                end

                                                                return (math.max(a1_2 + u242, v4 + v3))
                                                            end
                                                        end

                                                        v1 = #v2
                                                    else
                                                        v1 = 0
                                                    end

                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                    v3 = if not (v1 < current_2) then 1 else u242
                                                    v4 = 0

                                                    for i7 = 1, v2 do
                                                        v7 = a1[i7]
                                                        v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                    end

                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                end)
                                            end
                                        end
                                    end
                                )

                                if FFlagSduiProgressiveScrollMathFix then
                                    if v3 or u45.current then
                                        showNextBatchIfNearEnd()
                                    end
                                end

                                return function() -- Line: 335; upvalues: u41 (ref), u71 (ref), u141 (ref)
                                    u41 = true

                                    if u71 then
                                        task.cancel(u71)
                                    end

                                    for i, j in u141 do
                                        j:Disconnect()
                                    end
                                end
                            end

                            return nil
                        end
                    end

                    v4 = true
                else
                    v4 = false
                end

                if not v4 then
                    u53.current = a1

                    if u124.current ~= nil then
                        u124.current = nil
                        u128.current = nil
                        v3 = true
                    end
                end
            end

            current = if not a4 then nil else a4.current

            if u120 and current ~= nil then
                u41 = false

                function readContentHeight() -- Line: 128; upvalues: a5 (upval)
                    local current

                    if (if not a5 then nil else a5.current) == nil then
                        return nil
                    end

                    return current.AbsoluteContentSize.Y
                end

                Y = nil
                Y_2 = nil
                Y_3 = nil

                if FFlagSduiProgressiveScrollMathFix then
                    Y = current.AbsoluteCanvasSize.Y
                    Y_2 = current.AbsoluteWindowSize.Y
                    current_4 = if not a5 then nil else a5.current
                    Y_3 = if current_4 == nil then nil else current_4.AbsoluteContentSize.Y
                end

                function showNextBatch()
                    -- Line: 150
                    -- upvalues: u128 (upval), FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref), Y (ref), a5 (upval)
                    -- upvalues: current (val), u39 (upval), u173 (upval), a1 (upval), u179 (upval), u242 (upval)
                    local Y_2
                    local v1 = u128

                    if not FFlagSduiProgressiveScrollMathFix then
                        local current_3 = if not a5 then nil else a5.current
                        Y_2 = (if current_3 ~= nil then current_3.AbsoluteContentSize.Y else nil)
                            or current.AbsoluteCanvasSize.Y
                    else
                        Y_2 = Y_3 or Y
                    end

                    v1.current = Y_2
                    local current_2 = if not FFlagSduiProgressiveScrollMathFix then nil else u39.current

                    u173(function(a1_2)
                        -- Line: 160
                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval), u179 (upval)
                        -- upvalues: current_2 (val), u242 (upval)
                        -- types: a1_2: number
                        local v1, v2, v3, v4, v5, v6, v7

                        if not FFlagSduiProgressiveScrollMathFix then
                            v2 = a1
                            v3 = math.min(a1_2, u179)

                            if not (v3 <= 0) then
                                v4 = 0
                                v5 = nil
                                v6 = nil

                                for i, j in v2, v5, v6 do
                                    v4 = v4 + (if not (j > 0) then 1 else j)

                                    if v3 <= v4 then
                                        v2 = 0

                                        for k = 1, i do
                                            v5 = a1[k]
                                            v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                        end

                                        return (math.max(a1_2 + u242, v2 + 1))
                                    end
                                end

                                v1 = #v2
                            else
                                v1 = 0
                            end

                            v2 = 0

                            for n = 1, v1 do
                                v5 = a1[n]
                                v2 = v2 + (if not (v5 > 0) then 1 else v5)
                            end

                            return (math.max(a1_2 + u242, v2 + 1))
                        end

                        v2 = a1
                        v3 = math.min(a1_2, u179)

                        if not (v3 <= 0) then
                            v4 = 0
                            v5 = nil
                            v6 = nil

                            for m, i5 in v2, v5, v6 do
                                v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                if v3 <= v4 then
                                    v1 = m
                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                    v3 = if not (v1 < current_2) then 1 else u242
                                    v4 = 0

                                    for i6 = 1, v2 do
                                        v7 = a1[i6]
                                        v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                    end

                                    return (math.max(a1_2 + u242, v4 + v3))
                                end
                            end

                            v1 = #v2
                        else
                            v1 = 0
                        end

                        v2 = math.min(#a1, (math.max(v1, current_2)))
                        v3 = if not (v1 < current_2) then 1 else u242
                        v4 = 0

                        for i7 = 1, v2 do
                            v7 = a1[i7]
                            v4 = v4 + (if not (v7 > 0) then 1 else v7)
                        end

                        return (math.max(a1_2 + u242, v4 + v3))
                    end)
                end

                function showNextBatchIfNearEnd()
                    -- Line: 187
                    -- upvalues: u41 (ref), FFlagSduiProgressiveScrollMathFix (upval), u45 (upval), current (val)
                    -- upvalues: Y (ref), Y_2 (ref), Y_3 (ref), a5 (upval), u128 (upval), a6 (upval), u124 (upval)
                    -- upvalues: u39 (upval), u173 (upval), a1 (upval), u179 (upval), u242 (upval)
                    local Y_5, Y_8, current_2, current_4, current_5, current_6, v1, v2, v3

                    if u41 then
                        return
                    end

                    if FFlagSduiProgressiveScrollMathFix then
                        u45.current = true
                    end

                    local Y_4 = current.CanvasPosition.Y

                    if FFlagSduiProgressiveScrollMathFix then
                        Y_5 = Y
                        v1 = Y_3 or Y_5

                        if v1 <= 0 then
                            return
                        end

                        current_4 = u128.current

                        if current_4 ~= nil and v1 == current_4 then
                            return
                        end

                        v2 = Y_5 - Y_2 - Y_4

                        if math.max(0, a6) < v2 then
                            return
                        end

                        current_5 = u124.current

                        if current_5 ~= nil and Y_4 <= current_5 then
                            return
                        end

                        if FFlagSduiProgressiveScrollMathFix then
                            u45.current = false
                        end

                        u124.current = Y_4
                        v3 = u128

                        if not FFlagSduiProgressiveScrollMathFix then
                            current_6 = if not a5 then nil else a5.current
                            Y_8 = (if current_6 ~= nil then current_6.AbsoluteContentSize.Y else nil)
                                or current.AbsoluteCanvasSize.Y
                        else
                            Y_8 = Y_3 or Y
                        end

                        v3.current = Y_8
                        current_2 = if not FFlagSduiProgressiveScrollMathFix then nil else u39.current

                        u173(function(a1_2)
                            -- Line: 160
                            -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval), u179 (upval)
                            -- upvalues: current_2 (val), u242 (upval)
                            -- types: a1_2: number
                            local v1, v2, v3, v4, v5, v6, v7

                            if not FFlagSduiProgressiveScrollMathFix then
                                v2 = a1
                                v3 = math.min(a1_2, u179)

                                if not (v3 <= 0) then
                                    v4 = 0
                                    v5 = nil
                                    v6 = nil

                                    for i, j in v2, v5, v6 do
                                        v4 = v4 + (if not (j > 0) then 1 else j)

                                        if v3 <= v4 then
                                            v2 = 0

                                            for k = 1, i do
                                                v5 = a1[k]
                                                v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                            end

                                            return (math.max(a1_2 + u242, v2 + 1))
                                        end
                                    end

                                    v1 = #v2
                                else
                                    v1 = 0
                                end

                                v2 = 0

                                for n = 1, v1 do
                                    v5 = a1[n]
                                    v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                end

                                return (math.max(a1_2 + u242, v2 + 1))
                            end

                            v2 = a1
                            v3 = math.min(a1_2, u179)

                            if not (v3 <= 0) then
                                v4 = 0
                                v5 = nil
                                v6 = nil

                                for m, i5 in v2, v5, v6 do
                                    v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                    if v3 <= v4 then
                                        v1 = m
                                        v2 = math.min(#a1, (math.max(v1, current_2)))
                                        v3 = if not (v1 < current_2) then 1 else u242
                                        v4 = 0

                                        for i6 = 1, v2 do
                                            v7 = a1[i6]
                                            v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                        end

                                        return (math.max(a1_2 + u242, v4 + v3))
                                    end
                                end

                                v1 = #v2
                            else
                                v1 = 0
                            end

                            v2 = math.min(#a1, (math.max(v1, current_2)))
                            v3 = if not (v1 < current_2) then 1 else u242
                            v4 = 0

                            for i7 = 1, v2 do
                                v7 = a1[i7]
                                v4 = v4 + (if not (v7 > 0) then 1 else v7)
                            end

                            return (math.max(a1_2 + u242, v4 + v3))
                        end)

                        return
                    end

                    Y_5 = current.AbsoluteCanvasSize.Y
                    local Y_6 = current.AbsoluteWindowSize.Y
                    local current_3 = if not a5 then nil else a5.current
                    v1 = (if current_3 ~= nil then current_3.AbsoluteContentSize.Y else nil) or Y_5
                    current_4 = u128.current

                    if current_4 ~= nil and v1 == current_4 then
                        return
                    end

                    v2 = Y_5 - Y_6 - Y_4

                    if math.max(0, a6) < v2 then
                        return
                    end

                    current_5 = u124.current

                    if current_5 ~= nil and Y_4 <= current_5 then
                        return
                    end

                    if FFlagSduiProgressiveScrollMathFix then
                        u45.current = false
                    end

                    u124.current = Y_4
                    v3 = u128

                    if not FFlagSduiProgressiveScrollMathFix then
                        current_6 = if not a5 then nil else a5.current
                        Y_8 = (if current_6 ~= nil then current_6.AbsoluteContentSize.Y else nil)
                            or current.AbsoluteCanvasSize.Y
                    else
                        Y_8 = Y_3 or Y
                    end

                    v3.current = Y_8
                    current_2 = if not FFlagSduiProgressiveScrollMathFix then nil else u39.current

                    u173(function(a1_2)
                        -- Line: 160
                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval), u179 (upval)
                        -- upvalues: current_2 (val), u242 (upval)
                        -- types: a1_2: number
                        local v1, v2, v3, v4, v5, v6, v7

                        if not FFlagSduiProgressiveScrollMathFix then
                            v2 = a1
                            v3 = math.min(a1_2, u179)

                            if not (v3 <= 0) then
                                v4 = 0
                                v5 = nil
                                v6 = nil

                                for i, j in v2, v5, v6 do
                                    v4 = v4 + (if not (j > 0) then 1 else j)

                                    if v3 <= v4 then
                                        v2 = 0

                                        for k = 1, i do
                                            v5 = a1[k]
                                            v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                        end

                                        return (math.max(a1_2 + u242, v2 + 1))
                                    end
                                end

                                v1 = #v2
                            else
                                v1 = 0
                            end

                            v2 = 0

                            for n = 1, v1 do
                                v5 = a1[n]
                                v2 = v2 + (if not (v5 > 0) then 1 else v5)
                            end

                            return (math.max(a1_2 + u242, v2 + 1))
                        end

                        v2 = a1
                        v3 = math.min(a1_2, u179)

                        if not (v3 <= 0) then
                            v4 = 0
                            v5 = nil
                            v6 = nil

                            for m, i5 in v2, v5, v6 do
                                v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                if v3 <= v4 then
                                    v1 = m
                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                    v3 = if not (v1 < current_2) then 1 else u242
                                    v4 = 0

                                    for i6 = 1, v2 do
                                        v7 = a1[i6]
                                        v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                    end

                                    return (math.max(a1_2 + u242, v4 + v3))
                                end
                            end

                            v1 = #v2
                        else
                            v1 = 0
                        end

                        v2 = math.min(#a1, (math.max(v1, current_2)))
                        v3 = if not (v1 < current_2) then 1 else u242
                        v4 = 0

                        for i7 = 1, v2 do
                            v7 = a1[i7]
                            v4 = v4 + (if not (v7 > 0) then 1 else v7)
                        end

                        return (math.max(a1_2 + u242, v4 + v3))
                    end)
                end

                function decideUnderfill()
                    -- Line: 236
                    -- upvalues: u41 (ref), FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref), a5 (upval), Y_2 (ref)
                    -- upvalues: current (val), u128 (upval), Y (ref), u39 (upval), u173 (upval), a1 (upval)
                    -- upvalues: u179 (upval), u242 (upval)
                    local Y_4

                    if u41 then
                        return
                    end

                    if not FFlagSduiProgressiveScrollMathFix then
                        local current_3 = if not a5 then nil else a5.current
                        Y_4 = if current_3 ~= nil then current_3.AbsoluteContentSize.Y else nil
                    else
                        Y_4 = Y_3
                    end

                    if Y_4 ~= nil and not (Y_4 <= 0) then
                        local Y_6

                        if (if not FFlagSduiProgressiveScrollMathFix then
                            current.AbsoluteWindowSize.Y
                        else
                            Y_2)
                            <= Y_4 then
                            return
                        end

                        local current_4 = u128.current

                        if current_4 ~= nil and Y_4 == current_4 then
                            return
                        end

                        u128.current = Y_4
                        local v1 = u128

                        if not FFlagSduiProgressiveScrollMathFix then
                            local current_5 = if not a5 then nil else a5.current
                            Y_6 = (if current_5 ~= nil then current_5.AbsoluteContentSize.Y else nil)
                                or current.AbsoluteCanvasSize.Y
                        else
                            Y_6 = Y_3 or Y
                        end

                        v1.current = Y_6
                        local current_2 = if not FFlagSduiProgressiveScrollMathFix then nil else u39.current

                        u173(function(a1_2)
                            -- Line: 160
                            -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval), u179 (upval)
                            -- upvalues: current_2 (val), u242 (upval)
                            -- types: a1_2: number
                            local v1, v2, v3, v4, v5, v6, v7

                            if not FFlagSduiProgressiveScrollMathFix then
                                v2 = a1
                                v3 = math.min(a1_2, u179)

                                if not (v3 <= 0) then
                                    v4 = 0
                                    v5 = nil
                                    v6 = nil

                                    for i, j in v2, v5, v6 do
                                        v4 = v4 + (if not (j > 0) then 1 else j)

                                        if v3 <= v4 then
                                            v2 = 0

                                            for k = 1, i do
                                                v5 = a1[k]
                                                v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                            end

                                            return (math.max(a1_2 + u242, v2 + 1))
                                        end
                                    end

                                    v1 = #v2
                                else
                                    v1 = 0
                                end

                                v2 = 0

                                for n = 1, v1 do
                                    v5 = a1[n]
                                    v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                end

                                return (math.max(a1_2 + u242, v2 + 1))
                            end

                            v2 = a1
                            v3 = math.min(a1_2, u179)

                            if not (v3 <= 0) then
                                v4 = 0
                                v5 = nil
                                v6 = nil

                                for m, i5 in v2, v5, v6 do
                                    v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                    if v3 <= v4 then
                                        v1 = m
                                        v2 = math.min(#a1, (math.max(v1, current_2)))
                                        v3 = if not (v1 < current_2) then 1 else u242
                                        v4 = 0

                                        for i6 = 1, v2 do
                                            v7 = a1[i6]
                                            v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                        end

                                        return (math.max(a1_2 + u242, v4 + v3))
                                    end
                                end

                                v1 = #v2
                            else
                                v1 = 0
                            end

                            v2 = math.min(#a1, (math.max(v1, current_2)))
                            v3 = if not (v1 < current_2) then 1 else u242
                            v4 = 0

                            for i7 = 1, v2 do
                                v7 = a1[i7]
                                v4 = v4 + (if not (v7 > 0) then 1 else v7)
                            end

                            return (math.max(a1_2 + u242, v4 + v3))
                        end)
                    end
                end

                u71 = nil

                function scheduleUnderfillDecision()
                    -- Line: 265
                    -- upvalues: u71 (ref), a7 (upval), u41 (ref), FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref)
                    -- upvalues: a5 (upval), Y_2 (ref), current (val), u128 (upval), Y (ref), u39 (upval), u173 (upval)
                    -- upvalues: a1 (upval), u179 (upval), u242 (upval)
                    if u71 then
                        task.cancel(u71)
                    end

                    u71 = task.delay(
                        a7 / 1000,
                        function()
                            -- Line: 269
                            -- upvalues: u71 (upval), u41 (upval), FFlagSduiProgressiveScrollMathFix (upval)
                            -- upvalues: Y_3 (upval), a5 (upval), Y_2 (upval), current (upval), u128 (upval), Y (upval)
                            -- upvalues: u39 (upval), u173 (upval), a1 (upval), u179 (upval), u242 (upval)
                            u71 = nil

                            if not u41 then
                                local Y_4

                                if u41 then
                                    return
                                end

                                if not FFlagSduiProgressiveScrollMathFix then
                                    local current_3 = if not a5 then nil else a5.current
                                    Y_4 = if current_3 ~= nil then
                                        current_3.AbsoluteContentSize.Y
                                    else
                                        nil
                                else
                                    Y_4 = Y_3
                                end

                                if Y_4 ~= nil then
                                    local Y_6

                                    if Y_4 <= 0
                                        or (if not FFlagSduiProgressiveScrollMathFix then
                                            current.AbsoluteWindowSize.Y
                                        else
                                            Y_2)
                                            <= Y_4 then
                                        return
                                    end

                                    local current_4 = u128.current

                                    if current_4 ~= nil and Y_4 == current_4 then
                                        return
                                    end

                                    u128.current = Y_4
                                    local v1 = u128

                                    if not FFlagSduiProgressiveScrollMathFix then
                                        local current_5 = if not a5 then nil else a5.current
                                        Y_6 = (if current_5 ~= nil then
                                            current_5.AbsoluteContentSize.Y
                                        else
                                            nil)
                                            or current.AbsoluteCanvasSize.Y
                                    else
                                        Y_6 = Y_3 or Y
                                    end

                                    v1.current = Y_6
                                    local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                        nil
                                    else
                                        u39.current

                                    u173(function(a1_2)
                                        -- Line: 160
                                        -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval), u179 (upval)
                                        -- upvalues: current_2 (val), u242 (upval)
                                        -- types: a1_2: number
                                        local v1, v2, v3, v4, v5, v6, v7

                                        if not FFlagSduiProgressiveScrollMathFix then
                                            v2 = a1
                                            v3 = math.min(a1_2, u179)

                                            if not (v3 <= 0) then
                                                v4 = 0
                                                v5 = nil
                                                v6 = nil

                                                for i, j in v2, v5, v6 do
                                                    v4 = v4 + (if not (j > 0) then 1 else j)

                                                    if v3 <= v4 then
                                                        v2 = 0

                                                        for k = 1, i do
                                                            v5 = a1[k]
                                                            v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                        end

                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                    end
                                                end

                                                v1 = #v2
                                            else
                                                v1 = 0
                                            end

                                            v2 = 0

                                            for n = 1, v1 do
                                                v5 = a1[n]
                                                v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                            end

                                            return (math.max(a1_2 + u242, v2 + 1))
                                        end

                                        v2 = a1
                                        v3 = math.min(a1_2, u179)

                                        if not (v3 <= 0) then
                                            v4 = 0
                                            v5 = nil
                                            v6 = nil

                                            for m, i5 in v2, v5, v6 do
                                                v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                if v3 <= v4 then
                                                    v1 = m
                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                    v3 = if not (v1 < current_2) then 1 else u242
                                                    v4 = 0

                                                    for i6 = 1, v2 do
                                                        v7 = a1[i6]
                                                        v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                    end

                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                end
                                            end

                                            v1 = #v2
                                        else
                                            v1 = 0
                                        end

                                        v2 = math.min(#a1, (math.max(v1, current_2)))
                                        v3 = if not (v1 < current_2) then 1 else u242
                                        v4 = 0

                                        for i7 = 1, v2 do
                                            v7 = a1[i7]
                                            v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                        end

                                        return (math.max(a1_2 + u242, v4 + v3))
                                    end)
                                end
                            end
                        end
                    )
                end

                if not FFlagSduiProgressiveScrollMathFix then
                    u141 = {
                        (current:GetPropertyChangedSignal("CanvasPosition")):Connect(showNextBatchIfNearEnd),
                        ((current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(scheduleUnderfillDecision)),
                    }

                    if a5 ~= nil and a5.current ~= nil then
                        v2 = (a5.current:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(scheduleUnderfillDecision)
                        table.insert(u141, v2)
                    end
                else
                    v1 = {
                        (current:GetPropertyChangedSignal("CanvasPosition")):Connect(showNextBatchIfNearEnd),
                        (current:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(function()
                            -- Line: 281
                            -- upvalues: Y (ref), current (val), u45 (upval), showNextBatchIfNearEnd (val), u71 (ref)
                            -- upvalues: a7 (upval), u41 (ref), FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref)
                            -- upvalues: a5 (upval), Y_2 (ref), u128 (upval), u39 (upval), u173 (upval), a1 (upval)
                            -- upvalues: u179 (upval), u242 (upval)
                            Y = current.AbsoluteCanvasSize.Y

                            if u45.current then
                                showNextBatchIfNearEnd()
                            end

                            if u71 then
                                task.cancel(u71)
                            end

                            u71 = task.delay(
                                a7 / 1000,
                                function()
                                    -- Line: 269
                                    -- upvalues: u71 (upval), u41 (upval), FFlagSduiProgressiveScrollMathFix (upval)
                                    -- upvalues: Y_3 (upval), a5 (upval), Y_2 (upval), current (upval), u128 (upval)
                                    -- upvalues: Y (upval), u39 (upval), u173 (upval), a1 (upval), u179 (upval)
                                    -- upvalues: u242 (upval)
                                    u71 = nil

                                    if not u41 then
                                        local Y_4

                                        if u41 then
                                            return
                                        end

                                        if not FFlagSduiProgressiveScrollMathFix then
                                            local current_3 = if not a5 then nil else a5.current
                                            Y_4 = if current_3 ~= nil then
                                                current_3.AbsoluteContentSize.Y
                                            else
                                                nil
                                        else
                                            Y_4 = Y_3
                                        end

                                        if Y_4 ~= nil then
                                            local Y_6

                                            if Y_4 <= 0
                                                or (if not FFlagSduiProgressiveScrollMathFix then
                                                    current.AbsoluteWindowSize.Y
                                                else
                                                    Y_2)
                                                    <= Y_4 then
                                                return
                                            end

                                            local current_4 = u128.current

                                            if current_4 ~= nil and Y_4 == current_4 then
                                                return
                                            end

                                            u128.current = Y_4
                                            local v1 = u128

                                            if not FFlagSduiProgressiveScrollMathFix then
                                                local current_5 = if not a5 then nil else a5.current
                                                Y_6 = (if current_5 ~= nil then
                                                    current_5.AbsoluteContentSize.Y
                                                else
                                                    nil)
                                                    or current.AbsoluteCanvasSize.Y
                                            else
                                                Y_6 = Y_3 or Y
                                            end

                                            v1.current = Y_6
                                            local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                nil
                                            else
                                                u39.current

                                            u173(function(a1_2)
                                                -- Line: 160
                                                -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval)
                                                -- upvalues: u179 (upval), current_2 (val), u242 (upval)
                                                -- types: a1_2: number
                                                local v1, v2, v3, v4, v5, v6, v7

                                                if not FFlagSduiProgressiveScrollMathFix then
                                                    v2 = a1
                                                    v3 = math.min(a1_2, u179)

                                                    if not (v3 <= 0) then
                                                        v4 = 0
                                                        v5 = nil
                                                        v6 = nil

                                                        for i, j in v2, v5, v6 do
                                                            v4 = v4 + (if not (j > 0) then 1 else j)

                                                            if v3 <= v4 then
                                                                v2 = 0

                                                                for k = 1, i do
                                                                    v5 = a1[k]
                                                                    v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                                end

                                                                return (math.max(a1_2 + u242, v2 + 1))
                                                            end
                                                        end

                                                        v1 = #v2
                                                    else
                                                        v1 = 0
                                                    end

                                                    v2 = 0

                                                    for n = 1, v1 do
                                                        v5 = a1[n]
                                                        v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                    end

                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                end

                                                v2 = a1
                                                v3 = math.min(a1_2, u179)

                                                if not (v3 <= 0) then
                                                    v4 = 0
                                                    v5 = nil
                                                    v6 = nil

                                                    for m, i5 in v2, v5, v6 do
                                                        v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                        if v3 <= v4 then
                                                            v1 = m
                                                            v2 = math.min(#a1, (math.max(v1, current_2)))
                                                            v3 = if not (v1 < current_2) then 1 else u242
                                                            v4 = 0

                                                            for i6 = 1, v2 do
                                                                v7 = a1[i6]
                                                                v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                            end

                                                            return (math.max(a1_2 + u242, v4 + v3))
                                                        end
                                                    end

                                                    v1 = #v2
                                                else
                                                    v1 = 0
                                                end

                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                v3 = if not (v1 < current_2) then 1 else u242
                                                v4 = 0

                                                for i7 = 1, v2 do
                                                    v7 = a1[i7]
                                                    v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                end

                                                return (math.max(a1_2 + u242, v4 + v3))
                                            end)
                                        end
                                    end
                                end
                            )
                        end),
                        ((current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(function()
                            -- Line: 289
                            -- upvalues: Y_2 (ref), current (val), u124 (upval), Y (ref), u128 (upval)
                            -- upvalues: showNextBatchIfNearEnd (val), u71 (ref), a7 (upval), u41 (ref)
                            -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref), a5 (upval), u39 (upval)
                            -- upvalues: u173 (upval), a1 (upval), u179 (upval), u242 (upval)
                            Y_2 = current.AbsoluteWindowSize.Y
                            local current_2 = u124.current

                            if current_2 ~= nil and Y - Y_2 < current_2 then
                                u124.current = nil
                                u128.current = nil

                                showNextBatchIfNearEnd()
                            end

                            if u71 then
                                task.cancel(u71)
                            end

                            u71 = task.delay(
                                a7 / 1000,
                                function()
                                    -- Line: 269
                                    -- upvalues: u71 (upval), u41 (upval), FFlagSduiProgressiveScrollMathFix (upval)
                                    -- upvalues: Y_3 (upval), a5 (upval), Y_2 (upval), current (upval), u128 (upval)
                                    -- upvalues: Y (upval), u39 (upval), u173 (upval), a1 (upval), u179 (upval)
                                    -- upvalues: u242 (upval)
                                    u71 = nil

                                    if not u41 then
                                        local Y_4

                                        if u41 then
                                            return
                                        end

                                        if not FFlagSduiProgressiveScrollMathFix then
                                            local current_3 = if not a5 then nil else a5.current
                                            Y_4 = if current_3 ~= nil then
                                                current_3.AbsoluteContentSize.Y
                                            else
                                                nil
                                        else
                                            Y_4 = Y_3
                                        end

                                        if Y_4 ~= nil then
                                            local Y_6

                                            if Y_4 <= 0
                                                or (if not FFlagSduiProgressiveScrollMathFix then
                                                    current.AbsoluteWindowSize.Y
                                                else
                                                    Y_2)
                                                    <= Y_4 then
                                                return
                                            end

                                            local current_4 = u128.current

                                            if current_4 ~= nil and Y_4 == current_4 then
                                                return
                                            end

                                            u128.current = Y_4
                                            local v1 = u128

                                            if not FFlagSduiProgressiveScrollMathFix then
                                                local current_5 = if not a5 then nil else a5.current
                                                Y_6 = (if current_5 ~= nil then
                                                    current_5.AbsoluteContentSize.Y
                                                else
                                                    nil)
                                                    or current.AbsoluteCanvasSize.Y
                                            else
                                                Y_6 = Y_3 or Y
                                            end

                                            v1.current = Y_6
                                            local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                nil
                                            else
                                                u39.current

                                            u173(function(a1_2)
                                                -- Line: 160
                                                -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval)
                                                -- upvalues: u179 (upval), current_2 (val), u242 (upval)
                                                -- types: a1_2: number
                                                local v1, v2, v3, v4, v5, v6, v7

                                                if not FFlagSduiProgressiveScrollMathFix then
                                                    v2 = a1
                                                    v3 = math.min(a1_2, u179)

                                                    if not (v3 <= 0) then
                                                        v4 = 0
                                                        v5 = nil
                                                        v6 = nil

                                                        for i, j in v2, v5, v6 do
                                                            v4 = v4 + (if not (j > 0) then 1 else j)

                                                            if v3 <= v4 then
                                                                v2 = 0

                                                                for k = 1, i do
                                                                    v5 = a1[k]
                                                                    v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                                end

                                                                return (math.max(a1_2 + u242, v2 + 1))
                                                            end
                                                        end

                                                        v1 = #v2
                                                    else
                                                        v1 = 0
                                                    end

                                                    v2 = 0

                                                    for n = 1, v1 do
                                                        v5 = a1[n]
                                                        v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                    end

                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                end

                                                v2 = a1
                                                v3 = math.min(a1_2, u179)

                                                if not (v3 <= 0) then
                                                    v4 = 0
                                                    v5 = nil
                                                    v6 = nil

                                                    for m, i5 in v2, v5, v6 do
                                                        v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                        if v3 <= v4 then
                                                            v1 = m
                                                            v2 = math.min(#a1, (math.max(v1, current_2)))
                                                            v3 = if not (v1 < current_2) then 1 else u242
                                                            v4 = 0

                                                            for i6 = 1, v2 do
                                                                v7 = a1[i6]
                                                                v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                            end

                                                            return (math.max(a1_2 + u242, v4 + v3))
                                                        end
                                                    end

                                                    v1 = #v2
                                                else
                                                    v1 = 0
                                                end

                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                v3 = if not (v1 < current_2) then 1 else u242
                                                v4 = 0

                                                for i7 = 1, v2 do
                                                    v7 = a1[i7]
                                                    v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                end

                                                return (math.max(a1_2 + u242, v4 + v3))
                                            end)
                                        end
                                    end
                                end
                            )
                        end)),
                    }
                    current_2 = a5

                    if current_2 then
                        current_2 = a5.current
                    end

                    if current_2 ~= nil then
                        table.insert(
                            v1,
                            ((current_2:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
                                -- Line: 305
                                -- upvalues: Y_3 (ref), current_2 (val), u45 (upval), showNextBatchIfNearEnd (val)
                                -- upvalues: u71 (ref), a7 (upval), u41 (ref), FFlagSduiProgressiveScrollMathFix (upval)
                                -- upvalues: a5 (upval), Y_2 (ref), current (val), u128 (upval), Y (ref), u39 (upval)
                                -- upvalues: u173 (upval), a1 (upval), u179 (upval), u242 (upval)
                                Y_3 = current_2.AbsoluteContentSize.Y

                                if u45.current then
                                    showNextBatchIfNearEnd()
                                end

                                if u71 then
                                    task.cancel(u71)
                                end

                                u71 = task.delay(
                                    a7 / 1000,
                                    function()
                                        -- Line: 269
                                        -- upvalues: u71 (upval), u41 (upval), FFlagSduiProgressiveScrollMathFix (upval)
                                        -- upvalues: Y_3 (upval), a5 (upval), Y_2 (upval), current (upval), u128 (upval)
                                        -- upvalues: Y (upval), u39 (upval), u173 (upval), a1 (upval), u179 (upval)
                                        -- upvalues: u242 (upval)
                                        u71 = nil

                                        if not u41 then
                                            local Y_4

                                            if u41 then
                                                return
                                            end

                                            if not FFlagSduiProgressiveScrollMathFix then
                                                local current_3 = if not a5 then nil else a5.current
                                                Y_4 = if current_3 ~= nil then
                                                    current_3.AbsoluteContentSize.Y
                                                else
                                                    nil
                                            else
                                                Y_4 = Y_3
                                            end

                                            if Y_4 ~= nil then
                                                local Y_6

                                                if Y_4 <= 0
                                                    or (if not FFlagSduiProgressiveScrollMathFix then
                                                        current.AbsoluteWindowSize.Y
                                                    else
                                                        Y_2)
                                                        <= Y_4 then
                                                    return
                                                end

                                                local current_4 = u128.current

                                                if current_4 ~= nil and Y_4 == current_4 then
                                                    return
                                                end

                                                u128.current = Y_4
                                                local v1 = u128

                                                if not FFlagSduiProgressiveScrollMathFix then
                                                    local current_5 = if not a5 then nil else a5.current
                                                    Y_6 = (if current_5 ~= nil then
                                                        current_5.AbsoluteContentSize.Y
                                                    else
                                                        nil)
                                                        or current.AbsoluteCanvasSize.Y
                                                else
                                                    Y_6 = Y_3 or Y
                                                end

                                                v1.current = Y_6
                                                local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                                    nil
                                                else
                                                    u39.current

                                                u173(function(a1_2)
                                                    -- Line: 160
                                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval)
                                                    -- upvalues: u179 (upval), current_2 (val), u242 (upval)
                                                    -- types: a1_2: number
                                                    local v1, v2, v3, v4, v5, v6, v7

                                                    if not FFlagSduiProgressiveScrollMathFix then
                                                        v2 = a1
                                                        v3 = math.min(a1_2, u179)

                                                        if not (v3 <= 0) then
                                                            v4 = 0
                                                            v5 = nil
                                                            v6 = nil

                                                            for i, j in v2, v5, v6 do
                                                                v4 = v4 + (if not (j > 0) then 1 else j)

                                                                if v3 <= v4 then
                                                                    v2 = 0

                                                                    for k = 1, i do
                                                                        v5 = a1[k]
                                                                        v2 = v2
                                                                            + (if not (v5 > 0) then 1 else v5)
                                                                    end

                                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                                end
                                                            end

                                                            v1 = #v2
                                                        else
                                                            v1 = 0
                                                        end

                                                        v2 = 0

                                                        for n = 1, v1 do
                                                            v5 = a1[n]
                                                            v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                        end

                                                        return (math.max(a1_2 + u242, v2 + 1))
                                                    end

                                                    v2 = a1
                                                    v3 = math.min(a1_2, u179)

                                                    if not (v3 <= 0) then
                                                        v4 = 0
                                                        v5 = nil
                                                        v6 = nil

                                                        for m, i5 in v2, v5, v6 do
                                                            v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                                            if v3 <= v4 then
                                                                v1 = m
                                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                                v3 = if not (v1 < current_2) then 1 else u242
                                                                v4 = 0

                                                                for i6 = 1, v2 do
                                                                    v7 = a1[i6]
                                                                    v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                                end

                                                                return (math.max(a1_2 + u242, v4 + v3))
                                                            end
                                                        end

                                                        v1 = #v2
                                                    else
                                                        v1 = 0
                                                    end

                                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                                    v3 = if not (v1 < current_2) then 1 else u242
                                                    v4 = 0

                                                    for i7 = 1, v2 do
                                                        v7 = a1[i7]
                                                        v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                    end

                                                    return (math.max(a1_2 + u242, v4 + v3))
                                                end)
                                            end
                                        end
                                    end
                                )
                            end))
                        )
                    end
                end

                if u71 then
                    task.cancel(u71)
                end

                u71 = task.delay(
                    a7 / 1000,
                    function()
                        -- Line: 269
                        -- upvalues: u71 (ref), u41 (ref), FFlagSduiProgressiveScrollMathFix (upval), Y_3 (ref)
                        -- upvalues: a5 (upval), Y_2 (ref), current (val), u128 (upval), Y (ref), u39 (upval)
                        -- upvalues: u173 (upval), a1 (upval), u179 (upval), u242 (upval)
                        u71 = nil

                        if not u41 then
                            local Y_4

                            if u41 then
                                return
                            end

                            if not FFlagSduiProgressiveScrollMathFix then
                                local current_3 = if not a5 then nil else a5.current
                                Y_4 = if current_3 ~= nil then current_3.AbsoluteContentSize.Y else nil
                            else
                                Y_4 = Y_3
                            end

                            if Y_4 ~= nil then
                                local Y_6

                                if Y_4 <= 0
                                    or (if not FFlagSduiProgressiveScrollMathFix then
                                        current.AbsoluteWindowSize.Y
                                    else
                                        Y_2)
                                        <= Y_4 then
                                    return
                                end

                                local current_4 = u128.current

                                if current_4 ~= nil and Y_4 == current_4 then
                                    return
                                end

                                u128.current = Y_4
                                local v1 = u128

                                if not FFlagSduiProgressiveScrollMathFix then
                                    local current_5 = if not a5 then nil else a5.current
                                    Y_6 = (if current_5 ~= nil then
                                        current_5.AbsoluteContentSize.Y
                                    else
                                        nil)
                                        or current.AbsoluteCanvasSize.Y
                                else
                                    Y_6 = Y_3 or Y
                                end

                                v1.current = Y_6
                                local current_2 = if not FFlagSduiProgressiveScrollMathFix then
                                    nil
                                else
                                    u39.current

                                u173(function(a1_2)
                                    -- Line: 160
                                    -- upvalues: FFlagSduiProgressiveScrollMathFix (upval), a1 (upval), u179 (upval)
                                    -- upvalues: current_2 (val), u242 (upval)
                                    -- types: a1_2: number
                                    local v1, v2, v3, v4, v5, v6, v7

                                    if not FFlagSduiProgressiveScrollMathFix then
                                        v2 = a1
                                        v3 = math.min(a1_2, u179)

                                        if not (v3 <= 0) then
                                            v4 = 0
                                            v5 = nil
                                            v6 = nil

                                            for i, j in v2, v5, v6 do
                                                v4 = v4 + (if not (j > 0) then 1 else j)

                                                if v3 <= v4 then
                                                    v2 = 0

                                                    for k = 1, i do
                                                        v5 = a1[k]
                                                        v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                                    end

                                                    return (math.max(a1_2 + u242, v2 + 1))
                                                end
                                            end

                                            v1 = #v2
                                        else
                                            v1 = 0
                                        end

                                        v2 = 0

                                        for n = 1, v1 do
                                            v5 = a1[n]
                                            v2 = v2 + (if not (v5 > 0) then 1 else v5)
                                        end

                                        return (math.max(a1_2 + u242, v2 + 1))
                                    end

                                    v2 = a1
                                    v3 = math.min(a1_2, u179)

                                    if not (v3 <= 0) then
                                        v4 = 0
                                        v5 = nil
                                        v6 = nil

                                        for m, i5 in v2, v5, v6 do
                                            v4 = v4 + (if not (i5 > 0) then 1 else i5)

                                            if v3 <= v4 then
                                                v1 = m
                                                v2 = math.min(#a1, (math.max(v1, current_2)))
                                                v3 = if not (v1 < current_2) then 1 else u242
                                                v4 = 0

                                                for i6 = 1, v2 do
                                                    v7 = a1[i6]
                                                    v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                                end

                                                return (math.max(a1_2 + u242, v4 + v3))
                                            end
                                        end

                                        v1 = #v2
                                    else
                                        v1 = 0
                                    end

                                    v2 = math.min(#a1, (math.max(v1, current_2)))
                                    v3 = if not (v1 < current_2) then 1 else u242
                                    v4 = 0

                                    for i7 = 1, v2 do
                                        v7 = a1[i7]
                                        v4 = v4 + (if not (v7 > 0) then 1 else v7)
                                    end

                                    return (math.max(a1_2 + u242, v4 + v3))
                                end)
                            end
                        end
                    end
                )

                if FFlagSduiProgressiveScrollMathFix then
                    if v3 or u45.current then
                        showNextBatchIfNearEnd()
                    end
                end

                return function() -- Line: 335; upvalues: u41 (ref), u71 (ref), u141 (ref)
                    u41 = true

                    if u71 then
                        task.cancel(u71)
                    end

                    for i, j in u141 do
                        j:Disconnect()
                    end
                end
            end

            return nil
        end,
        v2
    )

    return current, u120
end