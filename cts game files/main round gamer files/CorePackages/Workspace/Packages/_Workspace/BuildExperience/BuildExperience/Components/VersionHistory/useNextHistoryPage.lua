-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionHistory.useNextHistoryPage
-- Decompile time: 1.59 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
require(Parent.DataHydration.PlaceVersionHistory)

local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

return function(a1, a2, a3) -- Line: 14; upvalues: SignalsReact (val), React (val); types: a2: number
    local nextCursor = if a3 == nil then nil else if not a3.hasMore then nil else a3.nextCursor
    local u15 = SignalsReact.useSignalState(a1.getIsFetchingMoreHistory(a2))
    local u19, u20 = React.useState(nil)

    return React.useCallback(
        function() -- Line: 23; upvalues: nextCursor (val), u19 (val), u15 (val), a1 (val), a2 (val), u20 (val)
            if nextCursor ~= nil and nextCursor ~= u19 and not u15 then
                local u4 = nextCursor
                ;(a1.fetchMoreHistory(a2, u4)):catch(function() -- Line: 29; upvalues: u20 (upval), u4 (val)
                    u20(u4)
                end)
            end
        end,
        {a1, a2, nextCursor, u19, u15}
    )
end