-- Script path: game:GetService("CorePackages").Packages._Index.Signal.Signal.createSignal
-- Decompile time: 1.37 ms

require(script.Parent.types)
return function() -- Line: 25
    local u0 = {}
    local u1 = {}
    local u2 = false

    return {
        subscribe = function(a1, a2) -- Line: 31; upvalues: u2 (ref), u0 (val), u1 (val)
            local u2_2 = {unsubscribed = false, callback = a2}

            if not u2 or u0[a2] then
                u0[a2] = u2_2
            else
                u1[a2] = u2_2
            end

            return {
                unsubscribe = function(a1) -- Line: 45; upvalues: u2_2 (val), u0 (upval), a2 (val), u1 (upval)
                    u2_2.unsubscribed = true
                    u0[a2] = nil
                    u1[a2] = nil
                end,
            }
        end,
    },
        function(a1) -- Line: 56; upvalues: u2 (ref), u0 (val), u1 (val); types: a1: userdata
            u2 = true

            for i, j in u0 do
                if not j.unsubscribed and not u1[i] then
                    i(a1)
                end
            end

            u2 = false

            for k, n in u1 do
                u0[k] = n
            end

            table.clear(u1)
        end
end