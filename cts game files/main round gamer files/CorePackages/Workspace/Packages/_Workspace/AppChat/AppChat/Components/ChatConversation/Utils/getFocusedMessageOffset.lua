-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Utils.getFocusedMessageOffset
-- Decompile time: 0.65 ms

return function(a1, a2, a3, a4, a5) -- Line: 7; types: a1: number, a2: number, a3: number, a4: number, a5: number
    local v1 = a1 - a3
    local v2 = a1 + a2

    if not (v1 < a4) then
        local v3 = v2 - v1

        if not (a5 - a4 < v3) then
            if a5 < v2 then
                return a5 - v2
            end

            return 0
        end
    end

    return a4 - v1
end