-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Utils.MarketplaceQueryNormalizer
-- Decompile time: 20.74 ms

local u0 = {
    {9, 13},
    {32, 32},
    {133, 133},
    {160, 160},
    {5760, 5760},
    {8192, 8202},
    {8232, 8233},
    {8239, 8239},
    {8287, 8287},
    {12288, 12288},
}
local u31 = {
    {65, 90, 32},
    {192, 214, 32},
    {216, 222, 32},
    {902, 902, 38},
    {904, 906, 37},
    {908, 908, 64},
    {910, 911, 63},
    {913, 929, 32},
    {931, 939, 32},
    {962, 962, 1},
    {1024, 1039, 80},
    {1040, 1071, 32},
    {1168, 1168, 1},
}
local u84 = {
    {34, 34},
    {39, 41},
    {42, 42},
    {60, 60},
    {62, 62},
    {91, 91},
    {93, 93},
    {95, 95},
    {96, 96},
    {123, 123},
    {124, 124},
    {125, 125},
    {126, 126},
    {8216, 8217},
    {8220, 8221},
}
local u130 = {
    {0, 8},
    {14, 31},
    {127, 132},
    {134, 159},
    {173, 173},
    {1536, 1541},
    {1564, 1564},
    {1757, 1757},
    {1807, 1807},
    {6158, 6158},
    {8203, 8207},
    {8234, 8238},
    {8288, 8292},
    {8294, 8303},
    {65279, 65279},
    {65529, 65531},
}
local u179 = {
    {48, 57},
    {97, 122},
    {192, 214},
    {216, 246},
    {248, 591},
    {880, 884},
    {886, 887},
    {890, 893},
    {895, 895},
    {902, 902},
    {904, 906},
    {908, 908},
    {910, 929},
    {931, 1013},
    {1015, 1023},
    {1024, 1153},
    {1162, 1327},
    {1568, 1610},
    {1632, 1641},
    {1646, 1647},
    {1649, 1747},
    {1749, 1749},
    {1765, 1766},
    {1774, 1788},
    {1791, 1791},
    {1872, 1919},
    {2208, 2249},
    {3585, 3632},
    {3634, 3635},
    {3648, 3654},
    {3664, 3673},
    {4352, 4607},
    {7680, 7935},
    {12353, 12438},
    {12445, 12447},
    {12449, 12538},
    {12540, 12543},
    {12593, 12686},
    {12784, 12799},
    {13312, 19903},
    {19968, 40959},
    {44032, 55203},
    {63744, 64109},
    {64112, 64217},
    {65382, 65470},
    {65474, 65479},
    {65482, 65487},
    {65490, 65495},
    {65498, 65500},
    {1328, 1423},
    {1488, 1522},
    {2304, 3455},
    {3712, 3839},
    {4096, 4255},
    {4256, 4351},
    {4608, 4991},
    {6016, 6143},
    {131072, 173791},
    {173824, 177983},
    {177984, 178207},
    {178208, 183983},
    {183984, 191471},
    {196608, 201551},
    {201552, 205743},
}

local function inRanges(a1, a2) -- Line: 144; types: a1: number, a2: table
    for i, j in a2 do
        if j[1] <= a1 and a1 <= j[2] then
            return true
        end
    end

    return false
end

local function fold(a1) -- Line: 153; upvalues: u31 (val); types: a1: number
    if a1 >= 65281 and a1 <= 65374 then
        a1 = a1 - 65248
    end

    for i, j in u31 do
        if j[1] <= a1 and a1 <= j[2] then
            return a1 + j[3]
        end
    end

    return a1
end

local function codepointsOf(a1) -- Line: 165; types: a1: string
    local v1 = {}

    for i, j in utf8.codes(a1) do
        table.insert(v1, j)
    end

    return v1
end

local function fromCodepoints(a1) -- Line: 173; types: a1: table
    local v1 = table.create(#a1)

    for i, j in a1 do
        v1[i] = (utf8.char(j))
    end

    return table.concat(v1)
end

local function collapseWhitespace(a1) -- Line: 181; upvalues: u0 (val); types: a1: table
    local v1 = {}
    local v2 = false
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        for k, n in u0 do
            if n[1] <= j and j <= n[2] then
                if false then
                    if v2 then
                        table.insert(v1, 32)

                        v2 = false
                    end

                    table.insert(v1, j)
                else
                    v2 = #v1 > 0
                end

                break
            end
        end

        if true then
            if v2 then
                table.insert(v1, 32)

                v2 = false
            end

            table.insert(v1, j)
        else
            v2 = #v1 > 0
        end
    end

    return v1
end

local function sameCodepoints(a1, a2) -- Line: 198; types: a1: table, a2: table
    if #a1 ~= #a2 then
        return false
    end

    for i, j in a1 do
        if j ~= a2[i] then
            return false
        end
    end

    return true
end

local function trimDecorativeBoundaries(a1)
    -- Line: 210
    -- upvalues: u84 (val), collapseWhitespace (val)
    -- types: a1: table
    local v1
    local v2 = 1
    local v3 = #a1
    local v4 = a1

    while v2 <= v3 do
        v1 = v4[v2]

        for i, j in u84 do
            if j[1] <= v1 and v1 <= j[2] then
                if true then
                    v2 = v2 + 1
                    break
                end

                while v2 <= v3 do
                    v1 = v4[v3]

                    for k, n in u84 do
                        if n[1] <= v1 and v1 <= n[2] then
                            if false then
                                return (collapseWhitespace(
                                    table.move(
                                        v4,
                                        v2,
                                        v3,
                                        1,
                                        {}
                                    )
                                ))
                            end

                            v3 = v3 - 1
                            break
                        end
                    end

                    if true then
                        break
                    end

                    v3 = v3 - 1
                end

                return (collapseWhitespace(
                    table.move(
                        v4,
                        v2,
                        v3,
                        1,
                        {}
                    )
                ))
            end
        end

        if true then
            break
        end

        v2 = v2 + 1
    end

    while v2 <= v3 do
        v1 = v4[v3]

        for m, i5 in u84 do
            if i5[1] <= v1 and v1 <= i5[2] then
                if false then
                    return (collapseWhitespace(
                        table.move(
                            v4,
                            v2,
                            v3,
                            1,
                            {}
                        )
                    ))
                end

                v3 = v3 - 1
                break
            end
        end

        if true then
            break
        end

        v3 = v3 - 1
    end

    return (collapseWhitespace(
        table.move(
            v4,
            v2,
            v3,
            1,
            {}
        )
    ))
end

return {
    specVersion = "marketplace-query-v2",
    normalizeQueryWhitespace = function(a1) -- Line: 222; upvalues: fromCodepoints (val), collapseWhitespace (val); types: a1: string?
        if a1 ~= nil and utf8.len(a1) ~= nil then
            local v1 = {}

            for i, j in utf8.codes(a1) do
                table.insert(v1, j)
            end

            return fromCodepoints((collapseWhitespace(v1)))
        end

        return nil
    end,
    canonicalizeMarketplaceQuery = function(a1)
        -- Line: 229
        -- upvalues: fold (val), u0 (val), u130 (val), trimDecorativeBoundaries (val), u179 (val), fromCodepoints (val)
        -- types: a1: string?
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
        local dispatch = 0

        while true do
            if dispatch < 29 then
                if dispatch < 3 then
                    if dispatch < 1 then
                        dispatch = if a1 == nil then 2 else 1
                    else
                        if not (dispatch < 2) then
                            return nil
                        end

                        dispatch = if utf8.len(a1) ~= nil then 3 else 2
                    end
                elseif dispatch < 27 then
                    if dispatch < 26 then
                        v1 = {}
                        v5 = false
                        local dispatchExit = nil

                        for i6, i7 in utf8.codes(a1) do
                            local dispatch2 = 4

                            while true do
                                if dispatch2 < 14 then
                                    if dispatch2 < 11 then
                                        if dispatch2 < 9 then
                                            v10 = fold(i7)
                                            v2 = u0
                                            v3 = nil
                                            v4 = nil
                                            local dispatchExit2 = nil

                                            for i8, i9 in v2, v3, v4 do
                                                local dispatch3 = 5

                                                while true do
                                                    if not (dispatch3 < 6) then
                                                        if not (dispatch3 < 7) then
                                                            v11 = true
                                                            dispatchExit2 = 10
                                                            break
                                                        end

                                                        if not (v10 <= i9[2]) then
                                                            break
                                                        else
                                                            dispatch3 = 7
                                                        end
                                                    elseif not (i9[1] <= v10) then
                                                        break
                                                    else
                                                        dispatch3 = 6
                                                    end
                                                end

                                                if dispatchExit2 then
                                                    break
                                                end
                                            end

                                            dispatch2 = if dispatchExit2 == 10 then 10 else 9
                                        elseif dispatch2 < 10 then
                                            v11 = false
                                            dispatch2 = 10
                                        else
                                            dispatch2 = if not v11 then 15 else 11
                                        end
                                    elseif dispatch2 < 12 then
                                        dispatch2 = if #v1 > 0 then 13 else 12
                                    else
                                        v5 = not (dispatch2 < 13)
                                        dispatch2 = 14
                                    end
                                elseif dispatch2 < 21 then
                                    if dispatch2 < 15 then
                                        break
                                    elseif dispatch2 < 20 then
                                        v2 = u130
                                        v3 = nil
                                        v4 = nil
                                        local dispatchExit3 = nil

                                        for i10, i11 in v2, v3, v4 do
                                            local dispatch4 = 16

                                            while true do
                                                if not (dispatch4 < 17) then
                                                    if not (dispatch4 < 18) then
                                                        v11 = true
                                                        dispatchExit3 = 21
                                                        break
                                                    end

                                                    if not (v10 <= i11[2]) then
                                                        break
                                                    else
                                                        dispatch4 = 18
                                                    end
                                                elseif not (i11[1] <= v10) then
                                                    break
                                                else
                                                    dispatch4 = 17
                                                end
                                            end

                                            if dispatchExit3 then
                                                break
                                            end
                                        end

                                        dispatch2 = if dispatchExit3 == 21 then 21 else 20
                                    else
                                        v11 = false
                                        dispatch2 = 21
                                    end
                                elseif not (dispatch2 < 23) then
                                    if not (dispatch2 < 24) then
                                        table.insert(v1, v10)
                                        break
                                    end

                                    table.insert(v1, 32)

                                    v5 = false
                                    dispatch2 = 24
                                elseif not (dispatch2 < 22) then
                                    dispatch2 = if not v5 then 24 else 23
                                elseif v11 then
                                    break
                                else
                                    dispatch2 = 22
                                end
                            end

                            if dispatchExit then
                                break
                            end
                        end

                        dispatch = 26
                    else
                        v6 = trimDecorativeBoundaries(v1)
                        dispatch = 27
                    end
                elseif dispatch < 28 then
                    dispatch = if #v6 == #v1 then 29 else 28
                else
                    v7 = false
                    dispatch = 34
                end
            elseif not (dispatch < 35) then
                if not (dispatch < 44) then
                    if not (dispatch < 46) then
                        return nil
                    end

                    return fromCodepoints(v1)
                end

                if dispatch < 36 then
                    v1 = v6
                    v6 = trimDecorativeBoundaries(v1)
                    dispatch = 27
                else
                    v7 = v1
                    v8 = nil
                    v9 = nil
                    local dispatchExit5 = nil

                    for i14, i15 in v7, v8, v9 do
                        local dispatch6 = 37

                        while true do
                            if dispatch6 < 42 then
                                v2 = u179
                                v3 = nil
                                v4 = nil
                                local dispatchExit6 = nil

                                for i16, i17 in v2, v3, v4 do
                                    local dispatch7 = 38

                                    while true do
                                        if not (dispatch7 < 39) then
                                            if not (dispatch7 < 40) then
                                                v12 = true
                                                dispatchExit6 = 43
                                                break
                                            end

                                            if not (i15 <= i17[2]) then
                                                break
                                            else
                                                dispatch7 = 40
                                            end
                                        elseif not (i17[1] <= i15) then
                                            break
                                        else
                                            dispatch7 = 39
                                        end
                                    end

                                    if dispatchExit6 then
                                        break
                                    end
                                end

                                dispatch6 = if dispatchExit6 == 43 then 43 else 42
                            else
                                if not (dispatch6 < 43) then
                                    if v12 then
                                        return fromCodepoints(v1)
                                    end

                                    break
                                end

                                v12 = false
                                dispatch6 = 43
                            end
                        end

                        if dispatchExit5 then
                            break
                        end
                    end

                    dispatch = 46
                end
            elseif dispatch < 33 then
                v10 = v6
                v11 = nil
                v12 = nil
                local dispatchExit4 = nil

                for i12, i13 in v10, v11, v12 do
                    local dispatch5 = 30

                    while true do
                        if not (dispatch5 < 31) then
                            v7 = false
                            dispatchExit4 = 34
                            break
                        end

                        if i13 == v1[i12] then
                            break
                        else
                            dispatch5 = 31
                        end
                    end

                    if dispatchExit4 then
                        break
                    end
                end

                dispatch = if dispatchExit4 == 34 then 34 else 33
            elseif dispatch < 34 then
                v7 = true
                dispatch = 34
            else
                dispatch = if v7 then 36 else 35
            end
        end
    end,
}