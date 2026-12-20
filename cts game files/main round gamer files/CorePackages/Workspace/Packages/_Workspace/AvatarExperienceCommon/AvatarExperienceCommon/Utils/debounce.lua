-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.debounce
-- Decompile time: 0.82 ms

return function(a1, a2) -- Line: 1; types: a2: number?
    local u2 = nil
    local u3 = a2 or 0.5

    return function(...) -- Line: 5; upvalues: u2 (ref), u3 (val), a1 (val)
        local u0 = {}
        u0[1] = ...

        if u2 then
            task.cancel(u2)
        end

        u2 = task.delay(
            u3,
            function() -- Line: 12; upvalues: a1 (upval), u0 (val), u2 (upval)
                a1(unpack(u0))

                u2 = nil
            end
        )
    end
end