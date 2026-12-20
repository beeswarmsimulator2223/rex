-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.ThrottleFunctionCall
-- Decompile time: 0.76 ms

return function(a1, a2) -- Line: 1
    local u2 = false
    return function(...) -- Line: 3; upvalues: u2 (ref), a1 (val), a2 (val)
        if u2 then
            return
        end

        u2 = true
        task.delay(
            a1,
            function() -- Line: 8; upvalues: u2 (upval)
                u2 = false
            end
        )

        return a2(...)
    end
end