-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenSponsoredTooltipAction
-- Decompile time: 4.80 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local localizeStrings = require(Parent.Localization).localizeStrings
local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local Responsive = require(Parent.Responsive)
local GetInputModeStore = Responsive.GetInputModeStore
local OpenInfoPeekView = require(Parent.DiscoveryRouting).OpenInfoPeekView
local OpenCloseOnlyInteractiveAlert = require(Parent.DiscoveryRouting).OpenCloseOnlyInteractiveAlert
local SduiResponsiveHelpers = (require(Parent.SduiCoreSystem)).SduiResponsiveHelpers

return function(a1, a2, a3)
    -- Line: 19
    -- upvalues: localizeStrings (val), SduiResponsiveHelpers (val), GetInputModeStore (val), Responsive (val)
    -- upvalues: OpenInfoPeekView (val), OpenCloseOnlyInteractiveAlert (val), CloseCentralOverlay (val)
    local dispatch = a3.dependencies.dispatch
    local v1 = localizeStrings(
        a3.dependencies.localization,
        {
            SponsoredDisclosure = "CoreScripts.Ads.Label.SponsoredAdsDisclosureStatic",
            SponsoredTitle = "CoreScripts.Ads.Label.SponsoredAds",
        }
    )
    local v2 = SduiResponsiveHelpers.isPortraitOrientation()
    local v3 = GetInputModeStore(false).getLastInputType(false)
    local SponsoredDisclosure = v1.SponsoredDisclosure
    local SponsoredTitle = v1.SponsoredTitle

    if v3 == Responsive.Input.Touch and v2 then
        dispatch(OpenInfoPeekView(SponsoredTitle, SponsoredDisclosure))
        return
    end

    dispatch(
        OpenCloseOnlyInteractiveAlert(
            SponsoredTitle,
            SponsoredDisclosure,
            function() -- Line: 38; upvalues: dispatch (val), CloseCentralOverlay (upval)
                return dispatch(CloseCentralOverlay())
            end
        )
    )
end