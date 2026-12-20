-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.resolveListState
-- Decompile time: 4.66 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
require(Parent.AppChat.useConversationSearch)
require(script.Parent.ExpChatConversationListAdapter)

local isInboxInitialLoading = require(script.Parent.isInboxInitialLoading)

return function(a1, a2) -- Line: 43; upvalues: isInboxInitialLoading (val); types: a1: table
    local v1

    if a2 ~= nil then
        local items = a2.items
        v1 = {shouldOfferRetry = false, hasNoFriends = false, items = items}
        local isAwaitingResults = a2.isAwaitingResults and #items == 0
        v1.isInitialLoading = isAwaitingResults
        local hasError_2 = a2.hasError and #items == 0
        v1.shouldShowBlockingError = hasError_2
        local hasSearched = false

        if #items == 0 then
            hasSearched = not a2.isAwaitingResults and a2.hasSearched
        end

        v1.shouldShowEmptyState = hasSearched
        v1.isLoadingNextPage = a2.isFetching
        v1.oldestConversationIsFetched = a2.nextCursor == nil
        v1.listKey = ("List-%*"):format(a2.debouncedQuery)
        v1.loadNext = a2.loadNext

        return v1
    end

    local hasError = a1.hasError and a1.totalCount == 0
    v1 = {
        listKey = "List",
        items = a1.items,
        isInitialLoading = isInboxInitialLoading(a1.isFetching, a1.totalCount),
        shouldShowBlockingError = hasError,
    }
    local hasFetchedInitialPage = false

    if #a1.items == 0 then
        hasFetchedInitialPage = not a1.isFetching

        if hasFetchedInitialPage then
            hasFetchedInitialPage = true

            if not (0 < a1.totalCount) then
                hasFetchedInitialPage = a1.hasFetchedInitialPage or hasError
            end
        end
    end

    v1.shouldShowEmptyState = hasFetchedInitialPage
    v1.shouldOfferRetry = hasError
    v1.hasNoFriends = a1.totalCount == 0
    v1.isLoadingNextPage = a1.isFetchingNextPage
    v1.oldestConversationIsFetched = a1.oldestConversationIsFetched
    v1.loadNext = a1.loadNext

    return v1
end