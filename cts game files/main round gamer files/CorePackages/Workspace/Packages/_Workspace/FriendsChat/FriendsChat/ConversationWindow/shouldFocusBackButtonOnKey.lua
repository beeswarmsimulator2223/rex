-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.shouldFocusBackButtonOnKey
-- Decompile time: 0.57 ms

local u0 = {[Enum.KeyCode.Up] = true, [Enum.KeyCode.DPadUp] = true}
return function(a1, a2, a3) -- Line: 14; upvalues: u0 (val); types: a2: boolean, a3: string?
    if not u0[a1] or not a2 then
        return false
    end

    local v1 = true

    if a3 ~= nil then
        v1 = a3 == ""
    end

    return v1
end