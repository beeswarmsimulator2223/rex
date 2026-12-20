-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.openSearchResultsWithQueryParams
-- Decompile time: 2.70 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local SearchTypes = (require(Parent.RobloxAppEnums)).SearchTypes
local isSearchTypeInOmniSearch = (require(Parent.DiscoveryUtils)).isSearchTypeInOmniSearch

require(Parent.SduiCoreSystem)

return {
    resolveSearchQuery = function(a1) -- Line: 18
        local actionParams

        if (if not a1 then nil else a1.actionParams) == nil then
            return nil
        end

        local searchQuery = actionParams.searchQuery

        if typeof(searchQuery) == "string" and searchQuery ~= "" then
            return searchQuery
        end

        return nil
    end,
    resolveSearchType = function(a1) -- Line: 32; upvalues: SearchTypes (val), isSearchTypeInOmniSearch (val)
        local actionParams = if not a1 then nil else a1.actionParams
        local searchType = if not actionParams then nil else actionParams.searchType

        if searchType ~= nil and searchType ~= "" then
            if typeof(searchType) == "string" and SearchTypes[searchType] ~= nil then
                if not isSearchTypeInOmniSearch(searchType) then
                    return nil
                end

                return searchType
            end

            return nil
        end

        return SearchTypes.TopResults
    end,
    resolveIsAutocompleteSuggestion = function(a1) -- Line: 50
        local actionParams = if not a1 then nil else a1.actionParams
        return (if not actionParams then nil else actionParams.isAutocompleteSuggestion) == true
    end,
}