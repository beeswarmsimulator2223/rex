-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.Thunks.NavigateBack
-- Decompile time: 2.41 ms

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local FFlagSignalsNavP2NavigationPrimitives = require(Parent.SharedFlags).FFlagSignalsNavP2NavigationPrimitives
local NavigationCommands = if not FFlagSignalsNavP2NavigationPrimitives then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local SetNavigationLocked = require(NavigationRodux.Thunks.SetNavigationLocked)
local ArgCheck = require(Parent.ArgCheck)
local RoactNavigation = require(Parent.RoactNavigation)
local RNAdapterThunk = require(NavigationRodux.Thunks.RNAdapterThunk)

return function(a1)
    -- Line: 17
    -- upvalues: ArgCheck (val), FFlagSignalsNavP2NavigationPrimitives (val), NavigationCommands (val)
    -- upvalues: RNAdapterThunk (val), SetNavigationLocked (val), RoactNavigation (val)
    -- types: a1: boolean?
    ArgCheck.isTypeOrNil(a1, "boolean", "bypassNavigationLock")

    if FFlagSignalsNavP2NavigationPrimitives then
        return function(a1_2) -- Line: 21; upvalues: NavigationCommands (upval), a1 (val)
            NavigationCommands.back(a1)
        end
    end

    return RNAdapterThunk.new(
        "NavigateBack",
        function(a1_2, a2) -- Line: 26; upvalues: a1 (val), SetNavigationLocked (upval), RoactNavigation (upval)
            if a1_2:getState().Navigation.lockNavigationActions and not a1 then
                return
            end

            a1_2:dispatch((SetNavigationLocked(true)))
            a2(RoactNavigation.Actions.back())
        end
    )
end