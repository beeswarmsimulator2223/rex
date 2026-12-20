-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.launchAmpUpsell
-- Decompile time: 3.26 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent

require(Parent_2.Types)

local startAmpUpsell = require(Parent_2.startAmpUpsell)

return function(a1, a2, a3) -- Line: 19; upvalues: startAmpUpsell (val), Parent (val); types: a3: boolean?
    return function(a1_2)
        -- Line: 20
        -- upvalues: startAmpUpsell (upval), a1 (val), a2 (val), Parent (upval), a3 (val)
        -- types: a1_2: table
        return startAmpUpsell(
            a1,
            a2,
            function(a1) -- Line: 21; upvalues: Parent (upval), a3 (upval), a1_2 (val)
                local SharedFlags = require(Parent.SharedFlags)

                if not SharedFlags.FFlagEnableAmpV2Wizard then
                    return false
                end

                local v1 = {
                    name = require(Parent.RobloxAppEnums).AppPage.AmpV2Wizard,
                    extraProps = a1,
                }

                if not SharedFlags.FFlagSignalsNavP3Dispatch
                    and not SharedFlags.FFlagSignalsNavP2NavigationPrimitives then
                    local Navigation = a1_2:getState().Navigation

                    if not Navigation then
                        return false
                    end

                    if Navigation.lockNavigationActions and not a3 then
                        return false
                    end

                    a1_2:dispatch(((require(Parent.NavigationRodux)).Thunks.NavigateDown(v1, a3)))

                    return true
                end

                local RobloxAppNavigation = require(Parent.RobloxAppNavigation)
                local AppNavigationRegistry = RobloxAppNavigation.AppNavigationRegistry

                if not AppNavigationRegistry.isRegistered() then
                    return false
                end

                if not a3 and AppNavigationRegistry.get().getIsNavigating(false) then
                    return false
                end

                local NavigationCommands = RobloxAppNavigation.NavigationCommands
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1), a3)

                return true
            end,
            false
        )
    end
end