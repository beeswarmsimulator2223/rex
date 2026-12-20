-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Message.BubbleEnvelopes.getReplyQuote
-- Decompile time: 0.85 ms

return function(a1, a2) -- Line: 22
    local v1 = a2 or a1

    if v1 == nil then
        return nil
    end

    if v1.type ~= "system" and v1.visibility ~= "hidden" then
        if v1.status ~= "Moderated" and v1.status ~= "Failed" then
            local content = v1.content

            if type(content) == "string" and content ~= "" then
                return content
            end

            return nil
        end

        return nil
    end

    return nil
end