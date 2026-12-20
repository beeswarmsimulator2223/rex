-- Script path: game:GetService("CorePackages").Packages._Index.tutils.tutils.print
-- Decompile time: 3.05 ms

return function(a1) -- Line: 1
    local function makeKeyString(a1) -- Line: 2
        if type(a1) == "string" then
            return string.format("%s", a1)
        end

        return string.format("[%s]", (tostring(a1)))
    end

    local function makeValueString(a1) -- Line: 10
        local v1 = type(a1)

        if v1 == "string" then
            return string.format("%q", a1)
        end

        if v1 ~= "function" and v1 ~= "table" then
            return string.format("%s", (tostring(a1)))
        end

        return string.format("<%s>", (tostring(a1)))
    end

    local function printKeypair(a1_2, a2, a3, a4) -- Line: 21; upvalues: makeValueString (val), a1 (val)
        local v1 = makeValueString(a2)
        local v2 = a4 and string.format(" -- %s", a4) or ""

        a1(string.format("%s%s = %s,%s", a3, if type(a1_2) ~= "string" then string.format("[%s]", (tostring(a1_2))) else string.format("%s", a1_2), v1, v2))
    end

    return function(a1_2, a2) -- Line: 33; upvalues: a1 (val), makeValueString (val), printKeypair (val)
        local recurse
        local u2 = a2 or "  "

        if type(a1_2) ~= "table" then
            error("tutils.Print must be passed a table", 2)
        end

        local u10 = {}

        function recurse(a1_2, a2, a3)
            -- Line: 43
            -- upvalues: u10 (val), u2 (ref), a1 (upval), makeValueString (upval), printKeypair (upval), recurse (val)
            local v1, v2
            u10[a1_2] = true
            local v3 = string.rep(u2, a3)
            local v4 = string.rep(u2, a3 + 1)

            if not a2 then
                a1(string.format("%s%s {", v3, makeValueString(a1_2)))
            else
                a1(string.format("%s%s = %s {", v3, if type(a2) ~= "string" then string.format("[%s]", (tostring(a2))) else string.format("%s", a2), makeValueString(a1_2)))
            end

            for k, v in pairs(a1_2) do
                if type(v) ~= "table" then
                    v1 = if type(k) ~= "string" then
                        string.format("[%s]", (tostring(k)))
                    else
                        string.format("%s", k)
                    v2 = makeValueString(v)

                    a1(string.format("%s%s = %s,%s", v4, v1, v2, ""))
                elseif not u10[v] then
                    recurse(v, k, a3 + 1)
                else
                    printKeypair(k, v, v4, "Possible cycle")
                end
            end

            a1(string.format("%s}%s", v3, if not (a3 > 0) then "" else ","))
        end

        recurse(a1_2, nil, 0)
    end
end