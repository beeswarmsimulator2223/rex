-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.OpenAccountSelector
-- Decompile time: 1.60 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function(a1, a2, a3)
    -- Line: 13
    -- upvalues: SetCentralOverlay (val), CentralOverlayType (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val)
    return function(a1_2)
        -- Line: 14
        -- upvalues: a2 (val), a3 (val), SetCentralOverlay (upval), CentralOverlayType (upval), a1 (val)
        -- upvalues: AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
        -- upvalues: NavigateDown (upval)
        if not a2 then
            a1_2:dispatch((SetCentralOverlay(CentralOverlayType.AccountSelector, a1)))
            return
        end

        if a3 then
            a1_2:dispatch((SetCentralOverlay(CentralOverlayType.AccountSwitcher, a1)))
            return
        end

        local v1 = {name = AppPage.AccountSelectorPeekView, extraProps = a1}

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            return
        end

        a1_2:dispatch((NavigateDown(v1)))
    end
end