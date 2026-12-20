-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.useNavigateToSeeAll
-- Decompile time: 2.24 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown

require(Parent.DiscoveryTypes)

local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 18
    -- upvalues: useDispatch (val), React (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val)
    -- types: a2: boolean, a3: number?, a4: string?, a5: string?, a6: string?
    local u7 = useDispatch()
    return (React.useCallback(
        function()
            -- Line: 29
            -- upvalues: a1 (val), AppPage (upval), a5 (val), a4 (val), a6 (val), a2 (val), a3 (val)
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u7 (val), NavigateDown (upval)
            if a1 == nil then
                return
            end

            local v1 = {
                name = AppPage.GamesList,
                detail = a5,
                extraProps = {
                    sortPageId = a4,
                    sortName = a5,
                    pageContext = a6,
                    isOmni = a2,
                    sortIndex = if not a2 then nil else a3,
                },
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u7(NavigateDown(v1))
        end,
        {u7, a2, a1, a3, a5, a6, a4}
    ))
end