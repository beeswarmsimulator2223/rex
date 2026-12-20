-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.Thunks.NavigateToRoute
-- Decompile time: 2.24 ms

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local FFlagSignalsNavP2NavigationPrimitives = require(Parent.SharedFlags).FFlagSignalsNavP2NavigationPrimitives
local NavigationCommands = if not FFlagSignalsNavP2NavigationPrimitives then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local SetNavigationLocked = require(NavigationRodux.Thunks.SetNavigationLocked)
local ArgCheck = require(Parent.ArgCheck)
local Cryo = require(Parent.Cryo)
local RoactNavigation = require(Parent.RoactNavigation)
local RNAdapterThunk = require(NavigationRodux.Thunks.RNAdapterThunk)

return function(a1, a2)
    -- Line: 18
    -- upvalues: ArgCheck (val), FFlagSignalsNavP2NavigationPrimitives (val), NavigationCommands (val)
    -- upvalues: RNAdapterThunk (val), SetNavigationLocked (val), RoactNavigation (val), Cryo (val)
    ArgCheck.isType(a1, "table", "route")
    ArgCheck.isTypeOrNil(a2, "boolean", "bypassNavigationLock")

    if FFlagSignalsNavP2NavigationPrimitives then
        return function() -- Line: 23; upvalues: NavigationCommands (upval), a1 (val), a2 (val)
            NavigationCommands.to(NavigationCommands.fromLegacyPage(a1[#a1]), a2)
        end
    end

    return RNAdapterThunk.new(
        "NavigateToRoute",
        function(a1_2, a2_2)
            -- Line: 28
            -- upvalues: a2 (val), SetNavigationLocked (upval), a1 (val), RoactNavigation (upval), Cryo (upval)
            if a1_2:getState().Navigation.lockNavigationActions and not a2 then
                return
            end

            a1_2:dispatch((SetNavigationLocked(true)))

            local v1 = a1[#a1]
            a2_2(
                RoactNavigation.Actions.navigate({
                    routeName = v1.name,
                    params = Cryo.Dictionary.join(
                        v1,
                        {name = Cryo.None, rnKey = Cryo.None}
                    ),
                })
            )
        end
    )
end