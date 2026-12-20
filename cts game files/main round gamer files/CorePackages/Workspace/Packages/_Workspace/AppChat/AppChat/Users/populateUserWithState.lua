-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Users.populateUserWithState
-- Decompile time: 1.18 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local getUserDisplayName = (require(AppChat.SocialLibraries)).User.getUserDisplayName
local getThumbnailsForUserIds = require(script.Parent.getThumbnailsForUserIds)

return function(a1, a2, a3)
    -- Line: 12
    -- upvalues: Cryo (val), getUserDisplayName (val), getThumbnailsForUserIds (val)
    -- types: a3: table?
    local join = Cryo.Dictionary.join
    local v1 = {isLocalUser = a1.LocalUserId == a2.id}
    local combinedName = if not a3 then getUserDisplayName(a1, a2) else a3.names.combinedName
    v1.displayName = combinedName
    v1.thumbnail = getThumbnailsForUserIds({a2.id})[1]

    return join(a2, v1)
end