-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.hooks.utils.useDeepMemo
-- Decompile time: 1.34 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent.Parent
local Parent = Parent_2.Parent
local useRef = (require(Parent.React)).useRef
local equal = require(Parent_2.jsutils.equal)

function v1.useDeepMemo(a1, a2) -- Line: 26; upvalues: useRef (val), equal (val); types: a1: function
    local v1 = useRef(nil)

    if not v1.current or not equal(a2, v1.current.key) then
        v1.current = {key = a2, value = a1()}
    end

    return v1.current.value
end

return v1