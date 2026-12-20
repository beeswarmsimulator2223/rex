-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.composeStyleVariant
-- Decompile time: 3.00 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)

require(Foundation.Components.Types)

local function tagToTable(a1) -- Line: 11
    if type(a1) == "string" then
        return {[a1] = true}
    end

    return a1
end

local function mergeTags(a1, a2) -- Line: 20; upvalues: Dash (val)
    if not a1 then
        return a2
    end

    if not a2 then
        return a1
    end

    if type(a1) ~= "table" and type(a2) ~= "table" then
        return (("%* %*"):format(a1, a2))
    end

    return Dash.join(
        if type(a1) ~= "string" then a1 else {[a1] = true},
        if type(a2) ~= "string" then a2 else {[a2] = true}
    )
end

local function mergeProps(a1, a2) -- Line: 40; upvalues: Dash (val), mergeTags (val); types: a1: table, a2: table
    local v1 = Dash.join(a1, a2)
    v1.tag = mergeTags(a1.tag, a2.tag)

    return v1
end

function composeStyleVariant(a1, ...) -- Line: 48; upvalues: Dash (val), mergeTags (val); types: a1: table
    local u4 = Dash.copy(a1)
    Dash.forEachArgs(
        function(a1) -- Line: 50; upvalues: u4 (val), Dash (upval), mergeTags (upval)
            local v1, v2

            if a1 == nil then
                return
            end

            local v3 = nil
            local v4 = nil

            for i, j in a1, v3, v4 do
                v2 = u4[i] or {}
                v1 = Dash.join(v2, j)
                v1.tag = mergeTags(v2.tag, j.tag)
                u4[i] = v1
            end
        end,
        ...
    )

    return u4
end

return composeStyleVariant