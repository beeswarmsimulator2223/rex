-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getModeratedMaskText
-- Decompile time: 1.27 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local SharedFlags = require(Parent.SharedFlags)
local FIntFriendsChatModeratedMaskMinLength = SharedFlags.FIntFriendsChatModeratedMaskMinLength
local FIntFriendsChatModeratedMaskMaxLength = SharedFlags.FIntFriendsChatModeratedMaskMaxLength

return function(a1)
    -- Line: 17
    -- upvalues: FIntFriendsChatModeratedMaskMaxLength (val), FIntFriendsChatModeratedMaskMinLength (val)
    -- types: a1: string
    return string.rep("#", FIntFriendsChatModeratedMaskMinLength + string.byte(a1, #a1) % (FIntFriendsChatModeratedMaskMaxLength - FIntFriendsChatModeratedMaskMinLength + 1))
end