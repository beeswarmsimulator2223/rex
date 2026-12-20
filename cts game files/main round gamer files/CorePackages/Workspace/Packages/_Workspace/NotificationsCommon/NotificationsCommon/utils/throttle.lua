-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.utils.throttle
-- Decompile time: 0.80 ms

return function(a1, a2) -- Line: 1; types: a2: number?
    local u2 = false
    local u3 = a2 or 1

    return function(...) -- Line: 4; upvalues: u2 (ref), a1 (val), u3 (val)
        if u2 then
            return
        end

        u2 = true
        a1(...)

        task.delay(
            u3,
            function() -- Line: 10; upvalues: u2 (upval)
                u2 = false
            end
        )
    end
end