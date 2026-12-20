-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.Bindings
-- Decompile time: 2.78 ms

local ReactUtils = script:FindFirstAncestor("ReactUtils")
local React = require(ReactUtils.Parent.React)
local u9 = {}

function u9:map(a2) -- Line: 27; types: a2: function
    return self:map(a2)
end

function u9.binding(a1) -- Line: 32
    return a1
end

function u9.useBinding(a1) -- Line: 36; upvalues: React (val), u9 (val)
    local v1, v2 = React.useBinding(a1)
    return (u9.binding(v1)), v2
end

function u9.createBinding(a1) -- Line: 41; upvalues: React (val), u9 (val)
    local v1, v2 = React.createBinding(a1)
    return (u9.binding(v1)), v2
end

function u9.joinBindings2(a1, a2) -- Line: 46; upvalues: u9 (val), React (val); types: a1: table, a2: table
    return u9.binding(
        React.joinBindings({first = a1, second = a2})
    )
end

function u9.mapBindings2(a1, a2, a3)
    -- Line: 53
    -- upvalues: u9 (val), React (val)
    -- types: a1: table, a2: table, a3: function
    return u9.map(
        u9.binding(
            React.joinBindings({first = a1, second = a2})
        ),
        function(a1) -- Line: 59; upvalues: a3 (val)
            return a3(a1.first, a1.second)
        end
    )
end

function u9.joinBindings3(a1, a2, a3)
    -- Line: 65
    -- upvalues: u9 (val), React (val)
    -- types: a1: table, a2: table, a3: table
    return u9.binding(
        React.joinBindings({first = a1, second = a2, third = a3})
    )
end

function u9.mapBindings3(a1, a2, a3, a4)
    -- Line: 77
    -- upvalues: u9 (val), React (val)
    -- types: a1: table, a2: table, a3: table, a4: function
    return u9.map(
        u9.binding(
            React.joinBindings({first = a1, second = a2, third = a3})
        ),
        function(a1) -- Line: 89; upvalues: a4 (val)
            return a4(a1.first, a1.second, a1.third)
        end
    )
end

function u9.mapBindings4(a1, a2, a3, a4, a5)
    -- Line: 95
    -- upvalues: u9 (val), React (val)
    -- types: a1: table, a2: table, a3: table, a4: table, a5: function
    return u9.map(
        u9.binding(
            React.joinBindings({first = a1, second = a2, third = a3, fourth = a4})
        ),
        function(a1) -- Line: 109; upvalues: a5 (val)
            return a5(a1.first, a1.second, a1.third, a1.fourth)
        end
    )
end

return u9