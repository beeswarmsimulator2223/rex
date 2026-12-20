-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarMood.TestHelpers.createFakeSignal
-- Decompile time: 1.41 ms

return function() -- Line: 5
    local u0 = {}
    return {
        Connect = function(a1, a2) -- Line: 9; upvalues: u0 (val)
            local u2 = {Connected = true}
            u0[u2] = a2

            function u2.Disconnect() -- Line: 12; upvalues: u2 (val), u0 (upval)
                u2.Connected = false
                u0[u2] = nil
            end

            return u2
        end,
        Fire = function(a1, ...) -- Line: 19; upvalues: u0 (val)
            local v1 = {}

            for i, j in u0 do
                v1[i] = j
            end

            for k, n in v1 do
                if k.Connected then
                    n(...)
                end
            end
        end,
        getListenerCount = function(a1) -- Line: 31; upvalues: u0 (val)
            local v1 = 0

            for i in u0 do
                v1 = v1 + 1
            end

            return v1
        end,
    }
end