-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Recipients.Sources.createOneToOneFriendsRecipientList
-- Decompile time: 15.06 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local DataHydrationUtils = require(Parent.DataHydration.DataHydrationUtils)
local Friends = require(Parent.DataHydration.Friends)
local Signals = require(Parent.Signals)
local ListRecipientsStatus = require(ShareSheet.Recipients.ListRecipientsStatus)
local ShareSheetConstants = require(ShareSheet.ShareSheetConstants)

require(ShareSheet.Types)

local createFriendRecipientList = require(script.Parent.createFriendRecipientList)

local function createFriendsSearchRecipientList(a1)
    -- Line: 21
    -- upvalues: DataHydrationUtils (val), Signals (val), ListRecipientsStatus (val), Friends (val)
    -- upvalues: ShareSheetConstants (val), createFriendRecipientList (val)
    -- types: a1: string
    local u3 = DataHydrationUtils.getLocalPlayerUserId()
    local u10, u11 = Signals.createSignal({isFetchingNextPage = false, userIds = {}, status = ListRecipientsStatus.Loading})

    local function fetchPage(a1_2)
        -- Line: 29
        -- upvalues: u10 (val), u11 (val), ListRecipientsStatus (upval), Friends (upval), u3 (val), a1 (val)
        -- upvalues: ShareSheetConstants (upval)
        -- types: a1_2: string?
        local v1 = u10(false)
        local v2 = u11
        local v3 = {userIds = v1.userIds}
        local Loading = if a1_2 then
            ListRecipientsStatus.Ready
        else
            if not (#v1.userIds > 0) then
                ListRecipientsStatus.Loading
            else
                ListRecipientsStatus.Ready
        v3.status = Loading
        v3.nextPageToken = v1.nextPageToken
        v3.isFetchingNextPage = a1_2 ~= nil

        v2(v3)

        ;((Friends.Requests.SearchFriendsByQuery(
            u3,
            {
                query = a1,
                limit = ShareSheetConstants.FIntShareSheetFriendsSearchPageSize,
                cursor = a1_2,
            }
        )):andThen(function(a1)
            -- Line: 44
            -- upvalues: a1_2 (val), u10 (upval), u11 (upval), ListRecipientsStatus (upval)
            local v1 = if not a1_2 then {} else table.clone(u10(false).userIds)
            local v2 = {}

            for i, j in v1 do
                v2[j] = true
            end

            if a1 and a1.PageItems then
                local v3

                for k, n in a1.PageItems do
                    v3 = tostring(n.id)

                    if v3 ~= "-1" and not v2[v3] then
                        v2[v3] = true
                        table.insert(v1, v3)
                    end
                end
            end

            local NextCursor = if not a1 then nil else a1.NextCursor
            u11({
                isFetchingNextPage = false,
                userIds = v1,
                status = ListRecipientsStatus.Ready,
                nextPageToken = if NextCursor == "" then nil else NextCursor,
            })
        end)):catch(function() -- Line: 68; upvalues: u10 (upval), u11 (upval), ListRecipientsStatus (upval)
            local v1 = u10(false)
            u11({
                isFetchingNextPage = false,
                userIds = v1.userIds,
                status = ListRecipientsStatus.Failed,
                nextPageToken = v1.nextPageToken,
            })
        end)
    end

    return createFriendRecipientList({
        getPage = u10,
        fetchNextPage = function() -- Line: 81; upvalues: fetchPage (val), u10 (val)
            fetchPage(u10(false).nextPageToken)
        end,
        refresh = function() -- Line: 84; upvalues: fetchPage (val)
            fetchPage(nil)
        end,
    })
end

return function()
    -- Line: 91
    -- upvalues: Friends (val), Signals (val), ListRecipientsStatus (val), createFriendRecipientList (val)
    -- upvalues: createFriendsSearchRecipientList (val)
    local v1 = Friends.FriendsStore.get()
    local u5 = v1.GetAllFriends()
    local u7 = v1.GetAllFriendsStatus()

    return createFriendRecipientList({
        getPage = Signals.createComputed(function(a1) -- Line: 96; upvalues: u5 (val), u7 (val), ListRecipientsStatus (upval)
            local v1 = u5(a1)
            local v2 = u7(a1)
            local v3 = v2 == "Failed"
            local v4 = {}

            if v1 ~= nil then
                for i, j in v1.friends do
                    if j.id ~= "-1" then
                        table.insert(v4, j.id)
                    end
                end
            end

            local v5 = {userIds = v4}
            local Failed = if not v3 then
                if v1 ~= nil then ListRecipientsStatus.Ready else ListRecipientsStatus.Loading
            else
                ListRecipientsStatus.Failed
            v5.status = Failed
            v5.nextPageToken = if v1 == nil then
                nil
            else
                if not v1.hasMore then nil else v1.nextCursor
            local v6 = false

            if v1 ~= nil then
                v6 = v2 == "NotReady"
            end

            v5.isFetchingNextPage = v6

            return v5
        end),
        fetchNextPage = v1.FetchMoreFriends,
        refresh = function() -- Line: 124
        end,
        search = createFriendsSearchRecipientList,
    })
end