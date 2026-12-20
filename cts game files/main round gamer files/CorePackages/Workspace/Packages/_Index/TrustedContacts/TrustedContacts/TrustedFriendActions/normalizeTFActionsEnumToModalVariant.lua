-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.TrustedFriendActions.normalizeTFActionsEnumToModalVariant
-- Decompile time: 1.48 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local TrustedConnectionStatus = require(TrustedContacts.Enums).TrustedConnectionStatus
local TFActionsEnum = require(script.Parent.TFActionsEnum)
local u14 = {}
u14[TFActionsEnum.RemoveTrustedConnection] = TrustedConnectionStatus.TrustedFriends
u14[TFActionsEnum.AddTrustedConnectionViaLink] = TrustedConnectionStatus.Friends
u14[TFActionsEnum.AddTrustedFriendDoubleOptin] = TrustedConnectionStatus.Friends
u14[TFActionsEnum.AddTrustedFriendWithVpc] = TrustedConnectionStatus.Friends
u14[TFActionsEnum.PendingTrustedConnection] = TrustedConnectionStatus.Friends
u14[TFActionsEnum.AcceptTrustedFriendViaLinkWithVpcRecipient] = TrustedConnectionStatus.RequestReceived
u14[TFActionsEnum.AcceptTrustedFriendWithVpcRecipient] = TrustedConnectionStatus.RequestReceived
u14[TFActionsEnum.AcceptTrustedFriendViaLink] = TrustedConnectionStatus.RequestReceived
u14[TFActionsEnum.AcceptTrustedFriend] = TrustedConnectionStatus.RequestReceived
u14[TFActionsEnum.AcceptTrustedFriendInvalid] = TrustedConnectionStatus.RequestReceived
u14[TFActionsEnum.PendingIncomingTrustedConnection] = TrustedConnectionStatus.RequestReceived

return function(a1) -- Line: 24; upvalues: u14 (val)
    return u14[a1]
end