-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.mergeDeep
-- Decompile time: 3.94 ms

local mergeDeep
local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}
local isSymbol = (require(Parent.Utils.jsHelpers)).isSymbol
local isObject = nil

function mergeDeep(a1, a2)
    -- Line: 26
    -- upvalues: Boolean (val), isObject (ref), isSymbol (val), Array (val), Object (val), mergeDeep (val)
    -- types: a2: boolean?
    local assign, assign_2, indexOf, toJSBoolean, v1, v2, v3, v4
    local v5 = if a2 == nil then false else a2
    local v6 = if not Boolean.toJSBoolean(a1[1]) then {} else a1[1]
    local v7 = {}
    local v8 = nil
    local v9 = nil

    for i, j in a1, v8, v9 do
        toJSBoolean = Boolean.toJSBoolean
        v1 = isObject(v6)

        if toJSBoolean(if not Boolean.toJSBoolean(v1) then v1 else isObject(j)) then
            for k in j do
                if not isSymbol(k) then
                    if not Boolean.toJSBoolean(isObject(j[tostring(k)])) then
                        assign_2 = Object.assign
                        v3 = {}
                        v4 = tostring(k)
                        v3[v4] = j[tostring(k)]

                        assign_2(v7, v3)
                    else
                        indexOf = Array.indexOf
                        v2 = Object.keys(v7)

                        if indexOf(v2, (tostring(k))) ~= -1 then
                            v2 = {v7[k], j[k]}
                            v7[k] = (mergeDeep(v2, v5))
                        else
                            assign = Object.assign
                            v3 = {}
                            v4 = tostring(k)
                            v3[v4] = j[tostring(k)]

                            assign(v7, v3)
                        end
                    end
                end
            end
        end
    end

    return v7
end

v1.mergeDeep = mergeDeep

function isObject(a1) -- Line: 98; upvalues: Boolean (val), Array (val)
    local v1 = Boolean.toJSBoolean(a1)

    if v1 then
        v1 = false

        if typeof(a1) == "table" then
            local v2 = Array.isArray(a1) and #a1 > 0
            v1 = not v2
        end
    end

    return v1
end

return v1