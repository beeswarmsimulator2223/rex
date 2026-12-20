-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.PeoplePicker.usePeoplePickerViewModel
-- Decompile time: 2.54 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local React = require(Parent.React)

require(script.Parent.PeoplePickerHeader.PeoplePickerHeaderContainer)
require(script.Parent.PeoplePickerList.PeoplePickerListContainer)

local usePeoplePickerPagination = require(script.Parent.usePeoplePickerPagination)
require(script.Parent.usePeoplePickerSearch)
require(ShareSheet.Recipients.Recipient)
require(ShareSheet.Types)

return function(a1) -- Line: 37; upvalues: usePeoplePickerPagination (val), React (val); types: a1: table
    local search = a1.search
    local v1 = usePeoplePickerPagination({
        conversationCount = #a1.recipients,
        isEligibilityLoading = a1.isEligibilityLoading,
        isPeoplePickerDisplayed = a1.isPeoplePickerDisplayed,
        loadMore = a1.loadMore,
        listResult = a1.listResult,
    })
    local useCallback = React.useCallback
    local v2 = {a1.onBack, search.reset}

    return {
        viewModel = {
            headerProps = {
                goBack = useCallback(
                    function() -- Line: 47; upvalues: search (val), a1 (val)
                        search.reset()
                        a1.onBack()
                    end,
                    v2
                ),
                query = search.query,
                setQuery = search.setQuery,
            },
            listProps = {
                LayoutOrder = 1,
                recipients = a1.recipients,
                filterQuery = a1.filterQuery,
                scrollResetQuery = search.debouncedQuery,
                isLoading = v1.isLoading,
                onConversationActivated = a1.onConversationActivated,
                paginationProps = v1.paginationProps,
                selectedConversationIds = a1.selectedConversationIds,
            },
        },
    }
end