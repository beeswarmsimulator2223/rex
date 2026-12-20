-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests.lib.html
-- Decompile time: 34.27 ms

local u10, u17, u43, v1

local function rine(a1) -- Line: 3
    local v1 = a1

    if v1 then
        v1 = false

        if #a1 > 0 then
            v1 = a1
        end
    end

    return v1
end

local function rit(a1) -- Line: 6
    local v1 = false

    if type(a1) == "table" then
        v1 = a1
    end

    return v1
end

local function dont_crash() -- Line: 10
    if math.random() <= 0.004 then
        wait()
    end

    return true
end

local function u3() -- Line: 18
end

local function v2(a1) -- Line: 19
    return string.gsub(a1, "([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1")
end

local _tostring = tostring
local char = string.char
local u7 = {}

if not u7.silent then
    function u10(a1, a2, ...) -- Line: 26; upvalues: u7 (val)
        if a1 ~= "i" then end

        local v1 = (" [%s] "):format((a1:upper()))
        print("[HTMLParser]" .. v1 .. (a2:format(...)) .. (u7.nonl or "\n"))
    end
else
    u10 = u3

    if not u10 then
        function u10(a1, a2, ...) -- Line: 26; upvalues: u7 (val)
            if a1 ~= "i" then end

            local v1 = (" [%s] "):format((a1:upper()))
            print("[HTMLParser]" .. v1 .. (a2:format(...)) .. (u7.nonl or "\n"))
        end
    end
end

if not u7.noerr then
    function u17(a1, ...) -- Line: 32; upvalues: u10 (val)
        u10("e", a1, ...)
    end
else
    u17 = u3

    if not u17 then
        function u17(a1, ...) -- Line: 32; upvalues: u10 (val)
            u10("e", a1, ...)
        end
    end
end

if not u7.noout then
    function v1(a1, ...) -- Line: 36; upvalues: u10 (val)
        u10("i", a1, ...)
    end
elseif not u3 then
    function v1(a1, ...) -- Line: 36; upvalues: u10 (val)
        u10("i", a1, ...)
    end
end

if not u7.debug then
    u43 = u3
else
    function u43(a1, ...) -- Line: 41; upvalues: u10 (val), u3 (val), _tostring (val)
        u10("d", a1:gsub("#LINE#", (_tostring((u3(3))))), ...)
    end

    if not u43 then
        u43 = u3
    end
end

local ElementNode = require(script.ElementNode)
local voidelements = require(script.voidelements)

return {
    parse = function(a1, a2, a3)
        -- Line: 53
        -- upvalues: u7 (val), _tostring (val), char (val), u43 (val), u17 (val), ElementNode (val), voidelements (val)
        local _c, _c_3, g, looplimit, name, parent, remove, u687, u777, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11,
            v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28
        local dispatch = 0

        while true do
            if dispatch < 41 then
                if dispatch < 20 then
                    if dispatch < 10 then
                        if dispatch < 5 then
                            if dispatch < 2 then
                                if dispatch < 1 then
                                    v22 = u7
                                    dispatch = if not v22 then 3 else 1
                                else
                                    v22 = false
                                    dispatch = if not (#u7 > 0) then 3 else 2
                                end
                            elseif dispatch < 3 then
                                v22 = u7
                                dispatch = 3
                            elseif dispatch < 4 then
                                dispatch = if v22 then 6 else 4
                            else
                                v22 = {}
                                dispatch = if v22 then 6 else 5
                            end
                        elseif dispatch < 7 then
                            if dispatch < 6 then
                                v22 = {}
                                dispatch = 6
                            else
                                v22.looplimit = v22.looplimit or 100000000
                                v26 = _tostring(a1)
                                looplimit = a2
                                dispatch = if looplimit then 9 else 7
                            end
                        elseif dispatch < 8 then
                            looplimit = v22.looplimit
                            dispatch = if looplimit then 9 else 8
                        elseif dispatch < 9 then
                            looplimit = 100000000
                            dispatch = 9
                        else
                            u777 = false
                            dispatch = if v22.keep_comments then 11 else 10
                        end
                    elseif dispatch < 15 then
                        if dispatch < 12 then
                            if dispatch < 11 then
                                v26 = v26:gsub("<!%-%-.-%-%->", "")
                                dispatch = 11
                            else
                                u687 = {}

                                if v22.keep_danger_placeholders then
                                    v11 = a3
                                    dispatch = 36
                                else
                                    dispatch = 12
                                end
                            end
                        elseif dispatch < 13 then
                            v27 = {}
                            v28 = 0
                            v11 = a3
                            dispatch = 13
                        elseif dispatch < 14 then
                            v1 = char(v28)
                            dispatch = if v26:match(v1) then 26 else 14
                        else
                            dispatch = if not u687["<"] then 16 else 15
                        end
                    elseif dispatch < 17 then
                        dispatch = if dispatch < 16 then
                            if u687[">"] then 24 else 16
                        else
                            if v27[v28] then 22 else 17
                    elseif dispatch < 18 then
                        dispatch = if u687["<"] then 19 else 18
                    elseif dispatch < 19 then
                        u687["<"] = v1
                        dispatch = 21
                    else
                        dispatch = if u687[">"] then 21 else 20
                    end
                elseif dispatch < 31 then
                    if dispatch < 26 then
                        if dispatch < 22 then
                            if dispatch < 21 then
                                u687[">"] = v1
                                dispatch = 21
                            else
                                v27[v28] = true
                                v2 = u43
                                _c = c
                                v4 = _tostring(_c)
                                v5 = v1:byte()
                                v7 = u687[c]

                                v2("c:{%s}||cc:{%d}||tpr[c]:{%s}", v4, v5, (_tostring(v7)))

                                v2 = u43
                                v5 = v27[v28]

                                v2("busy[i]:{%s},i:{%d}", _tostring(v5), v28)
                                u43("[FindPH]:#LINE# Success! || i=%d", v28)

                                dispatch = 23
                            end
                        elseif dispatch < 23 then
                            u43("[FindPH]:#LINE# Busy! || i=%d", v28)

                            dispatch = 23
                        elseif dispatch < 24 then
                            v2 = u43
                            _c_3 = c
                            v5 = v1:byte()
                            v7 = u687[c]

                            v2("c:{%s}||cc:{%d}||tpr[c]:{%s}", _c_3, v5, (_tostring(v7)))

                            v2 = u43
                            v5 = v27[v28]

                            v2("%s", (_tostring(v5)))

                            dispatch = 27
                        else
                            u43("[FindPH]:#LINE# Done!", v28)

                            dispatch = 31
                        end
                    elseif dispatch < 28 then
                        if dispatch < 27 then
                            u43("[FindPH]:#LINE# Text contains this byte! || i=%d", v28)

                            dispatch = 27
                        else
                            v2 = 1
                            dispatch = if v28 ~= 31 then 29 else 28
                        end
                    elseif dispatch < 29 then
                        v2 = 96
                        dispatch = 29
                    elseif dispatch < 30 then
                        v28 = v28 + v2
                        dispatch = if v28 == 255 then 31 else 30
                    else
                        dispatch = 13
                    end
                elseif dispatch < 36 then
                    if dispatch < 33 then
                        dispatch = if dispatch < 32 then
                            if not u687["<"] then 33 else 32
                        else
                            if u687[">"] then 34 else 33
                    elseif dispatch < 34 then
                        u17("Impossible to find at least two unused byte codes in this HTML-code. We need it to escape bracket-contained placeholders inside tags.")
                        u17("Consider enabling 'keep_danger_placeholders' option (to silence this error, if parser wasn't failed with current HTML-code) or manually replace few random bytes, to free up the codes.")

                        dispatch = 35
                    elseif dispatch < 35 then
                        u43("[FindPH]:#LINE# Found! || '<'=%d, '>'=%d", u687["<"]:byte(), u687[">"]:byte())

                        dispatch = 35
                    else
                        function g(a1, ...)
                            -- Line: 124
                            -- upvalues: u687 (val), u777 (ref), u43 (upval), _tostring (upval)
                            local v1 = {...}
                            local v2 = v1[a1]
                            v1[a1] = (v1[a1]:gsub("(.)", u687))

                            if v1[a1] ~= v2 then
                                u777 = true
                                u43("[g]:#LINE# orig: %s", (_tostring(v2)))

                                local v3 = u43
                                local v4 = v1[a1]

                                v3("[g]:#LINE# replaced: %s", (_tostring(v4)))
                            end

                            u43("[g]:#LINE# called, id: %s, arg[id]: %s, args { " .. ((("{%s}, "):rep(#v1)):gsub(", $", "")) .. " }", a1, v1[a1], ...)
                            u43("[g]:#LINE# concat(arg): %s", table.concat(v1))

                            return table.concat(v1)
                        end

                        v26 = (((v26:gsub(
                            "(=[%s]-)(%b'')",
                            function(...) -- Line: 144; upvalues: g (val)
                                return g(2, ...)
                            end
                        )):gsub(
                            "(=[%s]-)(%b\"\")",
                            function(...) -- Line: 146; upvalues: g (val)
                                return g(2, ...)
                            end
                        )):gsub(
                            "(<" .. (v22.tpl_skip_pattern or "[^!]") .. ")([^>]+)(>)",
                            function(...) -- Line: 150; upvalues: g (val)
                                return g(2, ...)
                            end
                        )):gsub(
                            "(" .. (u687["<"] or "__FAILED__") .. ")(" .. (v22.tpl_marker_pattern or "[^%w%s]") .. ")([%g%s]-)(%2)(>)([^>]*>)",
                            function(...) -- Line: 156; upvalues: g (val)
                                return g(5, ...)
                            end
                        )
                        dispatch = 36
                    end
                elseif dispatch < 38 then
                    if dispatch < 37 then
                        v27 = 0
                        v28 = ElementNode:new(v27, (_tostring(v26)))
                        v28.page_url = v11
                        parent = v28
                        v2 = true
                        v3 = 1
                        v4 = {}
                        dispatch = 37
                    else
                        dispatch = if not (math.random() <= 0.004) then 39 else 38
                    end
                elseif dispatch < 39 then
                    wait()

                    dispatch = 39
                else
                    dispatch = if dispatch < 40 then 40 else if v27 ~= looplimit then 42 else 41
                end
            elseif dispatch < 63 then
                if dispatch < 51 then
                    if dispatch < 46 then
                        if dispatch < 43 then
                            if dispatch < 42 then
                                u17("Main loop reached loop limit (%d). Consider either increasing it or checking HTML-code for syntax errors", looplimit)

                                dispatch = 80
                            else
                                v7, v8, v9 = v28._text:find("<([%w-]+)[^>]*>", v3)
                                v5 = v7
                                v3 = v8
                                v6 = v9

                                u43("[MainLoop]:#LINE# openstart=%s || tpos=%s || name=%s", _tostring(v5), _tostring(v3), (_tostring(v6)))

                                dispatch = if not v6 then 80 else 43
                            end
                        elseif dispatch < 44 then
                            v27 = v27 + 1
                            v7 = ElementNode
                            v10 = _tostring(v6)
                            v12 = parent
                            dispatch = if v12 then 45 else 44
                        elseif dispatch < 45 then
                            v12 = {}
                            dispatch = 45
                        else
                            v7 = v7:new(v27, v10, v12, v2, v5, v3)
                            v7.page_url = v11
                            parent = v7
                            v8 = nil
                            v9 = v7:gettext()
                            v10 = 1
                            dispatch = 46
                        end
                    elseif dispatch < 48 then
                        if dispatch < 47 then
                            dispatch = if not (math.random() <= 0.004) then 48 else 47
                        else
                            wait()

                            dispatch = 48
                        end
                    elseif dispatch < 49 then
                        dispatch = 49
                    elseif dispatch < 50 then
                        dispatch = if v8 ~= looplimit then 51 else 50
                    else
                        u17("Tag parsing loop reached loop limit (%d). Consider either increasing it or checking HTML-code for syntax errors", looplimit)

                        dispatch = 63
                    end
                elseif dispatch < 56 then
                    if dispatch < 53 then
                        if dispatch < 52 then
                            v16 = nil
                            v18, v19, v20, v21, v23, v24, v25 = v9:find("%s+([^%s=/>]+)([%s]-)(=?)([%s]-)(['\"]?)", v10)
                            v12 = v18
                            v10 = v19
                            v13 = v20
                            v14 = v23
                            v15 = v25
                            v18 = u43
                            v20 = _tostring(v12)
                            v21 = _tostring(v10)
                            v23 = _tostring(v13)
                            v24 = _tostring(v24)

                            v18("[TagLoop]:#LINE# start=%s || apos=%s || k=%s || zsp='%s' || eq='%s', quote=[%s]", v20, v21, v23, v24, _tostring(v14), (_tostring(v15)))

                            dispatch = if not v13 then 63 else 52
                        else
                            dispatch = if v13 == "/>" then 63 else 53
                        end
                    elseif dispatch < 54 then
                        dispatch = if v13 == ">" then 63 else 54
                    elseif dispatch < 55 then
                        dispatch = if v14 ~= "=" then 58 else 55
                    else
                        v18 = "=([^%s>]*)"
                        dispatch = if v15 == "" then 57 else 56
                    end
                elseif dispatch < 58 then
                    if dispatch < 57 then
                        v18 = v15 .. "([^" .. v15 .. "]*)" .. v15
                        dispatch = 57
                    else
                        v19, v20, v21 = v9:find(v18, v10)
                        v10 = v20
                        v16 = v21

                        u43("[TagLoop]:#LINE# start=%s || apos=%s || v=%s || pattern=%s", _tostring(v19), _tostring(v10), _tostring(v16), (_tostring(v18)))

                        dispatch = 58
                    end
                elseif dispatch < 59 then
                    v16 = v16 or ""
                    dispatch = if not u777 then 62 else 59
                elseif dispatch < 62 then
                    local dispatchExit = nil

                    for k2, i in pairs(u687) do
                        local dispatch2 = 60

                        while true do
                            v16 = v16:gsub(i, k2)
                            u43("[TagLoop]:#LINE# rv=%s || rk=%s", _tostring(i), (_tostring(k2)))
                            break
                        end

                        if dispatchExit then
                            break
                        end
                    end

                    if not dispatchExit then end

                    dispatch = 62
                else
                    u43("[TagLoop]:#LINE# k=%s || v=%s", _tostring(v13), (_tostring(v16)))
                    v7:addattribute(v13, v16)

                    v8 = (v8 or 0) + 1
                    dispatch = 46
                end
            elseif dispatch < 73 then
                if dispatch < 68 then
                    if dispatch < 65 then
                        if dispatch < 64 then
                            dispatch = if not voidelements[v7.name:lower()] then 65 else 64
                        else
                            v2 = false
                            v7:close()

                            dispatch = 68
                        end
                    elseif dispatch < 66 then
                        name = v7.name
                        v13 = v4[v7.name]
                        dispatch = if v13 then 67 else 66
                    elseif dispatch < 67 then
                        v13 = {}
                        dispatch = 67
                    else
                        v4[name] = v13
                        table.insert(v4[v7.name], v7)

                        dispatch = 68
                    end
                elseif dispatch < 70 then
                    if dispatch < 69 then
                        v12 = v3
                        v13 = nil
                        dispatch = 69
                    else
                        dispatch = if not (math.random() <= 0.004) then 71 else 70
                    end
                elseif dispatch < 71 then
                    wait()

                    dispatch = 71
                else
                    dispatch = if dispatch < 72 then 72 else if v13 ~= looplimit then 74 else 73
                end
            elseif dispatch < 78 then
                if dispatch < 75 then
                    if dispatch < 74 then
                        u17("Tag closing loop reached loop limit (%d). Consider either increasing it or checking HTML-code for syntax errors", looplimit)

                        dispatch = 79
                    else
                        v17, v18, v19, v20 = v28._text:find("[^<]*<(/?)([%w-]+)", v12)
                        v14 = v17
                        v12 = v18
                        v15 = v19
                        v16 = v20

                        u43("[TagCloseLoop]:#LINE# closestart=%s || closeend=%s || closing=%s || closename=%s", _tostring(v14), _tostring(v12), _tostring(v15), (_tostring(v16)))

                        dispatch = if not v15 then 79 else 75
                    end
                elseif dispatch < 76 then
                    dispatch = if v15 == "" then 79 else 76
                elseif dispatch < 77 then
                    remove = table.remove
                    v18 = v4[v16]
                    dispatch = if v18 then 78 else 77
                else
                    v18 = {}
                    dispatch = 78
                end
            elseif dispatch < 80 then
                if dispatch < 79 then
                    v7 = remove(v18) or v7
                    v14 = v28._text:find("<", v14)

                    u43("[TagCloseLoop]:#LINE# closestart=%s", (_tostring(v14)))
                    v7:close(v14, v12 + 1)

                    parent = v7.parent
                    v2 = true
                    v13 = (v13 or 0) + 1
                    dispatch = 69
                else
                    dispatch = 37
                end
            elseif dispatch < 81 then
                dispatch = if not u777 then 84 else 81
            else
                if not (dispatch < 84) then
                    return v28
                end

                u43("tpl")

                local dispatchExit2 = nil

                for k3, j in pairs(u687) do
                    local dispatch3 = 82

                    while true do
                        v28._text = v28._text:gsub(j, k3)
                        break
                    end

                    if dispatchExit2 then
                        break
                    end
                end

                if not dispatchExit2 then end

                dispatch = 84
            end
        end
    end,
}