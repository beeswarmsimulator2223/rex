-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.hooks.utils.useAfterFastRefresh
-- Decompile time: 1.21 ms

local v1 = {}
local Parent = script.Parent.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local useEffect = React.useEffect
local useRef = React.useRef

function v1.useAfterFastRefresh(a1) -- Line: 16; upvalues: useRef (val), useEffect (val); types: a1: function
    if _G.__DEV__ then
        local u5 = useRef(false)
        useEffect(
            function() -- Line: 19; upvalues: u5 (val)
                return function() -- Line: 20; upvalues: u5 (upval)
                    u5.current = true
                end
            end,
            {}
        )

        useEffect(
            function() -- Line: 24; upvalues: u5 (val), a1 (val)
                if u5.current == true then
                    u5.current = false
                    a1()
                end
            end,
            {}
        )
    end
end

return v1