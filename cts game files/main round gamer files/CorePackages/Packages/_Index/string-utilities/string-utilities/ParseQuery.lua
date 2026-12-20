-- Script path: game:GetService("CorePackages").Packages._Index["string-utilities"]["string-utilities"].ParseQuery
-- Decompile time: 2.49 ms

local RunService = game:GetService("RunService")
local StringSplit = require(script.Parent.StringSplit)

function assertIsType(a1, a2, a3) -- Line: 5; upvalues: RunService (val)
    if RunService:IsStudio() or _G.__TESTEZ_RUNNING_TEST__ then
        local v1 = string.format("expects %s to be a %s! it was: %s", a3, a2, (typeof(a1)))
        assert(typeof(a1) == a2, v1)
    end
end

local function urlDecode(a1) -- Line: 14
    assertIsType(a1, "string", "input")
    return (string.gsub(
        string.gsub(
            a1,
            "%%(%x%x)",
            function(a1) -- Line: 16
                return (string.char((tonumber(a1, 16))))
            end
        ),
        "+",
        " "
    ))
end

return function(a1, a2) -- Line: 36; upvalues: StringSplit (val), urlDecode (val)
    if a1 ~= nil then
        assertIsType(a1, "string", "input")
    end

    if a2 ~= nil then
        assertIsType(a2, "function", "listKeyMapper")
    end

    local v1 = type(a2) == "function"
    local v2 = {}

    if a1 and #a1 > 0 then
        local v3, v4, v5

        for i, v in ipairs((StringSplit(a1, "[&;]"))) do
            if v and #v > 0 then
                v4 = string.split(v, "=")
                v3, v4 = unpack(v4)

                if v4 == nil then
                    v4 = ""
                end

                v3 = urlDecode(v3)
                v4 = urlDecode(v4)

                if not v1 then
                    if v2[v3] == nil then
                        v2[v3] = {}
                    end

                    table.insert(v2[v3], v4)
                elseif v2[v3] == nil then
                    v2[v3] = v4
                else
                    v5 = a2(v3)

                    if v5 == nil then
                        v5 = v3
                    end

                    if type(v2[v5]) ~= "table" then
                        v2[v5] = {v2[v3]}
                    end

                    table.insert(v2[v5], v4)

                    if v3 ~= v5 then
                        v2[v3] = v4
                    end
                end
            end
        end
    end

    return v2
end