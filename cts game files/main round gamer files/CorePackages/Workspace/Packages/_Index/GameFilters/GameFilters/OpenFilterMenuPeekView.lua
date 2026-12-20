-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.OpenFilterMenuPeekView
-- Decompile time: 0.87 ms

local Parent = script:FindFirstAncestor("GameFilters").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function(a1, a2, a3, a4)
    -- Line: 12
    -- upvalues: AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    return function(a1_2)
        -- Line: 13
        -- upvalues: AppPage (upval), a1 (val), a2 (val), a3 (val), a4 (val), FFlagSignalsNavP3Dispatch (upval)
        -- upvalues: NavigationCommands (upval), NavigateDown (upval)
        local v1 = {
            name = AppPage.GameFilterMenuPeekView,
            extraProps = {filter = a1, onFilterApplied = a2, onFilterMenuClosed = a3, sendFilterClick = a4},
        }

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            return
        end

        a1_2:dispatch((NavigateDown(v1)))
    end
end