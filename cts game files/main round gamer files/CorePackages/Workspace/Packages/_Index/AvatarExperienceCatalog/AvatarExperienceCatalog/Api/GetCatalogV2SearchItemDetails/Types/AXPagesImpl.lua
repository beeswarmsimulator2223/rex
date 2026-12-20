-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetCatalogV2SearchItemDetails.Types.AXPagesImpl
-- Decompile time: 0.96 ms

require(script.Parent.AXPagesTypes)
return {
    new = function(a1, a2, a3) -- Line: 5; types: a2: string?, a3: function
        local v1 = {_currentPage = a1, _cursor = a2, _fetchNextPage = a3}
        local v2 = true

        if a2 ~= nil then
            v2 = a2 == ""
        end

        v1.IsFinished = v2

        function v1.GetCurrentPage(a1) -- Line: 12
            return a1._currentPage
        end

        function v1.AdvanceToNextPageAsync(a1) -- Line: 16
            if a1.IsFinished then
                return
            end

            local v1 = a1._fetchNextPage(a1._cursor)
            a1._currentPage = v1.data
            a1._cursor = v1.nextPageCursor
            local v2 = true

            if a1._cursor ~= nil then
                v2 = a1._cursor == ""
            end

            a1.IsFinished = v2
        end

        return v1
    end,
}