-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.useInviteFriendsAreaBesideSideSheet
-- Decompile time: 0.91 ms

local Parent = script:FindFirstAncestor("GameInvite").Parent
require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local FFlagKeepSideSheetOpenBesideMenu = (require(Parent.SharedFlags)).FFlagKeepSideSheetOpenBesideMenu
local inviteFriendsBesideSideSheet = require(script.Parent.inviteFriendsBesideSideSheet)

local function getInviteFriendsArea(a1)
    -- Line: 13
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), inviteFriendsBesideSideSheet (val)
    if FFlagKeepSideSheetOpenBesideMenu then
        return (inviteFriendsBesideSideSheet.getInviteFriendsAreaBesideSideSheet(a1))
    end

    return nil
end

return function() -- Line: 21; upvalues: SignalsReact (val), getInviteFriendsArea (val)
    return SignalsReact.useSignalState(getInviteFriendsArea)
end