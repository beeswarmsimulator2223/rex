-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.EventConnection
-- Decompile time: 0.67 ms

local Parent = (script:FindFirstAncestor("ReactUtils")).Parent
require(Parent.GoodSignal)

local useEventConnection = require(script.Parent.useEventConnection)

return function(a1) -- Line: 26; upvalues: useEventConnection (val); types: a1: table
    useEventConnection(
        a1.event,
        a1.callback,
        {a1.event, a1.callback}
    )
end