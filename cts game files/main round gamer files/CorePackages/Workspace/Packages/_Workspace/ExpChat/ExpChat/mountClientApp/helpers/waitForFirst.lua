-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.mountClientApp.helpers.waitForFirst
-- Decompile time: 1.03 ms

return function(...) -- Line: 1
    local BindableEvent = Instance.new("BindableEvent")
    local u3 = {}
    u3[1] = ...
    local v1 = #u3

    for i = 1, v1 do
        u3[i] = (u3[i]:Connect(function(...) -- Line: 5; upvalues: u3 (val), BindableEvent (val)
            local v1 = #u3

            for i = 1, v1 do
                u3[i]:Disconnect()
            end

            return BindableEvent:Fire(...)
        end))
    end

    return BindableEvent.Event:Wait()
end