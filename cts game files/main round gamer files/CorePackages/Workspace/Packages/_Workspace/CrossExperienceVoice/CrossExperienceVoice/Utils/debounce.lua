-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Utils.debounce
-- Decompile time: 1.53 ms

return function(a1, a2) -- Line: 1; types: a1: function, a2: number
    local u2 = nil
    local u3 = a2 / 1000

    return {
        cancel = function() -- Line: 5; upvalues: u2 (ref)
            if u2 then
                task.cancel(u2)

                u2 = nil
            end
        end,
        call = function(...) -- Line: 11; upvalues: u2 (ref), u3 (val), a1 (val)
            local u0 = {}
            u0[1] = ...
            u2 = task.delay(
                u3,
                function() -- Line: 13; upvalues: a1 (upval), u0 (val)
                    a1(unpack(u0))
                end
            )
        end,
    }
end