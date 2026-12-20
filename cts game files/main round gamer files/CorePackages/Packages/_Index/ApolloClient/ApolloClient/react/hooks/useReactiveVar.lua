-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.hooks.useReactiveVar
-- Decompile time: 1.51 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local useEffect = React.useEffect
local useState = React.useState

require(Parent_2.cache)

local u14 = {__value = "nil placeholder"}

function v1.useReactiveVar(a1) -- Line: 25; upvalues: useState (val), useEffect (val), u14 (val)
    local u6
    local u2 = a1()
    _, u6 = useState(u2)
    local v1 = {u2 or u14}

    useEffect(
        function() -- Line: 34; upvalues: a1 (val), u2 (val), u6 (val)
            local v1 = a1()

            if u2 == v1 then
                return a1:onNextChange(u6)
            end

            u6(v1)
        end,
        v1
    )

    return u2
end

return v1