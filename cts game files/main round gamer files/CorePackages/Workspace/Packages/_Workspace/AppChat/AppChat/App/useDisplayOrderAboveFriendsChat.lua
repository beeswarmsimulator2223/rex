-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.useDisplayOrderAboveFriendsChat
-- Decompile time: 0.83 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local useIsChatBesideSideSheet = require(AppChat.App.useIsChatBesideSideSheet)

return function() -- Line: 8; upvalues: useIsChatBesideSideSheet (val), Parent (val)
    if not useIsChatBesideSideSheet() then
        return nil
    end

    return require(Parent.InExperienceSideSheetStore.Constants).FriendsChatOverlayDisplayOrder
end