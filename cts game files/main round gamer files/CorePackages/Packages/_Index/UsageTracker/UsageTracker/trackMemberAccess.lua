-- Script path: game:GetService("CorePackages").Packages._Index.UsageTracker.UsageTracker.trackMemberAccess
-- Decompile time: 2.92 ms

local Parent = (script:FindFirstAncestor("UsageTracker")).Parent
local Cryo = require(Parent.Cryo)
local isReactComponent = require(script.Parent.isReactComponent)
local UsageGraph = require(script.Parent.UsageGraph)

return function(a1, a2, a3)
    -- Line: 11
    -- upvalues: isReactComponent (val), Cryo (val), UsageGraph (val)
    -- types: a1: string, a2: table, a3: function?
    local wrap
    local u3 = {}
    local u4 = {}
    local u6 = a3

    if not u6 then
        u6 = isReactComponent
    end

    function wrap(a1, a2)
        -- Line: 17
        -- upvalues: u6 (val), u3 (val), u4 (val), wrap (val), Cryo (upval)
        -- types: a1: string, a2: table
        local v1
        local u52 = {}
        local u53 = {}
        local v2 = nil
        local v3 = nil

        for i, j in a2, v2, v3 do
            if i ~= "__index" and typeof(i) == "string" then
                v1 = a1 .. "." .. i

                if u6(j) then
                    u3[v1] = {}
                    u52[i] = j
                elseif typeof(j) ~= "table" or u4[j] then
                    u53[i] = j
                else
                    u53[i] = (wrap(v1, j))
                end

                u4[j] = true
            end
        end

        return (setmetatable(
            u53,
            {
                __index = function(a1_2, a2) -- Line: 41; upvalues: u52 (val), u53 (val), a1 (val), u3 (upval), Cryo (upval)
                    local v1 = u52[a2]

                    if not v1 then
                        return (rawget(u53, a2))
                    end

                    local v2 = a1 .. "." .. a2
                    local v3, v4 = debug.info(2, "sl")
                    u3[v2] = (Cryo.List.join(
                        u3[v2],
                        {{dmPath = v3, lineNumber = v4}}
                    ))

                    return v1
                end,
            }
        ))
    end

    local v1 = wrap(a1, a2)
    v1[UsageGraph.UsageGraphKey] = u3

    return v1
end