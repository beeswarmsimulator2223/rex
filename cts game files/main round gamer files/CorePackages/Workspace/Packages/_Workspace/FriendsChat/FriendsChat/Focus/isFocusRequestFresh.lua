-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Focus.isFocusRequestFresh
-- Decompile time: 0.53 ms

return function(a1, a2, a3) -- Line: 10; types: a1: number?, a2: number, a3: number
    if a1 == nil then
        return false
    end

    return a2 - a1 <= a3
end