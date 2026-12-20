-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Utils.debounce
-- Decompile time: 0.84 ms

return function(a1, a2) -- Line: 2
    local u2 = 0
    return function(...) -- Line: 4; upvalues: u2 (ref), a2 (val), a1 (val)
        local u0 = {}
        u0[1] = ...
        local u3 = time()
        u2 = u3

        delay(
            a2,
            function() -- Line: 8; upvalues: u2 (upval), u3 (val), a1 (upval), u0 (val)
                if u2 == u3 then
                    a1(unpack(u0))
                end
            end
        )
    end
end