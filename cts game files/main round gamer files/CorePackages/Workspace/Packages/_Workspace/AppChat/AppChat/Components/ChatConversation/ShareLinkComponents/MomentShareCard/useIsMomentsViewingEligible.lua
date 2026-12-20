-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.MomentShareCard.useIsMomentsViewingEligible
-- Decompile time: 1.02 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local SharedFlags = require(Parent.SharedFlags)
local SignalsReact = require(Parent.SignalsReact)
local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local GetMomentsCapabilities = require(Parent.MomentsCommon.GetMomentsCapabilities)

return function() -- Line: 14; upvalues: SignalsReact (val), GetMomentsCapabilities (val), FFlagEnableArgus (val)
    local v1 = SignalsReact.useSignalState((GetMomentsCapabilities(false)).getHasMomentsAccess)
    return FFlagEnableArgus and v1
end