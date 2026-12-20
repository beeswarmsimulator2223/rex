-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.cycles
-- Decompile time: 2.23 ms

local cycles
local Parent = script.Parent

require(Parent.Types)

local includes = require(Parent.includes)
local keys = require(Parent.keys)
local sort = table.sort

local function getDefaultCycles() -- Line: 19
    return {nextRef = 1, visited = {}, refs = {}, omit = {}}
end

function cycles(a1, a2, a3)
    -- Line: 41
    -- upvalues: getDefaultCycles (val), keys (val), sort (val), includes (val), cycles (val)
    -- types: a2: number?
    local v1

    if a2 == -1 then
        return a3
    end

    if typeof(a1) ~= "table" then
        return nil
    end

    local v2 = a3 or getDefaultCycles()

    if v2.visited[a1] then
        if not v2.refs[a1] then
            v2.refs[a1] = v2.nextRef
            v2.nextRef = v2.nextRef + 1
        end

        return nil
    end

    v2.visited[a1] = true
    local v3 = keys(a1)

    sort(
        v3,
        function(a1, a2) -- Line: 62
            if typeof(a1) == "number" and typeof(a2) == "number" then
                return a1 < a2
            end

            return (tostring(a1)) < tostring(a2)
        end
    )

    for i, v in ipairs(v3) do
        v1 = a1[v]

        if not includes(v2.omit, v) then
            if not a2 then
                cycles(v, nil, v2)
                cycles(v1, nil, v2)
            else
                cycles(v, a2 - 1, v2)
                cycles(v1, a2 - 1, v2)
            end
        end
    end

    return v2
end

return cycles