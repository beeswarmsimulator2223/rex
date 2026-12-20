-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.naturalCompare
-- Decompile time: 1.88 ms

local Parent_3 = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent_3.LuauPolyfill)
local Number = LuauPolyfill.Number
local String = LuauPolyfill.String
local isNaN = Number.isNaN
local u10 = nil
local u11 = nil
u11 = 48
local u15 = 57

function u10(a1) -- Line: 71; upvalues: isNaN (val), u11 (ref), u15 (ref); types: a1: number
    local v1 = not isNaN(a1)

    if v1 then
        v1 = false

        if u11 <= a1 then
            v1 = a1 <= u15
        end
    end

    return v1
end

return {
    naturalCompare = function(a1, a2) -- Line: 23; upvalues: String (val), u10 (ref), u11 (ref); types: a1: string, a2: string
        local v1, v2, v3, v4
        local v5 = 1
        local v6 = 1
        local v7, v8 = a1, a2

        while v5 <= #v7 do
            if not (v6 <= #v8) then
                break
            end

            v1 = String.charCodeAt(v7, v5)
            v2 = String.charCodeAt(v8, v6)

            if u10(v1) and u10(v2) then
                v3 = 0

                repeat
                    v5 = v5 + 1
                    v3 = v3 * 10 + v1 - u11
                    v1 = String.charCodeAt(v7, v5)
                until not u10(v1) or not (v3 > 0)

                v4 = 0

                repeat
                    v6 = v6 + 1
                    v4 = v4 * 10 + v2 - u11
                    v2 = String.charCodeAt(v8, v6)
                until not u10(v2) or not (v4 > 0)

                if v3 < v4 then
                    return -1
                end

                if not (v4 < v3) then
                    continue
                end

                return 1
            end

            if v1 < v2 then
                return -1
            end

            if v2 < v1 then
                return 1
            end

            v5 = v5 + 1
            v6 = v6 + 1
        end

        return #v7 - #v8
    end,
}