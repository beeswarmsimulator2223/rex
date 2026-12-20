-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.wry.context.context
-- Decompile time: 1.62 ms

local Parent = script.Parent.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local v1 = {}
local Slot = require(script.Parent.slot).Slot
v1.Slot = Slot
local bind = Slot.bind
local noContext = Slot.noContext
v1.bind = bind
v1.noContext = noContext
local setTimeout = LuauPolyfill.setTimeout

function v1.setTimeout(a1, a2) -- Line: 27; upvalues: setTimeout (val), bind (val); types: a1: function, a2: number
    return setTimeout(bind(a1), a2)
end

return v1