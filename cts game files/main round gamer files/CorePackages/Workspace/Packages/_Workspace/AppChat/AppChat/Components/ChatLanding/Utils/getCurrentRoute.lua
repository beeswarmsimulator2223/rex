-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.Utils.getCurrentRoute
-- Decompile time: 0.48 ms

return function(a1) -- Line: 1
    local v1

    while a1 do
        if not a1.index or not a1.routes then
            break
        end

        v1 = a1.routes[a1.index]
    end

    return a1
end