-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.openTermsOfUse
-- Decompile time: 5.12 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local UpsellFlow = require(Parent_2.Enums.UpsellFlow)
local getUpsellFlow = require(Parent_2.NativeUpsell.getUpsellFlow)
local ExternalSettings = require(Parent_2.Services.ExternalSettings)
local PlatformInterface = require(Parent_2.Services.PlatformInterface)
local Thunk = require(Parent_2.Thunk)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local TermsOfUse = (require(Parent_2.Misc.Constants)).TermsOfUse
local AppContext = require(Parent_2.Utils.AppContext)
local getAppFeaturePolicies = (require(Parent.UniversalAppPolicy)).getAppFeaturePolicies
local u40 = {ExternalSettings, PlatformInterface}

return function(a1)
    -- Line: 22
    -- upvalues: Thunk (val), u40 (val), ExternalSettings (val), PlatformInterface (val), getUpsellFlow (val)
    -- upvalues: getAppFeaturePolicies (val), AppContext (val), AppPage (val), TermsOfUse (val), UpsellFlow (val)
    return Thunk.new(
        script.Name,
        u40,
        function(a1_2, a2)
            -- Line: 23
            -- upvalues: ExternalSettings (upval), PlatformInterface (upval), getUpsellFlow (upval)
            -- upvalues: getAppFeaturePolicies (upval), AppContext (upval), a1 (val), AppPage (upval)
            -- upvalues: TermsOfUse (upval), UpsellFlow (upval)
            local v1 = a2[ExternalSettings]
            local v2 = a2[PlatformInterface]
            local v3 = getUpsellFlow(v1.getPlatform())

            if not getAppFeaturePolicies().getShouldUseDMCCALegalDisclosureInApp() then
                if v3 == UpsellFlow.Web then
                    v2.openTermsOfUse()
                end

                return
            end

            if AppContext.get() == AppContext.Enum.IN_APP then
                a1.navigate(
                    AppPage.GenericWebPage,
                    {detail = TermsOfUse.DMCCAUrl, extraProps = {title = ""}}
                )
                return
            end

            v2.openTermsOfUseDMCCA()
        end
    )
end