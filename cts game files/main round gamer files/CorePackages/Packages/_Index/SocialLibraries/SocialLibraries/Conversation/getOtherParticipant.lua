-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Conversation.getOtherParticipant
-- Decompile time: 0.33 ms

return function(a1, a2) -- Line: 1
    local LocalUserId = a1.LocalUserId

    for i, v in ipairs(a2) do
        if v ~= LocalUserId then
            return v
        end
    end
end