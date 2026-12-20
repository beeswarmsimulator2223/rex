-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.User.getUserDisplayPresence
-- Decompile time: 0.31 ms

local getPresenceTextFromUser = require(script.Parent.getPresenceTextFromUser)
local presenceImageByPresence = require(script.Parent.presenceImageByPresence)

return function(a1) -- Line: 4; upvalues: getPresenceTextFromUser (val), presenceImageByPresence (val)
    return {text = getPresenceTextFromUser(a1), image = presenceImageByPresence[a1.presence]}
end