-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Utility.createSignal
-- Decompile time: 0.98 ms

return function() -- Line: 11
    local u0 = {}
    local u1 = {}
    local u2 = false

    return {
        subscribe = function(a1, a2) -- Line: 16; upvalues: u2 (ref), u0 (val), u1 (val)
            assert(typeof(a2) == "function", "Can only subscribe to signals with a function.")

            local u11 = {disconnected = false, callback = a2}

            if u2 and not u0[a2] then
                u1[a2] = u11
            end

            u0[a2] = u11

            return function() -- Line: 32; upvalues: u11 (val), u0 (upval), a2 (val), u1 (upval)
                assert(not u11.disconnected, "Listeners can only be disconnected once.")

                u11.disconnected = true
                u0[a2] = nil
                u1[a2] = nil
            end
        end,
        fire = function(a1, ...) -- Line: 43; upvalues: u2 (ref), u0 (val), u1 (val)
            u2 = true

            for k, v in pairs(u0) do
                if not v.disconnected and not u1[k] then
                    k(...)
                end
            end

            u2 = false

            for k2, i in pairs(u1) do
                u1[k2] = nil
            end
        end,
    }
end