-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Utility.debounce
-- Decompile time: 1.26 ms

return function(a1, a2) -- Line: 1
    local u2 = 0
    return function(...) -- Line: 3; upvalues: u2 (ref), a2 (val), a1 (val)
        local u0 = {}
        u0[1] = ...
        local u3 = time()
        u2 = u3

        delay(
            a2,
            function() -- Line: 7; upvalues: u2 (upval), u3 (val), a1 (upval), u0 (val)
                if u2 == u3 then
                    a1(unpack(u0))
                end
            end
        )
    end
end