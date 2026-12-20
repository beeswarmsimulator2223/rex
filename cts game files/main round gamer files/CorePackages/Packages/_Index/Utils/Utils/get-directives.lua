-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils["get-directives"]
-- Decompile time: 6.18 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}

require(Parent.GraphQL)

local getArgumentValues = require(script.Parent.getArgumentValues).getArgumentValues

local function getDirectivesInExtensions(a1, a2) -- Line: 95; upvalues: Array (val), Object (val)
    return (Array.reduce(
        if a2 == nil then {"directives"} else a2,
        function(a1, a2) -- Line: 104; upvalues: Object (upval)
            if a1 ~= Object.None and a1 ~= nil then
                return a1[a2]
            end

            return nil
        end,
        if typeof(a1) ~= "table" then Object.None else if not a1.extensions then Object.None else a1.extensions
    ))
end

v1.getDirectivesInExtensions = getDirectivesInExtensions

local function _getDirectiveInExtensions(a1, a2) -- Line: 121; upvalues: Array (val); types: a2: string
    local v1 = Array.filter(
        a1,
        function(a1) -- Line: 125; upvalues: a2 (val)
            return a1.name == a2
        end
    )

    if #v1 == 0 then
        return nil
    end

    return (Array.map(
        v1,
        function(a1) -- Line: 134
            if a1.args ~= nil then
                return a1.args
            end

            return {}
        end
    ))
end

local function getDirectiveInExtensions(a1, a2, a3)
    -- Line: 141
    -- upvalues: Array (val), Object (val), Boolean (val), _getDirectiveInExtensions (val)
    -- types: a2: string
    local v1, v2
    local v3 = Array.reduce(
        if a3 == nil then {"directives"} else a3,
        function(a1, a2) -- Line: 151; upvalues: Object (upval)
            if a1 ~= Object.None and a1 ~= nil then
                return a1[a2]
            end

            return nil
        end,
        if typeof(a1) ~= "table" then Object.None else if not a1.extensions then Object.None else a1.extensions
    )

    if v3 == nil then
        return nil
    end

    if Boolean.toJSBoolean(Array.isArray(v3)) then
        return (_getDirectiveInExtensions(v3, a2))
    end

    local v4 = {}

    for i, j in Object.entries(v3) do
        v1, v2 = table.unpack(j, 1, 2)

        if not Boolean.toJSBoolean(Array.isArray(v2)) then
            table.insert(
                v4,
                {name = v1, args = v2}
            )
        else
            for k, n in v2 do
                table.insert(
                    v4,
                    {name = v1, args = n}
                )
            end
        end
    end

    return (_getDirectiveInExtensions(v4, a2))
end

v1.getDirectiveInExtensions = getDirectiveInExtensions

function v1:getDirectives(a2, a3)
    -- Line: 214
    -- upvalues: getDirectivesInExtensions (val), Boolean (val), Array (val), Object (val), getArgumentValues (val)
    local v1
    local v2 = getDirectivesInExtensions(
        a2,
        if a3 == nil then {"directives"} else a3
    )

    if v2 ~= nil and #v2 > 0 then
        return v2
    end

    local v3 = Array.reduce(
        if not Boolean.toJSBoolean(if not Boolean.toJSBoolean(self) then self else self.getDirectives) then
            {}
        else
            self:getDirectives(),
        function(a1, a2) -- Line: 237
            local name = a2.name
            a1[tostring(name)] = a2

            return a1
        end,
        {}
    )
    local v4 = {}

    if Boolean.toJSBoolean(a2.astNode) then
        table.insert(v4, a2.astNode)
    end

    if Array.indexOf(Object.keys(a2), "extensionASTNodes") ~= -1
        and Boolean.toJSBoolean(a2.extensionASTNodes) then
        v4 = Array.concat(
            {},
            v4,
            a2.extensionASTNodes
        )
    end

    local v5 = {}
    local v6 = nil
    local v7 = nil

    for i, j in v4, v6, v7 do
        if Boolean.toJSBoolean(j.directives) then
            for k, n in j.directives do
                v1 = v3[tostring(n.name.value)]

                if Boolean.toJSBoolean(v1) then
                    table.insert(
                        v5,
                        {name = n.name.value, args = getArgumentValues(v1, n)}
                    )
                end
            end
        end
    end

    return v5
end

function v1:getDirective(a2, a3, a4)
    -- Line: 278
    -- upvalues: getDirectiveInExtensions (val), Boolean (val), Array (val), Object (val), getArgumentValues (val)
    -- types: a3: string
    local v1
    local v2 = getDirectiveInExtensions(
        a2,
        a3,
        if a4 == nil then {"directives"} else a4
    )

    if v2 ~= nil then
        return v2
    end

    local toJSBoolean = Boolean.toJSBoolean

    if (if not toJSBoolean(if not Boolean.toJSBoolean(self) then self else self.getDirective) then
        nil
    else
        self:getDirective(a3))
        == nil then
        return nil
    end

    local v3 = {}

    if Boolean.toJSBoolean(a2.astNode) then
        table.insert(v3, a2.astNode)
    end

    if Array.indexOf(Object.keys(a2), "extensionASTNodes") ~= -1
        and Boolean.toJSBoolean(a2.extensionASTNodes) then
        v3 = Array.concat(
            {},
            v3,
            a2.extensionASTNodes
        )
    end

    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in v3, v5, v6 do
        if Boolean.toJSBoolean(j.directives) then
            for k, n in j.directives do
                if n.name.value == a3 then
                    table.insert(v4, (getArgumentValues(v1, n)))
                end
            end
        end
    end

    if not Boolean.toJSBoolean(#v4) then
        return nil
    end

    return v4
end

return v1