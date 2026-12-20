-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.CallEndedSnackbar.getCallEndedMessage
-- Decompile time: 0.39 ms

local u0 = {
    LocalHangup = "You left the call",
    RemoteHangup = "Call ended",
    Missed = "Call missed",
    Declined = "Call declined",
    Failed = "Call failed",
    Canceled = "Call canceled",
    NoReason = "Call ended",
}
return function(a1) -- Line: 15; upvalues: u0 (val)
    return u0[a1.Name]
end