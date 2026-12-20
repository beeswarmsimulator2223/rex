-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.Helpers.debounce
-- Decompile time: 0.69 ms

return function(a1, a2) -- Line: 1
    local u2 = false
    return function(...) -- Line: 4; upvalues: u2 (ref), a1 (val), a2 (val)
        if u2 then
            return
        end

        u2 = true
        a1(...)

        task.delay(
            a2,
            function() -- Line: 10; upvalues: u2 (upval)
                u2 = false
            end
        )
    end
end