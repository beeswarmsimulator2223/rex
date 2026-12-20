-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.Thunks.NavigateSideways
-- Decompile time: 2.40 ms

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local FFlagSignalsNavP2NavigationPrimitives = require(Parent.SharedFlags).FFlagSignalsNavP2NavigationPrimitives
local NavigationCommands = if not FFlagSignalsNavP2NavigationPrimitives then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local SetNavigationLocked = require(NavigationRodux.Thunks.SetNavigationLocked)
local Cryo = require(Parent.Cryo)
local ArgCheck = require(Parent.ArgCheck)
local RoactNavigation = require(Parent.RoactNavigation)
local RNAdapterThunk = require(NavigationRodux.Thunks.RNAdapterThunk)

return function(a1, a2)
    -- Line: 18
    -- upvalues: ArgCheck (val), FFlagSignalsNavP2NavigationPrimitives (val), NavigationCommands (val)
    -- upvalues: RNAdapterThunk (val), SetNavigationLocked (val), RoactNavigation (val), Cryo (val)
    ArgCheck.isType(a1, "table", "page")
    ArgCheck.isTypeOrNil(a2, "boolean", "bypassNavigationLock")

    if FFlagSignalsNavP2NavigationPrimitives then
        return function() -- Line: 23; upvalues: NavigationCommands (upval), a1 (val), a2 (val)
            NavigationCommands.sideways(NavigationCommands.fromLegacyPage(a1), a2)
        end
    end

    return RNAdapterThunk.new(
        "NavigateSideways",
        function(a1_2, a2_2)
            -- Line: 28
            -- upvalues: a2 (val), SetNavigationLocked (upval), RoactNavigation (upval), a1 (val), Cryo (upval)
            if a1_2:getState().Navigation.lockNavigationActions and not a2 then
                return
            end

            a1_2:dispatch((SetNavigationLocked(true)))

            a2_2(
                RoactNavigation.Actions.navigate({
                    routeName = a1.name,
                    key = a1.key,
                    params = Cryo.Dictionary.join(
                        a1,
                        {name = Cryo.None, rnKey = Cryo.None}
                    ),
                })
            )
        end
    )
end