-- Script path: game:GetService("CorePackages").Packages._Index.RegExp.RegExp.RegEx
-- Decompile time: 331.35 ms

local insert_tokenized_sub, tkn_char_match
local u4 = setmetatable(
    {},
    {__mode = "k"}
)
local u5 = {}
local u6 = {}
local u7 = {}
local u8 = nil

local function to_str_arr(a1, a2) -- Line: 68
    local codepoint, offset_2, pack, v1, v2, v3

    if a2 then
        a1 = string.sub(a1, (utf8.offset(a1, a2)))
    end

    local v4 = utf8.len(a1)

    if v4 <= 1999 then
        return {n = v4, s = a1, utf8.codepoint(a1, 1, #a1)}
    end

    local v5 = math.ceil(v4 / 1999)
    local v6 = table.create(v4)
    local v7 = 1

    for i = 1, v5 do
        pack = table.pack
        codepoint = utf8.codepoint
        v1 = utf8.offset(a1, i * 1999 - 1998)
        offset_2 = utf8.offset
        v2 = not (i ~= v5) and 1998 - ((v4 - 1) % 1999 + 1) or -1
        v3 = pack(codepoint(a1, v1, offset_2(a1, i * 1999 - v2) - 1))

        table.move(v3, 1, v3.n, v7, v6)

        v7 = v7 + v3.n
    end

    v6.s = a1
    v6.n = v4

    return v6
end

local function from_str_arr(a1) -- Line: 88
    local char, v1, v2, v3
    local n = a1.n or #a1

    if n <= 7997 then
        return utf8.char(table.unpack(a1))
    end

    local v4 = math.ceil(n / 7997)
    local v5 = table.create(v4)

    for i = 1, v4 do
        char = utf8.char
        v1 = i * 7997 - 7996
        v3 = i * 7997
        v2 = v3 - (not (i ~= v4) and 7997 - ((n - 1) % 7997 + 1) or 0)
        v5[i] = (char(table.unpack(a1, v1, v2)))
    end

    return table.concat(v5)
end

local function utf8_sub(a1, a2, a3) -- Line: 101
    local v1 = utf8.offset(a1, a3)
    return (string.sub(a1, utf8.offset(a1, a2), v1 and v1 - 1))
end

local u12 = {
    a = "anchored",
    i = "caseless",
    m = "multiline",
    s = "dotall",
    u = "unicode",
    U = "ungreedy",
    x = "extended",
}
local u13 = {
    alnum = true,
    alpha = true,
    ascii = true,
    blank = true,
    cntrl = true,
    digit = true,
    graph = true,
    lower = true,
    print = true,
    punct = true,
    space = true,
    upper = true,
    word = true,
    xdigit = true,
}
local u14 = {
    [68] = {"class", "digit", true},
    [83] = {"class", "space", true},
    [87] = {"class", "word", true},
    [100] = {"class", "digit", false},
    [115] = {"class", "space", false},
    [119] = {"class", "word", false},
    [72] = {"class", "blank", true},
    [86] = {"class", "vertical_tab", true},
    [104] = {"class", "blank", false},
    [118] = {"class", "vertical_tab", false},
    [78] = {78},
    [82] = {82},
    [66] = 8,
    [110] = 10,
    [114] = 13,
    [116] = 9,
}
local u63 = {
    [98] = {98, {"class", "word", false}},
    [66] = {66, {"class", "word", false}},
    [75] = {75},
    [71] = {71},
    [74] = {74},
    [90] = {90},
    [122] = {122},
}
local u129 = {
    [33] = true,
    [34] = true,
    [35] = true,
    [36] = true,
    [37] = true,
    [38] = true,
    [39] = true,
    [40] = true,
    [41] = true,
    [42] = true,
    [43] = true,
    [44] = true,
    [45] = true,
    [46] = true,
    [47] = true,
    [58] = true,
    [59] = true,
    [60] = true,
    [61] = true,
    [62] = true,
    [63] = true,
    [64] = true,
    [91] = true,
    [92] = true,
    [93] = true,
    [94] = true,
    [95] = true,
    [96] = true,
    [123] = true,
    [124] = true,
    [125] = true,
    [126] = true,
}
local u162 = {36}
local u164 = {46}
local u166 = {94}
local u168 = {124}

local function check_re(a1, a2, a3) -- Line: 164; upvalues: u4 (val), u5 (val)
    if a1 == "Match" then
        return function(...) -- Line: 166; upvalues: u4 (upval), a2 (val), a3 (val)
            if (select("#", ...)) < 1 then
                error("missing argument #1 (Match expected)", 2)
            end

            local v1, v2 = ...

            if not u4[v1] then
                error(string.format("invalid argument #1 to %q (Match expected, got %s)", a2, (typeof(v1))), 2)
            elseif u4[v1].name == "Match" then
                v1 = u4[v1]
            else
                error(string.format("invalid argument #1 to %q (Match expected, got %s)", a2, (typeof(v1))), 2)
            end

            if a2 == "group" then
                if v2 == nil then
                    v2 = 0
                end
            elseif a2 == "span" and v2 == nil then
                v2 = 0
            end

            return a3(v1, v2)
        end
    end

    return function(...) -- Line: 185; upvalues: u4 (upval), a2 (val), u5 (upval), a3 (val)
        local v1 = select("#", ...)

        if v1 < 1 then
            error("missing argument #1 (RegEx expected)", 2)
        elseif v1 < 2 then
            error("missing argument #2 (string expected)", 2)
        end

        local v2, v3, v4, v5, v6, v7 = ...

        if not u4[v2] or u4[v2].name ~= "RegEx" then
            if type(v2) ~= "string" and type(v2) ~= "number" then
                error(string.format("invalid argument #1 to %q (RegEx expected, got %s)", a2, (typeof(v2))), 2)
            end

            v2 = u5.fromstring(v2)
        elseif a2 ~= "sub" then
            if type(v3) == "number" then
                v3 = v3 .. ""
            elseif type(v3) ~= "string" then
                error(string.format("invalid argument #2 to %q (string expected, got %s)", a2, (typeof(v3))), 2)
            end
        elseif type(v4) == "number" then
            v4 = v4 .. ""
        elseif type(v4) ~= "string" then
            error(string.format("invalid argument #3 to 'sub' (string expected, got %s)", (typeof(v4))), 2)
        end

        if a2 ~= "sub" and a2 ~= "split" then
            local v8 = typeof(v4)

            if v8 ~= "nil" then
                v4 = tonumber(v4)

                if not v4 then
                    error(string.format("invalid argument #3 to %q (number expected, got %s)", a2, v8), 2)
                else
                    v4 = if not (v4 < 0) then
                        math.max(math.floor(v4 + 0.5), 1)
                    else
                        #v3 + math.floor(v4 + 0.5) + 1
                end
            end
        end

        v2 = u4[v2]

        if a2 == "match" then
            v5 = ...
        elseif a2 == "matchiter" then
            v5 = ...
        elseif a2 == "sub" then
            v7 = ...
        end

        return a3(v2, v3, v4, v5, v6, v7)
    end
end

local function match_tostr(a1) -- Line: 233; upvalues: u4 (val)
    local spans = u4[a1].spans
    local v1 = spans[0][1]
    local v2 = spans[0][2]

    if v2 <= v1 then
        return string.format("Match (%d..%d, empty)", v1, v2 - 1)
    end

    local format = string.format
    local v3 = v2 - 1
    local input = spans.input
    local v4 = utf8.offset(input, v2)

    return format("Match (%d..%d): %s", v1, v3, (string.sub(input, utf8.offset(input, v1), v4 and v4 - 1)))
end

local function new_match(a1, a2, a3, a4) -- Line: 242; upvalues: u8 (ref), u7 (ref), match_tostr (val), u4 (val)
    a1.source = a3
    a1.input = a4
    local v1 = newproxy(true)
    local v2 = getmetatable(v1)
    v2.__metatable = u8
    local v3 = u7
    v2.__index = setmetatable(a1, v3)
    v2.__tostring = match_tostr
    u4[v1] = {name = "Match", spans = a1, group_id = a2}

    return v1
end

local function u173(a1, a2) -- Line: 254
    local spans = a1.spans
    local v1 = spans[not (type(a2) ~= "number") and a2 or a1.group_id[a2]]

    if not v1 then
        return nil
    end

    local input = a1.spans.input
    local v2 = v1[1]
    local v3 = v1[2]
    v3 = utf8.offset(input, v3)

    return (string.sub(input, utf8.offset(input, v2), v3 and v3 - 1))
end

local u174 = "group"

function u7.group(...) -- Line: 166; upvalues: u4 (val), u174 (val), u173 (val)
    if (select("#", ...)) < 1 then
        error("missing argument #1 (Match expected)", 2)
    end

    local v1, v2 = ...

    if not u4[v1] then
        error(string.format("invalid argument #1 to %q (Match expected, got %s)", u174, (typeof(v1))), 2)
    elseif u4[v1].name == "Match" then
        v1 = u4[v1]
    else
        error(string.format("invalid argument #1 to %q (Match expected, got %s)", u174, (typeof(v1))), 2)
    end

    if u174 == "group" then
        if v2 == nil then
            v2 = 0
        end
    elseif u174 == "span" and v2 == nil then
        v2 = 0
    end

    return u173(v1, v2)
end

local function u176(a1, a2) -- Line: 262
    local spans = a1.spans
    local v1 = spans[not (type(a2) ~= "number") and a2 or a1.group_id[a2]]

    if not v1 then
        return nil
    end

    return v1[1], v1[2] - 1
end

local u177 = "span"

function u7.span(...) -- Line: 166; upvalues: u4 (val), u177 (val), u176 (val)
    if (select("#", ...)) < 1 then
        error("missing argument #1 (Match expected)", 2)
    end

    local v1, v2 = ...

    if not u4[v1] then
        error(string.format("invalid argument #1 to %q (Match expected, got %s)", u177, (typeof(v1))), 2)
    elseif u4[v1].name == "Match" then
        v1 = u4[v1]
    else
        error(string.format("invalid argument #1 to %q (Match expected, got %s)", u177, (typeof(v1))), 2)
    end

    if u177 == "group" then
        if v2 == nil then
            v2 = 0
        end
    elseif u177 == "span" and v2 == nil then
        v2 = 0
    end

    return u176(v1, v2)
end

local function u179(a1) -- Line: 270
    local input, v1, v2, v3, v4, v5
    local spans = a1.spans

    if not (0 < spans.n) then
        local input_2 = spans.input
        local v6 = spans[0][1]
        local v7 = spans[0][2]
        v7 = utf8.offset(input_2, v7)

        return (string.sub(input_2, utf8.offset(input_2, v6), v7 and v7 - 1))
    end

    local v8 = table.create(spans.n)
    local n = spans.n

    for i = 0, n do
        v4 = spans[i]

        if v4 then
            input = spans.input
            v5 = v4[1]
            v1 = v4[2]
            v1 = utf8.offset(input, v1)
            v2 = utf8.offset(input, v5)
            v3 = v1 and v1 - 1
            v8[i] = (string.sub(input, v2, v3))
        end
    end

    return table.unpack(v8, 1, spans.n)
end

local u180 = "groups"

function u7.groups(...) -- Line: 166; upvalues: u4 (val), u180 (val), u179 (val)
    if (select("#", ...)) < 1 then
        error("missing argument #1 (Match expected)", 2)
    end

    local v1, v2 = ...

    if not u4[v1] then
        error(string.format("invalid argument #1 to %q (Match expected, got %s)", u180, (typeof(v1))), 2)
    elseif u4[v1].name == "Match" then
        v1 = u4[v1]
    else
        error(string.format("invalid argument #1 to %q (Match expected, got %s)", u180, (typeof(v1))), 2)
    end

    if u180 == "group" then
        if v2 == nil then
            v2 = 0
        end
    elseif u180 == "span" and v2 == nil then
        v2 = 0
    end

    return u179(v1, v2)
end

local function u182(a1) -- Line: 285
    local input, v1, v2, v3, v4, v5
    local spans = a1.spans
    local v6 = {}

    for k, v in pairs(a1.group_id) do
        v5 = spans[v]

        if v5 then
            input = spans.input
            v1 = v5[1]
            v2 = v5[2]
            v2 = utf8.offset(input, v2)
            v3 = utf8.offset(input, v1)
            v4 = v2 and v2 - 1
            v6[k] = (string.sub(input, v3, v4))
        end
    end

    return v6
end

local u183 = "groupdict"

function u7.groupdict(...) -- Line: 166; upvalues: u4 (val), u183 (val), u182 (val)
    if (select("#", ...)) < 1 then
        error("missing argument #1 (Match expected)", 2)
    end

    local v1, v2 = ...

    if not u4[v1] then
        error(string.format("invalid argument #1 to %q (Match expected, got %s)", u183, (typeof(v1))), 2)
    elseif u4[v1].name == "Match" then
        v1 = u4[v1]
    else
        error(string.format("invalid argument #1 to %q (Match expected, got %s)", u183, (typeof(v1))), 2)
    end

    if u183 == "group" then
        if v2 == nil then
            v2 = 0
        end
    elseif u183 == "span" and v2 == nil then
        v2 = 0
    end

    return u182(v1, v2)
end

local function u185(a1) -- Line: 297
    local input, v1, v2, v3, v4, v5
    local spans = a1.spans
    local v6 = table.create(spans.n)
    local n = spans.n

    for i = 0, n do
        v4 = spans[i]

        if v4 then
            input = spans.input
            v5 = v4[1]
            v1 = v4[2]
            v1 = utf8.offset(input, v1)
            v2 = utf8.offset(input, v5)
            v3 = v1 and v1 - 1
            v6[i] = (string.sub(input, v2, v3))
        end
    end

    v6.n = spans.n

    return v6
end

local u186 = "groupdict"

function u7.grouparr(...) -- Line: 166; upvalues: u4 (val), u186 (val), u185 (val)
    if (select("#", ...)) < 1 then
        error("missing argument #1 (Match expected)", 2)
    end

    local v1, v2 = ...

    if not u4[v1] then
        error(string.format("invalid argument #1 to %q (Match expected, got %s)", u186, (typeof(v1))), 2)
    elseif u4[v1].name == "Match" then
        v1 = u4[v1]
    else
        error(string.format("invalid argument #1 to %q (Match expected, got %s)", u186, (typeof(v1))), 2)
    end

    if u186 == "group" then
        if v2 == nil then
            v2 = 0
        end
    elseif u186 == "span" and v2 == nil then
        v2 = 0
    end

    return u185(v1, v2)
end

local u188 = {
    CR = 0,
    LF = 1,
    CRLF = 2,
    ANYRLF = 3,
    ANY = 4,
    NUL = 5,
}

local function is_newline(a1, a2, a3) -- Line: 314
    local v1
    local newline = a3.newline
    local v2 = a1[a2]

    if newline == 0 then
        return v2 == 13
    end

    if newline == 2 then
        v1 = false

        if v2 == 10 then
            v1 = a1[a2 - 1] == 32
        end

        return v1
    end

    if newline == 3 then
        v1 = true

        if v2 ~= 10 then
            v1 = v2 == 13
        end

        return v1
    end

    if newline ~= 4 then
        if newline == 5 then
            return v2 == 0
        end

        return v2 == 10
    end

    v1 = true

    if v2 ~= 10 then
        v1 = true

        if v2 ~= 11 then
            v1 = true

            if v2 ~= 12 then
                v1 = true

                if v2 ~= 13 then
                    v1 = true

                    if v2 ~= 133 then
                        v1 = true

                        if v2 ~= 8232 then
                            v1 = v2 == 8233
                        end
                    end
                end
            end
        end
    end

    return v1
end

function tkn_char_match(a1, a2, a3, a4, a5) -- Line: 338; upvalues: tkn_char_match (val), u129 (val), is_newline (val)
    local v1, v2, v3, v4, v5
    local v6 = a2[a3]

    if not v6 then
        return false
    end

    if a4.ignoreCase and v6 >= 97 and v6 <= 122 then
        v6 = v6 - 32
    end

    if type(a1) == "number" then
        return a1 == v6
    end

    if a1[1] == "charset" then
        for i, v in ipairs(a1[3]) do
            if tkn_char_match(v, a2, a3, a4, a5) then
                return not a1[2]
            end
        end

        return a1[2]
    end

    if a1[1] == "range" then
        local ignoreCase

        if not (a1[2] <= v6) then
            ignoreCase = a4.ignoreCase

            if ignoreCase then
                ignoreCase = false

                if v6 >= 65 then
                    ignoreCase = false

                    if v6 <= 90 then
                        ignoreCase = false
                        v3 = v6 + 32

                        if a1[2] <= v3 then
                            ignoreCase = v6 + 32 <= a1[3]
                        end
                    end
                end
            end
        else
            ignoreCase = true

            if not (v6 <= a1[3]) then
                ignoreCase = a4.ignoreCase

                if ignoreCase then
                    ignoreCase = false

                    if v6 >= 65 then
                        ignoreCase = false

                        if v6 <= 90 then
                            ignoreCase = false
                            v3 = v6 + 32

                            if a1[2] <= v3 then
                                ignoreCase = v6 + 32 <= a1[3]
                            end
                        end
                    end
                end
            end
        end

        return ignoreCase
    end

    if a1[1] ~= "class" then
        if a1[1] == "category" then
            v2 = (false)[v6] or "Cn"
            v3 = a1[3]
            v4 = #v3

            if v4 ~= 3 then
                if v2:sub(1, v4) == v3 then
                    return not a1[2]
                end

                return a1[2]
            end

            v5 = false

            if v3 == "Xan" or v3 == "Xwd" then
                v1 = v2:find("^[LN]")

                if not v1 then
                    v1 = false

                    if v3 == "Xwd" then
                        v1 = v6 == 95
                    end
                end

                v5 = v1
            elseif v3 == "Xps" or v3 == "Xsp" then
                v1 = true

                if v2:sub(1, 1) ~= "Z" then
                    v1 = false

                    if v6 >= 9 then
                        v1 = v6 <= 13
                    end
                end

                v5 = v1
            elseif v3 == "Xuc" then
                v5 = tkn_char_match(false, a2, a3, a4, a5)
            end

            if a1[2] then
                return not v5
            end

            return v5
        end

        if a1[1] == 46 then
            return a4.dotAll or not is_newline(a2, a3, a5)
        end

        if a1[1] == 78 then
            return not is_newline(a2, a3, a5)
        end

        if a1[1] == 82 then
            if a5.newline_seq == 0 then
                v2 = true

                if v6 ~= 10 then
                    v2 = v6 == 13
                end

                return v2
            end

            v2 = true

            if v6 ~= 10 then
                v2 = true

                if v6 ~= 11 then
                    v2 = true

                    if v6 ~= 12 then
                        v2 = true

                        if v6 ~= 13 then
                            v2 = true

                            if v6 ~= 133 then
                                v2 = true

                                if v6 ~= 8232 then
                                    v2 = v6 == 8233
                                end
                            end
                        end
                    end
                end
            end

            return v2
        end

        return false
    end

    v2 = a1[2]
    v3 = a1[3]
    v4 = false

    if v2 == "xdigit" then
        if v6 >= 48 then
            v5 = true

            if not (v6 <= 57) then
                if not (v6 >= 65) then
                    v5 = false

                    if v6 >= 97 then
                        v5 = v6 <= 102
                    end
                else
                    v5 = true

                    if not (v6 <= 70) then
                        v5 = false

                        if v6 >= 97 then
                            v5 = v6 <= 102
                        end
                    end
                end
            end
        elseif not (v6 >= 65) then
            v5 = false

            if v6 >= 97 then
                v5 = v6 <= 102
            end
        else
            v5 = true

            if not (v6 <= 70) then
                v5 = false

                if v6 >= 97 then
                    v5 = v6 <= 102
                end
            end
        end

        v4 = v5
    elseif v2 == "ascii" then
        v4 = v6 <= 127
    elseif v2 == "vertical_tab" then
        if not (v6 >= 10) then
            v5 = true

            if v6 ~= 8232 then
                v5 = v6 == 8233
            end
        else
            v5 = true

            if not (v6 <= 13) then
                v5 = true

                if v6 ~= 8232 then
                    v5 = v6 == 8233
                end
            end
        end

        v4 = v5
    elseif a4.unicode then
        local v7
        v5 = (false)[v6] or "Cn"
        v1 = v5:sub(1, 1)

        if v2 == "alnum" then
            v7 = true

            if v1 ~= "L" then
                v7 = true

                if v5 ~= "Nl" then
                    v7 = v5 == "Nd"
                end
            end

            v4 = v7
        elseif v2 == "alpha" then
            v7 = true

            if v1 ~= "L" then
                v7 = v5 == "Nl"
            end

            v4 = v7
        elseif v2 == "blank" then
            v7 = true

            if v5 ~= "Zs" then
                v7 = v6 == 9
            end

            v4 = v7
        elseif v2 == "cntrl" then
            v4 = v5 == "Cc"
        elseif v2 == "digit" then
            v4 = v5 == "Nd"
        elseif v2 == "graph" then
            v7 = false

            if v1 ~= "P" then
                v7 = v1 ~= "C"
            end

            v4 = v7
        elseif v2 == "lower" then
            v4 = v5 == "Ll"
        elseif v2 == "print" then
            v4 = v1 ~= "C"
        elseif v2 == "punct" then
            v4 = v1 == "P"
        elseif v2 == "space" then
            v7 = true

            if v1 ~= "Z" then
                v7 = false

                if v6 >= 9 then
                    v7 = v6 <= 13
                end
            end

            v4 = v7
        elseif v2 == "upper" then
            v4 = v5 == "Lu"
        elseif v2 == "word" then
            v7 = true

            if v1 ~= "L" then
                v7 = true

                if v5 ~= "Nl" then
                    v7 = true

                    if v5 ~= "Nd" then
                        v7 = v5 == "Pc"
                    end
                end
            end

            v4 = v7
        end
    elseif v2 == "alnum" then
        if v6 >= 48 then
            v5 = true

            if not (v6 <= 57) then
                if not (v6 >= 65) then
                    v5 = false

                    if v6 >= 97 then
                        v5 = v6 <= 122
                    end
                else
                    v5 = true

                    if not (v6 <= 90) then
                        v5 = false

                        if v6 >= 97 then
                            v5 = v6 <= 122
                        end
                    end
                end
            end
        elseif not (v6 >= 65) then
            v5 = false

            if v6 >= 97 then
                v5 = v6 <= 122
            end
        else
            v5 = true

            if not (v6 <= 90) then
                v5 = false

                if v6 >= 97 then
                    v5 = v6 <= 122
                end
            end
        end

        v4 = v5
    elseif v2 == "alpha" then
        if not (v6 >= 65) then
            v5 = false

            if v6 >= 97 then
                v5 = v6 <= 122
            end
        else
            v5 = true

            if not (v6 <= 90) then
                v5 = false

                if v6 >= 97 then
                    v5 = v6 <= 122
                end
            end
        end

        v4 = v5
    elseif v2 == "blank" then
        v5 = true

        if v6 ~= 9 then
            v5 = v6 == 32
        end

        v4 = v5
    elseif v2 == "cntrl" then
        v5 = true

        if not (v6 <= 31) then
            v5 = v6 == 127
        end

        v4 = v5
    elseif v2 == "digit" then
        v5 = false

        if v6 >= 48 then
            v5 = v6 <= 57
        end

        v4 = v5
    elseif v2 == "graph" then
        v5 = false

        if v6 >= 33 then
            v5 = v6 <= 126
        end

        v4 = v5
    elseif v2 == "lower" then
        v5 = false

        if v6 >= 97 then
            v5 = v6 <= 122
        end

        v4 = v5
    elseif v2 == "print" then
        v5 = false

        if v6 >= 32 then
            v5 = v6 <= 126
        end

        v4 = v5
    elseif v2 == "punct" then
        v4 = u129[v6]
    elseif v2 == "space" then
        if not (v6 >= 9) then
            v5 = v6 == 32
        else
            v5 = true

            if not (v6 <= 13) then
                v5 = v6 == 32
            end
        end

        v4 = v5
    elseif v2 == "upper" then
        v5 = false

        if v6 >= 65 then
            v5 = v6 <= 90
        end

        v4 = v5
    elseif v2 == "word" then
        if v6 >= 48 then
            v5 = true

            if not (v6 <= 57) then
                if v6 >= 65 then
                    v5 = true

                    if not (v6 <= 90) then
                        if not (v6 >= 97) then
                            v5 = v6 == 95
                        else
                            v5 = true

                            if not (v6 <= 122) then
                                v5 = v6 == 95
                            end
                        end
                    end
                elseif not (v6 >= 97) then
                    v5 = v6 == 95
                else
                    v5 = true

                    if not (v6 <= 122) then
                        v5 = v6 == 95
                    end
                end
            end
        elseif v6 >= 65 then
            v5 = true

            if not (v6 <= 90) then
                if not (v6 >= 97) then
                    v5 = v6 == 95
                else
                    v5 = true

                    if not (v6 <= 122) then
                        v5 = v6 == 95
                    end
                end
            end
        elseif not (v6 >= 97) then
            v5 = v6 == 95
        else
            v5 = true

            if not (v6 <= 122) then
                v5 = v6 == 95
            end
        end

        v4 = v5
    end

    if v3 then
        return not v4
    end

    return v4
end

local function find_alternation(a1, a2, a3) -- Line: 463; upvalues: u168 (val)
    local v1, v2, v3, v4

    while true do
        v3 = a1[a2]
        v4 = type(v3) == "table"

        if v3 == u168 then
            return a2, a3
        end

        if v4 and v3[1] == 40 then
            if a3 then
                v2 = a3 + v3.count
            end

            v1 = v3[3]
            v1 = v1 + 1
            continue
        end

        if v4 and v3[1] == "quantifier" and type(v3[5]) == "table" and v3[5][1] == 40 then
            if a3 then
                v2 = a3 + v3[5].count
            end

            v1 = v3[5][3]
            v1 = v1 + 1
            continue
        end

        if not v3 then
            return nil, a3
        end

        if v4 and v3[1] == 41 then
            return nil, a3
        end

        if a3 then
            v2 = if not v4 then
                a3 + 1
            else
                if v3[1] ~= "quantifier" then a3 + 1 else a3 + v3[3]
        end

        v1 = a2 + 1
    end
end

local function re_rawfind(a1, a2, a3, a4, a5, a6)
    -- Line: 492
    -- upvalues: find_alternation (val), tkn_char_match (val), is_newline (val)
    local group_n, jmp, multiline, multiline_2, s, s_2, s_3, s_4, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12,
        v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27
    local dispatch = 0

    while true do
        if dispatch < 147 then
            if dispatch < 63 then
                if dispatch < 31 then
                    if dispatch < 15 then
                        if dispatch < 7 then
                            if dispatch < 3 then
                                if dispatch < 1 then
                                    jmp = 0
                                    v25 = a3
                                    v26 = a3
                                    v27 = {}
                                    v1, v2, v22, v23, v13, v24 = a1, a2, a4, a5, a3, a6
                                    dispatch = 1
                                else
                                    dispatch = if dispatch < 2 then
                                        if not jmp then 275 else 2
                                    else
                                        if jmp ~= 0 then 5 else 3
                                end
                            elseif dispatch < 5 then
                                if dispatch < 4 then
                                    jmp = jmp + 1
                                    v3 = find_alternation(v1, jmp)
                                    dispatch = if not v3 then 274 else 4
                                else
                                    table.insert(
                                        v27,
                                        1,
                                        {"alternation", v3, v25}
                                    )

                                    dispatch = 274
                                end
                            elseif dispatch < 6 then
                                v3 = v1[jmp]
                                v4 = false
                                dispatch = if type(v3) ~= "table" then 7 else 6
                            else
                                v4 = v3[1]
                                dispatch = 7
                            end
                        elseif dispatch < 11 then
                            if dispatch < 9 then
                                dispatch = if dispatch < 8 then if v3 then 9 else 8 else 275
                            elseif dispatch < 10 then
                                dispatch = if v3 ~= "ACCEPT" then 32 else 10
                            else
                                v5 = true
                                v6 = jmp
                                dispatch = 11
                            end
                        elseif dispatch < 13 then
                            if dispatch < 12 then
                                v6 = v6 + 1
                                dispatch = if type(v1[v6]) == "table" then 13 else 12
                            else
                                v7 = false
                                dispatch = 14
                            end
                        elseif dispatch < 14 then
                            v7 = true
                            dispatch = 14
                        else
                            v8 = v1[v6]
                            dispatch = if not v7 then 23 else 15
                        end
                    elseif dispatch < 23 then
                        if dispatch < 19 then
                            dispatch = if dispatch < 17 then
                                if dispatch < 16 then
                                    if v8[1] == 40 then 19 else 16
                                else
                                    if v8[1] ~= "quantifier" then 23 else 17
                            else
                                if dispatch < 18 then
                                    if type(v8[5]) ~= "table" then 23 else 18
                                else
                                    if v8[5][1] ~= 40 then 23 else 19
                        elseif dispatch < 21 then
                            if dispatch < 20 then
                                dispatch = if v8[1] ~= "quantifier" then 21 else 20
                            else
                                v9 = v8[5][3]
                                dispatch = if v9 then 22 else 21
                            end
                        elseif dispatch < 22 then
                            v9 = v8[3]
                            dispatch = 22
                        else
                            v6 = v9
                            dispatch = 28
                        end
                    elseif dispatch < 27 then
                        dispatch = if dispatch < 25 then
                            if dispatch < 24 then
                                if not v7 then 28 else 24
                            else
                                if v8[1] ~= 41 then 28 else 25
                        else
                            if dispatch < 26 then
                                if v8[4] == 33 then 27 else 26
                            else
                                if v8[4] ~= 61 then 28 else 27
                    elseif not (dispatch < 29) then
                        dispatch = if dispatch < 30 then 11 else if v5 then 275 else 31
                    elseif dispatch < 28 then
                        v5 = false
                        jmp = v6
                        dispatch = 30
                    else
                        dispatch = if not v8 then 30 else 29
                    end
                elseif dispatch < 46 then
                    if dispatch < 38 then
                        if dispatch < 34 then
                            dispatch = if dispatch < 32 then
                                274
                            else
                                if dispatch < 33 then
                                    if v3 == "PRUNE" then 34 else 33
                                else
                                    if v3 ~= "SKIP" then 35 else 34
                        elseif dispatch < 36 then
                            if dispatch < 35 then
                                table.insert(
                                    v27,
                                    1,
                                    {v3, v25}
                                )

                                jmp = jmp + 1
                                dispatch = 274
                            else
                                dispatch = if v4 ~= 40 then 44 else 36
                            end
                        elseif dispatch < 37 then
                            table.insert(
                                v27,
                                1,
                                {"group", jmp, v25, nil, v3[2], v3[3], v3[4]}
                            )

                            jmp = jmp + 1
                            v5 = find_alternation
                            v6 = v1
                            v7 = jmp
                            dispatch = if v3[4] == 33 then 38 else 37
                        else
                            v8 = false
                            dispatch = if v3[4] ~= 61 then 40 else 38
                        end
                    elseif dispatch < 42 then
                        if dispatch < 40 then
                            if dispatch < 39 then
                                v8 = v3[5]
                                dispatch = if not v8 then 40 else 39
                            else
                                v8 = 0
                                dispatch = 40
                            end
                        elseif dispatch < 41 then
                            v5, v6 = v5(v6, v7, v8)
                            dispatch = if not v5 then 42 else 41
                        else
                            table.insert(
                                v27,
                                1,
                                {"alternation", v5, v25}
                            )

                            dispatch = 42
                        end
                    elseif not (dispatch < 44) then
                        dispatch = if dispatch < 45 then
                            if v4 ~= 41 then 82 else 45
                        else
                            if v3[4] == 33 then 82 else 46
                    elseif dispatch < 43 then
                        dispatch = if not v6 then 274 else 43
                    else
                        v25 = v25 - v6
                        dispatch = 274
                    end
                elseif dispatch < 54 then
                    if dispatch < 50 then
                        if dispatch < 48 then
                            dispatch = if dispatch < 47 then
                                if v3[4] == 33 then 48 else 47
                            else
                                if v3[4] ~= 61 then 62 else 48
                        elseif dispatch < 49 then
                            v5 = nil
                            v6 = table.remove(v27, 1)
                            dispatch = if v6[1] ~= "group" then 56 else 49
                        else
                            dispatch = if v6[2] ~= v3[3] then 56 else 50
                        end
                    elseif dispatch < 52 then
                        dispatch = if dispatch < 51 then
                            if v3[4] == 33 then 52 else 51
                        else
                            if v3[4] ~= 61 then 54 else 52
                    elseif dispatch < 53 then
                        dispatch = if v3[5] then 54 else 53
                    else
                        v25 = v6[3]
                        dispatch = 54
                    end
                elseif not (dispatch < 58) then
                    dispatch = if dispatch < 60 then
                        if dispatch < 59 then if v3[4] ~= 61 then 60 else 59 else 60
                    else
                        if dispatch < 62 then 48 else if v3[4] ~= 62 then 68 else 63
                elseif not (dispatch < 56) then
                    dispatch = if dispatch < 57 then
                        if v6[1] ~= "matchStart" then 60 else 57
                    else
                        if v5 then 60 else 58
                elseif dispatch < 55 then
                    dispatch = if not v5 then 81 else 55
                else
                    table.insert(v27, 1, v5)

                    dispatch = 81
                end
            elseif dispatch < 111 then
                if dispatch < 91 then
                    if dispatch < 83 then
                        if dispatch < 66 then
                            if dispatch < 64 then
                                v5 = table.remove(v27, 1)
                                dispatch = if not v5 then 81 else 64
                            else
                                dispatch = if dispatch < 65 then
                                    if v5[1] ~= "group" then 66 else 65
                                else
                                    if v5[2] == v3[3] then 81 else 66
                            end
                        elseif dispatch < 81 then
                            if dispatch < 68 then
                                dispatch = 63
                            else
                                local dispatchExit = nil

                                for i4, j in ipairs(v27) do
                                    local dispatch2 = 69

                                    while true do
                                        if dispatch2 < 74 then
                                            if dispatch2 < 71 then
                                                if dispatch2 < 70 then
                                                    if j[1] ~= "group" then
                                                        break
                                                    else
                                                        dispatch2 = 70
                                                    end
                                                elseif j[2] ~= v3[3] then
                                                    break
                                                else
                                                    dispatch2 = 71
                                                end
                                            elseif dispatch2 < 72 then
                                                dispatch2 = if not j.jmp then 73 else 72
                                            elseif dispatch2 < 73 then
                                                jmp = j.jmp
                                                dispatch2 = 73
                                            else
                                                j[4] = v25

                                                if j[7] ~= "quantifier" then
                                                    dispatchExit = 81
                                                    break
                                                else
                                                    dispatch2 = 74
                                                end
                                            end
                                        elseif dispatch2 < 77 then
                                            if dispatch2 < 75 then
                                                if not (j[10] + 1 < j[9]) then
                                                    dispatchExit = 81
                                                    break
                                                else
                                                    dispatch2 = 75
                                                end
                                            else
                                                dispatch2 = if dispatch2 < 76 then
                                                    if v1[v3[3]][4] ~= "lazy" then 77 else 76
                                                else
                                                    if not (j[10] + 1 < j[8]) then 78 else 77
                                            end
                                        elseif dispatch2 < 78 then
                                            jmp = v3[3]
                                            dispatch2 = 78
                                        else
                                            if not (dispatch2 < 79) then
                                                table.insert(
                                                    v27,
                                                    1,
                                                    {"alternation", j[11], v25}
                                                )

                                                dispatchExit = 81
                                                break
                                            end

                                            v10 = v1[v3[3]]
                                            v11 = {}
                                            v14 = j[2]
                                            v17 = v10[5][2]
                                            v18 = v10[5][3]
                                            v19 = v10[2]
                                            v20 = v10[3]
                                            v21 = j[10] + 1
                                            v11[1] = "group"
                                            v11[2] = v14
                                            v11[3] = v25
                                            v11[4] = nil
                                            v11[5] = v17
                                            v11[6] = v18
                                            v11[7] = "quantifier"
                                            v11[8] = v19
                                            v11[9] = v20
                                            v11[10] = v21
                                            v11[11] = j[11]
                                            v11[12] = v10[4]

                                            table.insert(v27, 1, v11)

                                            if not j[11] then
                                                dispatchExit = 81
                                                break
                                            else
                                                dispatch2 = 79
                                            end
                                        end
                                    end

                                    if dispatchExit then
                                        break
                                    end
                                end

                                if not dispatchExit then end

                                dispatch = 81
                            end
                        elseif dispatch < 82 then
                            jmp = jmp + 1
                            dispatch = 274
                        else
                            dispatch = if v4 ~= 75 then 84 else 83
                        end
                    elseif dispatch < 87 then
                        if dispatch < 85 then
                            if dispatch < 84 then
                                table.insert(
                                    v27,
                                    1,
                                    {"matchStart", v25}
                                )

                                jmp = jmp + 1
                                dispatch = 274
                            else
                                dispatch = if v4 ~= 124 then 110 else 85
                            end
                        elseif dispatch < 86 then
                            v5 = jmp
                            dispatch = 86
                        else
                            v5 = v5 + 1
                            dispatch = if type(v1[v5]) == "table" then 88 else 87
                        end
                    elseif dispatch < 89 then
                        v6 = not (dispatch < 88)
                        dispatch = 89
                    elseif dispatch < 90 then
                        v7 = v1[v5]
                        dispatch = if not v6 then 98 else 90
                    else
                        dispatch = if v7[1] == 40 then 94 else 91
                    end
                elseif dispatch < 99 then
                    if dispatch < 95 then
                        dispatch = if not (dispatch < 93) then
                            if dispatch < 94 then
                                if v7[5][1] ~= 40 then 98 else 94
                            else
                                if v7[1] ~= "quantifier" then 96 else 95
                        else
                            if dispatch < 92 then
                                if v7[1] ~= "quantifier" then 98 else 92
                            else
                                if type(v7[5]) ~= "table" then 98 else 93
                    elseif dispatch < 97 then
                        if dispatch < 96 then
                            v8 = v7[5][3]
                            dispatch = if v8 then 97 else 96
                        else
                            v8 = v7[3]
                            dispatch = 97
                        end
                    elseif dispatch < 98 then
                        v5 = v8
                        dispatch = 98
                    else
                        dispatch = if not v6 then 100 else 99
                    end
                elseif dispatch < 103 then
                    dispatch = if dispatch < 101 then
                        if dispatch < 100 then
                            if v7[1] == 41 then 102 else 100
                        else
                            if not v7 then 102 else 101
                    else
                        if dispatch < 102 then 86 else if not v1[v5] then 109 else 103
                elseif dispatch < 109 then
                    if dispatch < 108 then
                        local dispatchExit2 = nil

                        for i5, k in ipairs(v27) do
                            local dispatch3 = 104

                            while true do
                                if not (dispatch3 < 105) then
                                    if not (dispatch3 < 106) then
                                        jmp = k[6]
                                        dispatchExit2 = 274
                                        break
                                    end

                                    if k[6] ~= v5 then
                                        break
                                    else
                                        dispatch3 = 106
                                    end
                                elseif k[1] ~= "group" then
                                    break
                                else
                                    dispatch3 = 105
                                end
                            end

                            if dispatchExit2 then
                                break
                            end
                        end

                        dispatch = if dispatchExit2 == 274 then 274 else 108
                    else
                        dispatch = 274
                    end
                elseif dispatch < 110 then
                    jmp = v5
                    dispatch = 274
                else
                    dispatch = if v4 ~= "recurmatch" then 113 else 111
                end
            elseif dispatch < 127 then
                if dispatch < 118 then
                    if dispatch < 114 then
                        if dispatch < 112 then
                            v8 = {}
                            v10 = v3[3]
                            v15 = v1[v3[3]][3]
                            v8[1] = "group"
                            v8[2] = v10
                            v8[3] = v25
                            v8[4] = nil
                            v8[5] = nil
                            v8[6] = v15
                            v8[7] = nil
                            v8.jmp = jmp

                            table.insert(v27, 1, v8)

                            jmp = v3[3] + 1
                            dispatch = if not (find_alternation(v1, jmp)) then 274 else 112
                        elseif dispatch < 113 then
                            table.insert(
                                v27,
                                1,
                                {"alternation", v5, v25}
                            )

                            dispatch = 274
                        else
                            v5 = nil
                            dispatch = if v3 ~= "FAIL" then 115 else 114
                        end
                    elseif dispatch < 116 then
                        if dispatch < 115 then
                            v5 = false
                            dispatch = 229
                        else
                            dispatch = if v4 ~= 41 then 120 else 116
                        end
                    elseif dispatch < 117 then
                        v6 = table.remove(v27, 1)
                        dispatch = if v6[1] ~= "group" then 118 else 117
                    else
                        dispatch = if v6[2] == v3[3] then 229 else 118
                    end
                elseif dispatch < 123 then
                    dispatch = if dispatch < 121 then
                        if dispatch < 120 then 116 else if v4 ~= "quantifier" then 168 else 121
                    else
                        if dispatch < 122 then
                            if type(v3[5]) ~= "table" then 132 else 122
                        else
                            if v3[5][1] ~= 40 then 132 else 123
                elseif dispatch < 125 then
                    if dispatch < 124 then
                        v6 = find_alternation(v1, jmp + 1)
                        dispatch = if not v6 then 125 else 124
                    else
                        table.insert(
                            v27,
                            1,
                            {"alternation", v6, v25}
                        )

                        dispatch = 125
                    end
                elseif dispatch < 126 then
                    dispatch = if not v6 then 127 else 126
                else
                    v9 = 2
                    dispatch = 128
                end
            elseif dispatch < 135 then
                if dispatch < 131 then
                    if dispatch < 129 then
                        if dispatch < 128 then
                            v9 = 1
                            dispatch = 128
                        else
                            v10 = {}
                            v16 = v3[5][2]
                            v17 = v3[5][3]
                            v10[1] = "group"
                            v10[2] = jmp
                            v10[3] = v25
                            v10[4] = nil
                            v10[5] = v16
                            v10[6] = v17
                            v10[7] = "quantifier"
                            v10[8] = v3[2]
                            v10[9] = v3[3]
                            v10[10] = 0
                            v10[11] = v6
                            v10[12] = v3[4]

                            table.insert(v27, v9, v10)

                            dispatch = if v3[4] ~= "lazy" then 131 else 129
                        end
                    elseif dispatch < 130 then
                        dispatch = if v3[2] ~= 0 then 131 else 130
                    else
                        jmp = v3[5][3]
                        dispatch = 131
                    end
                elseif dispatch < 133 then
                    if dispatch < 132 then
                        v5 = true
                        dispatch = 229
                    else
                        v6 = nil
                        v7 = nil
                        v8 = 1
                        v9 = false
                        dispatch = if type(v3[5]) ~= "table" then 136 else 133
                    end
                elseif dispatch < 134 then
                    dispatch = if v3[5][1] == "backref" then 135 else 134
                else
                    v9 = false
                    dispatch = 136
                end
            elseif not (dispatch < 143) then
                dispatch = if dispatch < 145 then
                    if dispatch < 144 then
                        if not (v11 < v3[3]) then 157 else 144
                    else
                        if not v9 then 155 else 145
                else
                    if dispatch < 146 then if not v6 then 157 else 146 else if not v7 then 157 else 147
            elseif dispatch < 137 then
                if dispatch < 136 then
                    v9 = true
                    dispatch = 136
                else
                    dispatch = if not v9 then 142 else 137
                end
            elseif dispatch < 142 then
                v8 = 0
                v10 = v3[5][2]
                local dispatchExit3 = nil

                for i6, n2 in ipairs(v27) do
                    local dispatch4 = 138

                    while true do
                        if not (dispatch4 < 139) then
                            if not (dispatch4 < 140) then
                                v6 = n2[3]
                                v7 = n2[4]
                                v8 = v7 - v6
                                dispatchExit3 = 142
                                break
                            end

                            if n2[5] ~= v10 then
                                break
                            else
                                dispatch4 = 140
                            end
                        elseif n2[1] ~= "group" then
                            break
                        else
                            dispatch4 = 139
                        end
                    end

                    if dispatchExit3 then
                        break
                    end
                end

                if not dispatchExit3 then end

                dispatch = 142
            else
                v10 = v25 + v3[2] * v8
                v11 = 0
                dispatch = 143
            end
        elseif dispatch < 215 then
            if dispatch < 184 then
                if dispatch < 164 then
                    if dispatch < 156 then
                        if dispatch < 150 then
                            if dispatch < 148 then
                                s = v2.s
                                v17 = utf8.offset(s, v7)
                                v19 = utf8.offset(s, v6)
                                v20 = v17
                                dispatch = if not v20 then 149 else 148
                            elseif dispatch < 149 then
                                v20 = v17 - 1
                                dispatch = 149
                            else
                                v14 = string.sub(s, v19, v20)
                                s_2 = v2.s
                                v17 = v25 + v8
                                v17 = utf8.offset(s_2, v17)
                                v19 = utf8.offset(s_2, v25)
                                v20 = v17
                                dispatch = if not v20 then 151 else 150
                            end
                        elseif not (dispatch < 152) then
                            dispatch = if dispatch < 155 then
                                156
                            else
                                if not tkn_char_match(v3[5], v2, v25, v22, v23) then 157 else 156
                        elseif dispatch < 151 then
                            v20 = v17 - 1
                            dispatch = 151
                        else
                            dispatch = if v14 ~= string.sub(s_2, v19, v20) then 157 else 152
                        end
                    elseif dispatch < 160 then
                        if dispatch < 158 then
                            if dispatch < 157 then
                                v25 = v25 + v8
                                v11 = v11 + 1
                                dispatch = 143
                            else
                                dispatch = if v3[2] <= v11 then 159 else 158
                            end
                        else
                            v5 = not (dispatch < 159)
                            dispatch = 160
                        end
                    elseif dispatch < 162 then
                        dispatch = if dispatch < 161 then
                            if not v5 then 229 else 161
                        else
                            if v3[4] == "possessive" then 229 else 162
                    elseif dispatch < 163 then
                        dispatch = if v3[4] ~= "lazy" then 164 else 163
                    else
                        v12 = v25
                        v25 = v10
                        v10 = v12
                        dispatch = 164
                    end
                elseif dispatch < 176 then
                    if dispatch < 168 then
                        if dispatch < 166 then
                            if dispatch < 165 then
                                v16 = {}
                                v19 = math.min(v10, v2.n + 1)
                                dispatch = if v3[4] ~= "lazy" then 166 else 165
                            else
                                v21 = 1
                                dispatch = 167
                            end
                        elseif dispatch < 167 then
                            v21 = -1
                            dispatch = 167
                        else
                            v16[1] = "quantifier"
                            v16[2] = jmp
                            v16[3] = v25
                            v16[4] = v19
                            v16[5] = v21 * v8

                            table.insert(v27, 1, v16)

                            dispatch = 229
                        end
                    elseif not (dispatch < 174) then
                        dispatch = if dispatch < 175 then
                            if not v6 then 229 else 175
                        else
                            if not v7 then 229 else 176
                    elseif dispatch < 169 then
                        dispatch = if v4 ~= "backref" then 184 else 169
                    else
                        v6 = nil
                        v7 = nil
                        v8 = v3[2]
                        local dispatchExit4 = nil

                        for i7, m in ipairs(v27) do
                            local dispatch5 = 170

                            while true do
                                if not (dispatch5 < 171) then
                                    if not (dispatch5 < 172) then
                                        v6 = m[3]
                                        v7 = m[4]
                                        dispatchExit4 = 174
                                        break
                                    end

                                    if m[5] ~= v8 then
                                        break
                                    else
                                        dispatch5 = 172
                                    end
                                elseif m[1] ~= "group" then
                                    break
                                else
                                    dispatch5 = 171
                                end
                            end

                            if dispatchExit4 then
                                break
                            end
                        end

                        if not dispatchExit4 then end

                        dispatch = 174
                    end
                elseif dispatch < 180 then
                    if dispatch < 178 then
                        if dispatch < 177 then
                            v9 = v25
                            v25 = v25 + (v7 - v6)
                            s_3 = v2.s
                            v14 = utf8.offset(s_3, v7)
                            v17 = utf8.offset(s_3, v6)
                            v18 = v14
                            dispatch = if not v18 then 178 else 177
                        else
                            v18 = v14 - 1
                            dispatch = 178
                        end
                    elseif dispatch < 179 then
                        v10 = string.sub(s_3, v17, v18)
                        s_4 = v2.s
                        v14 = utf8.offset(s_4, v25)
                        v17 = utf8.offset(s_4, v9)
                        v18 = v14
                        dispatch = if not v18 then 180 else 179
                    else
                        v18 = v14 - 1
                        dispatch = 180
                    end
                elseif dispatch < 182 then
                    if dispatch < 181 then
                        dispatch = if v10 == string.sub(s_4, v17, v18) then 182 else 181
                    else
                        v5 = false
                        dispatch = 183
                    end
                elseif dispatch < 183 then
                    v5 = true
                    dispatch = 183
                else
                    dispatch = 229
                end
            elseif dispatch < 199 then
                if dispatch < 191 then
                    if dispatch < 187 then
                        if dispatch < 185 then
                            v6 = v2[v25]
                            dispatch = if v4 == 36 then 187 else 185
                        else
                            dispatch = if dispatch < 186 then
                                if v4 == 90 then 187 else 186
                            else
                                if v4 ~= 122 then 195 else 187
                        end
                    elseif dispatch < 189 then
                        if dispatch < 188 then
                            v7 = true
                            dispatch = if v25 == v2.n + 1 then 194 else 188
                        else
                            dispatch = if v4 ~= 36 then 191 else 189
                        end
                    elseif dispatch < 190 then
                        dispatch = if not v22.multiline then 191 else 190
                    else
                        v7 = is_newline(v2, v25 + 1, v23)
                        dispatch = if v7 then 194 else 191
                    end
                elseif dispatch < 195 then
                    if dispatch < 193 then
                        if dispatch < 192 then
                            v7 = false
                            dispatch = if v4 ~= 90 then 194 else 192
                        else
                            v7 = false
                            dispatch = if v25 ~= v2.n then 194 else 193
                        end
                    elseif dispatch < 194 then
                        v7 = is_newline(v2, v25, v23)
                        dispatch = 194
                    else
                        v5 = v7
                        dispatch = 229
                    end
                elseif dispatch < 197 then
                    dispatch = if dispatch < 196 then
                        if v4 == 94 then 198 else 196
                    else
                        if v4 == 65 then 198 else 197
                elseif dispatch < 198 then
                    dispatch = if v4 ~= 71 then 207 else 198
                else
                    v7 = true
                    dispatch = if v25 == 1 then 206 else 199
                end
            elseif dispatch < 207 then
                if dispatch < 203 then
                    if dispatch < 201 then
                        dispatch = if dispatch < 200 then
                            if v4 ~= 94 then 202 else 200
                        else
                            if not v22.multiline then 202 else 201
                    elseif dispatch < 202 then
                        v7 = is_newline(v2, v25 - 1, v23)
                        dispatch = if v7 then 206 else 202
                    else
                        v7 = false
                        dispatch = if v4 ~= 71 then 206 else 203
                    end
                elseif dispatch < 205 then
                    if dispatch < 204 then
                        dispatch = if v25 == v13 then 205 else 204
                    else
                        v7 = false
                        dispatch = 206
                    end
                elseif dispatch < 206 then
                    v7 = true
                    dispatch = 206
                else
                    v5 = v7
                    dispatch = 229
                end
            elseif dispatch < 211 then
                if dispatch < 209 then
                    dispatch = if dispatch < 208 then
                        if v4 == 66 then 209 else 208
                    else
                        if v4 ~= 98 then 228 else 209
                elseif dispatch < 210 then
                    multiline = true
                    dispatch = if v25 == 1 then 212 else 210
                else
                    multiline = v22.multiline
                    dispatch = if not multiline then 212 else 211
                end
            elseif dispatch < 213 then
                if dispatch < 212 then
                    multiline = is_newline(v2, v25 - 1, v23)
                    dispatch = 212
                else
                    multiline_2 = true
                    dispatch = if v25 == v2.n + 1 then 215 else 213
                end
            elseif dispatch < 214 then
                multiline_2 = v22.multiline
                dispatch = if not multiline_2 then 215 else 214
            else
                multiline_2 = is_newline(v2, v25, v23)
                dispatch = 215
            end
        elseif dispatch < 246 then
            if dispatch < 230 then
                if dispatch < 222 then
                    if dispatch < 218 then
                        if dispatch < 216 then
                            dispatch = if not tkn_char_match(v3[2], v2[v25 - 1], v22) then
                                217
                            else
                                216
                        else
                            v9 = if dispatch < 217 then 0 else tkn_char_match(v3[2], v6, v22) and 1
                            dispatch = 218
                        end
                    elseif dispatch < 220 then
                        if dispatch < 219 then
                            dispatch = if v9 ~= 0 then 222 else 219
                        else
                            v10 = multiline_2
                            dispatch = if v10 then 221 else 220
                        end
                    elseif dispatch < 221 then
                        v10 = not tkn_char_match(v3[2], v6, v22)
                        dispatch = 221
                    else
                        v5 = v10
                        dispatch = 226
                    end
                elseif dispatch < 226 then
                    if dispatch < 224 then
                        if dispatch < 223 then
                            dispatch = if not v9 then 226 else 223
                        else
                            v10 = multiline
                            dispatch = if v10 then 225 else 224
                        end
                    elseif dispatch < 225 then
                        v10 = not tkn_char_match(v3[2], v2[v25 - 1], v22)
                        dispatch = 225
                    else
                        v5 = v10
                        dispatch = 226
                    end
                elseif dispatch < 228 then
                    if dispatch < 227 then
                        dispatch = if v4 ~= 66 then 229 else 227
                    else
                        v5 = not v5
                        dispatch = 229
                    end
                elseif dispatch < 229 then
                    v5 = tkn_char_match(v3, v2, v25, v22, v23)
                    v25 = v25 + 1
                    dispatch = 229
                else
                    dispatch = if v5 then 273 else 230
                end
            elseif dispatch < 238 then
                if dispatch < 234 then
                    if dispatch < 232 then
                        if dispatch < 231 then
                            v6 = v27[1]
                            dispatch = if not v6 then 232 else 231
                        else
                            v6 = v27[1][1]
                            dispatch = 232
                        end
                    elseif dispatch < 233 then
                        v7 = v27[1]
                        dispatch = if not v6 then 235 else 233
                    else
                        dispatch = if v6 == "PRUNE" then 235 else 234
                    end
                elseif dispatch < 236 then
                    dispatch = if dispatch < 235 then
                        if v6 ~= "SKIP" then 245 else 235
                    else
                        if not v6 then 237 else 236
                elseif dispatch < 237 then
                    table.clear(v27)

                    dispatch = 237
                else
                    dispatch = if not (v2.n < v26) then 241 else 238
                end
            elseif dispatch < 242 then
                if dispatch < 240 then
                    if not (dispatch < 239) then
                        return false
                    end

                    dispatch = if not v24 then 240 else 239
                elseif dispatch < 241 then
                    return nil
                else
                    dispatch = if v6 ~= "SKIP" then 243 else 242
                end
            elseif dispatch < 244 then
                if dispatch < 243 then
                    v8 = v7[2]
                    dispatch = if v8 then 244 else 243
                else
                    v8 = v26 + 1
                    dispatch = 244
                end
            elseif dispatch < 245 then
                v26 = v8
                jmp = 0
                v25 = v26
                dispatch = 273
            else
                dispatch = if v6 ~= "alternation" then 251 else 246
            end
        elseif dispatch < 261 then
            if dispatch < 253 then
                if dispatch < 249 then
                    if dispatch < 247 then
                        jmp = v7[2]
                        v25 = v7[3]
                        v8, v9 = find_alternation(v1, jmp + 1)
                        dispatch = if not v8 then 248 else 247
                    else
                        if dispatch < 248 then
                            v7[2] = v8
                        else
                            table.remove(v27, 1)
                        end

                        dispatch = 249
                    end
                elseif not (dispatch < 251) then
                    dispatch = if dispatch < 252 then
                        if v6 ~= "group" then 269 else 252
                    else
                        if v7[7] ~= "quantifier" then 266 else 253
                elseif dispatch < 250 then
                    dispatch = if not v9 then 273 else 250
                else
                    v25 = v25 - v9
                    dispatch = 273
                end
            elseif dispatch < 257 then
                if not (dispatch < 255) then
                    dispatch = if dispatch < 256 then
                        if v7[12] ~= "lazy" then 272 else 256
                    else
                        if not (v7[10] < v7[9]) then 272 else 257
                elseif dispatch < 254 then
                    dispatch = if v7[12] ~= "greedy" then 255 else 254
                else
                    v8 = v7[10]
                    dispatch = if v7[8] <= v8 then 258 else 255
                end
            elseif dispatch < 259 then
                dispatch = if dispatch < 258 then
                    if v7[13] then 272 else 258
                else
                    if v7[12] ~= "greedy" then 260 else 259
            elseif dispatch < 260 then
                v8 = v7[6]
                dispatch = if v8 then 261 else 260
            else
                v8 = v7[2]
                dispatch = 261
            end
        elseif dispatch < 271 then
            if dispatch < 266 then
                if dispatch < 263 then
                    if dispatch < 262 then
                        jmp = v8
                        v25 = v7[3]
                        dispatch = if v7[12] ~= "greedy" then 263 else 262
                    else
                        table.remove(v27, 1)

                        dispatch = 273
                    end
                elseif dispatch < 264 then
                    v8 = v7[10]
                    dispatch = if not (v7[8] <= v8) then 272 else 264
                else
                    v7[13] = true
                    dispatch = 273
                end
            elseif dispatch < 269 then
                if dispatch < 267 then
                    dispatch = if v7[7] ~= 33 then 272 else 267
                else
                    table.remove(v27, 1)

                    jmp = v7[6]
                    v25 = v7[3]
                    dispatch = 273
                end
            else
                dispatch = if dispatch < 270 then
                    if v6 ~= "quantifier" then 272 else 270
                else
                    if (math.sign(v7[4] - v7[3])) ~= math.sign(v7[5]) then 272 else 271
            end
        elseif dispatch < 275 then
            if dispatch < 273 then
                if dispatch < 272 then
                    v7[3] = v7[3] + v7[5]
                    jmp = v7[2]
                    v25 = v7[3]
                    dispatch = 273
                else
                    table.remove(v27, 1)

                    dispatch = 230
                end
            elseif dispatch < 274 then
                jmp = jmp + 1
                dispatch = 274
            else
                dispatch = 1
            end
        elseif dispatch < 277 then
            if not (dispatch < 276) then
                return true
            end

            dispatch = if not v24 then 277 else 276
        else
            if not (dispatch < 286) then
                return v4
            end

            v3 = false
            v4 = table.create(v1.group_n)
            group_n = v1.group_n
            v4[0] = {v26, v25}
            v4.n = group_n
            local dispatchExit5 = nil

            for i8, i52 in ipairs(v27) do
                local dispatch6 = 278

                while true do
                    if dispatch6 < 281 then
                        if dispatch6 < 279 then
                            dispatch6 = if i52[1] ~= "matchStart" then 281 else 279
                        else
                            if not (dispatch6 < 280) then
                                v3 = true
                                v4[0][1] = i52[2]
                                break
                            end

                            dispatch6 = if v3 then 281 else 280
                        end
                    elseif not (dispatch6 < 283) then
                        if not (dispatch6 < 284) then
                            v10 = i52[5]
                            v4[v10] = {i52[3], i52[4]}
                            break
                        end

                        if v4[i52[5]] then
                            break
                        else
                            dispatch6 = 284
                        end
                    elseif dispatch6 < 282 then
                        if i52[1] ~= "group" then
                            break
                        else
                            dispatch6 = 282
                        end
                    elseif not i52[5] then
                        break
                    else
                        dispatch6 = 283
                    end
                end

                if dispatchExit5 then
                    break
                end
            end

            dispatch = 286
        end
    end
end

local function u193(a1, a2, a3) -- Line: 789; upvalues: re_rawfind (val), to_str_arr (val)
    return (re_rawfind(a1.token, to_str_arr(a2, a3), 1, a1.flags, a1.verb_flags, true))
end

local u194 = "test"

function u6.test(...) -- Line: 185; upvalues: u4 (val), u194 (val), u5 (val), u193 (val)
    local v1 = select("#", ...)

    if v1 < 1 then
        error("missing argument #1 (RegEx expected)", 2)
    elseif v1 < 2 then
        error("missing argument #2 (string expected)", 2)
    end

    local v2, v3, v4, v5, v6, v7 = ...

    if not u4[v2] or u4[v2].name ~= "RegEx" then
        if type(v2) ~= "string" and type(v2) ~= "number" then
            error(string.format("invalid argument #1 to %q (RegEx expected, got %s)", u194, (typeof(v2))), 2)
        end

        v2 = u5.fromstring(v2)
    elseif u194 ~= "sub" then
        if type(v3) == "number" then
            v3 = v3 .. ""
        elseif type(v3) ~= "string" then
            error(string.format("invalid argument #2 to %q (string expected, got %s)", u194, (typeof(v3))), 2)
        end
    elseif type(v4) == "number" then
        v4 = v4 .. ""
    elseif type(v4) ~= "string" then
        error(string.format("invalid argument #3 to 'sub' (string expected, got %s)", (typeof(v4))), 2)
    end

    if u194 ~= "sub" and u194 ~= "split" then
        local v8 = typeof(v4)

        if v8 ~= "nil" then
            v4 = tonumber(v4)

            if not v4 then
                error(string.format("invalid argument #3 to %q (number expected, got %s)", u194, v8), 2)
            else
                v4 = if not (v4 < 0) then
                    math.max(math.floor(v4 + 0.5), 1)
                else
                    #v3 + math.floor(v4 + 0.5) + 1
            end
        end
    end

    v2 = u4[v2]

    if u194 == "match" then
        v5 = ...
    elseif u194 == "matchiter" then
        v5 = ...
    elseif u194 == "sub" then
        v7 = ...
    end

    return u193(v2, v3, v4, v5, v6, v7)
end

local function u196(a1, a2, a3, a4) -- Line: 793; upvalues: re_rawfind (val), to_str_arr (val), new_match (val)
    local v1 = re_rawfind(a1.token, to_str_arr(a2, a3), 1, a1.flags, a1.verb_flags, false)

    if not v1 then
        return nil
    end

    return (new_match(v1, a1.group_id, a4, a2))
end

local u197 = "match"

function u6.match(...) -- Line: 185; upvalues: u4 (val), u197 (val), u5 (val), u196 (val)
    local v1 = select("#", ...)

    if v1 < 1 then
        error("missing argument #1 (RegEx expected)", 2)
    elseif v1 < 2 then
        error("missing argument #2 (string expected)", 2)
    end

    local v2, v3, v4, v5, v6, v7 = ...

    if not u4[v2] or u4[v2].name ~= "RegEx" then
        if type(v2) ~= "string" and type(v2) ~= "number" then
            error(string.format("invalid argument #1 to %q (RegEx expected, got %s)", u197, (typeof(v2))), 2)
        end

        v2 = u5.fromstring(v2)
    elseif u197 ~= "sub" then
        if type(v3) == "number" then
            v3 = v3 .. ""
        elseif type(v3) ~= "string" then
            error(string.format("invalid argument #2 to %q (string expected, got %s)", u197, (typeof(v3))), 2)
        end
    elseif type(v4) == "number" then
        v4 = v4 .. ""
    elseif type(v4) ~= "string" then
        error(string.format("invalid argument #3 to 'sub' (string expected, got %s)", (typeof(v4))), 2)
    end

    if u197 ~= "sub" and u197 ~= "split" then
        local v8 = typeof(v4)

        if v8 ~= "nil" then
            v4 = tonumber(v4)

            if not v4 then
                error(string.format("invalid argument #3 to %q (number expected, got %s)", u197, v8), 2)
            else
                v4 = if not (v4 < 0) then
                    math.max(math.floor(v4 + 0.5), 1)
                else
                    #v3 + math.floor(v4 + 0.5) + 1
            end
        end
    end

    v2 = u4[v2]

    if u197 == "match" then
        v5 = ...
    elseif u197 == "matchiter" then
        v5 = ...
    elseif u197 == "sub" then
        v7 = ...
    end

    return u196(v2, v3, v4, v5, v6, v7)
end

local function u199(a1, a2, a3, a4) -- Line: 801; upvalues: to_str_arr (val), re_rawfind (val), new_match (val)
    local u8 = to_str_arr(a2, a3)
    local u9 = 1

    return function()
        -- Line: 804
        -- upvalues: u9 (ref), u8 (ref), re_rawfind (upval), a1 (val), new_match (upval), a4 (val)
        local v1 = false

        if u9 <= u8.n + 1 then
            v1 = re_rawfind(a1.token, u8, u9, a1.flags, a1.verb_flags, false)
        end

        if not v1 then
            return nil
        end

        local v2 = v1[0][2]
        local v3 = v1[0][1]
        u9 = v2 + (if not (v1[0][2] <= v3) then 0 else 1)

        return (new_match(v1, a1.group_id, a4, u8.s))
    end
end

local u200 = "matchall"

function u6.matchall(...) -- Line: 185; upvalues: u4 (val), u200 (val), u5 (val), u199 (val)
    local v1 = select("#", ...)

    if v1 < 1 then
        error("missing argument #1 (RegEx expected)", 2)
    elseif v1 < 2 then
        error("missing argument #2 (string expected)", 2)
    end

    local v2, v3, v4, v5, v6, v7 = ...

    if not u4[v2] or u4[v2].name ~= "RegEx" then
        if type(v2) ~= "string" and type(v2) ~= "number" then
            error(string.format("invalid argument #1 to %q (RegEx expected, got %s)", u200, (typeof(v2))), 2)
        end

        v2 = u5.fromstring(v2)
    elseif u200 ~= "sub" then
        if type(v3) == "number" then
            v3 = v3 .. ""
        elseif type(v3) ~= "string" then
            error(string.format("invalid argument #2 to %q (string expected, got %s)", u200, (typeof(v3))), 2)
        end
    elseif type(v4) == "number" then
        v4 = v4 .. ""
    elseif type(v4) ~= "string" then
        error(string.format("invalid argument #3 to 'sub' (string expected, got %s)", (typeof(v4))), 2)
    end

    if u200 ~= "sub" and u200 ~= "split" then
        local v8 = typeof(v4)

        if v8 ~= "nil" then
            v4 = tonumber(v4)

            if not v4 then
                error(string.format("invalid argument #3 to %q (number expected, got %s)", u200, v8), 2)
            else
                v4 = if not (v4 < 0) then
                    math.max(math.floor(v4 + 0.5), 1)
                else
                    #v3 + math.floor(v4 + 0.5) + 1
            end
        end
    end

    v2 = u4[v2]

    if u200 == "match" then
        v5 = ...
    elseif u200 == "matchiter" then
        v5 = ...
    elseif u200 == "sub" then
        v7 = ...
    end

    return u199(v2, v3, v4, v5, v6, v7)
end

function insert_tokenized_sub(a1, a2, a3, a4) -- Line: 814; upvalues: insert_tokenized_sub (val)
    local move_2, v1, v2

    for i, v in ipairs(a4) do
        if type(v) ~= "table" then
            if a3[v] then
                table.move(a2, a3[v][1], a3[v][2] - 1, #a1 + 1, a1)
            end
        elseif v[1] ~= "condition" then
            move_2 = table.move
            v1 = #v
            v2 = #a1 + 1

            move_2(v, 1, v1, v2, a1)
        elseif not a3[v[2]] then
            if v[4] then
                insert_tokenized_sub(a1, a2, a3, v[4])
            end
        elseif not v[3] then
            table.move(a2, a3[v[2]][1], a3[v[2]][2] - 1, #a1 + 1, a1)
        else
            insert_tokenized_sub(a1, a2, a3, v[3])
        end
    end

    a1.n = #a1

    return a1
end

local function u203(a1, a2, a3, a4, a5, a6)
    -- Line: 838
    -- upvalues: to_str_arr (val), u14 (val), re_rawfind (val), insert_tokenized_sub (val), new_match (val)
    -- upvalues: from_str_arr (val)
    local _error_2, format, group_n, s, s_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16,
        v17, v18, v19, v20, v21, v22
    local dispatch = 0

    while true do
        if dispatch < 89 then
            if dispatch < 45 then
                if dispatch < 24 then
                    if dispatch < 14 then
                        if dispatch < 9 then
                            if dispatch < 2 then
                                dispatch = if dispatch < 1 then
                                    if a5 == nil then 4 else 1
                                else
                                    if type(a5) == "number" then 4 else 2
                            elseif dispatch < 3 then
                                dispatch = if type(a5) == "string" then 4 else 3
                            elseif dispatch < 4 then
                                error(string.format("invalid argument #5 to 'sub' (string expected, got %s)", (typeof(a5))), 3)

                                dispatch = 4
                            else
                                v19 = {l = false, o = false, u = false}
                                local dispatchExit = nil
                                v2, v17, v13, v1, v18 = a2, a4, a3, a1, a6

                                for j in string.gmatch(a5 or "", utf8.charpattern) do
                                    local dispatch2 = 5

                                    while true do
                                        if dispatch2 < 6 then
                                            dispatch2 = if v19[j] == false then 7 else 6
                                        else
                                            if not (dispatch2 < 7) then
                                                v19[j] = true
                                                break
                                            end

                                            error("invalid regular expression substitution flag " .. j, 3)

                                            dispatch2 = 7
                                        end
                                    end

                                    if dispatchExit then
                                        break
                                    end
                                end

                                dispatch = 9
                            end
                        elseif not (dispatch < 11) then
                            dispatch = if dispatch < 12 then
                                if v20 == "string" then 19 else 12
                            else
                                if dispatch < 13 then
                                    if v20 == "function" then 19 else 13
                                else
                                    if not v19.o then 15 else 14
                        elseif dispatch < 10 then
                            v20 = type(v2)
                            dispatch = if v20 ~= "number" then 11 else 10
                        else
                            v2 = v2 .. ""
                            dispatch = 19
                        end
                    elseif dispatch < 19 then
                        if dispatch < 16 then
                            if dispatch < 15 then
                                dispatch = if v20 == "table" then 19 else 15
                            else
                                _error_2 = error
                                format = string.format
                                dispatch = if not v19.o then 17 else 16
                            end
                        elseif dispatch < 17 then
                            v4 = "/table"
                            dispatch = 18
                        elseif dispatch < 18 then
                            v4 = ""
                            dispatch = 18
                        else
                            _error_2(format("invalid argument #2 to 'sub' (string/function%s expected, got %s)", v4, (typeof(v2))), 3)

                            dispatch = 19
                        end
                    elseif dispatch < 21 then
                        if dispatch < 20 then
                            dispatch = if not tonumber(v17) then 23 else 20
                        else
                            v17 = tonumber(v17)
                            dispatch = if v17 <= -1 then 22 else 21
                        end
                    elseif dispatch < 22 then
                        dispatch = if v17 == v17 then 26 else 22
                    elseif dispatch < 23 then
                        v17 = (1 / 0)
                        dispatch = 26
                    else
                        dispatch = if v17 == nil then 25 else 24
                    end
                elseif dispatch < 34 then
                    if dispatch < 29 then
                        if dispatch < 26 then
                            if dispatch < 25 then
                                error(string.format("invalid argument #4 to 'sub' (number expected, got %s)", (typeof(v17))), 3)
                            else
                                v17 = (1 / 0)
                            end

                            dispatch = 26
                        elseif dispatch < 27 then
                            dispatch = if not (v17 < 1) then 28 else 27
                        elseif dispatch < 28 then
                            return v13, 0
                        else
                            v21 = 0
                            dispatch = if v20 ~= "string" then 138 else 29
                        end
                    elseif dispatch < 31 then
                        if dispatch < 30 then
                            v2 = to_str_arr(v2)
                            dispatch = if v19.l then 138 else 30
                        else
                            v22 = 0
                            v3 = table.create(3)
                            group_n = v1.token.group_n
                            v5 = {}
                            dispatch = 31
                        end
                    elseif dispatch < 32 then
                        dispatch = if not (v22 < v2.n) then 131 else 32
                    elseif dispatch < 33 then
                        v6 = v22
                        dispatch = 33
                    else
                        v6 = v6 + 1
                        dispatch = if not v2[v6] then 40 else 34
                    end
                elseif dispatch < 39 then
                    dispatch = if dispatch < 36 then
                        if dispatch < 35 then
                            if v2[v6] == 36 then 40 else 35
                        else
                            if v2[v6] == 92 then 40 else 36
                    else
                        if dispatch < 37 then
                            if v2[v6] == 58 then 38 else 37
                        else
                            if dispatch < 38 then
                                if v2[v6] ~= 125 then 39 else 38
                            else
                                if v5[1] then 40 else 39
                elseif dispatch < 42 then
                    if dispatch < 40 then
                        dispatch = 33
                    elseif dispatch < 41 then
                        v21 = v21 + (v6 - v22 - 1)
                        dispatch = if not (1 < v6 - v22) then 42 else 41
                    else
                        table.insert(v3, (table.move(v2, v22 + 1, v6 - 1, 1, (table.create(v6 - v22 - 1)))))

                        dispatch = 42
                    end
                elseif dispatch < 43 then
                    dispatch = if v2[v6] ~= 58 then 48 else 43
                elseif dispatch < 44 then
                    v7 = v5[1]
                    dispatch = if not v7[2] then 45 else 44
                else
                    error("malformed substitution pattern", 3)

                    dispatch = 45
                end
            elseif dispatch < 68 then
                if dispatch < 57 then
                    if dispatch < 52 then
                        if dispatch < 48 then
                            if dispatch < 47 then
                                v7[2] = (table.move(v3, v7[3], #v3, 1, table.create(#v3 + 1 - v7[3])))
                                v10 = #v3
                                v8 = v7[3]
                                local dispatchExit2 = nil

                                for k = v10, v8, -1 do
                                    v3[k] = nil
                                end

                                dispatch = 47
                            else
                                dispatch = 130
                            end
                        elseif dispatch < 49 then
                            dispatch = if v2[v6] ~= 125 then 54 else 49
                        elseif dispatch < 51 then
                            v7 = table.remove(v5, 1)
                            v8 = table.move(v3, v7[3], #v3, 1, table.create(#v3 + 1 - v7[3]))
                            v11 = #v3
                            v9 = v7[3]
                            local dispatchExit3 = nil

                            for n2 = v11, v9, -1 do
                                v3[n2] = nil
                            end

                            dispatch = 51
                        else
                            v11 = {}
                            v14 = v7[1]
                            v15 = false
                            dispatch = if v7[2] == true then 53 else 52
                        end
                    elseif dispatch < 54 then
                        if dispatch < 53 then
                            v15 = v7[2] or v8
                            dispatch = 53
                        else
                            v11[1] = "condition"
                            v11[2] = v14
                            v11[3] = v15
                            v11[4] = v7[2] and v8

                            table.insert(v3, v11)

                            dispatch = 130
                        end
                    elseif dispatch < 55 then
                        dispatch = if not v2[v6] then 130 else 55
                    elseif dispatch < 56 then
                        v6 = v6 + 1
                        v7 = v2[v6]
                        dispatch = if v7 then 61 else 56
                    else
                        dispatch = if v2[v6 - 1] ~= 92 then 58 else 57
                    end
                elseif dispatch < 62 then
                    if dispatch < 59 then
                        if dispatch < 58 then
                            error("replacement string must not end with a trailing backslash", 3)

                            dispatch = 58
                        else
                            v8 = v3[#v3]
                            dispatch = if type(v8) ~= "table" then 60 else 59
                        end
                    elseif dispatch < 60 then
                        table.insert(v8, v2[v6 - 1])

                        dispatch = 130
                    elseif dispatch < 61 then
                        table.insert(
                            v3,
                            {v2[v6 - 1]}
                        )

                        dispatch = 130
                    else
                        dispatch = if v7 ~= 92 then 67 else 62
                    end
                elseif dispatch < 65 then
                    if dispatch < 63 then
                        dispatch = if v2[v6 - 1] ~= 36 then 67 else 63
                    elseif dispatch < 64 then
                        v8 = v3[#v3]
                        dispatch = if type(v8) ~= "table" then 65 else 64
                    else
                        table.insert(v8, 36)

                        dispatch = 66
                    end
                elseif dispatch < 66 then
                    table.insert(
                        v3,
                        {36}
                    )

                    dispatch = 66
                elseif dispatch < 67 then
                    v6 = v6 - 1
                    v21 = v21 + 1
                    dispatch = 130
                else
                    dispatch = if v7 ~= 48 then 69 else 68
                end
            elseif dispatch < 78 then
                if dispatch < 73 then
                    if dispatch < 70 then
                        if dispatch < 69 then
                            table.insert(v3, 0)

                            dispatch = 130
                        else
                            dispatch = if not (v7 > 48) then 80 else 70
                        end
                    elseif dispatch < 71 then
                        dispatch = if not (v7 <= 57) then 80 else 71
                    elseif dispatch < 72 then
                        v9 = v7 - 48
                        dispatch = 72
                    else
                        dispatch = if not v2[v6 + 1] then 76 else 73
                    end
                elseif dispatch < 75 then
                    dispatch = if dispatch < 74 then
                        if not (48 <= v2[v6 + 1]) then 76 else 74
                    else
                        if not (v2[v6 + 1] <= 57) then 76 else 75
                elseif dispatch < 76 then
                    v9 = v9 .. v2[v6 + 1] - 48
                    v6 = v6 + 1
                    dispatch = 72
                elseif dispatch < 77 then
                    v9 = tonumber(v9)
                    dispatch = if v19.u then 79 else 77
                else
                    dispatch = if not (group_n < v9) then 79 else 78
                end
            elseif not (dispatch < 83) then
                dispatch = if dispatch < 86 then
                    if dispatch < 84 then
                        if not v2[v6] then 92 else 84
                    else
                        if dispatch < 85 then
                            if not (48 <= v2[v6]) then 86 else 85
                        else
                            if v2[v6] <= 57 then 91 else 86
                else
                    if dispatch < 87 then
                        if not (65 <= v2[v6]) then 88 else 87
                    else
                        if dispatch < 88 then
                            if v2[v6] <= 90 then 91 else 88
                        else
                            if not (97 <= v2[v6]) then 90 else 89
            elseif dispatch < 80 then
                if dispatch < 79 then
                    error("reference to non-existent subpattern", 3)

                    dispatch = 79
                else
                    table.insert(v3, v9)

                    dispatch = 130
                end
            elseif dispatch < 81 then
                dispatch = if v7 ~= 123 then 115 else 81
            elseif dispatch < 82 then
                dispatch = if v2[v6 - 1] ~= 36 then 115 else 82
            else
                v6 = v6 + 1
                v8 = v6
                dispatch = 83
            end
        elseif dispatch < 130 then
            if dispatch < 109 then
                if dispatch < 99 then
                    if dispatch < 94 then
                        if dispatch < 91 then
                            dispatch = if dispatch < 90 then
                                if v2[v6] <= 122 then 91 else 90
                            else
                                if v2[v6] ~= 95 then 92 else 91
                        elseif dispatch < 92 then
                            v6 = v6 + 1
                            dispatch = 83
                        else
                            dispatch = if dispatch < 93 then
                                if v2[v6] == 125 then 96 else 93
                            else
                                if v2[v6] ~= 58 then 114 else 94
                        end
                    elseif dispatch < 96 then
                        dispatch = if dispatch < 95 then
                            if v2[v6 + 1] == 43 then 96 else 95
                        else
                            if v2[v6 + 1] ~= 45 then 114 else 96
                    elseif dispatch < 97 then
                        dispatch = if v6 == v8 then 114 else 97
                    elseif dispatch < 98 then
                        s = v2.s
                        v11 = utf8.offset(s, v6)
                        v15 = utf8.offset(s, v8)
                        v16 = v11
                        dispatch = if not v16 then 99 else 98
                    else
                        v16 = v11 - 1
                        dispatch = 99
                    end
                elseif dispatch < 104 then
                    if dispatch < 101 then
                        if dispatch < 100 then
                            v9 = string.sub(s, v15, v16)
                            dispatch = if not (48 <= v2[v8]) then 104 else 100
                        else
                            dispatch = if not (v2[v8] <= 57) then 104 else 101
                        end
                    elseif dispatch < 102 then
                        v9 = tonumber(v9)
                        dispatch = if v19.u then 108 else 102
                    elseif dispatch < 103 then
                        dispatch = if not (group_n < v9) then 108 else 103
                    else
                        error("reference to non-existent subpattern", 3)

                        dispatch = 108
                    end
                elseif dispatch < 106 then
                    if dispatch < 105 then
                        v9 = v1.group_id[v9]
                        dispatch = if v19.u then 108 else 105
                    else
                        dispatch = if not v9 then 107 else 106
                    end
                elseif dispatch < 107 then
                    dispatch = if not (group_n < v9) then 108 else 107
                elseif dispatch < 108 then
                    error("reference to non-existent subpattern", 3)

                    dispatch = 108
                else
                    dispatch = if v2[v6] ~= 58 then 113 else 109
                end
            elseif dispatch < 119 then
                if dispatch < 114 then
                    if dispatch < 111 then
                        if dispatch < 110 then
                            v6 = v6 + 1
                            v12 = {}
                            dispatch = if v2[v6] == 45 then 111 else 110
                        else
                            v15 = false
                            dispatch = 112
                        end
                    elseif dispatch < 112 then
                        v15 = true
                        dispatch = 112
                    else
                        if dispatch < 113 then
                            v12[1] = v9
                            v12[2] = v15
                            v12[3] = #v3 + 1

                            table.insert(v5, v12)
                        else
                            table.insert(v3, v9)
                        end

                        dispatch = 130
                    end
                elseif dispatch < 116 then
                    if dispatch < 115 then
                        error("malformed substitution pattern", 3)

                        dispatch = 130
                    else
                        v8 = nil
                        dispatch = if v2[v6 - 1] ~= 36 then 120 else 116
                    end
                elseif dispatch < 117 then
                    dispatch = if v7 == 36 then 122 else 117
                elseif dispatch < 118 then
                    v9 = v3[#v3]
                    dispatch = if type(v9) ~= "table" then 119 else 118
                else
                    table.insert(v9, 36)

                    dispatch = 122
                end
            elseif dispatch < 124 then
                if dispatch < 121 then
                    if dispatch < 120 then
                        table.insert(
                            v3,
                            {36}
                        )

                        dispatch = 122
                    else
                        v8 = u14[v2[v6]]
                        dispatch = if type(v8) == "number" then 122 else 121
                    end
                elseif dispatch < 122 then
                    v8 = nil
                    dispatch = 122
                elseif dispatch < 123 then
                    v9 = v3[#v3]
                    dispatch = if type(v9) ~= "table" then 126 else 123
                else
                    v12 = v8
                    dispatch = if v12 then 125 else 124
                end
            elseif dispatch < 127 then
                if dispatch < 125 then
                    v12 = v2[v6]
                    dispatch = 125
                elseif dispatch < 126 then
                    table.insert(v9, v12)

                    dispatch = 129
                else
                    v12 = {}
                    v14 = v8
                    dispatch = if v14 then 128 else 127
                end
            elseif dispatch < 128 then
                v14 = v2[v6]
                dispatch = 128
            elseif dispatch < 129 then
                v12[1] = v14
                table.insert(v3, v12)

                dispatch = 129
            else
                v21 = v21 + 1
                dispatch = 130
            end
        elseif dispatch < 151 then
            if dispatch < 140 then
                if dispatch < 135 then
                    if dispatch < 132 then
                        if dispatch < 131 then
                            v22 = v6
                            dispatch = 31
                        else
                            dispatch = if not v5[1] then 133 else 132
                        end
                    elseif dispatch < 133 then
                        error("malformed substitution pattern", 3)

                        dispatch = 133
                    else
                        dispatch = if dispatch < 134 then
                            if v3[2] then 137 else 134
                        else
                            if type(v3[1]) ~= "table" then 137 else 135
                    end
                elseif dispatch < 137 then
                    if dispatch < 136 then
                        dispatch = if v3[1][1] == "condition" then 137 else 136
                    else
                        v6 = v3[1]
                        v2.n = #v3[1]
                        v2 = v6
                        dispatch = 138
                    end
                elseif dispatch < 138 then
                    v2 = v3
                    v20 = "subst_string"
                    dispatch = 138
                elseif dispatch < 139 then
                    v13 = to_str_arr(v13)
                    v22 = 0
                    v3 = 1
                    v4 = 0
                    dispatch = 139
                else
                    dispatch = if not (v3 <= v13.n + v22 + 1) then 174 else 140
                end
            elseif dispatch < 145 then
                if dispatch < 142 then
                    if dispatch < 141 then
                        v5 = re_rawfind(v1.token, v13, v3, v1.flags, v1.verb_flags, false)
                        dispatch = if not v5 then 174 else 141
                    else
                        v6 = nil
                        dispatch = if v20 ~= "string" then 143 else 142
                    end
                elseif dispatch < 143 then
                    v6 = v2
                    dispatch = 161
                elseif dispatch < 144 then
                    dispatch = if v20 ~= "subst_string" then 145 else 144
                else
                    v6 = insert_tokenized_sub(table.create(v21), v13, v5, v2)
                    dispatch = 161
                end
            elseif dispatch < 148 then
                if dispatch < 146 then
                    dispatch = if v20 ~= "table" then 149 else 146
                elseif dispatch < 147 then
                    s_2 = v13.s
                    v10 = v5[0][1]
                    v11 = v5[0][2]
                    v11 = utf8.offset(s_2, v11)
                    v15 = utf8.offset(s_2, v10)
                    v16 = v11
                    dispatch = if not v16 then 148 else 147
                else
                    v16 = v11 - 1
                    dispatch = 148
                end
            elseif dispatch < 149 then
                v7 = string.sub(s_2, v15, v16)
                v8 = v2[v7]
                dispatch = 150
            elseif dispatch < 150 then
                v7 = new_match(v5, v1.group_id, v18, v13.s)
                v8 = v2(v7)
                dispatch = 150
            else
                dispatch = if v8 == v7 then 153 else 151
            end
        elseif dispatch < 161 then
            if dispatch < 156 then
                if dispatch < 153 then
                    dispatch = if dispatch < 152 then
                        if not v19.o then 154 else 152
                    else
                        if v8 then 154 else 153
                elseif dispatch < 154 then
                    v9 = v5[0][2] - v5[0][1]
                    v6 = table.move(v13, v5[0][1], v5[0][2] - 1, 1, table.create(v9))
                    v6.n = v9
                    dispatch = 161
                elseif dispatch < 155 then
                    dispatch = if type(v8) ~= "string" then 156 else 155
                else
                    v6 = to_str_arr(v8)
                    dispatch = 161
                end
            elseif dispatch < 158 then
                if dispatch < 157 then
                    dispatch = if type(v8) ~= "number" then 158 else 157
                else
                    v6 = to_str_arr(v8 .. "")
                    dispatch = 161
                end
            elseif dispatch < 159 then
                dispatch = if not v19.o then 160 else 159
            else
                if dispatch < 160 then
                    error(string.format("invalid replacement value (a %s)", (type(v8))), 3)
                else
                    v6 = {n = 0}
                end

                dispatch = 161
            end
        elseif dispatch < 168 then
            if dispatch < 164 then
                if dispatch < 163 then
                    v7 = v5[0][2] - v5[0][1]
                    v8 = math.min(v6.n, v7)
                    v9 = v8 - 1
                    local dispatchExit4 = nil

                    for m = 0, v9 do
                        v12 = v5[0][1] + m
                        v13[v12] = v6[m + 1]
                    end

                    if not dispatchExit4 then end

                    dispatch = 163
                else
                    v9 = v5[0][1] + v8
                    v3 = v5[0][2]
                    dispatch = if not (v6.n < v7) then 167 else 164
                end
            elseif dispatch < 166 then
                v10 = v7 - v6.n
                local dispatchExit5 = nil

                for i5 = 1, v10 do
                    table.remove(v13, v9)

                    v22 = v22 - 1
                    v3 = v3 - 1
                end

                dispatch = 166
            else
                dispatch = if dispatch < 167 then 170 else if not (v7 < v6.n) then 170 else 168
            end
        elseif dispatch < 172 then
            if dispatch < 170 then
                v10 = v6.n - v7
                local dispatchExit6 = nil

                for i6 = 1, v10 do
                    table.insert(v13, v9 + i6 - 1, v6[v8 + i6])

                    v22 = v22 + 1
                    v3 = v3 + 1
                end

                if not dispatchExit6 then end

                dispatch = 170
            elseif dispatch < 171 then
                dispatch = if not (v7 <= 0) then 172 else 171
            else
                v3 = v3 + 1
                dispatch = 172
            end
        elseif dispatch < 173 then
            v4 = v4 + 1
            dispatch = if v17 < v4 + 1 then 174 else 173
        else
            if not (dispatch < 174) then
                return (from_str_arr(v13)), v4
            end

            dispatch = 139
        end
    end
end

local u204 = "sub"

function u6.sub(...) -- Line: 185; upvalues: u4 (val), u204 (val), u5 (val), u203 (val)
    local v1 = select("#", ...)

    if v1 < 1 then
        error("missing argument #1 (RegEx expected)", 2)
    elseif v1 < 2 then
        error("missing argument #2 (string expected)", 2)
    end

    local v2, v3, v4, v5, v6, v7 = ...

    if not u4[v2] or u4[v2].name ~= "RegEx" then
        if type(v2) ~= "string" and type(v2) ~= "number" then
            error(string.format("invalid argument #1 to %q (RegEx expected, got %s)", u204, (typeof(v2))), 2)
        end

        v2 = u5.fromstring(v2)
    elseif u204 ~= "sub" then
        if type(v3) == "number" then
            v3 = v3 .. ""
        elseif type(v3) ~= "string" then
            error(string.format("invalid argument #2 to %q (string expected, got %s)", u204, (typeof(v3))), 2)
        end
    elseif type(v4) == "number" then
        v4 = v4 .. ""
    elseif type(v4) ~= "string" then
        error(string.format("invalid argument #3 to 'sub' (string expected, got %s)", (typeof(v4))), 2)
    end

    if u204 ~= "sub" and u204 ~= "split" then
        local v8 = typeof(v4)

        if v8 ~= "nil" then
            v4 = tonumber(v4)

            if not v4 then
                error(string.format("invalid argument #3 to %q (number expected, got %s)", u204, v8), 2)
            else
                v4 = if not (v4 < 0) then
                    math.max(math.floor(v4 + 0.5), 1)
                else
                    #v3 + math.floor(v4 + 0.5) + 1
            end
        end
    end

    v2 = u4[v2]

    if u204 == "match" then
        v5 = ...
    elseif u204 == "matchiter" then
        v5 = ...
    elseif u204 == "sub" then
        v7 = ...
    end

    return u203(v2, v3, v4, v5, v6, v7)
end

local function u206(a1, a2, a3) -- Line: 1076; upvalues: to_str_arr (val), re_rawfind (val)
    local s, v1, v2, v3, v4

    if tonumber(a3) then
        a3 = tonumber(a3)

        if a3 <= -1 or a3 ~= a3 then
            a3 = (1 / 0)
        end
    elseif a3 == nil then
        a3 = (1 / 0)
    else
        error(string.format("invalid argument #3 to 'split' (number expected, got %s)", (typeof(a3))), 3)
    end

    local v5 = to_str_arr(a2)
    local v6 = 1
    local v7 = 0
    local v8 = {}
    local v9 = 0

    while v6 <= v5.n + 1 do
        v7 = v7 + 1
        v3 = false

        if v7 <= a3 then
            v3 = re_rawfind(a1.token, v5, v6, a1.flags, a1.verb_flags, false)
        end

        if not v3 then
            break
        end

        s = v5.s
        v1 = v6 - v9
        v2 = v3[0][1]
        v2 = utf8.offset(s, v2)

        table.insert(v8, (string.sub(s, utf8.offset(s, v1), v2 and v2 - 1)))

        v4 = v3[0][1]
        v9 = if not (v3[0][2] <= v4) then 0 else 1
        v6 = v3[0][2] + v9
    end

    table.insert(v8, (string.sub(v5.s, (utf8.offset(v5.s, v6 - v9)))))

    return v8
end

local u207 = "split"

function u6.split(...) -- Line: 185; upvalues: u4 (val), u207 (val), u5 (val), u206 (val)
    local v1 = select("#", ...)

    if v1 < 1 then
        error("missing argument #1 (RegEx expected)", 2)
    elseif v1 < 2 then
        error("missing argument #2 (string expected)", 2)
    end

    local v2, v3, v4, v5, v6, v7 = ...

    if not u4[v2] or u4[v2].name ~= "RegEx" then
        if type(v2) ~= "string" and type(v2) ~= "number" then
            error(string.format("invalid argument #1 to %q (RegEx expected, got %s)", u207, (typeof(v2))), 2)
        end

        v2 = u5.fromstring(v2)
    elseif u207 ~= "sub" then
        if type(v3) == "number" then
            v3 = v3 .. ""
        elseif type(v3) ~= "string" then
            error(string.format("invalid argument #2 to %q (string expected, got %s)", u207, (typeof(v3))), 2)
        end
    elseif type(v4) == "number" then
        v4 = v4 .. ""
    elseif type(v4) ~= "string" then
        error(string.format("invalid argument #3 to 'sub' (string expected, got %s)", (typeof(v4))), 2)
    end

    if u207 ~= "sub" and u207 ~= "split" then
        local v8 = typeof(v4)

        if v8 ~= "nil" then
            v4 = tonumber(v4)

            if not v4 then
                error(string.format("invalid argument #3 to %q (number expected, got %s)", u207, v8), 2)
            else
                v4 = if not (v4 < 0) then
                    math.max(math.floor(v4 + 0.5), 1)
                else
                    #v3 + math.floor(v4 + 0.5) + 1
            end
        end
    end

    v2 = u4[v2]

    if u207 == "match" then
        v5 = ...
    elseif u207 == "matchiter" then
        v5 = ...
    elseif u207 == "sub" then
        v7 = ...
    end

    return u206(v2, v3, v4, v5, v6, v7)
end

local function re_index(a1, a2) -- Line: 1106; upvalues: u6 (ref), u4 (val)
    return u6[a2] or u4[a1].flags[a2]
end

local function re_tostr(a1) -- Line: 1110; upvalues: u4 (val)
    return u4[a1].pattern_repr .. u4[a1].flag_repr
end

local u211 = {
    [58] = true,
    [33] = true,
    [61] = true,
    [62] = true,
    [124] = true,
}

local function tokenize_ptn(a1, a2)
    -- Line: 1126
    -- upvalues: u188 (val), u211 (val), u168 (val), u164 (val), u14 (val), u13 (val), u63 (val), u166 (val), u162 (val)
    local move, move_2, n, s, s_10, s_11, s_12, s_13, s_14, s_15, s_16, s_2, s_3, s_4, s_5, s_6, s_7, s_8, s_9, v1,
        v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24
    local dispatch = 0

    while true do
        if dispatch < 382 then
            if dispatch < 193 then
                if dispatch < 94 then
                    if dispatch < 46 then
                        if dispatch < 23 then
                            if dispatch < 11 then
                                if dispatch < 5 then
                                    if dispatch < 2 then
                                        if not (dispatch < 1) then
                                            return "USE_UNICODE_DATA has always been false, so you cannot also use the unicode flag"
                                        end

                                        dispatch = if not a2.unicode then 2 else 1
                                    elseif dispatch < 3 then
                                        v13 = 1
                                        n = a1.n
                                        v19 = 0
                                        v20 = {}
                                        v21 = {}
                                        v22 = {newline = 1, newline_seq = 1, not_empty = 0}
                                        v1, v2 = a1, a2
                                        dispatch = 3
                                    elseif dispatch < 4 then
                                        dispatch = if not (v13 <= n) then 755 else 4
                                    else
                                        v23 = v1[v13]
                                        dispatch = if v23 ~= 40 then 160 else 5
                                    end
                                elseif not (dispatch < 8) then
                                    dispatch = if dispatch < 9 then
                                        if not (48 <= v1[v13]) then 10 else 9
                                    else
                                        if dispatch < 10 then
                                            if v1[v13] <= 57 then 16 else 10
                                        else
                                            if not (65 <= v1[v13]) then 12 else 11
                                elseif dispatch < 6 then
                                    v24 = nil
                                    dispatch = if v1[v13 + 1] ~= 42 then 60 else 6
                                elseif dispatch < 7 then
                                    v13 = v13 + 2
                                    v3 = v13
                                    dispatch = 7
                                else
                                    dispatch = if not v1[v13] then 17 else 8
                                end
                            elseif dispatch < 17 then
                                if dispatch < 14 then
                                    dispatch = if dispatch < 12 then
                                        if v1[v13] <= 90 then 16 else 12
                                    else
                                        if dispatch < 13 then
                                            if not (97 <= v1[v13]) then 14 else 13
                                        else
                                            if v1[v13] <= 122 then 16 else 14
                                elseif dispatch < 15 then
                                    dispatch = if v1[v13] == 95 then 16 else 15
                                elseif dispatch < 16 then
                                    dispatch = if v1[v13] ~= 58 then 17 else 16
                                else
                                    v13 = v13 + 1
                                    dispatch = 7
                                end
                            elseif dispatch < 20 then
                                if dispatch < 18 then
                                    dispatch = if v1[v13] == 41 then 20 else 18
                                else
                                    if not (dispatch < 19) then
                                        return "quantifier doesn't follow a repeatable pattern"
                                    end

                                    dispatch = if v1[v13 - 1] == 58 then 20 else 19
                                end
                            elseif dispatch < 21 then
                                s = v1.s
                                v6 = utf8.offset(s, v13)
                                v9 = utf8.offset(s, v3)
                                v10 = v6
                                dispatch = if not v10 then 22 else 21
                            elseif dispatch < 22 then
                                v10 = v6 - 1
                                dispatch = 22
                            else
                                v4 = string.sub(s, v9, v10)
                                dispatch = if v4 == "positive_lookahead:" then 27 else 23
                            end
                        elseif dispatch < 34 then
                            if dispatch < 28 then
                                if dispatch < 25 then
                                    dispatch = if dispatch < 24 then
                                        if v4 == "negative_lookhead:" then 27 else 24
                                    else
                                        if v4 == "positive_lookbehind:" then 27 else 25
                                elseif dispatch < 26 then
                                    dispatch = if v4 == "negative_lookbehind:" then 27 else 26
                                elseif dispatch < 27 then
                                    dispatch = if not v4:find("^[pn]l[ab]:$") then 31 else 27
                                else
                                    v5 = {}
                                    dispatch = if not v4:find("^n") then 29 else 28
                                end
                            elseif dispatch < 31 then
                                if dispatch < 29 then
                                    v9 = 33
                                    dispatch = 30
                                elseif dispatch < 30 then
                                    v9 = 61
                                    dispatch = 30
                                else
                                    v5[1] = 40
                                    v5[2] = nil
                                    v5[3] = nil
                                    v5[4] = v9
                                    v5[5] = v4:find("b", 3, true) and 1
                                    v24 = v5
                                    dispatch = 158
                                end
                            elseif dispatch < 32 then
                                dispatch = if v4 ~= "atomic:" then 33 else 32
                            elseif dispatch < 33 then
                                v24 = {40, nil, nil, 62, nil}
                                dispatch = 158
                            else
                                dispatch = if v4 == "ACCEPT" then 38 else 34
                            end
                        elseif dispatch < 40 then
                            if dispatch < 37 then
                                dispatch = if dispatch < 35 then
                                    if v4 == "FAIL" then 38 else 35
                                else
                                    if dispatch < 36 then
                                        if v4 == "F" then 38 else 36
                                    else
                                        if v4 == "PRUNE" then 38 else 37
                            elseif dispatch < 38 then
                                dispatch = if v4 ~= "SKIP" then 42 else 38
                            elseif dispatch < 39 then
                                dispatch = if v4 ~= "F" then 40 else 39
                            else
                                v5 = "FAIL"
                                dispatch = 41
                            end
                        elseif dispatch < 43 then
                            if dispatch < 41 then
                                v5 = v4
                                dispatch = 41
                            elseif dispatch < 42 then
                                v24 = v5
                                dispatch = 158
                            else
                                dispatch = if not u188[v4] then 44 else 43
                            end
                        elseif dispatch < 44 then
                            v22.newline = v4
                            dispatch = 57
                        else
                            dispatch = if dispatch < 45 then
                                if v4 == "BSR_ANYCRLF" then 46 else 45
                            else
                                if v4 ~= "BSR_UNICODE" then 50 else 46
                        end
                    elseif dispatch < 70 then
                        if dispatch < 57 then
                            if dispatch < 51 then
                                if dispatch < 48 then
                                    if dispatch < 47 then
                                        dispatch = if v4 ~= "BSR_UNICODE" then 48 else 47
                                    else
                                        v5 = 1
                                        dispatch = 49
                                    end
                                elseif dispatch < 49 then
                                    v5 = 0
                                    dispatch = 49
                                elseif dispatch < 50 then
                                    v22.newline_seq = v5
                                    dispatch = 57
                                else
                                    dispatch = if v4 == "NOTEMPTY" then 52 else 51
                                end
                            elseif dispatch < 54 then
                                if dispatch < 52 then
                                    dispatch = if v4 ~= "NOTEMPTY_ATSTART" then 56 else 52
                                elseif dispatch < 53 then
                                    dispatch = if v4 ~= "NOTEMPTY" then 54 else 53
                                else
                                    v5 = 1
                                    dispatch = 55
                                end
                            elseif dispatch < 55 then
                                v5 = 2
                                dispatch = 55
                            else
                                if not (dispatch < 56) then
                                    return "unknown or malformed verb"
                                end

                                v22.not_empty = v5
                                dispatch = 57
                            end
                        elseif dispatch < 64 then
                            if dispatch < 61 then
                                if dispatch < 58 then
                                    dispatch = if not v20[1] then 158 else 58
                                elseif dispatch < 60 then
                                    return "this verb must be placed at the beginning of the regex"
                                else
                                    dispatch = if v1[v13 + 1] ~= 63 then 157 else 61
                                end
                            elseif dispatch < 62 then
                                v13 = v13 + 2
                                dispatch = if v1[v13] ~= 35 then 65 else 62
                            else
                                if not (dispatch < 63) then
                                    return "unterminated parenthetical"
                                end

                                v13 = table.find(v1, 41, v13)
                                dispatch = if v13 then 64 else 63
                            end
                        elseif dispatch < 67 then
                            if dispatch < 65 then
                                v13 = v13 + 1
                                dispatch = 754
                            else
                                if not (dispatch < 66) then
                                    return "unterminated parenthetical"
                                end

                                dispatch = if v1[v13] then 67 else 66
                            end
                        elseif dispatch < 68 then
                            v24 = {40, nil, nil, v1[v13], nil}
                            dispatch = if v1[v13] ~= 48 then 70 else 68
                        elseif dispatch < 69 then
                            dispatch = if v1[v13 + 1] ~= 41 then 70 else 69
                        else
                            v24[1] = "recurmatch"
                            v24[2] = 0
                            v24[3] = 0
                            v24[5] = nil
                            dispatch = 158
                        end
                    elseif dispatch < 82 then
                        if dispatch < 76 then
                            if dispatch < 73 then
                                if dispatch < 71 then
                                    dispatch = if not (48 < v1[v13]) then 81 else 71
                                elseif dispatch < 72 then
                                    dispatch = if not (v1[v13] <= 57) then 81 else 72
                                else
                                    v3 = v13
                                    v13 = v13 + 1
                                    dispatch = 73
                                end
                            elseif dispatch < 74 then
                                dispatch = if not (48 <= v1[v13]) then 76 else 74
                            elseif dispatch < 75 then
                                dispatch = if not (v1[v13] <= 48) then 76 else 75
                            else
                                v13 = v13 + 1
                                dispatch = 73
                            end
                        elseif dispatch < 79 then
                            if dispatch < 77 then
                                dispatch = if v1[v13] == 41 then 78 else 77
                            elseif dispatch < 78 then
                                return "invalid group structure"
                            else
                                s_2 = v1.s
                                v8 = utf8.offset(s_2, v13)
                                v11 = utf8.offset(s_2, v3)
                                v12 = v8
                                dispatch = if not v12 then 80 else 79
                            end
                        elseif dispatch < 80 then
                            v12 = v8 - 1
                            dispatch = 80
                        elseif dispatch < 81 then
                            v5 = tonumber((string.sub(s_2, v11, v12)))
                            v24[1] = "recurmatch"
                            v24[2] = v5
                            v24[4] = nil
                            dispatch = 158
                        else
                            dispatch = if v1[v13] ~= 60 then 83 else 82
                        end
                    elseif dispatch < 88 then
                        if dispatch < 85 then
                            if dispatch < 83 then
                                dispatch = if v1[v13 + 1] == 33 then 84 else 83
                            elseif dispatch < 84 then
                                dispatch = if v1[v13 + 1] ~= 61 then 85 else 84
                            else
                                v13 = v13 + 1
                                v24[4] = v1[v13]
                                v24[5] = 1
                                dispatch = 158
                            end
                        elseif dispatch < 86 then
                            dispatch = if v1[v13] ~= 124 then 87 else 86
                        elseif dispatch < 87 then
                            v24[5] = v19
                            dispatch = 158
                        else
                            dispatch = if v1[v13] == 80 then 90 else 88
                        end
                    elseif dispatch < 91 then
                        dispatch = if dispatch < 89 then
                            if v1[v13] == 60 then 90 else 89
                        else
                            if dispatch < 90 then
                                if v1[v13] ~= 39 then 154 else 90
                            else
                                if v1[v13] ~= 80 then 92 else 91
                    elseif dispatch < 92 then
                        v13 = v13 + 1
                        dispatch = 92
                    elseif dispatch < 93 then
                        dispatch = if v1[v13] ~= 61 then 111 else 93
                    else
                        v3 = v13 + 1
                        dispatch = 94
                    end
                elseif dispatch < 140 then
                    if dispatch < 117 then
                        if dispatch < 105 then
                            if dispatch < 99 then
                                dispatch = if dispatch < 96 then
                                    if dispatch < 95 then
                                        if not v1[v13] then 103 else 95
                                    else
                                        if not (48 <= v1[v13]) then 97 else 96
                                else
                                    if dispatch < 97 then
                                        if v1[v13] <= 57 then 102 else 97
                                    else
                                        if dispatch < 98 then
                                            if not (65 <= v1[v13]) then 99 else 98
                                        else
                                            if v1[v13] <= 90 then 102 else 99
                            elseif dispatch < 102 then
                                dispatch = if dispatch < 100 then
                                    if not (97 <= v1[v13]) then 101 else 100
                                else
                                    if dispatch < 101 then
                                        if v1[v13] <= 122 then 102 else 101
                                    else
                                        if v1[v13] ~= 95 then 103 else 102
                            elseif dispatch < 103 then
                                v13 = v13 + 1
                                dispatch = 94
                            else
                                if not (dispatch < 104) then
                                    return "unterminated parenthetical"
                                end

                                dispatch = if v1[v13] then 105 else 104
                            end
                        elseif dispatch < 111 then
                            if dispatch < 108 then
                                if dispatch < 106 then
                                    dispatch = if v1[v13] ~= 41 then 107 else 106
                                else
                                    if not (dispatch < 107) then
                                        return "invalid group structure"
                                    end

                                    dispatch = if v13 ~= v3 then 108 else 107
                                end
                            elseif dispatch < 109 then
                                v4 = {}
                                s_3 = v1.s
                                v8 = utf8.offset(s_3, v13)
                                v11 = utf8.offset(s_3, v3)
                                v12 = v8
                                dispatch = if not v12 then 110 else 109
                            elseif dispatch < 110 then
                                v12 = v8 - 1
                                dispatch = 110
                            else
                                v4[1] = "backref"
                                v4[2] = (string.sub(s_3, v11, v12))
                                v24 = v4
                                dispatch = 158
                            end
                        elseif dispatch < 114 then
                            dispatch = if dispatch < 112 then
                                if v1[v13] == 60 then 114 else 112
                            else
                                if dispatch < 113 then
                                    if v1[v13 - 1] == 80 then 152 else 113
                                else
                                    if v1[v13] ~= 39 then 152 else 114
                        elseif dispatch < 115 then
                            dispatch = if v1[v13] ~= 39 then 116 else 115
                        else
                            v3 = if dispatch < 116 then 39 else 62
                            dispatch = 117
                        end
                    elseif dispatch < 128 then
                        if dispatch < 122 then
                            if dispatch < 119 then
                                if not (dispatch < 118) then
                                    return "missing character in subpattern"
                                end

                                v4 = v13 + 1
                                v13 = v13 + 1
                                dispatch = if v1[v13] ~= 41 then 119 else 118
                            elseif dispatch < 120 then
                                dispatch = if not (48 <= v1[v13]) then 122 else 120
                            else
                                if not (dispatch < 121) then
                                    return "subpattern name must not begin with a digit"
                                end

                                dispatch = if not (v1[v13] <= 57) then 122 else 121
                            end
                        elseif dispatch < 125 then
                            dispatch = if dispatch < 123 then
                                if not (65 <= v1[v13]) then 124 else 123
                            else
                                if dispatch < 124 then
                                    if v1[v13] <= 90 then 128 else 124
                                else
                                    if not (97 <= v1[v13]) then 126 else 125
                        elseif dispatch < 126 then
                            dispatch = if v1[v13] <= 122 then 128 else 126
                        else
                            if not (dispatch < 127) then
                                return "invalid character in subpattern"
                            end

                            dispatch = if v1[v13] == 95 then 128 else 127
                        end
                    elseif dispatch < 134 then
                        if not (dispatch < 131) then
                            dispatch = if dispatch < 132 then
                                if v1[v13] <= 57 then 137 else 132
                            else
                                if dispatch < 133 then
                                    if not (65 <= v1[v13]) then 134 else 133
                                else
                                    if v1[v13] <= 90 then 137 else 134
                        elseif dispatch < 129 then
                            v13 = v13 + 1
                            dispatch = 129
                        else
                            dispatch = if dispatch < 130 then
                                if not v1[v13] then 138 else 130
                            else
                                if not (48 <= v1[v13]) then 132 else 131
                        end
                    elseif dispatch < 137 then
                        dispatch = if dispatch < 135 then
                            if not (97 <= v1[v13]) then 136 else 135
                        else
                            if dispatch < 136 then
                                if v1[v13] <= 122 then 137 else 136
                            else
                                if v1[v13] ~= 95 then 138 else 137
                    elseif dispatch < 138 then
                        v13 = v13 + 1
                        dispatch = 129
                    else
                        if not (dispatch < 139) then
                            return "unterminated parenthetical"
                        end

                        dispatch = if v1[v13] then 140 else 139
                    end
                elseif dispatch < 168 then
                    if dispatch < 155 then
                        if dispatch < 145 then
                            if dispatch < 142 then
                                if not (dispatch < 141) then
                                    return "invalid character in subpattern"
                                end

                                dispatch = if v1[v13] == v3 then 142 else 141
                            elseif dispatch < 143 then
                                s_4 = v1.s
                                v7 = utf8.offset(s_4, v13)
                                v10 = utf8.offset(s_4, v4)
                                v11 = v7
                                dispatch = if not v11 then 144 else 143
                            elseif dispatch < 144 then
                                v11 = v7 - 1
                                dispatch = 144
                            else
                                v5 = string.sub(s_4, v10, v11)
                                v19 = v19 + 1
                                dispatch = if (v21[v5] or v19) == v19 then 146 else 145
                            end
                        elseif dispatch < 151 then
                            if dispatch < 146 then
                                return "subpattern name already exists"
                            else
                                if not (dispatch < 149) then
                                    return "different names for subpatterns of the same number aren't permitted"
                                end

                                local dispatchExit = nil

                                for k, v in pairs(v21) do
                                    local dispatch2 = 147

                                    while true do
                                        if not (dispatch2 < 148) then
                                            if v19 == v then
                                                return "different names for subpatterns of the same number aren't permitted"
                                            end

                                            break
                                        end

                                        if v5 == k then
                                            break
                                        else
                                            dispatch2 = 148
                                        end
                                    end

                                    if dispatchExit then
                                        break
                                    end
                                end

                                dispatch = 151
                            end
                        elseif dispatch < 152 then
                            v21[v5] = v19
                            v24[2] = v19
                            v24[4] = nil
                            dispatch = 158
                        elseif dispatch < 154 then
                            return "invalid group structure"
                        else
                            dispatch = if u211[v1[v13]] then 158 else 155
                        end
                    elseif dispatch < 162 then
                        if dispatch < 159 then
                            if dispatch < 157 then
                                return "invalid group structure"
                            elseif dispatch < 158 then
                                v19 = v19 + 1
                                v24 = {40, v19, nil, nil}
                                dispatch = 158
                            else
                                dispatch = if not v24 then 753 else 159
                            end
                        elseif dispatch < 160 then
                            table.insert(v20, v24)

                            dispatch = 753
                        elseif dispatch < 161 then
                            dispatch = if v23 ~= 41 then 201 else 161
                        else
                            v24 = #v20 + 1
                            v3 = -1
                            v4 = 0
                            v5 = 0
                            v6 = 0
                            dispatch = 162
                        end
                    elseif dispatch < 165 then
                        if dispatch < 163 then
                            v24 = v24 - 1
                            v7 = v20[v24]
                            dispatch = if type(v20[v24]) == "table" then 164 else 163
                        else
                            v8 = not (dispatch < 164)
                            dispatch = 165
                        end
                    elseif dispatch < 166 then
                        dispatch = if not v8 then 178 else 166
                    elseif dispatch < 167 then
                        dispatch = if v7[1] ~= 40 then 178 else 167
                    else
                        v6 = v6 + 1
                        dispatch = if not v4 then 170 else 168
                    end
                elseif dispatch < 181 then
                    if dispatch < 174 then
                        if dispatch < 171 then
                            if dispatch < 169 then
                                dispatch = if not v7.count then 170 else 169
                            elseif dispatch < 170 then
                                v4 = v4 + v7.count
                                dispatch = 170
                            else
                                dispatch = if v7[3] then 191 else 171
                            end
                        elseif dispatch < 172 then
                            dispatch = if v7[4] ~= 124 then 173 else 172
                        elseif dispatch < 173 then
                            v19 = v7[5] + math.max(v5, v6)
                            dispatch = 173
                        else
                            dispatch = if v4 == v3 then 176 else 174
                        end
                    elseif not (dispatch < 178) then
                        dispatch = if dispatch < 179 then
                            if v7 ~= u168 then 184 else 179
                        else
                            if dispatch < 180 then
                                if v4 == v3 then 182 else 180
                            else
                                if v3 == -1 then 182 else 181
                    elseif dispatch < 175 then
                        dispatch = if v3 == -1 then 176 else 175
                    else
                        v3 = if dispatch < 176 then nil else v4
                        dispatch = 193
                    end
                elseif dispatch < 187 then
                    if not (dispatch < 184) then
                        dispatch = if dispatch < 185 then
                            if not v4 then 191 else 185
                        else
                            if dispatch < 186 then
                                if not v8 then 190 else 186
                            else
                                if v7[1] ~= "quantifier" then 190 else 187
                    elseif dispatch < 182 then
                        v3 = nil
                        v4 = nil
                        dispatch = 183
                    elseif dispatch < 183 then
                        v3 = v4
                        v4 = 0
                        dispatch = 183
                    else
                        v5 = math.max(v5, v6)
                        v6 = 0
                        dispatch = 191
                    end
                elseif dispatch < 190 then
                    if dispatch < 188 then
                        dispatch = if v7[2] ~= v7[3] then 189 else 188
                    else
                        v4 = if dispatch < 189 then v4 + v7[2] else nil
                        dispatch = 191
                    end
                elseif dispatch < 191 then
                    v4 = v4 + 1
                    dispatch = 191
                else
                    dispatch = if dispatch < 192 then if v24 < 1 then 193 else 192 else 162
                end
            elseif dispatch < 287 then
                if dispatch < 240 then
                    if dispatch < 216 then
                        if dispatch < 204 then
                            if dispatch < 198 then
                                if dispatch < 195 then
                                    if not (dispatch < 194) then
                                        return "unmatched ) in regular expression"
                                    end

                                    dispatch = if not (v24 < 1) then 195 else 194
                                elseif dispatch < 196 then
                                    v7 = v20[v24]
                                    v8 = #v20 + 1
                                    v9 = {
                                        41,
                                        v7[2],
                                        v24,
                                        v7[4],
                                        v7[5],
                                        count = v3,
                                    }
                                    dispatch = if v7[4] == 33 then 197 else 196
                                else
                                    dispatch = if dispatch < 197 then
                                        if v7[4] ~= 61 then 200 else 197
                                    else
                                        if not v7[5] then 200 else 198
                                end
                            elseif dispatch < 201 then
                                if dispatch < 199 then
                                    dispatch = if v3 then 200 else 199
                                elseif dispatch < 200 then
                                    return "lookbehind assertion is not fixed width"
                                else
                                    v7[3] = v8
                                    table.insert(v20, v9)

                                    dispatch = 753
                                end
                            elseif dispatch < 202 then
                                dispatch = if v23 ~= 46 then 203 else 202
                            elseif dispatch < 203 then
                                table.insert(v20, u164)

                                dispatch = 753
                            else
                                dispatch = if v23 ~= 91 then 478 else 204
                            end
                        elseif dispatch < 210 then
                            if dispatch < 207 then
                                if dispatch < 205 then
                                    v24 = false
                                    v3 = nil
                                    v13 = v13 + 1
                                    v4 = v13
                                    dispatch = if v1[v13] ~= 94 then 206 else 205
                                elseif dispatch < 206 then
                                    v24 = true
                                    v13 = v13 + 1
                                    dispatch = 210
                                else
                                    dispatch = if v1[v13] == 46 then 209 else 207
                                end
                            elseif dispatch < 208 then
                                dispatch = if v1[v13] == 58 then 209 else 208
                            elseif dispatch < 209 then
                                dispatch = if v1[v13] ~= 61 then 210 else 209
                            else
                                v3 = v1[v13]
                                dispatch = 210
                            end
                        elseif dispatch < 213 then
                            if dispatch < 211 then
                                dispatch = if v1[v13] == 91 then 212 else 211
                            elseif dispatch < 212 then
                                dispatch = if v1[v13] ~= 92 then 213 else 212
                            else
                                v5 = {}
                                dispatch = 214
                            end
                        elseif dispatch < 214 then
                            v5 = {v1[v13]}
                            v13 = v13 + 1
                            dispatch = 214
                        else
                            dispatch = if dispatch < 215 then
                                if v1[v13] == 93 then 469 else 215
                            else
                                if v1[v13] then 217 else 216
                        end
                    elseif dispatch < 227 then
                        if dispatch < 221 then
                            if dispatch < 218 then
                                if dispatch < 217 then
                                    return "unterminated character class"
                                else
                                    dispatch = if v1[v13] ~= 45 then 302 else 218
                                end
                            else
                                dispatch = if dispatch < 219 then
                                    if not v5[1] then 302 else 219
                                else
                                    if dispatch < 220 then
                                        if type(v5[1]) ~= "number" then 302 else 220
                                    else
                                        if v1[v13 + 1] ~= 93 then 222 else 221
                            end
                        elseif dispatch < 224 then
                            if dispatch < 222 then
                                table.insert(v5, 1, 45)

                                dispatch = 468
                            elseif dispatch < 223 then
                                v13 = v13 + 1
                                v6 = v1[v13]
                                dispatch = if v6 ~= 91 then 238 else 223
                            else
                                dispatch = if v1[v13 + 1] == 46 then 226 else 224
                            end
                        elseif dispatch < 225 then
                            dispatch = if v1[v13 + 1] == 58 then 226 else 225
                        elseif dispatch < 226 then
                            dispatch = if v1[v13 + 1] ~= 61 then 235 else 226
                        else
                            v7 = v13 + 2
                            dispatch = 227
                        end
                    elseif dispatch < 233 then
                        if dispatch < 230 then
                            if dispatch < 228 then
                                v7 = table.find(v1, 93, v7)
                                dispatch = if not v7 then 230 else 228
                            else
                                dispatch = if dispatch < 229 then
                                    if v1[v7 - 1] ~= 92 then 230 else 229
                                else
                                    227
                            end
                        elseif dispatch < 231 then
                            dispatch = if v7 then 232 else 231
                        elseif dispatch < 232 then
                            return "unterminated character class"
                        else
                            dispatch = if v1[v7 - 1] ~= v1[v13 + 1] then 235 else 233
                        end
                    elseif dispatch < 236 then
                        if dispatch < 234 then
                            dispatch = if v7 - 1 == v13 + 1 then 235 else 234
                        elseif dispatch < 235 then
                            return "invalid range in character class"
                        else
                            dispatch = if not (91 < v5[1]) then 301 else 236
                        end
                    elseif dispatch < 238 then
                        return "invalid range in character class"
                    elseif dispatch < 239 then
                        dispatch = if v6 ~= 92 then 299 else 239
                    else
                        v13 = v13 + 1
                        dispatch = if v1[v13] ~= 120 then 277 else 240
                    end
                elseif dispatch < 263 then
                    if dispatch < 251 then
                        if dispatch < 245 then
                            if not (dispatch < 242) then
                                dispatch = if dispatch < 243 then
                                    if v1[v13] <= 57 then 247 else 243
                                else
                                    if dispatch < 244 then
                                        if not (65 <= v1[v13]) then 245 else 244
                                    else
                                        if v1[v13] <= 70 then 247 else 245
                            elseif dispatch < 241 then
                                v7 = nil
                                v8 = nil
                                v13 = v13 + 1
                                dispatch = if not v1[v13] then 243 else 241
                            else
                                dispatch = if not (48 <= v1[v13]) then 243 else 242
                            end
                        elseif dispatch < 248 then
                            if dispatch < 246 then
                                dispatch = if not (97 <= v1[v13]) then 270 else 246
                            elseif dispatch < 247 then
                                dispatch = if not (v1[v13] <= 102) then 270 else 247
                            else
                                v9 = v1[v13]
                                dispatch = if not (65 <= v1[v13]) then 250 else 248
                            end
                        elseif dispatch < 249 then
                            dispatch = if not (v1[v13] <= 90) then 250 else 249
                        elseif dispatch < 250 then
                            v10 = 55
                            dispatch = 254
                        else
                            dispatch = if not (97 <= v1[v13]) then 253 else 251
                        end
                    elseif dispatch < 257 then
                        if dispatch < 254 then
                            if dispatch < 252 then
                                dispatch = if not (v1[v13] <= 122) then 253 else 252
                            else
                                v10 = if dispatch < 253 then 87 else 48
                                dispatch = 254
                            end
                        elseif dispatch < 255 then
                            v7 = v9 - v10
                            v13 = v13 + 1
                            dispatch = if not v1[v13] then 257 else 255
                        else
                            dispatch = if dispatch < 256 then
                                if not (48 <= v1[v13]) then 257 else 256
                            else
                                if v1[v13] <= 57 then 261 else 257
                        end
                    elseif dispatch < 260 then
                        dispatch = if dispatch < 258 then
                            if not (65 <= v1[v13]) then 259 else 258
                        else
                            if dispatch < 259 then
                                if v1[v13] <= 70 then 261 else 259
                            else
                                if not (97 <= v1[v13]) then 269 else 260
                    elseif dispatch < 261 then
                        dispatch = if not (v1[v13] <= 102) then 269 else 261
                    elseif dispatch < 262 then
                        v9 = v1[v13]
                        dispatch = if not (65 <= v1[v13]) then 264 else 262
                    else
                        dispatch = if not (v1[v13] <= 90) then 264 else 263
                    end
                elseif dispatch < 275 then
                    if dispatch < 269 then
                        if dispatch < 266 then
                            if dispatch < 264 then
                                v10 = 55
                                dispatch = 268
                            else
                                dispatch = if dispatch < 265 then
                                    if not (97 <= v1[v13]) then 267 else 265
                                else
                                    if not (v1[v13] <= 122) then 267 else 266
                            end
                        elseif dispatch < 267 then
                            v10 = 87
                            dispatch = 268
                        elseif dispatch < 268 then
                            v10 = 48
                            dispatch = 268
                        else
                            v8 = v9 - v10
                            dispatch = 271
                        end
                    elseif dispatch < 272 then
                        if dispatch < 270 or dispatch < 271 then
                            v13 = v13 - 1
                            dispatch = 271
                        else
                            dispatch = if not v7 then 275 else 272
                        end
                    elseif dispatch < 273 then
                        dispatch = if not v8 then 274 else 273
                    elseif dispatch < 274 then
                        v9 = 16 * v7 + v8
                        dispatch = if v9 then 276 else 274
                    else
                        v9 = v7
                        dispatch = if v9 then 276 else 275
                    end
                elseif dispatch < 281 then
                    if dispatch < 278 then
                        if dispatch < 276 then
                            v9 = 0
                            dispatch = 276
                        elseif dispatch < 277 then
                            v6 = v9
                            dispatch = 301
                        else
                            dispatch = if not (48 <= v1[v13]) then 294 else 278
                        end
                    elseif dispatch < 279 then
                        dispatch = if not (v1[v13] <= 55) then 294 else 279
                    elseif dispatch < 280 then
                        v7 = v1[v13] - 48
                        v8 = nil
                        v9 = nil
                        v13 = v13 + 1
                        dispatch = if not v1[v13] then 287 else 280
                    else
                        dispatch = if not (48 <= v1[v13]) then 287 else 281
                    end
                elseif dispatch < 284 then
                    if dispatch < 282 then
                        dispatch = if not (v1[v13] <= 55) then 287 else 282
                    elseif dispatch < 283 then
                        v8 = v1[v13] - 48
                        v13 = v13 + 1
                        dispatch = if not v1[v13] then 286 else 283
                    else
                        dispatch = if not (48 <= v1[v13]) then 286 else 284
                    end
                elseif dispatch < 285 then
                    dispatch = if not (v1[v13] <= 55) then 286 else 285
                else
                    if dispatch < 286 then
                        v9 = v1[v13] - 48
                    else
                        v13 = v13 - 1
                    end

                    dispatch = 288
                end
            elseif dispatch < 335 then
                if dispatch < 311 then
                    if dispatch < 299 then
                        if dispatch < 292 then
                            if dispatch < 289 then
                                if dispatch < 288 then
                                    v13 = v13 - 1
                                    dispatch = 288
                                else
                                    dispatch = if not v8 then 292 else 289
                                end
                            elseif dispatch < 290 then
                                dispatch = if not v9 then 291 else 290
                            elseif dispatch < 291 then
                                v10 = 64 * v7 + 8 * v8 + v9
                                dispatch = if v10 then 293 else 291
                            else
                                v10 = 8 * v7 + v8
                                dispatch = if v10 then 293 else 292
                            end
                        elseif dispatch < 295 then
                            if dispatch < 293 then
                                v10 = v7
                                dispatch = 293
                            elseif dispatch < 294 then
                                v6 = v10
                                dispatch = 301
                            else
                                v7 = u14[v1[v13]]
                                dispatch = if v7 then 296 else 295
                            end
                        elseif dispatch < 296 then
                            v7 = v1[v13]
                            dispatch = 296
                        else
                            if not (dispatch < 297) then
                                return "invalid range in character class"
                            end

                            v6 = v7
                            dispatch = if type(v6) == "number" then 301 else 297
                        end
                    elseif dispatch < 305 then
                        if not (dispatch < 302) then
                            dispatch = if dispatch < 303 then
                                if v1[v13] ~= 91 then 331 else 303
                            else
                                if dispatch < 304 then
                                    if v1[v13 + 1] == 46 then 306 else 304
                                else
                                    if v1[v13 + 1] == 58 then 306 else 305
                        elseif dispatch < 300 then
                            dispatch = if not (v6 < v5[1]) then 301 else 300
                        elseif dispatch < 301 then
                            return "invalid range in character class"
                        else
                            v5[1] = {"range", v5[1], v6}
                            dispatch = 468
                        end
                    elseif not (dispatch < 308) then
                        dispatch = if dispatch < 309 then
                            if v1[v6 - 1] ~= 92 then 310 else 309
                        else
                            if dispatch < 310 then 307 else if v6 then 312 else 311
                    elseif dispatch < 306 then
                        dispatch = if v1[v13 + 1] ~= 61 then 330 else 306
                    elseif dispatch < 307 then
                        v6 = v13 + 2
                        dispatch = 307
                    else
                        v6 = table.find(v1, 93, v6)
                        dispatch = if not v6 then 310 else 308
                    end
                elseif dispatch < 323 then
                    if dispatch < 317 then
                        if dispatch < 314 then
                            if dispatch < 312 then
                                return "unterminated character class"
                            else
                                dispatch = if dispatch < 313 then
                                    if v1[v6 - 1] ~= v1[v13 + 1] then 314 else 313
                                else
                                    if v6 - 1 ~= v13 + 1 then 315 else 314
                            end
                        elseif dispatch < 315 then
                            table.insert(v5, 1, 91)

                            dispatch = 468
                        else
                            dispatch = if dispatch < 316 then
                                if v1[v6 - 1] == 46 then 317 else 316
                            else
                                if v1[v6 - 1] ~= 61 then 318 else 317
                        end
                    elseif dispatch < 320 then
                        if dispatch < 318 then
                            return "POSIX collating elements aren't supported"
                        else
                            dispatch = if dispatch < 319 then
                                if v1[v6 - 1] ~= 58 then 468 else 319
                            else
                                if v1[v13 + 3] == 94 then 321 else 320
                        end
                    elseif dispatch < 321 then
                        v7 = false
                        dispatch = 322
                    elseif dispatch < 322 then
                        v7 = true
                        dispatch = 322
                    else
                        s_5 = v1.s
                        dispatch = if not v7 then 324 else 323
                    end
                elseif dispatch < 329 then
                    if dispatch < 326 then
                        if dispatch < 324 then
                            v11 = 3
                            dispatch = 325
                        elseif dispatch < 325 then
                            v11 = 2
                            dispatch = 325
                        else
                            v10 = v13 + v11
                            v11 = v6 - 1
                            v11 = utf8.offset(s_5, v11)
                            v15 = utf8.offset(s_5, v10)
                            v16 = v11
                            dispatch = if not v16 then 327 else 326
                        end
                    elseif dispatch < 327 then
                        v16 = v11 - 1
                        dispatch = 327
                    else
                        if not (dispatch < 328) then
                            return "unknown POSIX class name"
                        end

                        v8 = string.sub(s_5, v15, v16)
                        dispatch = if u13[v8] then 329 else 328
                    end
                elseif dispatch < 332 then
                    if dispatch < 330 then
                        table.insert(
                            v5,
                            1,
                            {"class", v8, v7}
                        )

                        v13 = v6
                        dispatch = 468
                    elseif dispatch < 331 then
                        table.insert(v5, 1, 91)

                        dispatch = 468
                    else
                        dispatch = if v1[v13] ~= 92 then 463 else 332
                    end
                elseif dispatch < 333 then
                    v13 = v13 + 1
                    dispatch = if v1[v13] ~= 120 then 388 else 333
                elseif dispatch < 334 then
                    v6 = nil
                    v7 = nil
                    v13 = v13 + 1
                    dispatch = if v1[v13] ~= 123 then 351 else 334
                else
                    v13 = v13 + 1
                    v8 = v13
                    dispatch = 335
                end
            elseif dispatch < 358 then
                if dispatch < 346 then
                    if dispatch < 340 then
                        dispatch = if dispatch < 337 then
                            if dispatch < 336 then
                                if not v1[v13] then 343 else 336
                            else
                                if not (48 <= v1[v13]) then 338 else 337
                        else
                            if dispatch < 338 then
                                if v1[v13] <= 57 then 342 else 338
                            else
                                if dispatch < 339 then
                                    if not (65 <= v1[v13]) then 340 else 339
                                else
                                    if v1[v13] <= 70 then 342 else 340
                    elseif dispatch < 343 then
                        if dispatch < 341 then
                            dispatch = if not (97 <= v1[v13]) then 343 else 341
                        elseif dispatch < 342 then
                            dispatch = if not (v1[v13] <= 102) then 343 else 342
                        else
                            v13 = v13 + 1
                            dispatch = 335
                        end
                    elseif dispatch < 344 then
                        dispatch = if v1[v13] ~= 125 then 345 else 344
                    else
                        if not (dispatch < 345) then
                            return "malformed hexadecimal character"
                        end

                        dispatch = if v13 ~= v8 then 346 else 345
                    end
                elseif not (dispatch < 352) then
                    dispatch = if dispatch < 355 then
                        if dispatch < 353 then
                            if not (48 <= v1[v13]) then 354 else 353
                        else
                            if dispatch < 354 then
                                if v1[v13] <= 57 then 358 else 354
                            else
                                if not (65 <= v1[v13]) then 356 else 355
                    else
                        if dispatch < 356 then
                            if v1[v13] <= 70 then 358 else 356
                        else
                            if dispatch < 357 then
                                if not (97 <= v1[v13]) then 381 else 357
                            else
                                if not (v1[v13] <= 102) then 381 else 358
                elseif dispatch < 349 then
                    if dispatch < 347 then
                        dispatch = if not (4 < v13 - v8) then 348 else 347
                    elseif dispatch < 348 then
                        return "character offset too large"
                    else
                        s_6 = v1.s
                        v16 = utf8.offset(s_6, v13)
                        v17 = utf8.offset(s_6, v8)
                        v18 = v16
                        dispatch = if not v18 then 350 else 349
                    end
                elseif dispatch < 350 then
                    v18 = v16 - 1
                    dispatch = 350
                elseif dispatch < 351 then
                    table.insert(v5, 1, (tonumber(string.sub(s_6, v17, v18), 16)))

                    dispatch = 468
                else
                    dispatch = if not v1[v13] then 354 else 352
                end
            elseif dispatch < 370 then
                if dispatch < 364 then
                    if dispatch < 361 then
                        if dispatch < 359 then
                            v8 = v1[v13]
                            dispatch = if not (65 <= v1[v13]) then 361 else 359
                        elseif dispatch < 360 then
                            dispatch = if not (v1[v13] <= 90) then 361 else 360
                        else
                            v9 = 55
                            dispatch = 365
                        end
                    elseif dispatch < 362 then
                        dispatch = if not (97 <= v1[v13]) then 364 else 362
                    elseif dispatch < 363 then
                        dispatch = if not (v1[v13] <= 122) then 364 else 363
                    else
                        v9 = 87
                        dispatch = 365
                    end
                elseif not (dispatch < 367) then
                    dispatch = if dispatch < 368 then
                        if v1[v13] <= 57 then 372 else 368
                    else
                        if dispatch < 369 then
                            if not (65 <= v1[v13]) then 370 else 369
                        else
                            if v1[v13] <= 70 then 372 else 370
                elseif dispatch < 365 then
                    v9 = 48
                    dispatch = 365
                elseif dispatch < 366 then
                    v6 = v8 - v9
                    v13 = v13 + 1
                    dispatch = if not v1[v13] then 368 else 366
                else
                    dispatch = if not (48 <= v1[v13]) then 368 else 367
                end
            elseif dispatch < 376 then
                if dispatch < 373 then
                    if dispatch < 371 then
                        dispatch = if not (97 <= v1[v13]) then 380 else 371
                    elseif dispatch < 372 then
                        dispatch = if not (v1[v13] <= 102) then 380 else 372
                    else
                        v8 = v1[v13]
                        dispatch = if not (65 <= v1[v13]) then 375 else 373
                    end
                elseif dispatch < 374 then
                    dispatch = if not (v1[v13] <= 90) then 375 else 374
                elseif dispatch < 375 then
                    v9 = 55
                    dispatch = 379
                else
                    dispatch = if not (97 <= v1[v13]) then 378 else 376
                end
            elseif dispatch < 379 then
                if dispatch < 377 then
                    dispatch = if not (v1[v13] <= 122) then 378 else 377
                else
                    v9 = if dispatch < 378 then 87 else 48
                    dispatch = 379
                end
            else
                if dispatch < 380 then
                    v7 = v8 - v9
                else
                    if dispatch < 381 then end

                    v13 = v13 - 1
                end

                dispatch = 382
            end
        elseif dispatch < 569 then
            if dispatch < 476 then
                if dispatch < 428 then
                    if dispatch < 405 then
                        if dispatch < 393 then
                            if dispatch < 387 then
                                if dispatch < 384 then
                                    if dispatch < 383 then
                                        v10 = 1
                                        dispatch = if not v6 then 386 else 383
                                    else
                                        dispatch = if not v7 then 385 else 384
                                    end
                                elseif dispatch < 385 then
                                    v11 = 16 * v6 + v7
                                    dispatch = if v11 then 387 else 385
                                elseif dispatch < 386 then
                                    v11 = v6
                                    dispatch = if v11 then 387 else 386
                                else
                                    v11 = 0
                                    dispatch = 387
                                end
                            elseif dispatch < 390 then
                                if dispatch < 388 then
                                    table.insert(v5, v10, v11)

                                    dispatch = 468
                                else
                                    dispatch = if dispatch < 389 then
                                        if not (48 <= v1[v13]) then 405 else 389
                                    else
                                        if not (v1[v13] <= 55) then 405 else 390
                                end
                            elseif dispatch < 391 then
                                v6 = v1[v13] - 48
                                v7 = nil
                                v8 = nil
                                v13 = v13 + 1
                                dispatch = if not v1[v13] then 398 else 391
                            else
                                dispatch = if dispatch < 392 then
                                    if not (48 <= v1[v13]) then 398 else 392
                                else
                                    if not (v1[v13] <= 55) then 398 else 393
                            end
                        elseif dispatch < 399 then
                            if dispatch < 396 then
                                if dispatch < 394 then
                                    v7 = v1[v13] - 48
                                    v13 = v13 + 1
                                    dispatch = if not v1[v13] then 397 else 394
                                else
                                    dispatch = if dispatch < 395 then
                                        if not (48 <= v1[v13]) then 397 else 395
                                    else
                                        if not (v1[v13] <= 55) then 397 else 396
                                end
                            else
                                if dispatch < 397 then
                                    v8 = v1[v13] - 48
                                else
                                    if dispatch < 398 then end

                                    v13 = v13 - 1
                                end

                                dispatch = 399
                            end
                        elseif dispatch < 402 then
                            if dispatch < 400 then
                                v11 = 1
                                dispatch = if not v7 then 403 else 400
                            elseif dispatch < 401 then
                                dispatch = if not v8 then 402 else 401
                            else
                                v12 = 64 * v6 + 8 * v7 + v8
                                dispatch = if v12 then 404 else 402
                            end
                        elseif dispatch < 403 then
                            v12 = 8 * v6 + v7
                            dispatch = if v12 then 404 else 403
                        elseif dispatch < 404 then
                            v12 = v6
                            dispatch = 404
                        else
                            table.insert(v5, v11, v12)

                            dispatch = 468
                        end
                    elseif dispatch < 416 then
                        if dispatch < 410 then
                            if dispatch < 407 then
                                dispatch = if dispatch < 406 then
                                    if v1[v13] ~= 69 then 407 else 406
                                else
                                    468
                            elseif dispatch < 408 then
                                dispatch = if v1[v13] ~= 81 then 417 else 408
                            elseif dispatch < 409 then
                                v6 = v13 + 1
                                dispatch = 409
                            else
                                v13 = table.find(v1, 92, v13 + 1)
                                dispatch = if not v13 then 412 else 410
                            end
                        elseif dispatch < 413 then
                            if dispatch < 411 then
                                dispatch = if v1[v13 + 1] == 69 then 412 else 411
                            elseif dispatch < 412 then
                                dispatch = 409
                            else
                                move = table.move
                                v8 = v1
                                v9 = v6
                                dispatch = if not v13 then 414 else 413
                            end
                        elseif dispatch < 414 then
                            v10 = v13 - 1
                            dispatch = if v10 then 415 else 414
                        elseif dispatch < 415 then
                            v10 = #v1
                            dispatch = 415
                        else
                            move(v8, v9, v10, #v20 + 1, v20)

                            dispatch = if not v13 then 469 else 416
                        end
                    elseif dispatch < 422 then
                        if not (dispatch < 419) then
                            dispatch = if dispatch < 420 then
                                if v1[v13 + 2] ~= 85 then 437 else 420
                            else
                                if dispatch < 421 then
                                    if v1[v13 + 3] ~= 43 then 437 else 421
                                else
                                    if not v2.unicode then 437 else 422
                        elseif dispatch < 417 then
                            v13 = v13 + 1
                            dispatch = 468
                        else
                            dispatch = if dispatch < 418 then
                                if v1[v13] ~= 78 then 439 else 418
                            else
                                if v1[v13 + 1] ~= 123 then 437 else 419
                        end
                    elseif not (dispatch < 425) then
                        dispatch = if dispatch < 426 then
                            if v1[v13] <= 57 then 430 else 426
                        else
                            if dispatch < 427 then
                                if not (65 <= v1[v13]) then 428 else 427
                            else
                                if v1[v13] <= 70 then 430 else 428
                    elseif dispatch < 423 then
                        v13 = v13 + 4
                        v6 = v13
                        dispatch = 423
                    else
                        dispatch = if dispatch < 424 then
                            if not v1[v13] then 431 else 424
                        else
                            if not (48 <= v1[v13]) then 426 else 425
                    end
                elseif dispatch < 452 then
                    if dispatch < 440 then
                        if dispatch < 433 then
                            if dispatch < 430 then
                                dispatch = if dispatch < 429 then
                                    if not (97 <= v1[v13]) then 431 else 429
                                else
                                    if not (v1[v13] <= 102) then 431 else 430
                            elseif dispatch < 431 then
                                v13 = v13 + 1
                                dispatch = 423
                            else
                                dispatch = if dispatch < 432 then
                                    if v1[v13] ~= 125 then 433 else 432
                                else
                                    if v13 ~= v6 then 434 else 433
                            end
                        elseif dispatch < 436 then
                            if dispatch < 434 then
                                return "malformed Unicode code point"
                            elseif dispatch < 435 then
                                s_7 = v1.s
                                v10 = utf8.offset(s_7, v13)
                                v14 = utf8.offset(s_7, v6)
                                v15 = v10
                                dispatch = if not v15 then 436 else 435
                            else
                                v15 = v10 - 1
                                dispatch = 436
                            end
                        elseif dispatch < 437 then
                            table.insert(v5, 1, (tonumber((string.sub(s_7, v14, v15)))))

                            dispatch = 468
                        elseif dispatch < 439 then
                            return "invalid escape sequence"
                        else
                            dispatch = if v1[v13] == 80 then 441 else 440
                        end
                    elseif dispatch < 446 then
                        if dispatch < 443 then
                            if dispatch < 441 then
                                dispatch = if v1[v13] ~= 112 then 442 else 441
                            elseif dispatch < 442 then
                                return "USE_UNICODE_DATA in regexp has always been disabled. Do not use the flag \\p"
                            else
                                dispatch = if v1[v13] ~= 111 then 458 else 443
                            end
                        elseif dispatch < 444 then
                            v13 = v13 + 1
                            dispatch = if v1[v13] == 123 then 445 else 444
                        elseif dispatch < 445 then
                            return "malformed octal code"
                        else
                            v13 = v13 + 1
                            v6 = v13
                            dispatch = 446
                        end
                    elseif dispatch < 449 then
                        dispatch = if dispatch < 447 then
                            if not v1[v13] then 450 else 447
                        else
                            if dispatch < 448 then
                                if not (48 <= v1[v13]) then 450 else 448
                            else
                                if not (v1[v13] <= 55) then 450 else 449
                    elseif dispatch < 450 then
                        v13 = v13 + 1
                        dispatch = 446
                    else
                        dispatch = if dispatch < 451 then
                            if v1[v13] ~= 125 then 452 else 451
                        else
                            if v13 ~= v6 then 453 else 452
                    end
                elseif dispatch < 464 then
                    if dispatch < 458 then
                        if dispatch < 455 then
                            if dispatch < 453 then
                                return "malformed octal code"
                            elseif dispatch < 454 then
                                s_8 = v1.s
                                v10 = utf8.offset(s_8, v13)
                                v14 = utf8.offset(s_8, v6)
                                v15 = v10
                                dispatch = if not v15 then 455 else 454
                            else
                                v15 = v10 - 1
                                dispatch = 455
                            end
                        elseif dispatch < 456 then
                            v7 = tonumber(string.sub(s_8, v14, v15), 8)
                            dispatch = if not (v7 > 65535) then 457 else 456
                        elseif dispatch < 457 then
                            return "character offset too large"
                        else
                            table.insert(v5, 1, v7)

                            dispatch = 468
                        end
                    elseif dispatch < 461 then
                        if dispatch < 459 then
                            v6 = u14[v1[v13]]
                            v9 = 1
                            dispatch = if type(v6) ~= "string" then 460 else 459
                        elseif dispatch < 460 then
                            v10 = {"class", v6, false}
                            dispatch = if v10 then 462 else 460
                        else
                            v10 = v6
                            dispatch = if v10 then 462 else 461
                        end
                    elseif dispatch < 462 then
                        v10 = v1[v13]
                        dispatch = 462
                    elseif dispatch < 463 then
                        table.insert(v5, v9, v10)

                        dispatch = 468
                    else
                        dispatch = if not v2.ignoreCase then 467 else 464
                    end
                elseif dispatch < 470 then
                    if dispatch < 467 then
                        if dispatch < 465 then
                            dispatch = if not (97 <= v1[v13]) then 467 else 465
                        elseif dispatch < 466 then
                            dispatch = if not (v1[v13] <= 122) then 467 else 466
                        else
                            table.insert(v5, 1, v1[v13] - 32)

                            dispatch = 468
                        end
                    elseif dispatch < 468 then
                        table.insert(v5, 1, v1[v13])

                        dispatch = 468
                    elseif dispatch < 469 then
                        v13 = v13 + 1
                        dispatch = 214
                    else
                        dispatch = if v1[v13 - 1] ~= v3 then 474 else 470
                    end
                elseif dispatch < 473 then
                    if dispatch < 471 then
                        dispatch = if v13 - 1 == v4 then 474 else 471
                    else
                        if not (dispatch < 472) then
                            return "POSIX named classes are only support within a character set"
                        end

                        dispatch = if v3 ~= 58 then 473 else 472
                    end
                elseif dispatch < 474 then
                    return "POSIX collating elements aren't supported"
                else
                    dispatch = if dispatch < 475 then
                        if v5[2] then 477 else 475
                    else
                        if v24 then 477 else 476
                end
            elseif dispatch < 522 then
                if dispatch < 499 then
                    if dispatch < 487 then
                        if dispatch < 481 then
                            if dispatch < 478 then
                                if dispatch < 477 then
                                    table.insert(v20, v5[1])
                                else
                                    table.insert(
                                        v20,
                                        {"charset", v24, v5}
                                    )
                                end

                                dispatch = 753
                            elseif dispatch < 479 then
                                dispatch = if v23 ~= 92 then 650 else 479
                            else
                                if not (dispatch < 480) then
                                    return "pattern may not end with a trailing backslash"
                                end

                                v13 = v13 + 1
                                v24 = v1[v13]
                                dispatch = if v24 then 481 else 480
                            end
                        elseif dispatch < 484 then
                            if dispatch < 482 then
                                dispatch = if not (v24 >= 48) then 511 else 482
                            elseif dispatch < 483 then
                                dispatch = if not (v24 <= 57) then 511 else 483
                            else
                                v3 = v13
                                dispatch = 484
                            end
                        else
                            dispatch = if dispatch < 485 then
                                if not v1[v13 + 1] then 488 else 485
                            else
                                if dispatch < 486 then
                                    if not (48 <= v1[v13 + 1]) then 488 else 486
                                else
                                    if not (v1[v13 + 1] <= 57) then 488 else 487
                        end
                    elseif dispatch < 493 then
                        if dispatch < 490 then
                            if dispatch < 488 then
                                v13 = v13 + 1
                                dispatch = 484
                            elseif dispatch < 489 then
                                s_9 = v1.s
                                v7 = v13 + 1
                                v7 = utf8.offset(s_9, v7)
                                v10 = utf8.offset(s_9, v3)
                                v11 = v7
                                dispatch = if not v11 then 490 else 489
                            else
                                v11 = v7 - 1
                                dispatch = 490
                            end
                        elseif dispatch < 491 then
                            v4 = tonumber((string.sub(s_9, v10, v11)))
                            dispatch = if not (v19 < v4) then 510 else 491
                        elseif dispatch < 492 then
                            dispatch = if v13 == v3 then 510 else 492
                        else
                            v13 = v3
                            v5 = nil
                            v6 = nil
                            v7 = nil
                            dispatch = if not (v1[v13] <= 55) then 502 else 493
                        end
                    elseif dispatch < 496 then
                        if dispatch < 494 then
                            v5 = v1[v13] - 48
                            v13 = v13 + 1
                            dispatch = if not v1[v13] then 501 else 494
                        else
                            dispatch = if dispatch < 495 then
                                if not (48 <= v1[v13]) then 501 else 495
                            else
                                if not (v1[v13] <= 55) then 501 else 496
                        end
                    elseif dispatch < 497 then
                        v6 = v1[v13] - 48
                        v13 = v13 + 1
                        dispatch = if not v1[v13] then 500 else 497
                    else
                        dispatch = if dispatch < 498 then
                            if not (48 <= v1[v13]) then 500 else 498
                        else
                            if not (v1[v13] <= 55) then 500 else 499
                    end
                elseif dispatch < 510 then
                    if dispatch < 504 then
                        if dispatch < 501 then
                            if dispatch < 500 then
                                v7 = v1[v13] - 48
                            else
                                v13 = v13 - 1
                            end

                            dispatch = 502
                        elseif dispatch < 502 then
                            v13 = v13 - 1
                            dispatch = 502
                        else
                            dispatch = if dispatch < 503 then
                                if not v5 then 508 else 503
                            else
                                if not v6 then 507 else 504
                        end
                    elseif dispatch < 507 then
                        if dispatch < 505 then
                            dispatch = if not v7 then 506 else 505
                        elseif dispatch < 506 then
                            v10 = 64 * v5 + 8 * v6 + v7
                            dispatch = if v10 then 509 else 506
                        else
                            v10 = 8 * v5 + v6
                            dispatch = if v10 then 509 else 507
                        end
                    elseif dispatch < 508 then
                        v10 = v5
                        dispatch = if v10 then 509 else 508
                    elseif dispatch < 509 then
                        v10 = v1[v3]
                        dispatch = 509
                    else
                        table.insert(v20, v10)

                        dispatch = 753
                    end
                elseif dispatch < 516 then
                    if dispatch < 513 then
                        if dispatch < 511 then
                            table.insert(
                                v20,
                                {"backref", v4}
                            )

                            dispatch = 753
                        else
                            dispatch = if dispatch < 512 then if v24 ~= 69 then 513 else 512 else 753
                        end
                    elseif dispatch < 514 then
                        dispatch = if v24 ~= 81 then 523 else 514
                    elseif dispatch < 515 then
                        v3 = v13 + 1
                        dispatch = 515
                    else
                        v13 = table.find(v1, 92, v13 + 1)
                        dispatch = if not v13 then 518 else 516
                    end
                elseif dispatch < 519 then
                    if dispatch < 517 then
                        dispatch = if v1[v13 + 1] == 69 then 518 else 517
                    elseif dispatch < 518 then
                        dispatch = 515
                    else
                        move_2 = table.move
                        v5 = v1
                        v6 = v3
                        dispatch = if not v13 then 520 else 519
                    end
                elseif dispatch < 520 then
                    v7 = v13 - 1
                    dispatch = if v7 then 521 else 520
                elseif dispatch < 521 then
                    v7 = #v1
                    dispatch = 521
                else
                    move_2(v5, v6, v7, #v20 + 1, v20)

                    dispatch = if not v13 then 755 else 522
                end
            elseif dispatch < 545 then
                if dispatch < 533 then
                    if dispatch < 527 then
                        if not (dispatch < 524) then
                            dispatch = if dispatch < 525 then
                                if v1[v13 + 1] ~= 123 then 543 else 525
                            else
                                if dispatch < 526 then
                                    if v1[v13 + 2] ~= 85 then 543 else 526
                                else
                                    if v1[v13 + 3] ~= 43 then 543 else 527
                        elseif dispatch < 523 then
                            v13 = v13 + 1
                            dispatch = 753
                        else
                            dispatch = if v24 ~= 78 then 544 else 524
                        end
                    elseif not (dispatch < 530) then
                        dispatch = if dispatch < 531 then
                            if not (48 <= v1[v13]) then 532 else 531
                        else
                            if dispatch < 532 then
                                if v1[v13] <= 57 then 536 else 532
                            else
                                if not (65 <= v1[v13]) then 534 else 533
                    elseif dispatch < 528 then
                        dispatch = if not v2.unicode then 543 else 528
                    elseif dispatch < 529 then
                        v13 = v13 + 4
                        v3 = v13
                        dispatch = 529
                    else
                        dispatch = if not v1[v13] then 537 else 530
                    end
                elseif dispatch < 539 then
                    if dispatch < 536 then
                        dispatch = if dispatch < 534 then
                            if v1[v13] <= 70 then 536 else 534
                        else
                            if dispatch < 535 then
                                if not (97 <= v1[v13]) then 537 else 535
                            else
                                if not (v1[v13] <= 102) then 537 else 536
                    elseif dispatch < 537 then
                        v13 = v13 + 1
                        dispatch = 529
                    else
                        dispatch = if dispatch < 538 then
                            if v1[v13] ~= 125 then 539 else 538
                        else
                            if v13 ~= v3 then 540 else 539
                    end
                elseif dispatch < 542 then
                    if dispatch < 540 then
                        return "malformed Unicode code point"
                    elseif dispatch < 541 then
                        s_10 = v1.s
                        v7 = utf8.offset(s_10, v13)
                        v10 = utf8.offset(s_10, v3)
                        v11 = v7
                        dispatch = if not v11 then 542 else 541
                    else
                        v11 = v7 - 1
                        dispatch = 542
                    end
                elseif dispatch < 543 then
                    table.insert(v20, (tonumber((string.sub(s_10, v10, v11)))))

                    dispatch = 753
                elseif dispatch < 544 then
                    table.insert(v20, u14[78])

                    dispatch = 753
                else
                    dispatch = if v24 == 80 then 546 else 545
                end
            elseif dispatch < 557 then
                if dispatch < 551 then
                    if dispatch < 548 then
                        if dispatch < 546 then
                            dispatch = if v24 ~= 112 then 547 else 546
                        elseif dispatch < 547 then
                            return "USE_UNICODE_DATA in regexp has always been disabled. Do not use the flag \\p"
                        else
                            dispatch = if v24 ~= 103 then 575 else 548
                        end
                    else
                        dispatch = if dispatch < 549 then
                            if v1[v13 + 1] == 123 then 551 else 549
                        else
                            if dispatch < 550 then
                                if not (48 <= v1[v13 + 1]) then 575 else 550
                            else
                                if not (v1[v13 + 1] <= 57) then 575 else 551
                    end
                elseif dispatch < 554 then
                    if dispatch < 552 then
                        v3 = false
                        v13 = v13 + 1
                        dispatch = if v1[v13] ~= 123 then 553 else 552
                    elseif dispatch < 553 then
                        v13 = v13 + 1
                        v3 = true
                        dispatch = 556
                    else
                        dispatch = if v1[v13] < 48 then 555 else 554
                    end
                elseif dispatch < 555 then
                    dispatch = if not (57 < v1[v13]) then 556 else 555
                elseif dispatch < 556 then
                    return "malformed reference code"
                else
                    v4 = v13
                    dispatch = 557
                end
            elseif dispatch < 563 then
                dispatch = if dispatch < 560 then
                    if dispatch < 558 then
                        if not v1[v13] then 565 else 558
                    else
                        if dispatch < 559 then
                            if not (48 <= v1[v13]) then 560 else 559
                        else
                            if v1[v13] <= 57 then 564 else 560
                else
                    if dispatch < 561 then
                        if not (65 <= v1[v13]) then 562 else 561
                    else
                        if dispatch < 562 then
                            if v1[v13] <= 70 then 564 else 562
                        else
                            if not (97 <= v1[v13]) then 565 else 563
            elseif dispatch < 566 then
                if dispatch < 564 then
                    dispatch = if not (v1[v13] <= 102) then 565 else 564
                elseif dispatch < 565 then
                    v13 = v13 + 1
                    dispatch = 557
                else
                    dispatch = if not v3 then 568 else 566
                end
            elseif dispatch < 567 then
                dispatch = if v1[v13] == 125 then 568 else 567
            elseif dispatch < 568 then
                return "malformed reference code"
            else
                s_11 = v1.s
                dispatch = if not v3 then 570 else 569
            end
        elseif dispatch < 662 then
            if dispatch < 615 then
                if dispatch < 592 then
                    if dispatch < 580 then
                        if dispatch < 574 then
                            if dispatch < 571 then
                                v9 = if dispatch < 570 then 0 else 1
                                dispatch = 571
                            elseif dispatch < 572 then
                                v8 = v13 + v9
                                v8 = utf8.offset(s_11, v8)
                                v11 = utf8.offset(s_11, v4)
                                v12 = v8
                                dispatch = if not v12 then 573 else 572
                            elseif dispatch < 573 then
                                v12 = v8 - 1
                                dispatch = 573
                            else
                                table.insert(
                                    v20,
                                    {"backref", (tonumber((string.sub(s_11, v11, v12))))}
                                )

                                dispatch = if v3 then 753 else 574
                            end
                        elseif dispatch < 577 then
                            if dispatch < 575 then
                                v13 = v13 - 1
                                dispatch = 753
                            elseif dispatch < 576 then
                                dispatch = if v24 ~= 111 then 591 else 576
                            else
                                v13 = v13 + 1
                                dispatch = if v1[v13 + 1] == 123 then 578 else 577
                            end
                        elseif dispatch < 578 then
                            return "malformed octal code"
                        elseif dispatch < 579 then
                            v13 = v13 + 1
                            v3 = v13
                            dispatch = 579
                        else
                            dispatch = if not v1[v13] then 583 else 580
                        end
                    elseif dispatch < 586 then
                        if dispatch < 583 then
                            if dispatch < 581 then
                                dispatch = if not (48 <= v1[v13]) then 583 else 581
                            elseif dispatch < 582 then
                                dispatch = if not (v1[v13] <= 55) then 583 else 582
                            else
                                v13 = v13 + 1
                                dispatch = 579
                            end
                        elseif dispatch < 584 then
                            dispatch = if v1[v13] ~= 125 then 585 else 584
                        else
                            if not (dispatch < 585) then
                                return "malformed octal code"
                            end

                            dispatch = if v13 ~= v3 then 586 else 585
                        end
                    elseif dispatch < 589 then
                        if dispatch < 587 then
                            s_12 = v1.s
                            v7 = utf8.offset(s_12, v13)
                            v10 = utf8.offset(s_12, v3)
                            v11 = v7
                            dispatch = if not v11 then 588 else 587
                        elseif dispatch < 588 then
                            v11 = v7 - 1
                            dispatch = 588
                        else
                            v4 = tonumber(string.sub(s_12, v10, v11), 8)
                            dispatch = if not (v4 > 65535) then 590 else 589
                        end
                    elseif dispatch < 590 then
                        return "character offset too large"
                    elseif dispatch < 591 then
                        table.insert(v20, v4)

                        dispatch = 753
                    else
                        dispatch = if v24 ~= 120 then 647 else 592
                    end
                elseif dispatch < 603 then
                    if dispatch < 597 then
                        if not (dispatch < 594) then
                            dispatch = if dispatch < 595 then
                                if not v1[v13] then 602 else 595
                            else
                                if dispatch < 596 then
                                    if not (48 <= v1[v13]) then 597 else 596
                                else
                                    if v1[v13] <= 57 then 601 else 597
                        elseif dispatch < 593 then
                            v3 = nil
                            v4 = nil
                            v13 = v13 + 1
                            dispatch = if v1[v13] ~= 123 then 610 else 593
                        else
                            v13 = v13 + 1
                            v5 = v13
                            dispatch = 594
                        end
                    elseif dispatch < 600 then
                        dispatch = if dispatch < 598 then
                            if not (65 <= v1[v13]) then 599 else 598
                        else
                            if dispatch < 599 then
                                if v1[v13] <= 70 then 601 else 599
                            else
                                if not (97 <= v1[v13]) then 602 else 600
                    elseif dispatch < 601 then
                        dispatch = if not (v1[v13] <= 102) then 602 else 601
                    elseif dispatch < 602 then
                        v13 = v13 + 1
                        dispatch = 594
                    else
                        dispatch = if v1[v13] ~= 125 then 604 else 603
                    end
                elseif dispatch < 609 then
                    if dispatch < 606 then
                        if dispatch < 604 then
                            dispatch = if v13 ~= v5 then 605 else 604
                        elseif dispatch < 605 then
                            return "malformed hexadecimal code"
                        else
                            dispatch = if not (4 < v13 - v5) then 607 else 606
                        end
                    elseif dispatch < 607 then
                        return "character offset too large"
                    elseif dispatch < 608 then
                        s_13 = v1.s
                        v11 = utf8.offset(s_13, v13)
                        v15 = utf8.offset(s_13, v5)
                        v16 = v11
                        dispatch = if not v16 then 609 else 608
                    else
                        v16 = v11 - 1
                        dispatch = 609
                    end
                elseif not (dispatch < 612) then
                    dispatch = if dispatch < 613 then
                        if v1[v13] <= 57 then 617 else 613
                    else
                        if dispatch < 614 then
                            if not (65 <= v1[v13]) then 615 else 614
                        else
                            if v1[v13] <= 70 then 617 else 615
                elseif dispatch < 610 then
                    table.insert(v20, (tonumber(string.sub(s_13, v15, v16), 16)))

                    dispatch = 753
                else
                    dispatch = if dispatch < 611 then
                        if not v1[v13] then 640 else 611
                    else
                        if not (48 <= v1[v13]) then 613 else 612
                end
            elseif dispatch < 638 then
                if dispatch < 626 then
                    if dispatch < 620 then
                        if dispatch < 617 then
                            dispatch = if dispatch < 616 then
                                if not (97 <= v1[v13]) then 640 else 616
                            else
                                if not (v1[v13] <= 102) then 640 else 617
                        elseif dispatch < 618 then
                            v5 = v1[v13]
                            dispatch = if not (65 <= v1[v13]) then 620 else 618
                        elseif dispatch < 619 then
                            dispatch = if not (v1[v13] <= 90) then 620 else 619
                        else
                            v6 = 55
                            dispatch = 624
                        end
                    elseif dispatch < 623 then
                        if dispatch < 621 then
                            dispatch = if not (97 <= v1[v13]) then 623 else 621
                        elseif dispatch < 622 then
                            dispatch = if not (v1[v13] <= 122) then 623 else 622
                        else
                            v6 = 87
                            dispatch = 624
                        end
                    elseif dispatch < 624 then
                        v6 = 48
                        dispatch = 624
                    elseif dispatch < 625 then
                        v3 = v5 - v6
                        v13 = v13 + 1
                        dispatch = if not v1[v13] then 639 else 625
                    else
                        dispatch = if not (48 <= v1[v13]) then 627 else 626
                    end
                elseif dispatch < 632 then
                    if dispatch < 629 then
                        dispatch = if dispatch < 627 then
                            if v1[v13] <= 57 then 631 else 627
                        else
                            if dispatch < 628 then
                                if not (65 <= v1[v13]) then 629 else 628
                            else
                                if v1[v13] <= 70 then 631 else 629
                    elseif dispatch < 630 then
                        dispatch = if not (97 <= v1[v13]) then 639 else 630
                    elseif dispatch < 631 then
                        dispatch = if not (v1[v13] <= 102) then 639 else 631
                    else
                        v5 = v1[v13]
                        dispatch = if not (65 <= v1[v13]) then 634 else 632
                    end
                elseif dispatch < 635 then
                    if dispatch < 633 then
                        dispatch = if not (v1[v13] <= 90) then 634 else 633
                    elseif dispatch < 634 then
                        v6 = 55
                        dispatch = 638
                    else
                        dispatch = if not (97 <= v1[v13]) then 637 else 635
                    end
                elseif dispatch < 636 then
                    dispatch = if not (v1[v13] <= 122) then 637 else 636
                else
                    v6 = if dispatch < 637 then 87 else 48
                    dispatch = 638
                end
            elseif dispatch < 650 then
                if dispatch < 644 then
                    if dispatch < 641 then
                        if dispatch < 639 then
                            v4 = v5 - v6
                        else
                            if dispatch < 640 then end

                            v13 = v13 - 1
                        end

                        dispatch = 641
                    elseif dispatch < 642 then
                        dispatch = if not v3 then 645 else 642
                    elseif dispatch < 643 then
                        dispatch = if not v4 then 644 else 643
                    else
                        v7 = 16 * v3 + v4
                        dispatch = if v7 then 646 else 644
                    end
                elseif dispatch < 647 then
                    if dispatch < 645 then
                        v7 = v3
                        dispatch = if v7 then 646 else 645
                    elseif dispatch < 646 then
                        v7 = 0
                        dispatch = 646
                    else
                        table.insert(v20, v7)

                        dispatch = 753
                    end
                elseif dispatch < 648 then
                    v3 = u63[v24]
                    dispatch = if v3 then 649 else 648
                elseif dispatch < 649 then
                    v3 = u14[v24]
                    dispatch = 649
                else
                    table.insert(v20, v3 or v24)

                    dispatch = 753
                end
            elseif dispatch < 656 then
                if dispatch < 653 then
                    dispatch = if dispatch < 651 then
                        if v23 == 42 then 654 else 651
                    else
                        if dispatch < 652 then
                            if v23 == 43 then 654 else 652
                        else
                            if v23 == 63 then 654 else 653
                elseif dispatch < 654 then
                    dispatch = if v23 ~= 123 then 716 else 654
                elseif dispatch < 655 then
                    v24 = nil
                    v3 = nil
                    dispatch = if v23 ~= 123 then 681 else 655
                else
                    v4 = v13 + 1
                    v5 = nil
                    dispatch = 656
                end
            else
                dispatch = if not (dispatch < 659) then
                    if dispatch < 660 then
                        if v1[v13 + 1] ~= 44 then 665 else 660
                    else
                        if dispatch < 661 then
                            if v5 then 665 else 661
                        else
                            if v13 + 1 == v4 then 665 else 662
                else
                    if dispatch < 657 then
                        if not v1[v13 + 1] then 665 else 657
                    else
                        if dispatch < 658 then
                            if not (48 <= v1[v13 + 1]) then 659 else 658
                        else
                            if v1[v13 + 1] <= 57 then 662 else 659
            end
        elseif dispatch < 710 then
            if dispatch < 686 then
                if dispatch < 673 then
                    if dispatch < 667 then
                        if dispatch < 664 then
                            if dispatch < 663 then
                                v13 = v13 + 1
                                dispatch = if v1[v13] ~= 44 then 664 else 663
                            else
                                v5 = v13
                                dispatch = 664
                            end
                        elseif dispatch < 665 then
                            dispatch = 656
                        elseif dispatch < 666 then
                            dispatch = if v1[v13 + 1] ~= 125 then 680 else 666
                        else
                            v13 = v13 + 1
                            dispatch = if v5 then 670 else 667
                        end
                    elseif dispatch < 670 then
                        if dispatch < 668 then
                            s_14 = v1.s
                            v9 = utf8.offset(s_14, v13)
                            v12 = utf8.offset(s_14, v4)
                            v14 = v9
                            dispatch = if not v14 then 669 else 668
                        elseif dispatch < 669 then
                            v14 = v9 - 1
                            dispatch = 669
                        else
                            v24 = tonumber((string.sub(s_14, v12, v14)))
                            v3 = v24
                            dispatch = 688
                        end
                    elseif dispatch < 671 then
                        s_15 = v1.s
                        v9 = utf8.offset(s_15, v5)
                        v12 = utf8.offset(s_15, v4)
                        v14 = v9
                        dispatch = if not v14 then 672 else 671
                    elseif dispatch < 672 then
                        v14 = v9 - 1
                        dispatch = 672
                    else
                        v24 = tonumber((string.sub(s_15, v12, v14)))
                        dispatch = if v5 + 1 ~= v13 then 674 else 673
                    end
                elseif dispatch < 680 then
                    if dispatch < 676 then
                        if dispatch < 674 then
                            v6 = (1 / 0)
                            dispatch = 677
                        elseif dispatch < 675 then
                            s_16 = v1.s
                            v9 = v5 + 1
                            v10 = utf8.offset(s_16, v13)
                            v14 = utf8.offset(s_16, v9)
                            v15 = v10
                            dispatch = if not v15 then 676 else 675
                        else
                            v15 = v10 - 1
                            dispatch = 676
                        end
                    elseif dispatch < 677 then
                        v6 = tonumber((string.sub(s_16, v14, v15)))
                        dispatch = 677
                    else
                        if not (dispatch < 678) then
                            return "numbers out of order in {} quantifier"
                        end

                        v3 = v6
                        dispatch = if not (v3 < v24) then 688 else 678
                    end
                elseif dispatch < 683 then
                    if dispatch < 681 then
                        table.move(v1, v4 - 1, v13, #v20 + 1, v20)

                        dispatch = 688
                    elseif dispatch < 682 then
                        dispatch = if v23 ~= 43 then 683 else 682
                    else
                        v4 = 1
                        dispatch = 684
                    end
                elseif dispatch < 684 then
                    v4 = 0
                    dispatch = 684
                elseif dispatch < 685 then
                    v24 = v4
                    dispatch = if v23 ~= 63 then 686 else 685
                else
                    v4 = 1
                    dispatch = 687
                end
            elseif dispatch < 698 then
                if dispatch < 692 then
                    if dispatch < 689 then
                        if dispatch < 687 then
                            v4 = (1 / 0)
                            dispatch = 687
                        elseif dispatch < 688 then
                            v3 = v4
                            dispatch = 688
                        else
                            dispatch = if not v24 then 753 else 689
                        end
                    elseif dispatch < 690 then
                        dispatch = if not v2.ungreedy then 691 else 690
                    else
                        v4 = if dispatch < 691 then "lazy" else "greedy"
                        dispatch = 692
                    end
                elseif dispatch < 695 then
                    if dispatch < 693 then
                        dispatch = if v1[v13 + 1] == 43 then 694 else 693
                    elseif dispatch < 694 then
                        dispatch = if v1[v13 + 1] ~= 63 then 700 else 694
                    else
                        v13 = v13 + 1
                        dispatch = if v1[v13] ~= 43 then 696 else 695
                    end
                elseif dispatch < 696 then
                    v5 = "possessive"
                    dispatch = 699
                elseif dispatch < 697 then
                    dispatch = if not v2.ungreedy then 698 else 697
                else
                    v5 = "greedy"
                    dispatch = 699
                end
            elseif dispatch < 704 then
                if not (dispatch < 701) then
                    dispatch = if dispatch < 702 then
                        if type(v6) ~= "table" then 705 else 702
                    else
                        if dispatch < 703 then
                            if v6[1] == "quantifier" then 707 else 703
                        else
                            if v6[1] == 40 then 707 else 704
                elseif dispatch < 699 then
                    v5 = "lazy"
                    dispatch = 699
                elseif dispatch < 700 then
                    v4 = v5
                    dispatch = 700
                else
                    v5 = #v20
                    v6 = v20[v5]
                    dispatch = if not v6 then 707 else 701
                end
            elseif dispatch < 707 then
                dispatch = if dispatch < 705 then
                    if u63[v6[1]] then 707 else 705
                else
                    if dispatch < 706 then
                        if v6 == u168 then 707 else 706
                    else
                        if type(v6) ~= "string" then 708 else 707
            elseif dispatch < 708 then
                return "quantifier doesn't follow a repeatable pattern"
            elseif dispatch < 709 then
                dispatch = if v3 ~= 0 then 710 else 709
            else
                table.remove(v20)

                dispatch = 753
            end
        elseif dispatch < 734 then
            if dispatch < 721 then
                if dispatch < 715 then
                    if dispatch < 712 then
                        dispatch = if dispatch < 711 then
                            if v24 ~= 1 then 712 else 711
                        else
                            if v3 == 1 then 753 else 712
                    elseif dispatch < 713 then
                        dispatch = if type(v6) ~= "table" then 715 else 713
                    elseif dispatch < 714 then
                        dispatch = if v6[1] ~= 41 then 715 else 714
                    else
                        v5 = v6[3]
                        dispatch = 715
                    end
                elseif dispatch < 718 then
                    if dispatch < 716 then
                        v20[v5] = {"quantifier", v24, v3, v4, v20[v5]}
                        dispatch = 753
                    elseif dispatch < 717 then
                        dispatch = if v23 ~= 124 then 731 else 717
                    else
                        table.insert(v20, u168)

                        v24 = #v20
                        dispatch = 718
                    end
                elseif dispatch < 719 then
                    v24 = v24 - 1
                    v3 = v20[v24]
                    dispatch = if type(v20[v24]) == "table" then 720 else 719
                else
                    v4 = not (dispatch < 720)
                    dispatch = 721
                end
            elseif dispatch < 727 then
                if not (dispatch < 724) then
                    dispatch = if dispatch < 725 then
                        if not v4 then 728 else 725
                    else
                        if dispatch < 726 then
                            if v3[1] ~= 40 then 728 else 726
                        else
                            if v3[4] ~= 124 then 753 else 727
                elseif dispatch < 722 then
                    dispatch = if not v4 then 724 else 722
                elseif dispatch < 723 then
                    dispatch = if v3[1] ~= 41 then 724 else 723
                else
                    v24 = v20[v24][3]
                    dispatch = 728
                end
            elseif not (dispatch < 731) then
                dispatch = if dispatch < 732 then
                    if v23 == 36 then 733 else 732
                else
                    if dispatch < 733 then
                        if v23 ~= 94 then 737 else 733
                    else
                        if v23 ~= 94 then 735 else 734
            elseif dispatch < 728 then
                v19 = v3[5]
                dispatch = 753
            else
                dispatch = if dispatch < 729 then if not v3 then 753 else 729 else 718
            end
        elseif dispatch < 746 then
            if dispatch < 740 then
                if not (dispatch < 737) then
                    dispatch = if dispatch < 738 then
                        if not v2.ignoreCase then 741 else 738
                    else
                        if dispatch < 739 then
                            if not (v23 >= 97) then 741 else 739
                        else
                            if not (v23 <= 122) then 741 else 740
                elseif dispatch < 735 then
                    v4 = u166
                    dispatch = if v4 then 736 else 735
                elseif dispatch < 736 then
                    v4 = u162
                    dispatch = 736
                else
                    table.insert(v20, v4)

                    dispatch = 753
                end
            elseif not (dispatch < 743) then
                dispatch = if dispatch < 744 then
                    if v23 <= 13 then 746 else 744
                else
                    if dispatch < 745 then
                        if v23 == 32 then 746 else 745
                    else
                        if v23 ~= 35 then 752 else 746
            elseif dispatch < 741 then
                table.insert(v20, v23 - 32)

                dispatch = 753
            else
                dispatch = if dispatch < 742 then
                    if not v2.extended then 752 else 742
                else
                    if not (v23 >= 9) then 744 else 743
            end
        elseif not (dispatch < 753) then
            if not (dispatch < 764) then
                if dispatch < 773 then
                    return "unterminated parenthetical"
                end

                if dispatch < 786 then
                    return "reference to a non-existent or invalid subpattern"
                end

                v20.group_n = v23

                return v20, v21, v22
            end

            if dispatch < 754 then
                v13 = v13 + 1
                dispatch = 754
            elseif dispatch < 755 then
                dispatch = 3
            else
                v23 = 0
                local dispatchExit2 = nil

                for i, i2 in ipairs(v20) do
                    local dispatch3 = 756

                    while true do
                        if dispatch3 < 768 then
                            if dispatch3 < 761 then
                                dispatch3 = if dispatch3 < 758 then
                                    if dispatch3 < 757 then
                                        if type(i2) ~= "table" then 767 else 757
                                    else
                                        if i2[1] == 40 then 761 else 758
                                else
                                    if dispatch3 < 759 then
                                        if i2[1] ~= "quantifier" then 767 else 759
                                    else
                                        if dispatch3 < 760 then
                                            if type(i2[5]) ~= "table" then 767 else 760
                                        else
                                            if i2[5][1] ~= 40 then 767 else 761
                            elseif dispatch3 < 765 then
                                if dispatch3 < 762 then
                                    dispatch3 = if i2[1] ~= "quantifier" then 763 else 762
                                elseif dispatch3 < 763 then
                                    i2 = i2[5]
                                    dispatch3 = 763
                                else
                                    if not i2[3] then
                                        return "unterminated parenthetical"
                                    end

                                    dispatch3 = 765
                                end
                            elseif dispatch3 < 766 then
                                if not i2[2] then
                                    break
                                else
                                    dispatch3 = 766
                                end
                            elseif dispatch3 < 767 then
                                v23 = math.max(v23, i2[2])
                                break
                            elseif type(i2) ~= "table" then
                                break
                            else
                                dispatch3 = 768
                            end
                        elseif dispatch3 < 774 then
                            if dispatch3 < 770 then
                                if dispatch3 < 769 then
                                    dispatch3 = if i2[1] == "backref" then 770 else 769
                                elseif i2[1] ~= "recurmatch" then
                                    break
                                else
                                    dispatch3 = 770
                                end
                            elseif dispatch3 < 771 then
                                dispatch3 = if v21[i2[2]] then 774 else 771
                            elseif not (dispatch3 < 772) then
                                if v19 < i2[2] then
                                    return "reference to a non-existent or invalid subpattern"
                                end

                                dispatch3 = 774
                            elseif type(i2[2]) ~= "number" then
                                return "reference to a non-existent or invalid subpattern"
                            else
                                dispatch3 = 772
                            end
                        elseif dispatch3 < 782 then
                            if dispatch3 < 775 then
                                dispatch3 = if i2[1] ~= "recurmatch" then 783 else 775
                            elseif dispatch3 < 776 then
                                dispatch3 = if i2[2] == 0 then 783 else 776
                            else
                                local dispatchExit3 = nil

                                for i3, j in ipairs(v20) do
                                    local dispatch4 = 777

                                    while true do
                                        if not (dispatch4 < 779) then
                                            if not (dispatch4 < 780) then
                                                i2[3] = i3
                                                dispatchExit3 = 785
                                                break
                                            end

                                            if j[2] ~= i2[2] then
                                                break
                                            else
                                                dispatch4 = 780
                                            end
                                        elseif dispatch4 < 778 then
                                            if type(j) ~= "table" then
                                                break
                                            else
                                                dispatch4 = 778
                                            end
                                        elseif j[1] ~= 40 then
                                            break
                                        else
                                            dispatch4 = 779
                                        end
                                    end

                                    if dispatchExit3 then
                                        break
                                    end
                                end

                                if dispatchExit3 == 785 then
                                    break
                                else
                                    dispatch3 = 782
                                end
                            end
                        elseif dispatch3 < 783 then
                            break
                        else
                            if not (dispatch3 < 784) then
                                i2[2] = v21[i2[2]]
                                break
                            end

                            if type(i2[2]) ~= "string" then
                                break
                            else
                                dispatch3 = 784
                            end
                        end
                    end

                    if dispatchExit2 then
                        break
                    end
                end

                dispatch = 786
            end
        elseif dispatch < 749 then
            if dispatch < 747 then
                dispatch = if v23 ~= 35 then 753 else 747
            elseif dispatch < 748 then
                v13 = v13 + 1
                dispatch = if not v1[v13] then 753 else 748
            else
                dispatch = if v1[v13] == 10 then 753 else 749
            end
        elseif dispatch < 750 then
            dispatch = if v1[v13] == 13 then 753 else 750
        elseif dispatch < 752 then
            dispatch = 747
        else
            table.insert(v20, v23)

            dispatch = 753
        end
    end
end

if not tonumber(256) then
    error(string.format("expected number for options.cacheSize, got %s", "number"), 2)
end

local u230 = tonumber(256)
local u248 = nil
local u252 = nil

if u230 then
    if u230 < 0 or u230 ~= u230 then
        error("cache size cannot be a negative number or a NaN", 2)
    elseif u230 == (1 / 0) then
        u248 = {nil}
        u252 = {nil}
    elseif not (u230 >= 4294967296) then
        u248 = table.create(256)
        u252 = table.create(256)
    else
        error("cache size too large", 2)
    end
end

if u230 then
    function u5.pruge() -- Line: 1916; upvalues: u252 (ref), u248 (ref)
        table.clear(u252)
        table.clear(u248)
    end
end

local function new_re(a1, a2, a3, a4)
    -- Line: 1922
    -- upvalues: u230 (val), u248 (ref), u252 (ref), tokenize_ptn (val), u4 (val), u6 (ref), re_tostr (val), u8 (ref)
    local v1, v2, v3, v4, v5, v6
    local v7 = u230 and string.format("%s|%s", a1.s, a3)
    local v8 = u230 and u248[table.find(u252, v7)]

    if not v8 then
        v6, v1, v2 = tokenize_ptn(a1, a2)
        v3 = v6

        if type(v3) == "string" then
            error(v3, 2)
        end

        if u230 and v3[1] then
            table.insert(u252, 1, v7)

            table.insert(
                u248,
                1,
                {v3, v1, v2}
            )

            if u230 ~= (1 / 0) then
                table.remove(u252, u230 + 1)
                table.remove(u248, u230 + 1)
            end
        end
    else
        v6, v1, v2 = table.unpack(v8, 1, 3)
        v3 = v6
        v4 = v1
        v5 = v2
    end

    v6 = newproxy(true)
    u4[v6] = {
        name = "RegEx",
        flags = a2,
        flag_repr = a3,
        pattern_repr = a4,
        token = v3,
        group_id = v4,
        verb_flags = v5,
    }
    v1 = getmetatable(v6)
    local v9 = u6
    v1.__index = setmetatable(a2, v9)
    v1.__tostring = re_tostr
    v1.__metatable = u8

    return v6
end

local function escape_fslash(a1) -- Line: 1953
    return (if #a1 % 2 ~= 0 then "" else "\\") .. a1 .. "."
end

local function sort_flag_chr(a1, a2) -- Line: 1957
    return (a1:lower()) < a2:lower()
end

function u5.new(...)
    -- Line: 1961
    -- upvalues: u12 (val), sort_flag_chr (val), new_re (val), to_str_arr (val), escape_fslash (val)
    if select("#", ...) == 0 then
        error("missing argument #1 (string expected)", 2)
    end

    local v1, v2 = ...

    if type(v1) == "number" then
        v1 = v1 .. ""
    elseif type(v1) ~= "string" then
        error(string.format("invalid argument #1 (string expected, got %s)", (typeof(v1))), 2)
    end

    if type(v2) ~= "string" and type(v2) ~= "number" and v2 ~= nil then
        error(string.format("invalid argument #2 (string expected, got %s)", (typeof(v2))), 2)
    end

    local v3 = {
        anchored = false,
        caseless = false,
        multiline = false,
        dotall = false,
        unicode = false,
        ungreedy = false,
        extended = false,
    }
    local v4 = {}

    for i in string.gmatch(v2 or "", utf8.charpattern) do
        if v3[u12[i]] ~= false then
            error("invalid regular expression flag " .. i, 3)
        end

        v3[u12[i]] = true
        table.insert(v4, i)
    end

    table.sort(v4, sort_flag_chr)

    v4 = table.concat(v4)

    return (new_re(to_str_arr(v1), v3, v4, string.format("/%s/", v1:gsub("(\\*)/", escape_fslash))))
end

function u5.fromstring(...) -- Line: 1991; upvalues: to_str_arr (val), u12 (val), sort_flag_chr (val), new_re (val)
    local v1, v2

    if select("#", ...) == 0 then
        error("missing argument #1 (string expected)", 2)
    end

    local v3 = ...

    if type(v3) == "number" then
        v3 = v3 .. ""
    elseif type(v3) ~= "string" then
        error(string.format("invalid argument #1 (string expected, got %s)", typeof(v3), 2))
    end

    local v4 = to_str_arr(v3)
    local v5 = v4[1]

    if not v5 then
        error("empty regex", 2)
    elseif v5 == 92 then
        error("delimiter must not be alphanumeric or a backslash", 2)
    elseif not (v5 >= 48) then
        if not (v5 >= 65) then
            if v5 >= 97 and v5 <= 122 then
                error("delimiter must not be alphanumeric or a backslash", 2)
            end
        elseif v5 <= 90 or v5 >= 97 and v5 <= 122 then
            error("delimiter must not be alphanumeric or a backslash", 2)
        end
    elseif v5 <= 57 then
        error("delimiter must not be alphanumeric or a backslash", 2)
    elseif not (v5 >= 65) then
        if v5 >= 97 and v5 <= 122 then
            error("delimiter must not be alphanumeric or a backslash", 2)
        end
    elseif v5 <= 90 or v5 >= 97 and v5 <= 122 then
        error("delimiter must not be alphanumeric or a backslash", 2)
    end

    local v6 = 1

    repeat
        v6 = table.find(v4, v5, v6 + 1)

        if not v6 then
            error(string.format("no ending delimiter ('%s') found", utf8.char(v5)), 2)
        end

        v1 = 1

        while v4[v6 - v1] == 92 do
            v1 = v1 + 1
        end
    until v1 % 2 == 1

    v1 = {
        anchored = false,
        caseless = false,
        multiline = false,
        dotall = false,
        unicode = false,
        ungreedy = false,
        extended = false,
    }
    local v7 = {}

    while v6 < v4.n do
        v2 = utf8.char(table.remove(v4))
        v4.n = v4.n - 1

        if v1[u12[v2]] ~= false then
            error("invalid regular expression flag " .. v2, 3)
        end

        v1[u12[v2]] = true
        table.insert(v7, v2)
    end

    table.sort(v7, sort_flag_chr)

    v7 = table.concat(v7)
    table.remove(v4, 1)
    table.remove(v4)

    v4.n = v4.n - 2
    v4.s = string.sub(v4.s, 2, 1 + v4.n)

    return (new_re(v4, v1, v7, (string.sub(v3, 1, 2 + v4.n))))
end

local u304 = {
    ["\000"] = "\\x00",
    ["\n"] = "\\n",
    ["\t"] = "\\t",
    ["\r"] = "\\r",
    ["\012"] = "\\f",
}

function u5.escape(...) -- Line: 2047; upvalues: u304 (val)
    if select("#", ...) == 0 then
        error("missing argument #1 (string expected)", 2)
    end

    local v1, v2, v3 = ...

    if type(v1) == "number" then
        v1 = v1 .. ""
    elseif type(v1) ~= "string" then
        error(string.format("invalid argument #1 to 'escape' (string expected, got %s)", (typeof(v1))), 2)
    end

    if v3 == nil then
        v3 = ""
    elseif type(v3) == "number" then
        v3 = v3 .. ""
    elseif type(v3) ~= "string" then
        error(string.format("invalid argument #3 to 'escape' (string expected, got %s)", (typeof(v3))), 2)
    end

    if 1 < (utf8.len(v3)) or v3:match("^[%a\\]$") then
        error("delimiter have not be alphanumeric", 2)
    end

    local v4 = string.gsub(v1, "[\000\012\n\r\t]", u304)
    local format = string.format

    return (v4:gsub(format("[\\%s#()%%%%*+.?[%%]^{|%s]", if not v2 then "" else "%s", (if not v3:find("^[%%%]]$") then "" else "%") .. v3), "\\%1"))
end

function u5.type(...) -- Line: 2070; upvalues: u4 (val)
    if select("#", ...) == 0 then
        error("missing argument #1", 2)
    end

    return u4[...] and u4[...].name
end

for k, v in pairs(u6) do
    u5[k] = v
end

u6 = {__index = u6}
u8 = u5.fromstring("/The\\s*metatable\\s*is\\s*(?:locked|inaccessible)(?#Nice try :])/i")
local v1 = u8
getmetatable(v1).__metatable = u8

local function readonly_table() -- Line: 2086
    error("Attempt to modify a readonly table", 2)
end

u7 = {__index = u7, __metatable = u8, __newindex = readonly_table}
local v2 = u7
u5.Match = setmetatable(
    {},
    v2
)

return (setmetatable(
    {},
    {__index = u5, __metatable = u8, __newindex = readonly_table}
))