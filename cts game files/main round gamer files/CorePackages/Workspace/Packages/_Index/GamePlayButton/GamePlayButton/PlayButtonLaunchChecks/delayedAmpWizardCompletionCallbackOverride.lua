-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlayButtonLaunchChecks.delayedAmpWizardCompletionCallbackOverride
-- Decompile time: 1.83 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Selectors = require(Parent.NavigationRodux).Selectors
local NavigateBack = require(Parent.NavigationRodux).Thunks.NavigateBack
local AccessResponseEnum = require(Parent.AmpUpsell).AmpEnums.AccessResponseEnum
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local GetLegacyNavigationStore = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.NavigationRodux).GetLegacyNavigationStore

return function(a1, a2)
    -- Line: 16
    -- upvalues: AccessResponseEnum (val), FFlagSignalsNavP3Dispatch (val), GetLegacyNavigationStore (val)
    -- upvalues: Selectors (val), AppPage (val), NavigationCommands (val), NavigateBack (val)
    -- types: a1: function, a2: number
    if a2 and a2 > 0 then
        return function(a1_2, a2_2, a3)
            -- Line: 24
            -- upvalues: AccessResponseEnum (upval), a2 (val), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: GetLegacyNavigationStore (upval), Selectors (upval), AppPage (upval)
            -- upvalues: NavigationCommands (upval), NavigateBack (upval), a1 (val)
            if a1_2 and a1_2.getState and a1_2.dispatch then
                if a2_2 == AccessResponseEnum.Granted then
                    task.delay(
                        a2 / 1000,
                        function()
                            -- Line: 30
                            -- upvalues: FFlagSignalsNavP3Dispatch (upval), GetLegacyNavigationStore (upval)
                            -- upvalues: Selectors (upval), a1_2 (val), AppPage (upval), NavigationCommands (upval)
                            -- upvalues: NavigateBack (upval), a1 (upval), a2_2 (val), a3 (val)
                            local v1 = if not FFlagSignalsNavP3Dispatch then
                                Selectors.selectCurrentPageName(a1_2:getState())
                            else
                                GetLegacyNavigationStore(false).getCurrentPageName(false)

                            if v1 == AppPage.AmpWizardContainer then
                                if not FFlagSignalsNavP3Dispatch then
                                    a1_2:dispatch((NavigateBack(true)))
                                else
                                    NavigationCommands.back(true)
                                end
                            end

                            a1(a2_2, a3)
                        end
                    )
                    return
                end

                if not FFlagSignalsNavP3Dispatch then
                    a1_2:dispatch((NavigateBack(true)))
                else
                    NavigationCommands.back(true)
                end

                a1(a2_2, a3)
            end
        end
    end

    return nil
end