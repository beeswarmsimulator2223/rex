-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Users.getThumbnailsForUserIds
-- Decompile time: 0.99 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local getStandardSizeAvatarHeadShotRbxthumb = require(Parent.UserLib).Utils.getStandardSizeAvatarHeadShotRbxthumb
local FFlagAppChatUseProfileFrameThumbnail = require(AppChat.Flags.FFlagAppChatUseProfileFrameThumbnail)

return function(a1)
    -- Line: 8
    -- upvalues: Cryo (val), getStandardSizeAvatarHeadShotRbxthumb (val), FFlagAppChatUseProfileFrameThumbnail (val)
    return Cryo.List.map(
        a1,
        function(a1)
            -- Line: 9
            -- upvalues: getStandardSizeAvatarHeadShotRbxthumb (upval), FFlagAppChatUseProfileFrameThumbnail (upval)
            return getStandardSizeAvatarHeadShotRbxthumb(tostring(a1), FFlagAppChatUseProfileFrameThumbnail)
        end
    )
end