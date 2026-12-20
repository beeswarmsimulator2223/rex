-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.suggestionList
-- Decompile time: 5.28 ms

local Parent_2 = script.Parent.Parent.Parent
local Object = (require(Parent_2.LuauPolyfill)).Object
local naturalCompare = (require(script.Parent.naturalCompare)).naturalCompare
local u14 = {}
local stringToArray = nil
u14.__index = u14

function u14.new(a1) -- Line: 78; upvalues: u14 (val), stringToArray (ref); types: a1: string
    local v1 = setmetatable(
        {},
        u14
    )
    v1._input = a1
    v1._inputLowerCase = a1:lower()
    v1._inputArray = stringToArray(v1._inputLowerCase)
    local v2 = a1:len()
    v1._rows = {
        table.create(v2 + 1, 0),
        table.create(v2 + 1, 0),
        (table.create(v2 + 1, 0)),
    }

    return v1
end

function u14:measure(a2, a3) -- Line: 93; upvalues: stringToArray (ref); types: self: table, a2: string, a3: number
    local v1, v2, v3, v4, v5, v6

    if self._input == a2 then
        return 0
    end

    local v7 = a2:lower()

    if self._inputLowerCase == v7 then
        return 1
    end

    local v8 = stringToArray(v7)
    local _inputArray = self._inputArray

    if #v8 < #_inputArray then
        v6 = v8
        v8 = _inputArray
        _inputArray = v6
    end

    v6 = #v8
    local v9 = #_inputArray

    if a3 < v6 - v9 then
        return nil
    end

    local _rows = self._rows

    for i = 0, v9 do
        _rows[1][i + 1] = i
    end

    local v10 = a3

    for j = 1, v6 do
        v1 = _rows[(j - 1) % 3 + 1]
        v2 = _rows[j % 3 + 1]
        v2[1] = j
        v3 = j

        for k = 1, v9 do
            v4 = if v8[j] ~= _inputArray[k] then 1 else 0
            v5 = math.min(v1[k + 1] + 1, v2[k] + 1, v1[k] + v4)

            if j > 1
                and k > 1
                and v8[j] == _inputArray[k - 1]
                and v8[j - 1] == _inputArray[k] then
                v5 = math.min(v5, _rows[(j - 2) % 3 + 1][k - 1] + 1)
            end

            if v5 < v3 then
                v3 = v5
            end

            v2[k + 1] = v5
        end

        if v10 < v3 then
            return nil
        end
    end

    local v11 = _rows[v6 % 3 + 1][v9 + 1]

    if v11 <= v10 then
        return v11
    end

    return nil
end

function stringToArray(a1) -- Line: 168; types: a1: string
    local v1 = {}

    for i = 1, (a1:len()) do
        v1[i] = (a1:byte(i))
    end

    return v1
end

return {
    suggestionList = function(a1, a2) -- Line: 34; upvalues: u14 (val), Object (val), naturalCompare (val); types: a1: string
        local v1, v2
        local u38 = {}
        local v3 = u14.new(a1)
        local v4 = math.floor((a1:len()) * 0.4) + 1
        local v5 = #a2

        for i = 1, v5 do
            v1 = a2[i]
            v2 = v3:measure(v1, v4)

            if v2 ~= nil then
                u38[v1] = v2
            end
        end

        v5 = Object.keys(u38)
        table.sort(
            v5,
            function(a1, a2) -- Line: 49; upvalues: u38 (val), naturalCompare (upval)
                local v1 = u38[a1] - u38[a2]

                if v1 ~= 0 then
                    return v1 < 0
                end

                return (naturalCompare(a1, a2)) < 0
            end
        )

        return v5
    end,
}