-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.canPopParentStack
-- Decompile time: 0.78 ms

return function(a1) -- Line: 6
    if a1 and a1._dangerouslyGetParent then
        local v1 = a1._dangerouslyGetParent()
        local state = v1 and v1.state

        if state and state.routes then
            return #state.routes > 1
        end

        return false
    end

    return false
end