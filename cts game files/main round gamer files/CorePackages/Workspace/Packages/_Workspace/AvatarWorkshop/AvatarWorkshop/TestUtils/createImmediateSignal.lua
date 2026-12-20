-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.TestUtils.createImmediateSignal
-- Decompile time: 7.24 ms

return function() -- Line: 13
    local u0 = {}
    local u1 = {}

    return {
        Event = {
            Connect = function(a1, a2) -- Line: 19; upvalues: u0 (val)
                local u2 = {}

                function u2.Disconnect() -- Line: 21; upvalues: u0 (upval), u2 (val)
                    u0[u2] = nil
                end

                u0[u2] = a2

                return u2
            end,
            Wait = function() -- Line: 28; upvalues: u1 (ref)
                table.insert(u1, (coroutine.running()))
                return coroutine.yield()
            end,
        },
        Fire = function(a1, ...) -- Line: 35; upvalues: u0 (val), u1 (ref)
            for i, j in table.clone(u0) do
                task.spawn(j, ...)
            end

            local v1 = u1
            u1 = {}

            for k, n in v1 do
                task.spawn(n, ...)
            end
        end,
    }
end