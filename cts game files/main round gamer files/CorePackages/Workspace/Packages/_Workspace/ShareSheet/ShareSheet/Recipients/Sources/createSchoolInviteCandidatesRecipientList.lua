-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Recipients.Sources.createSchoolInviteCandidatesRecipientList
-- Decompile time: 5.62 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local SchoolInviteCandidates = require(Parent.SchoolInviteCandidates)
local Signals = require(Parent.Signals)
local ListRecipientsStatus = require(ShareSheet.Recipients.ListRecipientsStatus)

require(ShareSheet.Types)

local createFriendRecipientList = require(script.Parent.createFriendRecipientList)

return function()
    -- Line: 14
    -- upvalues: LocalUserIdStore (val), SchoolInviteCandidates (val), Signals (val), ListRecipientsStatus (val)
    -- upvalues: createFriendRecipientList (val)
    local u3 = LocalUserIdStore.getCurrentUserId(false)
    assert(u3 ~= "", "School invite candidates require a local user id")

    local u13 = SchoolInviteCandidates.getInviteCandidatesStore(false)
    local u17 = u13.getInviteCandidates(u3)

    return createFriendRecipientList({
        getPage = Signals.createComputed(function(a1) -- Line: 20; upvalues: u17 (val), ListRecipientsStatus (upval)
            local v1 = u17.data(a1)
            local v2 = {}

            if v1 ~= nil then
                for i, j in v1 do
                    table.insert(v2, j.userId)
                end
            end

            local v3 = {isFetchingNextPage = false, userIds = v2}
            local Failed = if u17.status(a1) ~= "Failed" then
                if v1 ~= nil then ListRecipientsStatus.Ready else ListRecipientsStatus.Loading
            else
                ListRecipientsStatus.Failed
            v3.status = Failed

            return v3
        end),
        fetchNextPage = function() -- Line: 43
        end,
        refresh = function() -- Line: 45; upvalues: u13 (val), u3 (val)
            u13.getInviteCandidates(u3)
        end,
    })
end