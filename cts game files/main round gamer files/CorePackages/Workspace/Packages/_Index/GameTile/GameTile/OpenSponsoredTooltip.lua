-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.OpenSponsoredTooltip
-- Decompile time: 1.94 ms

local Parent = script:FindFirstAncestor("GameTile").Parent
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local AppPage = RobloxAppEnums.AppPage
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local Responsive = require(Parent.Responsive)
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function(a1)
    -- Line: 16
    -- upvalues: Responsive (val), AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateDown (val), SetCentralOverlay (val), CentralOverlayType (val)
    return function(a1_2)
        -- Line: 17
        -- upvalues: a1 (val), Responsive (upval), AppPage (upval), FFlagSignalsNavP3Dispatch (upval)
        -- upvalues: NavigationCommands (upval), NavigateDown (upval), SetCentralOverlay (upval)
        -- upvalues: CentralOverlayType (upval)
        if not (a1 == Responsive.Input.Touch) then
            a1_2:dispatch((SetCentralOverlay(CentralOverlayType.SponsoredTooltip)))
            return
        end

        local v1 = {name = AppPage.SponsoredTooltipPeekView}

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            return
        end

        a1_2:dispatch((NavigateDown(v1)))
    end
end