-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.debounce
-- Decompile time: 0.95 ms

return function(a1, a2) -- Line: 1; types: a2: number?
    local u2 = 0
    return function(...) -- Line: 3; upvalues: u2 (ref), a2 (val), a1 (val)
        local u0 = {}
        u0[1] = ...
        local u3 = time()
        u2 = u3

        task.delay(
            a2,
            function() -- Line: 7; upvalues: u2 (upval), u3 (val), a1 (upval), u0 (val)
                if u2 == u3 then
                    a1(unpack(u0))
                end
            end
        )
    end
end