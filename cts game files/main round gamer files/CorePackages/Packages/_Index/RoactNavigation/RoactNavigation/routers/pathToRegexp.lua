-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.routers.pathToRegexp
-- Decompile time: 44.98 ms

local Parent = script.Parent.Parent.Parent
local Array = require(Parent.LuauPolyfill).Array
local RegExp = require(Parent.RegExp)

local function TypeError(a1) -- Line: 35
    return a1
end

local u12 = {}
local escapeString = nil
local flags = nil

local function lexer(a1) -- Line: 65; types: a1: string
    local preIncrement_j, preIncrement_j_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local v11 = {}
    local u322 = 1

    local function preIncrement_i(a1) -- Line: 72; upvalues: u322 (ref)
        u322 = u322 + 1
        return a1
    end

    local function getChar(a1_2) -- Line: 77; upvalues: a1 (val)
        return (string.sub(a1, a1_2, a1_2))
    end

    local v12 = string.len(a1)

    while u322 <= v12 do
        v7 = string.sub(a1, u322, u322)

        if v7 == "*" or v7 == "+" or v7 == "?" then
            v10 = {type = "MODIFIER", index = u322}
            v2 = u322
            u322 = u322 + 1
            v10.value = string.sub(a1, v2, v2)

            table.insert(v11, v10)
        elseif v7 == "\\" then
            v10 = {type = "ESCAPED_CHAR"}
            v1 = u322
            u322 = u322 + 1
            v10.index = v1
            v2 = u322
            u322 = u322 + 1
            v10.value = string.sub(a1, v2, v2)

            table.insert(v11, v10)
        elseif v7 == "{" then
            v10 = {type = "OPEN", index = u322}
            v2 = u322
            u322 = u322 + 1
            v10.value = string.sub(a1, v2, v2)

            table.insert(v11, v10)
        elseif v7 == "}" then
            v10 = {type = "CLOSE", index = u322}
            v2 = u322
            u322 = u322 + 1
            v10.value = string.sub(a1, v2, v2)

            table.insert(v11, v10)
        elseif v7 == ":" then
            v8 = ""
            local u327 = u322 + 1

            function preIncrement_j(a1) -- Line: 129; upvalues: u327 (ref)
                u327 = u327 + 1
                return a1
            end

            while u327 <= v12 do
                v1 = string.byte(a1, u327)

                if v1 >= 48 and v1 <= 57 then
                    v4 = u327
                    u327 = u327 + 1
                    v8 = v8 .. string.sub(a1, v4, v4)
                    continue
                end

                if v1 >= 65 and v1 <= 90 then
                    v4 = u327
                    u327 = u327 + 1
                    v8 = v8 .. string.sub(a1, v4, v4)
                    continue
                end

                if v1 >= 97 and v1 <= 122 then
                    v4 = u327
                    u327 = u327 + 1
                    v8 = v8 .. string.sub(a1, v4, v4)
                    continue
                end

                if v1 ~= 95 then
                    break
                end

                v4 = u327
                u327 = u327 + 1
                v8 = v8 .. string.sub(a1, v4, v4)
            end

            if v8 == "" then
                error((("Missing parameter name at %d"):format(u322)))
            end

            table.insert(
                v11,
                {type = "NAME", index = u322, value = v8}
            )

            u322 = u327
        elseif v7 ~= "(" then
            v10 = {type = "CHAR", index = u322}
            v2 = u322
            u322 = u322 + 1
            v10.value = string.sub(a1, v2, v2)

            table.insert(v11, v10)
        else
            v8 = 1
            v9 = ""
            local u182 = u322 + 1
            v2 = u182

            if string.sub(a1, v2, v2) == "?" then
                error((("Pattern cannot start with \"?\" at %d"):format(u182)))
            end

            function preIncrement_j_2(a1) -- Line: 179; upvalues: u182 (ref)
                u182 = u182 + 1
                return a1
            end

            while u182 <= v12 do
                v3 = u182

                if string.sub(a1, v3, v3) == "\\" then
                    v5 = u182
                    u182 = u182 + 1
                    v4 = string.sub(a1, v5, v5)
                    v6 = u182
                    u182 = u182 + 1
                    v9 = v9 .. v4 .. string.sub(a1, v6, v6)
                end

                v3 = u182

                if string.sub(a1, v3, v3) ~= ")" then
                    v3 = u182

                    if string.sub(a1, v3, v3) == "(" then
                        v8 = v8 + 1
                        v3 = u182 + 1

                        if string.sub(a1, v3, v3) ~= "?" then
                            error((("Capturing groups are not allowed at %d"):format(u182)))
                        end
                    end
                else
                    v8 = v8 - 1

                    if v8 == 0 then
                        u182 = u182 + 1
                        break
                    end
                end

                v4 = u182
                u182 = u182 + 1
                v9 = v9 .. string.sub(a1, v4, v4)
            end

            if v8 ~= 0 then
                error((("Unbalanced pattern at %d"):format(u322)))
            end

            if v9 == "" then
                error((("Missing pattern at %d"):format(u322)))
            end

            table.insert(
                v11,
                {type = "PATTERN", index = u322, value = v9}
            )

            u322 = u182
        end
    end

    table.insert(
        v11,
        {type = "END", value = "", index = u322}
    )

    return v11
end

function u12.parse(a1, a2) -- Line: 252; upvalues: lexer (val), escapeString (ref); types: a1: string, a2: table?
    local consumeText, mustConsume, preIncrement_i, preIncrement_key, prefixes, tryConsume, u355, u432, u487, v1, v2,
        v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19
    local dispatch = 0

    while true do
        if dispatch < 40 then
            if dispatch < 20 then
                if dispatch < 10 then
                    if dispatch < 5 then
                        if dispatch < 2 then
                            if dispatch < 1 then
                                v6 = a2
                                dispatch = if v6 then 2 else 1
                            else
                                v6 = {}
                                dispatch = 2
                            end
                        elseif dispatch < 3 then
                            u432 = lexer(a1)
                            prefixes = "./"
                            dispatch = if v6.prefixes == nil then 5 else 3
                        elseif dispatch < 4 then
                            dispatch = if v6.prefixes == "" then 5 else 4
                        else
                            prefixes = v6.prefixes
                            dispatch = 5
                        end
                    elseif dispatch < 7 then
                        if dispatch < 6 then
                            v17 = string.format("[^%s]+?", escapeString(v6.delimiter or "/#?"))
                            v18 = {}
                            u355 = 0
                            u487 = 1
                            v19 = ""

                            function preIncrement_i(a1) -- Line: 269; upvalues: u487 (ref)
                                u487 = u487 + 1
                                return a1
                            end

                            function preIncrement_key(a1) -- Line: 277; upvalues: u355 (ref)
                                u355 = u355 + 1
                                return a1
                            end

                            function tryConsume(a1) -- Line: 282; upvalues: u487 (ref), u432 (val)
                                if u487 <= #u432 and u432[u487].type == a1 then
                                    local v1 = u487
                                    u487 = u487 + 1

                                    return u432[v1].value
                                end

                                return nil
                            end

                            function mustConsume(a1) -- Line: 290; upvalues: u487 (ref), u432 (val)
                                local v1

                                if not (u487 <= #u432) or u432[u487].type ~= a1 then
                                    v1 = nil
                                else
                                    local v2 = u487
                                    u487 = u487 + 1
                                    v1 = u432[v2].value
                                end

                                if v1 ~= nil then
                                    return v1
                                end

                                local v3 = u432[u487]

                                if v3 == nil then
                                    error((("Expected token %s, got nil"):format(a1)))
                                end

                                error((("Unexpected %s at %d, expected %s"):format(v3.type, v3.index, a1)))
                            end

                            function consumeText() -- Line: 304; upvalues: u487 (ref), u432 (val)
                                local v1, v2, v3, v4
                                local v5 = ""

                                if not (u487 <= #u432) or u432[u487].type ~= "CHAR" then
                                    v1 = nil
                                else
                                    v3 = u487
                                    u487 = u487 + 1
                                    v1 = u432[v3].value
                                end

                                if not v1 then
                                    if not (u487 <= #u432) or u432[u487].type ~= "ESCAPED_CHAR" then
                                        v1 = nil
                                    else
                                        v3 = u487
                                        u487 = u487 + 1
                                        v1 = u432[v3].value
                                    end
                                end

                                while v1 do
                                    if v1 == "" then
                                        break
                                    end

                                    v5 = v5 .. v1

                                    if not (u487 <= #u432) or u432[u487].type ~= "CHAR" then
                                        v2 = nil
                                    else
                                        v4 = u487
                                        u487 = u487 + 1
                                        v2 = u432[v4].value
                                    end

                                    if not v2 then
                                        if not (u487 <= #u432) or u432[u487].type ~= "ESCAPED_CHAR" then
                                            v2 = nil
                                        else
                                            v4 = u487
                                            u487 = u487 + 1
                                            v2 = u432[v4].value
                                        end
                                    end

                                    v1 = v2
                                end

                                return v5
                            end

                            dispatch = 6
                        else
                            dispatch = if not (u487 <= #u432) then 79 else 7
                        end
                    elseif dispatch < 8 then
                        dispatch = if not (u487 <= #u432) then 10 else 8
                    elseif dispatch < 9 then
                        dispatch = if u432[u487].type ~= "CHAR" then 10 else 9
                    else
                        v3 = u487
                        u487 = u487 + 1
                        v1 = u432[v3].value
                        dispatch = 11
                    end
                elseif dispatch < 15 then
                    if dispatch < 12 then
                        if dispatch < 11 then
                            v1 = nil
                            dispatch = 11
                        else
                            dispatch = if not (u487 <= #u432) then 14 else 12
                        end
                    elseif dispatch < 13 then
                        dispatch = if u432[u487].type ~= "NAME" then 14 else 13
                    else
                        if dispatch < 14 then
                            v4 = u487
                            u487 = u487 + 1
                            v2 = u432[v4].value
                        else
                            v2 = nil
                        end

                        dispatch = 15
                    end
                elseif dispatch < 17 then
                    dispatch = if dispatch < 16 then
                        if not (u487 <= #u432) then 18 else 16
                    else
                        if u432[u487].type ~= "PATTERN" then 18 else 17
                elseif dispatch < 18 then
                    v5 = u487
                    u487 = u487 + 1
                    v3 = u432[v5].value
                    dispatch = 19
                elseif dispatch < 19 then
                    v3 = nil
                    dispatch = 19
                else
                    dispatch = if not v2 then 21 else 20
                end
            elseif dispatch < 30 then
                if dispatch < 25 then
                    if dispatch < 22 then
                        dispatch = if dispatch < 21 then
                            if v2 ~= "" then 23 else 21
                        else
                            if not v3 then 39 else 22
                    elseif dispatch < 23 then
                        dispatch = if v3 == "" then 39 else 23
                    elseif dispatch < 24 then
                        v4 = v1 or ""
                        dispatch = if string.find(prefixes, v4) ~= nil then 25 else 24
                    else
                        v19 = v19 .. v4
                        v4 = ""
                        dispatch = 25
                    end
                elseif dispatch < 27 then
                    dispatch = if dispatch < 26 then
                        if v19 == nil then 28 else 26
                    else
                        if v19 == "" then 28 else 27
                elseif dispatch < 28 then
                    table.insert(v18, v19)

                    v19 = ""
                    dispatch = 28
                elseif dispatch < 29 then
                    v5 = v2
                    dispatch = if v2 == nil then 30 else 29
                else
                    dispatch = if v2 ~= "" then 31 else 30
                end
            elseif dispatch < 35 then
                if dispatch < 32 then
                    if dispatch < 31 then
                        v5 = u355
                        u355 = u355 + 1
                        dispatch = 31
                    else
                        v7 = v3
                        dispatch = if v3 == nil then 33 else 32
                    end
                elseif dispatch < 33 then
                    dispatch = if v3 ~= "" then 34 else 33
                elseif dispatch < 34 then
                    v7 = v17
                    dispatch = 34
                else
                    v10 = {suffix = "", name = v5, prefix = v4, pattern = v7}
                    dispatch = if not (u487 <= #u432) then 37 else 35
                end
            elseif dispatch < 37 then
                if dispatch < 36 then
                    dispatch = if u432[u487].type ~= "MODIFIER" then 37 else 36
                else
                    v14 = u487
                    u487 = u487 + 1
                    v12 = u432[v14].value
                    dispatch = 38
                end
            elseif dispatch < 38 then
                v12 = nil
                dispatch = 38
            elseif dispatch < 39 then
                v10.modifier = v12 or ""
                table.insert(v18, v10)

                dispatch = 78
            else
                v4 = v1
                dispatch = if v4 then 44 else 40
            end
        elseif dispatch < 60 then
            if dispatch < 50 then
                if dispatch < 45 then
                    if dispatch < 42 then
                        dispatch = if dispatch < 41 then
                            if not (u487 <= #u432) then 43 else 41
                        else
                            if u432[u487].type ~= "ESCAPED_CHAR" then 43 else 42
                    elseif dispatch < 43 then
                        v7 = u487
                        u487 = u487 + 1
                        v4 = u432[v7].value
                        dispatch = 44
                    elseif dispatch < 44 then
                        v4 = nil
                        dispatch = 44
                    else
                        dispatch = if not v4 then 47 else 45
                    end
                elseif dispatch < 47 then
                    if dispatch < 46 then
                        dispatch = if v4 == "" then 47 else 46
                    else
                        v19 = v19 .. v4
                        dispatch = 78
                    end
                elseif dispatch < 48 then
                    dispatch = if not v19 then 50 else 48
                elseif dispatch < 49 then
                    dispatch = if v19 == "" then 50 else 49
                else
                    table.insert(v18, v19)

                    v19 = ""
                    dispatch = 50
                end
            elseif dispatch < 55 then
                if dispatch < 52 then
                    dispatch = if dispatch < 51 then
                        if not (u487 <= #u432) then 53 else 51
                    else
                        if u432[u487].type ~= "OPEN" then 53 else 52
                elseif dispatch < 53 then
                    v8 = u487
                    u487 = u487 + 1
                    v5 = u432[v8].value
                    dispatch = 54
                elseif dispatch < 54 then
                    v5 = nil
                    dispatch = 54
                else
                    dispatch = if not v5 then 77 else 55
                end
            elseif dispatch < 57 then
                if dispatch < 56 then
                    dispatch = if v5 == "" then 77 else 56
                else
                    v7 = consumeText()
                    dispatch = if not (u487 <= #u432) then 59 else 57
                end
            elseif dispatch < 58 then
                dispatch = if u432[u487].type ~= "NAME" then 59 else 58
            else
                if dispatch < 59 then
                    v11 = u487
                    u487 = u487 + 1
                    v9 = u432[v11].value
                else
                    v9 = nil
                end

                dispatch = 60
            end
        elseif dispatch < 70 then
            if dispatch < 65 then
                if dispatch < 62 then
                    if dispatch < 61 then
                        v8 = v9 or ""
                        dispatch = if not (u487 <= #u432) then 63 else 61
                    else
                        dispatch = if u432[u487].type ~= "PATTERN" then 63 else 62
                    end
                elseif dispatch < 63 then
                    v12 = u487
                    u487 = u487 + 1
                    v10 = u432[v12].value
                    dispatch = 64
                elseif dispatch < 64 then
                    v10 = nil
                    dispatch = 64
                else
                    v9 = v10 or ""
                    v10 = consumeText()

                    mustConsume("CLOSE")

                    dispatch = if v8 ~= "" then 67 else 65
                end
            elseif not (dispatch < 67) then
                dispatch = if dispatch < 68 then
                    if v8 == "" then 72 else 68
                else
                    if dispatch < 69 then if v8 == 0 then 72 else 69 else if v9 == nil then 71 else 70
            elseif dispatch < 66 then
                dispatch = if v9 == "" then 67 else 66
            else
                v8 = u355
                u355 = u355 + 1
                dispatch = 67
            end
        elseif dispatch < 75 then
            if dispatch < 72 then
                if dispatch < 71 then
                    dispatch = if v9 ~= "" then 72 else 71
                else
                    v9 = v17
                    dispatch = 72
                end
            elseif dispatch < 73 then
                v13 = {name = v8, pattern = v9, prefix = v7, suffix = v10}
                dispatch = if not (u487 <= #u432) then 75 else 73
            elseif dispatch < 74 then
                dispatch = if u432[u487].type ~= "MODIFIER" then 75 else 74
            else
                v16 = u487
                u487 = u487 + 1
                v15 = u432[v16].value
                dispatch = 76
            end
        elseif dispatch < 77 then
            if dispatch < 76 then
                v15 = nil
                dispatch = 76
            else
                v13.modifier = v15 or ""
                table.insert(v18, v13)

                dispatch = 78
            end
        elseif dispatch < 78 then
            mustConsume("END")

            dispatch = 78
        else
            if not (dispatch < 79) then
                return v18
            end

            dispatch = 6
        end
    end
end

function u12.compile(a1, a2) -- Line: 416; upvalues: u12 (val); types: a1: string
    return u12.tokensToFunction(u12.parse(a1, a2), a2)
end

function u12.tokensToFunction(a1, a2)
    -- Line: 425
    -- upvalues: flags (ref), Array (val), RegExp (val)
    -- types: a1: table, a2: table?
    if a2 == nil then
        a2 = {}
    end

    local v1 = a2
    local u7 = flags(v1)
    local encode = v1.encode

    if not encode then
        function encode(a1) -- Line: 431; types: a1: string
            return a1
        end
    end

    local validate = v1.validate

    if validate == nil then
        validate = true
    end

    local u22 = Array.map(
        a1,
        function(a1) -- Line: 440; upvalues: RegExp (upval), u7 (val)
            if type(a1) == "table" then
                return RegExp(("^(?:%s)$"):format(a1.pattern), u7)
            end

            return nil
        end
    )

    return function(a1_2)
        -- Line: 447
        -- upvalues: a1 (val), Array (upval), encode (val), validate (ref), u22 (val)
        -- types: a1_2: table?
        local v1, v2, v3, v4, v5, v6, v7
        local v8 = ""
        local v9 = nil
        local v10 = nil
        local v11 = a1_2

        for i, j in a1, v9, v10 do
            if type(j) ~= "string" then
                v5 = if not v11 then nil else v11[tostring(j.name)]
                v6 = true

                if j.modifier ~= "?" then
                    v6 = j.modifier == "*"
                end

                v7 = true

                if j.modifier ~= "*" then
                    v7 = j.modifier == "+"
                end

                if not Array.isArray(v5) then
                    v1 = type(v5)

                    if v1 == "string" or v1 == "number" then
                        v2 = encode(tostring(v5), j)

                        if validate and not u22[i]:test(v2) then
                            error((("Expected \"%s\" to match \"%s\", but got \"%s\""):format(j.name, j.pattern, v2)))
                        end

                        v8 = v8 .. j.prefix .. v2 .. j.suffix
                    elseif not v6 then
                        error((("Expected \"%s\" to be %s"):format(tostring(j.name), if not v7 then "a string" else "an array")))
                    end
                else
                    if not v7 then
                        error((("Expected \"%s\" to not repeat, but got an array"):format(j.name)))
                    end

                    if #v5 ~= 0 then
                        v2 = nil
                        v3 = nil

                        for k, n in v5, v2, v3 do
                            v4 = encode(n, j)

                            if validate and not u22[i]:test(v4) then
                                error((("Expected all \"%s\" to match \"%s\", but got \"%s\""):format(j.name, j.pattern, v4)))
                            end

                            v8 = v8 .. j.prefix .. v4 .. j.suffix
                        end
                    elseif not v6 then
                        error((("Expected \"%s\" to not be empty"):format(j.name)))

                        v2 = nil
                        v3 = nil

                        for m, i5 in v5, v2, v3 do
                            v4 = encode(i5, j)

                            if validate and not u22[i]:test(v4) then
                                error((("Expected all \"%s\" to match \"%s\", but got \"%s\""):format(j.name, j.pattern, v4)))
                            end

                            v8 = v8 .. j.prefix .. v4 .. j.suffix
                        end
                    end
                end
            else
                v8 = v8 .. j
            end
        end

        return v8
    end
end

function u12.match(a1, a2) -- Line: 554; upvalues: u12 (val)
    local v1 = {}
    return u12.regexpToFunction(u12.pathToRegexp(a1, v1, a2), v1, a2)
end

function u12.regexpToFunction(a1, a2, a3) -- Line: 563; upvalues: Array (val); types: a2: table, a3: table
    if a3 == nil then
        a3 = {}
    end

    local decode = a3.decode

    if not decode then
        function decode(a1) -- Line: 567; types: a1: string
            return a1
        end
    end

    return function(a1_2)
        -- Line: 571
        -- upvalues: a1 (val), a2 (val), Array (upval), decode (val)
        -- types: a1_2: string
        local v1 = a1:exec(a1_2)

        if not v1 then
            return false
        end

        local v2 = v1[1]
        local v3 = v1.index or 0
        local v4 = {}
        local n = v1.n

        for i = 2, n do
            if v1[i] ~= nil then
                local u21 = a2[i - 1]

                if u21.modifier == "*" then
                    v4[u21.name] = (Array.map(
                        string.split(v1[i], u21.prefix .. u21.suffix),
                        function(a1) -- Line: 592; upvalues: decode (upval), u21 (val)
                            return decode(a1, u21)
                        end
                    ))
                elseif u21.modifier ~= "+" then
                    v4[u21.name] = (decode(v1[i], u21))
                else
                    v4[u21.name] = (Array.map(
                        string.split(v1[i], u21.prefix .. u21.suffix),
                        function(a1) -- Line: 592; upvalues: decode (upval), u21 (val)
                            return decode(a1, u21)
                        end
                    ))
                end
            end
        end

        return {path = v2, index = v3, params = v4}
    end
end

function escapeString(a1) -- Line: 611; types: a1: string
    return string.gsub(
        a1,
        "[%.%+%*%?=%^!:${}%(%)%[%]|/\\]",
        function(a1) -- Line: 612
            return "\\" .. a1
        end
    )
end

function flags(a1) -- Line: 620; types: a1: table?
    if a1 and a1.sensitive then
        return ""
    end

    return "i"
end

local function arrayToRegexp(a1, a2, a3)
    -- Line: 686
    -- upvalues: Array (val), u12 (val), RegExp (val), flags (ref)
    -- types: a1: table, a2: table?
    return RegExp(
        ("(?:%s)"):format(
            (table.concat(
                Array.map(
                    a1,
                    function(a1) -- Line: 691; upvalues: u12 (upval), a2 (val), a3 (val)
                        return u12.pathToRegexp(a1, a2, a3).source
                    end
                ),
                "|"
            ))
        ),
        flags(a3)
    )
end

local function stringToRegexp(a1, a2, a3) -- Line: 701; upvalues: u12 (val)
    return u12.tokensToRegexp(u12.parse(a1, a3), a2, a3)
end

function u12.tokensToRegexp(a1, a2, a3)
    -- Line: 739
    -- upvalues: escapeString (ref), RegExp (val), flags (ref)
    -- types: a1: table, a2: table?, a3: table?
    local v1, v2, v3
    local v4 = {}

    if a3 ~= nil then
        v4 = a3
    end

    local strict = v4.strict

    if strict == nil then
        strict = false
    end

    local start = v4.start

    if start == nil then
        start = true
    end

    local end_ = v4.end_

    if end_ == nil then
        end_ = true
    end

    local encode = v4.encode
        or function(a1) -- Line: 756; types: a1: string
            return a1
        end
    local v5 = if not v4.endsWith then
        "$"
    else
        ("[%s]|$"):format((escapeString(v4.endsWith or "")))
    local v6 = ("[%s]"):format((escapeString(v4.delimiter or "/#?")))
    local v7 = if not start then "" else "^"
    local v8 = a1
    local v9 = nil
    local v10 = nil
    local v11, v12 = a1, a2

    for i, j in v8, v9, v10 do
        if type(j) ~= "string" then
            v1 = escapeString(encode(j.prefix))
            v2 = escapeString(encode(j.suffix))

            if not j.pattern or j.pattern == "" then
                v7 = v7 .. ("(?:%s%s)%s"):format(v1, v2, j.modifier)
            else
                if v12 then
                    table.insert(v12, j)
                end

                if not v1 then
                    if not v2 or v2 == "" then
                        v7 = v7 .. ("(%s)%s"):format(j.pattern, j.modifier)
                    elseif j.modifier == "+" then
                        v3 = if j.modifier ~= "*" then "" else "?"
                        v7 = v7
                            .. ("(?:%s((?:%s)(?:%s%s(?:%s))*)%s)%s"):format(v1, j.pattern, v2, v1, j.pattern, v2, v3)
                    elseif j.modifier ~= "*" then
                        v7 = v7 .. ("(?:%s(%s)%s)%s"):format(v1, j.pattern, v2, j.modifier)
                    else
                        v3 = if j.modifier ~= "*" then "" else "?"
                        v7 = v7
                            .. ("(?:%s((?:%s)(?:%s%s(?:%s))*)%s)%s"):format(v1, j.pattern, v2, v1, j.pattern, v2, v3)
                    end
                elseif v1 ~= "" then
                    if j.modifier == "+" then
                        v3 = if j.modifier ~= "*" then "" else "?"
                        v7 = v7
                            .. ("(?:%s((?:%s)(?:%s%s(?:%s))*)%s)%s"):format(v1, j.pattern, v2, v1, j.pattern, v2, v3)
                    elseif j.modifier ~= "*" then
                        v7 = v7 .. ("(?:%s(%s)%s)%s"):format(v1, j.pattern, v2, j.modifier)
                    else
                        v3 = if j.modifier ~= "*" then "" else "?"
                        v7 = v7
                            .. ("(?:%s((?:%s)(?:%s%s(?:%s))*)%s)%s"):format(v1, j.pattern, v2, v1, j.pattern, v2, v3)
                    end
                elseif not v2 or v2 == "" then
                    v7 = v7 .. ("(%s)%s"):format(j.pattern, j.modifier)
                elseif j.modifier == "+" then
                    v3 = if j.modifier ~= "*" then "" else "?"
                    v7 = v7
                        .. ("(?:%s((?:%s)(?:%s%s(?:%s))*)%s)%s"):format(v1, j.pattern, v2, v1, j.pattern, v2, v3)
                elseif j.modifier ~= "*" then
                    v7 = v7 .. ("(?:%s(%s)%s)%s"):format(v1, j.pattern, v2, j.modifier)
                else
                    v3 = if j.modifier ~= "*" then "" else "?"
                    v7 = v7
                        .. ("(?:%s((?:%s)(?:%s%s(?:%s))*)%s)%s"):format(v1, j.pattern, v2, v1, j.pattern, v2, v3)
                end
            end
        else
            v7 = v7 .. escapeString(encode(j))
        end
    end

    if not end_ then
        v8 = v11[#v11]
        v9 = v8 == nil

        if type(v8) == "string" then
            v9 = string.find(v6, v8:sub(-1)) ~= nil
        end

        if not strict then
            v7 = v7 .. string.format("(?:%s(?=%s))?", v6, v5)
        end

        if not v9 then
            v7 = v7 .. string.format("(?=%s|%s)", v6, v5)
        end
    else
        if not strict then
            v7 = v7 .. ("%s?"):format(v6)
        end

        v7 = if not v4.endsWith then
            v7 .. "$"
        else
            if v4.endsWith == "" then v7 .. "$" else v7 .. ("(?=%s)"):format(v5)
    end

    return RegExp(v7, flags(v4))
end

function u12.pathToRegexp(a1, a2, a3)
    -- Line: 841
    -- upvalues: Array (val), arrayToRegexp (val), stringToRegexp (val)
    -- types: a2: table?
    if Array.isArray(a1) then
        return arrayToRegexp(a1, a2, a3)
    end

    return stringToRegexp(a1, a2, a3)
end

return u12