-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.getConversationInputPlaceholder
-- Decompile time: 0.69 ms

return function(a1, a2, a3, a4) -- Line: 21; types: a1: table, a3: function, a4: userdata
    if a1.isTouch then
        return a3("CoreScripts.TextChat.InputBar.Hint.Touch")
    end

    return a3(
        "CoreScripts.TextChat.InputBar.Hint.MouseKeyboard",
        {KEY = a4:GetStringForKeyCode(a2)}
    )
end