-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceNavigation.AvatarExperienceNavigation.Thunks.NavigateWithLock
-- Decompile time: 3.94 ms

local Parent = script:FindFirstAncestor("AvatarExperienceNavigation").Parent
local ArgCheck = require(Parent.ArgCheck)
local NavigationRodux = require(Parent.NavigationRodux)
local ApplySetNavigationLocked = NavigationRodux.Actions.ApplySetNavigationLocked
local Selectors = NavigationRodux.Selectors
local SharedFlags = require(Parent.SharedFlags)
local FFlagUseNavigationSelectors = SharedFlags.FFlagUseNavigationSelectors
local FFlagSignalsNavP2NavigationPrimitives = SharedFlags.FFlagSignalsNavP2NavigationPrimitives
local FFlagSignalsNavPendingLock = SharedFlags.FFlagSignalsNavPendingLock
local AppNavigationRegistry = if not FFlagSignalsNavP2NavigationPrimitives then
    nil
else
    require(Parent.RobloxAppNavigation).AppNavigationRegistry

return function(a1)
    -- Line: 26
    -- upvalues: ArgCheck (val), FFlagSignalsNavP2NavigationPrimitives (val), FFlagSignalsNavPendingLock (val)
    -- upvalues: AppNavigationRegistry (val), FFlagUseNavigationSelectors (val), Selectors (val)
    -- upvalues: ApplySetNavigationLocked (val)
    ArgCheck.isType(a1, "function", "navigationCallback")
    return function(a1_2)
        -- Line: 28
        -- upvalues: FFlagSignalsNavP2NavigationPrimitives (upval), FFlagSignalsNavPendingLock (upval)
        -- upvalues: AppNavigationRegistry (upval), a1 (val), FFlagUseNavigationSelectors (upval), Selectors (upval)
        -- upvalues: ApplySetNavigationLocked (upval)
        if not FFlagSignalsNavP2NavigationPrimitives then
            local v1 = a1_2:getState()
            local lockNavigationActions = if not FFlagUseNavigationSelectors then
                v1.Navigation.lockNavigationActions
            else
                Selectors.selectNavigationLocked(v1)

            if lockNavigationActions then
                return
            end

            a1_2:dispatch((ApplySetNavigationLocked(true)))
            a1()

            return
        end

        if FFlagSignalsNavPendingLock then
            if AppNavigationRegistry.isNavigationLocked(false) then
                return
            end

            a1()

            return
        end

        if AppNavigationRegistry.get().getIsNavigating(false) then
            return
        end

        a1()
    end
end