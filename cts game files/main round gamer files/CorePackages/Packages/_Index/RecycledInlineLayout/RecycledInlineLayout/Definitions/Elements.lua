-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Definitions.Elements
-- Decompile time: 3.51 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
require(RecycledInlineLayout.Types)

local u11 = not not _G.__DEV__
local u15 = setmetatable(
    {},
    {__mode = "k"}
)

local function warnUndeclared(a1, a2) -- Line: 15; upvalues: u15 (val); types: a1: table
    local v1
    local inherit = a1.inherit
    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i in a2, v2, v3 do
        if v4.props[i] == nil then
            if not inherit or not table.find(inherit, i) then
                v1 = u15[v4]

                if v1 == nil then
                    u15[v4] = {}
                end

                if not v1[i] then
                    v1[i] = true
                    warn((("RecycledInlineLayout: %* has no prop \"%*\", so it's ignored"):format(v4.name, i)))
                end
            end
        end
    end
end

local function splitKey(a1) -- Line: 32
    if a1 == nil then
        return nil, table.freeze({})
    end

    local key = a1.key

    if key == nil then
        return nil, table.freeze(table.clone(a1))
    end

    local v1 = table.clone(a1)
    v1.key = nil

    return (tostring(key)), table.freeze(v1)
end

return {
    createLeafElement = function(a1, a2) -- Line: 45; upvalues: splitKey (val), u11 (val), warnUndeclared (val)
        local v1, v2 = splitKey(a2)

        if u11 then
            warnUndeclared(a1, v2)
        end

        return table.freeze({type = "Leaf", definition = a1, key = v1, props = v2})
    end,
    createSpanElement = function(a1, a2, a3) -- Line: 58; upvalues: splitKey (val), u11 (val), warnUndeclared (val); types: a3: table?
        local v1, v2 = splitKey(a2)

        if u11 then
            warnUndeclared(a1, v2)
        end

        return table.freeze({
            type = "Span",
            definition = a1,
            key = v1,
            props = v2,
            children = table.freeze(
                table.clone(
                    a3 or {}
                )
            ),
        })
    end,
}