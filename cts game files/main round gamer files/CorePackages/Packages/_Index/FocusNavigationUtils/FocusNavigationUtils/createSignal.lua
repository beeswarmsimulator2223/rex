-- Script path: game:GetService("CorePackages").Packages._Index.FocusNavigationUtils.FocusNavigationUtils.createSignal
-- Decompile time: 1.36 ms

return function(a1) -- Line: 29
    local u1 = {}
    local u2 = {}
    local u3 = a1
    local u4 = false

    return {
        subscribe = function(a1, a2) -- Line: 36; upvalues: u4 (ref), u1 (val), u2 (val); types: a1: table
            local u2_2 = {unsubscribed = false, callback = a2}

            if not u4 or u1[a2] then
                u1[a2] = u2_2
            else
                u2[a2] = u2_2
            end

            return {
                unsubscribe = function(a1) -- Line: 50; upvalues: u2_2 (val), u1 (upval), a2 (val), u2 (upval); types: a1: table
                    u2_2.unsubscribed = true
                    u1[a2] = nil
                    u2[a2] = nil
                end,
            }
        end,
        getValue = function(a1) -- Line: 61; upvalues: u3 (ref); types: a1: table
            return u3
        end,
    },
        function(a1) -- Line: 65; upvalues: u3 (ref), u4 (ref), u1 (val), u2 (val); types: a1: userdata
            u3 = a1
            u4 = true

            for i, j in u1 do
                if not j.unsubscribed and not u2[i] then
                    i(a1)
                end
            end

            u4 = false

            for k, n in u2 do
                u1[k] = n
            end

            table.clear(u2)
        end
end