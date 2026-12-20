-- Script path: game:GetService("CorePackages").Packages._Index.Signal.Signal.createReadableSignal
-- Decompile time: 0.54 ms

local createSignal = require(script.Parent.createSignal)
return function(a1) -- Line: 30; upvalues: createSignal (val)
    local u2, u3 = createSignal()
    local u4 = a1

    return {
        subscribe = function(a1, a2) -- Line: 35; upvalues: u2 (val); types: a1: table, a2: function
            return u2:subscribe(a2)
        end,
        getValue = function(a1) -- Line: 39; upvalues: u4 (ref); types: a1: table
            return u4
        end,
    },
        function(a1) -- Line: 43; upvalues: u4 (ref), u3 (val); types: a1: userdata
            u4 = a1
            u3(a1)
        end
end