-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Recipients.Sources.createFriendRecipientList
-- Decompile time: 5.13 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local Signals = require(Parent.Signals)
local Recipient = require(ShareSheet.Recipients.Recipient)

require(ShareSheet.Types)

local function validateUserId(a1) -- Line: 27; types: a1: string
    if (tonumber(a1) or 0) <= 0 then
        error((("Friends returned an invalid user id: %*"):format(a1)))
    end
end

local function areSameRecipients(a1, a2) -- Line: 33; types: a1: table, a2: table
    if #a1 ~= #a2 then
        return false
    end

    for i, j in a1 do
        if a2[i] ~= j then
            return false
        end
    end

    return true
end

return function(a1) -- Line: 45; upvalues: Signals (val), Recipient (val), areSameRecipients (val); types: a1: table
    local u1 = {}
    local u6 = Signals.createComputed(
        function(a1_2) -- Line: 50; upvalues: a1 (val), u1 (val), Recipient (upval)
            local v1
            local v2 = {}
            local v3 = {}
            local userIds = (a1.getPage(a1_2)).userIds
            local v4 = nil
            local v5 = nil

            for i, j in userIds, v4, v5 do
                if (tonumber(j) or 0) <= 0 then
                    error((("Friends returned an invalid user id: %*"):format(j)))
                end

                if v3[j] then
                    error((("Duplicate user id in the friends page: %*"):format(j)))
                end

                v3[j] = true
                v1 = u1[j] or Recipient.fromUserId(j)
                u1[j] = v1

                table.insert(v2, v1)
            end

            return v2
        end,
        areSameRecipients
    )
    local u10 = Signals.createComputed(function(a1_2) -- Line: 67; upvalues: a1 (val), u6 (val)
        local v1 = a1.getPage(a1_2)
        return {
            recipients = u6(a1_2),
            status = v1.status,
            nextPageToken = v1.nextPageToken,
            isFetchingNextPage = v1.isFetchingNextPage,
        }
    end)

    return {
        getResult = u10,
        refresh = a1.refresh,
        search = a1.search,
        loadMore = function(a1_2) -- Line: 81; upvalues: u10 (val), a1 (val); types: a1_2: string
            local v1 = u10(false)

            if v1.nextPageToken == a1_2 and not v1.isFetchingNextPage then
                a1.fetchNextPage()
            end
        end,
    }
end