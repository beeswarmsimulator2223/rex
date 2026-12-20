-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.CommonMarkComplianceParser.EmphasisParser
-- Decompile time: 23.32 ms

local Markdown = script:FindFirstAncestor("Markdown")
require(Markdown.Types)

local Utils = require(script.Parent.Utils)
local u13 = {}

function u13.collectDelimiterRun(a1, a2, a3) -- Line: 19; upvalues: Utils (val); types: a1: table, a3: number
    local v1, v2, v3, v4
    local length = a2.length
    local v5 = a3 + 1

    while v5 <= #a1 do
        v4 = Utils.getDelimiterInfo(a1[v5].name)

        if not v4 or v4.char ~= a2.char then
            v1, v3, v2 = a1, a3, a2
            break
        end

        length = length + v4.length
        v5 = v5 + 1
    end

    local prevChar = nil
    local nextChar = nil
    local v6 = v1[v3]

    if v6 and v6.context then
        prevChar = v6.context.prevChar
    end

    local v7 = v1[v5 - 1]

    if v7 and v7.context then
        nextChar = v7.context.nextChar
    end

    return {
        char = v2.char,
        prevChar = prevChar,
        nextChar = nextChar,
        length = length,
        startIdx = v3,
        endIdx = v5 - 1,
    }
end

function u13.processEmphasisRun(a1, a2, a3)
    -- Line: 61
    -- upvalues: Utils (val), u13 (val)
    -- types: a1: table, a2: number, a3: number
    local length, length_2, matches, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
    local v14 = {}
    local v15 = a2
    local v16 = {}
    local v17 = {}
    local v18 = 1
    local v19, v20 = a3, a1

    while v15 <= v19 do
        v12 = v20[v15]
        v13 = Utils.getDelimiterInfo(v12.name)

        if v13 then
            v1 = u13.collectDelimiterRun(v20, v13, v15)
            table.insert(
                v16,
                {
                    char = v1.char,
                    runLength = v1.length,
                    origRunLength = v1.length,
                    canOpen = Utils.canOpenEmphasis(v1),
                    canClose = Utils.canCloseEmphasis(v1),
                    startIdx = v18,
                    tokenStart = v1.startIdx,
                }
            )

            v14[v18] = {
                name = "DELIMITER_RUN",
                text = "",
                delimiterIndex = #v16,
                offset = v20[v1.startIdx].offset,
            }
            v18 = v18 + 1
            v15 = v1.endIdx + 1
        else
            v14[v18] = v12

            if Utils.causesLineBreak(v12) then
                table.insert(v17, v15)
            end

            v18 = v18 + 1
            v15 = v15 + 1
        end
    end

    v12 = false
    local v21 = v19 + 1
    v13 = #v20

    for i = v21, v13 do
        if Utils.causesLineBreak(v20[i]) then
            v12 = true
            break
        end
    end

    v13 = {}
    v21 = nil
    local v22 = nil

    for j, k in v16, v21, v22 do
        if k.canClose and 0 < k.runLength then
            v2 = #v13

            while v2 >= 1 do
                v3 = v16[v13[v2]]

                if v3.char == "`" and k.char ~= "`" and v3.canOpen then
                    break
                end

                if v3.char == k.char and v3.canOpen and 0 < v3.runLength then
                    if not Utils.canDelimitersMatch(v3, k) then
                        v2 = v2 - 1
                        continue
                    end

                    v5 = math.min(2, v3.runLength, k.runLength)
                    Utils.addDelimiterMatch(
                        v3,
                        {isOpener = true, with = k, length = v5}
                    )

                    Utils.addDelimiterMatch(
                        k,
                        {isOpener = false, with = v3, length = v5}
                    )

                    v3.runLength = v3.runLength - v5
                    k.runLength = k.runLength - v5
                    v8 = #v13
                    v6 = v2 + 1

                    for n = v8, v6, -1 do
                        table.remove(v13)
                    end

                    if v3.runLength == 0 then
                        table.remove(v13, v2)
                    end

                    if k.runLength == 0 then
                        break
                    end

                    v2 = #v13
                    continue
                end

                v2 = v2 - 1
            end
        end

        if k.canOpen and 0 < k.runLength then
            table.insert(v13, j)
        end
    end

    v1 = {}
    v22 = nil
    local v23 = nil

    for m, i5 in v14, v22, v23 do
        if i5.name == "DELIMITER_RUN" then
            v3 = v16[i5.delimiterIndex]

            if v3.char ~= "`" then
                matches = v3.matches

                if not matches or #matches == 0 then
                    table.insert(
                        v1,
                        {
                            name = "TEXT",
                            text = string.rep(v3.char, v3.origRunLength),
                            offset = i5.offset,
                        }
                    )
                elseif not matches[1].isOpener then
                    v5 = {}
                    v7 = nil
                    v8 = nil

                    for i6, i7 in matches, v7, v8 do
                        length_2 = i7.length

                        while length_2 > 0 do
                            v10 = math.min(length_2, 2)
                            table.insert(
                                v5,
                                {name = "EMPHASIS_END", text = "", offset = i5.offset}
                            )

                            length_2 = length_2 - v10
                        end
                    end

                    for i8 = #v5, 1, -1 do
                        table.insert(v1, v5[i8])
                    end

                    v6 = 0

                    for i9, i10 in matches do
                        v6 = v6 + i10.length
                    end

                    v7 = v3.origRunLength - v6

                    if v7 > 0 then
                        table.insert(
                            v1,
                            {
                                name = "TEXT",
                                text = string.rep(v3.char, v7),
                                offset = i5.offset,
                            }
                        )
                    end
                else
                    v5 = 0

                    for i11, i12 in matches do
                        v5 = v5 + i12.length
                    end

                    v6 = v3.origRunLength - v5

                    if v6 > 0 then
                        table.insert(
                            v1,
                            {
                                name = "TEXT",
                                text = string.rep(v3.char, v6),
                                offset = i5.offset,
                            }
                        )
                    end

                    v8 = nil
                    v9 = nil

                    for i13, i14 in matches, v8, v9 do
                        length = i14.length

                        while length > 0 do
                            v11 = math.min(length, 2)
                            table.insert(
                                v1,
                                {
                                    name = "EMPHASIS_START",
                                    text = Utils.getTokenNameFromCharAndLength(v3.char, v11),
                                    offset = i5.offset,
                                }
                            )

                            length = length - v11
                        end
                    end
                end
            elseif not (0 < v3.runLength) then
                matches = v3.matches

                if not matches or #matches == 0 then
                    table.insert(
                        v1,
                        {
                            name = "TEXT",
                            text = string.rep(v3.char, v3.origRunLength),
                            offset = i5.offset,
                        }
                    )
                elseif not matches[1].isOpener then
                    v5 = {}
                    v7 = nil
                    v8 = nil

                    for i15, i16 in matches, v7, v8 do
                        length_2 = i16.length

                        while length_2 > 0 do
                            v10 = math.min(length_2, 2)
                            table.insert(
                                v5,
                                {name = "EMPHASIS_END", text = "", offset = i5.offset}
                            )

                            length_2 = length_2 - v10
                        end
                    end

                    for i17 = #v5, 1, -1 do
                        table.insert(v1, v5[i17])
                    end

                    v6 = 0

                    for i18, i19 in matches do
                        v6 = v6 + i19.length
                    end

                    v7 = v3.origRunLength - v6

                    if v7 > 0 then
                        table.insert(
                            v1,
                            {
                                name = "TEXT",
                                text = string.rep(v3.char, v7),
                                offset = i5.offset,
                            }
                        )
                    end
                else
                    v5 = 0

                    for i20, i21 in matches do
                        v5 = v5 + i21.length
                    end

                    v6 = v3.origRunLength - v5

                    if v6 > 0 then
                        table.insert(
                            v1,
                            {
                                name = "TEXT",
                                text = string.rep(v3.char, v6),
                                offset = i5.offset,
                            }
                        )
                    end

                    v8 = nil
                    v9 = nil

                    for i22, i23 in matches, v8, v9 do
                        length = i23.length

                        while length > 0 do
                            v11 = math.min(length, 2)
                            table.insert(
                                v1,
                                {
                                    name = "EMPHASIS_START",
                                    text = Utils.getTokenNameFromCharAndLength(v3.char, v11),
                                    offset = i5.offset,
                                }
                            )

                            length = length - v11
                        end
                    end
                end
            elseif i5.delimiterIndex ~= #v16 then
                matches = v3.matches

                if not matches or #matches == 0 then
                    table.insert(
                        v1,
                        {
                            name = "TEXT",
                            text = string.rep(v3.char, v3.origRunLength),
                            offset = i5.offset,
                        }
                    )
                elseif not matches[1].isOpener then
                    v5 = {}
                    v7 = nil
                    v8 = nil

                    for i24, i25 in matches, v7, v8 do
                        length_2 = i25.length

                        while length_2 > 0 do
                            v10 = math.min(length_2, 2)
                            table.insert(
                                v5,
                                {name = "EMPHASIS_END", text = "", offset = i5.offset}
                            )

                            length_2 = length_2 - v10
                        end
                    end

                    for i26 = #v5, 1, -1 do
                        table.insert(v1, v5[i26])
                    end

                    v6 = 0

                    for i27, i28 in matches do
                        v6 = v6 + i28.length
                    end

                    v7 = v3.origRunLength - v6

                    if v7 > 0 then
                        table.insert(
                            v1,
                            {
                                name = "TEXT",
                                text = string.rep(v3.char, v7),
                                offset = i5.offset,
                            }
                        )
                    end
                else
                    v5 = 0

                    for i29, i30 in matches do
                        v5 = v5 + i30.length
                    end

                    v6 = v3.origRunLength - v5

                    if v6 > 0 then
                        table.insert(
                            v1,
                            {
                                name = "TEXT",
                                text = string.rep(v3.char, v6),
                                offset = i5.offset,
                            }
                        )
                    end

                    v8 = nil
                    v9 = nil

                    for i31, i32 in matches, v8, v9 do
                        length = i32.length

                        while length > 0 do
                            v11 = math.min(length, 2)
                            table.insert(
                                v1,
                                {
                                    name = "EMPHASIS_START",
                                    text = Utils.getTokenNameFromCharAndLength(v3.char, v11),
                                    offset = i5.offset,
                                }
                            )

                            length = length - v11
                        end
                    end
                end
            elseif v12 then
                matches = v3.matches

                if not matches or #matches == 0 then
                    table.insert(
                        v1,
                        {
                            name = "TEXT",
                            text = string.rep(v3.char, v3.origRunLength),
                            offset = i5.offset,
                        }
                    )
                elseif not matches[1].isOpener then
                    v5 = {}
                    v7 = nil
                    v8 = nil

                    for i33, i34 in matches, v7, v8 do
                        length_2 = i34.length

                        while length_2 > 0 do
                            v10 = math.min(length_2, 2)
                            table.insert(
                                v5,
                                {name = "EMPHASIS_END", text = "", offset = i5.offset}
                            )

                            length_2 = length_2 - v10
                        end
                    end

                    for i35 = #v5, 1, -1 do
                        table.insert(v1, v5[i35])
                    end

                    v6 = 0

                    for i36, i37 in matches do
                        v6 = v6 + i37.length
                    end

                    v7 = v3.origRunLength - v6

                    if v7 > 0 then
                        table.insert(
                            v1,
                            {
                                name = "TEXT",
                                text = string.rep(v3.char, v7),
                                offset = i5.offset,
                            }
                        )
                    end
                else
                    v5 = 0

                    for i38, i39 in matches do
                        v5 = v5 + i39.length
                    end

                    v6 = v3.origRunLength - v5

                    if v6 > 0 then
                        table.insert(
                            v1,
                            {
                                name = "TEXT",
                                text = string.rep(v3.char, v6),
                                offset = i5.offset,
                            }
                        )
                    end

                    v8 = nil
                    v9 = nil

                    for i40, i41 in matches, v8, v9 do
                        length = i41.length

                        while length > 0 do
                            v11 = math.min(length, 2)
                            table.insert(
                                v1,
                                {
                                    name = "EMPHASIS_START",
                                    text = Utils.getTokenNameFromCharAndLength(v3.char, v11),
                                    offset = i5.offset,
                                }
                            )

                            length = length - v11
                        end
                    end
                end
            elseif not (m < #v14) then
                matches = v3.matches

                if not matches or #matches == 0 then
                    table.insert(
                        v1,
                        {
                            name = "TEXT",
                            text = string.rep(v3.char, v3.origRunLength),
                            offset = i5.offset,
                        }
                    )
                elseif not matches[1].isOpener then
                    v5 = {}
                    v7 = nil
                    v8 = nil

                    for i42, i43 in matches, v7, v8 do
                        length_2 = i43.length

                        while length_2 > 0 do
                            v10 = math.min(length_2, 2)
                            table.insert(
                                v5,
                                {name = "EMPHASIS_END", text = "", offset = i5.offset}
                            )

                            length_2 = length_2 - v10
                        end
                    end

                    for i44 = #v5, 1, -1 do
                        table.insert(v1, v5[i44])
                    end

                    v6 = 0

                    for i45, i46 in matches do
                        v6 = v6 + i46.length
                    end

                    v7 = v3.origRunLength - v6

                    if v7 > 0 then
                        table.insert(
                            v1,
                            {
                                name = "TEXT",
                                text = string.rep(v3.char, v7),
                                offset = i5.offset,
                            }
                        )
                    end
                else
                    v5 = 0

                    for i47, i48 in matches do
                        v5 = v5 + i48.length
                    end

                    v6 = v3.origRunLength - v5

                    if v6 > 0 then
                        table.insert(
                            v1,
                            {
                                name = "TEXT",
                                text = string.rep(v3.char, v6),
                                offset = i5.offset,
                            }
                        )
                    end

                    v8 = nil
                    v9 = nil

                    for i49, i50 in matches, v8, v9 do
                        length = i50.length

                        while length > 0 do
                            v11 = math.min(length, 2)
                            table.insert(
                                v1,
                                {
                                    name = "EMPHASIS_START",
                                    text = Utils.getTokenNameFromCharAndLength(v3.char, v11),
                                    offset = i5.offset,
                                }
                            )

                            length = length - v11
                        end
                    end
                end
            else
                v4 = false

                for i51 = #v17, 1, -1 do
                    v8 = v17[i51]

                    if v3.tokenStart < v8 then
                        v4 = true
                        break
                    end

                    if v8 <= v3.tokenStart then
                        break
                    end
                end

                if v4 then
                    matches = v3.matches

                    if not matches or #matches == 0 then
                        table.insert(
                            v1,
                            {
                                name = "TEXT",
                                text = string.rep(v3.char, v3.origRunLength),
                                offset = i5.offset,
                            }
                        )
                    elseif not matches[1].isOpener then
                        v5 = {}
                        v7 = nil
                        v8 = nil

                        for i52, i53 in matches, v7, v8 do
                            length_2 = i53.length

                            while length_2 > 0 do
                                v10 = math.min(length_2, 2)
                                table.insert(
                                    v5,
                                    {name = "EMPHASIS_END", text = "", offset = i5.offset}
                                )

                                length_2 = length_2 - v10
                            end
                        end

                        for i54 = #v5, 1, -1 do
                            table.insert(v1, v5[i54])
                        end

                        v6 = 0

                        for i55, i56 in matches do
                            v6 = v6 + i56.length
                        end

                        v7 = v3.origRunLength - v6

                        if v7 > 0 then
                            table.insert(
                                v1,
                                {
                                    name = "TEXT",
                                    text = string.rep(v3.char, v7),
                                    offset = i5.offset,
                                }
                            )
                        end
                    else
                        v5 = 0

                        for i57, i58 in matches do
                            v5 = v5 + i58.length
                        end

                        v6 = v3.origRunLength - v5

                        if v6 > 0 then
                            table.insert(
                                v1,
                                {
                                    name = "TEXT",
                                    text = string.rep(v3.char, v6),
                                    offset = i5.offset,
                                }
                            )
                        end

                        v8 = nil
                        v9 = nil

                        for i59, i60 in matches, v8, v9 do
                            length = i60.length

                            while length > 0 do
                                v11 = math.min(length, 2)
                                table.insert(
                                    v1,
                                    {
                                        name = "EMPHASIS_START",
                                        text = Utils.getTokenNameFromCharAndLength(v3.char, v11),
                                        offset = i5.offset,
                                    }
                                )

                                length = length - v11
                            end
                        end
                    end
                else
                    table.insert(
                        v1,
                        {
                            name = "EMPHASIS_START",
                            text = "INLINE_CODE",
                            offset = v20[v3.tokenStart].offset,
                        }
                    )
                end
            end
        else
            table.insert(v1, i5)
        end
    end

    return v1
end

return u13