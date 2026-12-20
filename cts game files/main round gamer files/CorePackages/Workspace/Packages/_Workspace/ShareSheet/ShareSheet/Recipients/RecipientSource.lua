-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Recipients.RecipientSource
-- Decompile time: 1.08 ms

local v1 = {
    ChatInbox = "chatInbox",
    OneToOneFriends = "oneToOneFriends",
    SchoolInviteCandidates = "schoolInviteCandidates",
}
local u1 = {}

for i, j in v1 do
    u1[j] = true
end

return {
    RecipientSource = v1,
    DefaultRecipientSource = v1.ChatInbox,
    isValidRecipientSource = function(a1) -- Line: 16; upvalues: u1 (val); types: a1: string
        return u1[a1] == true
    end,
}