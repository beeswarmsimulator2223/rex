-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Conversation.getConversationDisplayPresence
-- Decompile time: 1.08 ms

local User = script:FindFirstAncestor("SocialLibraries").User
local presenceImageByPresence = require(User.presenceImageByPresence)
local getPresenceTextFromUser = require(User.getPresenceTextFromUser)
local getOtherParticipant = require(script.Parent.getOtherParticipant)

return function(a1, a2)
    -- Line: 8
    -- upvalues: getOtherParticipant (val), presenceImageByPresence (val), getPresenceTextFromUser (val)
    if a2.conversationType == "OneToOneConversation" then
        local v1 = getOtherParticipant(a1, a2.participants)

        if v1 then
            local v2 = a1.Users[v1]

            if v2 then
                return {
                    image = presenceImageByPresence[v2.presence],
                    text = getPresenceTextFromUser(v2),
                }
            end
        end
    end

    return nil
end