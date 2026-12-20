-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchResultsPage.useIsSearchResultsPageEmpty
-- Decompile time: 2.42 ms

local Parent = script:FindFirstAncestor("SearchResults").Parent
local React = require(Parent.React)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiLogger = SduiCoreSystem.SduiLogger
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local useInputData = SduiSharedUtilities.useInputData
local useUiStatus = SduiSharedUtilities.useUiStatus
local UiStatus = SduiSharedUtilities.UiStatus

return function(a1)
    -- Line: 17
    -- upvalues: useUiStatus (val), useInputData (val), React (val), UiStatus (val), SduiLogger (val), SduiErrors (val)
    -- upvalues: AppPage (val)
    -- types: a1: string
    local u3 = useUiStatus(a1)
    local u7 = useInputData(a1, "search_results_feed")
    local v1 = {u3, u7}
    local v2, u15 = React.useMemo(
        function() -- Line: 20; upvalues: u3 (val), UiStatus (upval), u7 (val)
            if u3 == UiStatus.Resolved and typeof(u7) == "table" then
                local entry_order = u7.entry_order
                local entry_map = u7.entry_map
                local v1 = false

                if typeof(entry_map) == "table" then
                    v1 = next(entry_map) ~= nil
                end

                if entry_order == nil then
                    return not v1, false
                end

                local v2 = false

                if typeof(entry_order) == "table" then
                    v2 = next(entry_order) ~= nil
                end

                return not v2 or not v1, v2 ~= v1
            end

            return false, false
        end,
        v1
    )
    local v3 = {u15}

    React.useEffect(
        function() -- Line: 40; upvalues: u15 (val), SduiLogger (upval), SduiErrors (upval), AppPage (upval)
            if u15 then
                SduiLogger.reportError(
                    SduiErrors.SduiErrorType.InvalidFeedInResponse,
                    {
                        message = "SDUI search results feed empty with mismatched entry_order/entry_map",
                        name = "useIsSearchResultsPageEmpty",
                    },
                    AppPage.SearchPage
                )
            end
        end,
        v3
    )

    return v2
end