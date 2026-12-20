-- Script path: game:GetService("CorePackages").Packages._Index.MarkdownCore.MarkdownCore.Utils.Highlighter.Lexer
-- Decompile time: 7.38 ms

local u0 = {}
local Language = require(script.Language)
local keyword = Language.keyword
local builtin = Language.builtin
local libraries = Language.libraries
u0.language = Language
local u69 = {}
local u70 = {}

for i, j in {
    {"^[%c%s]*[%a_][%w_]*[%c%s]*", "var"},
    {"^[%c%s]*0[xX][%da-fA-F_]+[%c%s]*", "number"},
    {"^[%c%s]*0[bB][01_]+[%c%s]*", "number"},
    {"^[%c%s]*%d+%.?%d*[eE][%+%-]?%d+[%c%s]*", "number"},
    {"^[%c%s]*%d+[%._]?[%d_eE]*[%c%s]*", "number"},
    {"^[%c%s]*(['\"])%1[%c%s]*", "string"},
    {"^[%c%s]*(['\"])[^\n]-([^\\]%1)[%c%s]*", "string"},
    {"^[%c%s]*(['\"]).-\n[%c%s]*", "string"},
    {"^[%c%s]*(['\"])[^\n]*[%c%s]*", "string"},
    {"^[%c%s]*%[(=*)%[.-%]%1%][%c%s]*", "string"},
    {"^[%c%s]*%[=*%[.-.*[%c%s]*", "string"},
    {"^[%c%s]*`[^\n]-`[%c%s]*", "string_inter"},
    {"^[%c%s]*%-%-%[(=*)%[.-%]%1%][%c%s]*", "comment"},
    {"^[%c%s]*%-%-%[=*%[.-.*[%c%s]*", "comment"},
    {"^[%c%s]*%-%-.-\n[%c%s]*", "comment"},
    {"^[%c%s]*%-%-.*[%c%s]*", "comment"},
    {"^[%c%s]*[:;<>/~%*%(%)%-={},%.#%^%+%%]+[%c%s]*", "operator"},
    {"^[%c%s]*[%[%]]+[%c%s]*", "operator"},
    {"^[%c%s]*[%z\001-\127Â-ô][€-¿]+[%c%s]*", "iden"},
    {"^.", "iden"},
} do
    u69[i] = j[1]
    u70[i] = j[2]
end

function u0.scan(a1)
    -- Line: 105
    -- upvalues: u69 (val), u70 (val), keyword (val), builtin (val), libraries (val), u0 (val)
    -- types: a1: string
    local u1 = 1
    local u2 = #a1
    local u3 = ""
    local u4 = ""
    local u5 = ""
    local u6 = ""
    local u9 = coroutine.create(function()
        -- Line: 110
        -- upvalues: u1 (ref), u2 (val), u69 (upval), a1 (val), u70 (upval), keyword (upval), builtin (upval), u3 (ref)
        -- upvalues: u6 (ref), u4 (ref), libraries (upval), u5 (ref), u0 (upval)
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12

        while u1 <= u2 do
            v1 = false

            for i, v in ipairs(u69) do
                v9, v10 = string.find(a1, v, u1)

                if v9 ~= nil then
                    u1 = v10 + 1
                    v1 = true
                    v11 = string.sub(a1, v9, v10)
                    v12 = u70[i]
                    v2 = v12

                    if v12 == "var" then
                        v3 = string.gsub(v11, "[%c%s]+", "")

                        if keyword[v3] then
                            v2 = "keyword"
                        elseif builtin[v3] then
                            v2 = "builtin"
                        elseif not string.find(u3, "%.[%s%c]*$") or u6 == "comment" then
                            v2 = "iden"
                        else
                            v4 = string.gsub(u4, "[%c%s]+", "")
                            v5 = libraries[v4]
                            v2 = if not v5 then
                                "iden"
                            else
                                if not v5[v3] then
                                    "iden"
                                else
                                    if string.find(u5, "%.[%s%c]*$") then "iden" else "builtin"
                        end
                    elseif v12 == "string_inter" then
                        if string.find(v11, "[^\\]{") then
                            v2 = nil
                            v3 = true
                            v4 = 1
                            v5 = #v11

                            while v4 <= v5 do
                                v6, v7 = string.find(v11, "^.-[^\\][{}]", v4)

                                if v6 == nil then
                                    coroutine.yield("string", (string.sub(v11, v4)))
                                    break
                                end

                                if not v3 then
                                    v4 = v7
                                    v8 = string.sub(v11, v6, v7 - 1)

                                    for i2, j in u0.scan(v8) do
                                        coroutine.yield(i2, j)
                                    end

                                    v3 = true
                                else
                                    v4 = v7 + 1
                                    coroutine.yield("string", (string.sub(v11, v6, v7)))

                                    v3 = false
                                end
                            end
                        else
                            v2 = "string"
                        end
                    end

                    u5 = u4
                    u4 = u3
                    u3 = v11
                    u6 = v2 or v12

                    if not v2 then
                        break
                    end

                    coroutine.yield(v2, v11)
                    break
                end
            end

            if not v1 then
                return
            end
        end
    end)

    return function() -- Line: 218; upvalues: u9 (val)
        if coroutine.status(u9) == "dead" then
            return
        end

        local v1, v2, v3 = coroutine.resume(u9)

        if v1 and v2 then
            return v2, v3
        end
    end
end

function u0.navigator() -- Line: 232; upvalues: u0 (val)
    local u0_2 = {Source = "", _RealIndex = 0, _UserIndex = 0}
    u0_2.TokenCache = table.create(50)

    function u0_2.Destroy(a1) -- Line: 242
        a1.Source = nil
        a1._RealIndex = nil
        a1._UserIndex = nil
        a1.TokenCache = nil
        a1._ScanThread = nil
    end

    function u0_2.SetSource(a1, a2) -- Line: 250; upvalues: u0 (upval)
        a1.Source = a2
        a1._RealIndex = 0
        a1._UserIndex = 0

        table.clear(a1.TokenCache)

        a1._ScanThread = coroutine.create(function() -- Line: 257; upvalues: u0 (upval), a1 (val)
            for i, j in u0.scan(a1.Source) do
                a1._RealIndex = a1._RealIndex + 1
                a1.TokenCache[a1._RealIndex] = {i, j}

                coroutine.yield(i, j)
            end
        end)
    end

    function u0_2.Next() -- Line: 266; upvalues: u0_2 (val)
        u0_2._UserIndex = u0_2._UserIndex + 1

        if u0_2._UserIndex <= u0_2._RealIndex then
            return table.unpack(u0_2.TokenCache[u0_2._UserIndex])
        end

        if coroutine.status(u0_2._ScanThread) == "dead" then
            return
        end

        local v1, v2, v3 = coroutine.resume(u0_2._ScanThread)

        if v1 and v2 then
            return v2, v3
        end
    end

    function u0_2.Peek(a1) -- Line: 289; upvalues: u0_2 (val)
        local v1, v2, v3
        local v4 = u0_2._UserIndex + a1

        if v4 <= u0_2._RealIndex then
            if v4 > 0 then
                return table.unpack(u0_2.TokenCache[v4])
            end

            return
        end

        if coroutine.status(u0_2._ScanThread) == "dead" then
            return
        end

        local v5 = v4 - u0_2._RealIndex
        local v6 = nil

        for i = 1, v5 do
            v3, v1, v2 = coroutine.resume(u0_2._ScanThread)
            v6 = v2

            if not v3 and not v1 then
                break
            end
        end

        return nil, v6
    end

    return u0_2
end

return u0