-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.Helpers.applyBubbleChatMessagePropertiesText
-- Decompile time: 0.77 ms

return function(a1, a2, a3) -- Line: 1; types: a1: string?, a2: string?, a3: userdata?
    if a3 and a3:IsA("TextChatMessageProperties") then
        if a3.Text ~= "" then
            a1 = a3.Text
        end

        if a3.Translation ~= "" then
            return a1, a3.Translation
        end
    end

    return a1, a2
end