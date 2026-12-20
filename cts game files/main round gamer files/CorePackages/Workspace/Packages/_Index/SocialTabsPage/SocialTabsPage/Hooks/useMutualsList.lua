-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Hooks.useMutualsList
-- Decompile time: 3.80 ms

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local React = require(Parent.React)
local useSignalProfileInsightsByUserId = (require(Parent.ProfileInsights)).useSignalProfileInsightsByUserId
local usePageSize = require(SocialTabsPage.Hooks.usePageSize)

return function(a1)
    -- Line: 24
    -- upvalues: usePageSize (val), useSignalProfileInsightsByUserId (val), React (val)
    -- types: a1: string
    local u2 = usePageSize()
    local v1, v2 = useSignalProfileInsightsByUserId({rankingStrategy = "tc_info_boost", userId = a1})
    local mutualFriends = if not v1 then
        {}
    else
        if not v1.mutualFriends then {} else v1.mutualFriends
    local u15, u16 = React.useState(u2)
    local v3 = {a1, u2}

    React.useEffect(
        function() -- Line: 38; upvalues: u16 (val), u2 (val)
            u16(u2)
        end,
        v3
    )

    v3 = {mutualFriends, u15}
    local v4 = React.useMemo(
        function() -- Line: 42; upvalues: u15 (val), mutualFriends (val)
            local v1 = {}

            for i = 1, (math.min(u15, #mutualFriends)) do
                table.insert(v1, mutualFriends[i])
            end

            return v1
        end,
        v3
    )
    local v5 = u15 < #mutualFriends
    local v6 = {mutualFriends, u2}

    return {
        mutualFriends = v4,
        isLoading = v2,
        hasMore = v5,
        loadMore = React.useCallback(
            function() -- Line: 52; upvalues: u16 (val), u2 (val), mutualFriends (val)
                u16(function(a1) -- Line: 53; upvalues: u2 (upval), mutualFriends (upval); types: a1: number
                    return (math.min(a1 + u2, #mutualFriends))
                end)
            end,
            v6
        ),
        totalCount = #mutualFriends,
    }
end