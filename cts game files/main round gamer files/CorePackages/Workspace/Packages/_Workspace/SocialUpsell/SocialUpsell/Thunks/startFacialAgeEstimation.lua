-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Thunks.startFacialAgeEstimation
-- Decompile time: 7.59 ms

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local AmpUpsell = require(Parent.AmpUpsell)
local AccessResponseEnum = AmpUpsell.AmpEnums.AccessResponseEnum
local OpenAmpWizardContainer = AmpUpsell.OpenAmpWizardContainer
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateBack = require(Parent.NavigationRodux).Thunks.NavigateBack
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local SocialUpsellType = require(SocialUpsell.Enum.SocialUpsellType)
local FFlagEnableAEGIS2CommsFAEUpsell = require(Parent.SharedFlags).FFlagEnableAEGIS2CommsFAEUpsell
local u50 = game:DefineFastFlag("ManuallyInvokeAmpUpsell2", false)
local manuallyInvokeAmpUpsell = require(SocialUpsell.Utils.manuallyInvokeAmpUpsell)
local FStringTriggerAgeCheckUpsellIncludingVPCAmpFeature = require(Parent.SharedFlags).FStringTriggerAgeCheckUpsellIncludingVPCAmpFeature
local FStringCoreContentAmpNameSpace = require(Parent.SharedFlags).FStringCoreContentAmpNameSpace
local InExpAmpWizardController = AmpUpsell.InExpAmpWizardController
local FStringCommsFAEFeatureName = if not u50 then
    game:DefineFastString("CommsFAEFeatureName", "TriggerAgeVerifyRecourse")
else
    require(SocialUpsell.Flag.FStringCommsFAEFeatureName)
local FStringCommsFAENamespace = if not u50 then
    game:DefineFastString("CommsFAENamespace", "social/Upsells")
else
    require(SocialUpsell.Flag.FStringCommsFAENamespace)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 32
    -- upvalues: SocialUpsellType (val), AccessResponseEnum (val), FFlagEnableAEGIS2CommsFAEUpsell (val)
    -- upvalues: InExpAmpWizardController (val), FStringTriggerAgeCheckUpsellIncludingVPCAmpFeature (val)
    -- upvalues: FStringCoreContentAmpNameSpace (val), OpenAmpWizardContainer (val), u50 (val)
    -- upvalues: manuallyInvokeAmpUpsell (val), FStringCommsFAEFeatureName (val), FStringCommsFAENamespace (val)
    -- upvalues: AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateBack (val)
    -- upvalues: NavigateDown (val)
    -- types: a1: string?, a2: function?, a3: function?, a4: string?, a5: boolean?, a6: boolean?
    return function(a1_2)
        -- Line: 41
        -- upvalues: a6 (val), a1 (val), SocialUpsellType (upval), a4 (val), AccessResponseEnum (upval), a2 (val)
        -- upvalues: a3 (val), FFlagEnableAEGIS2CommsFAEUpsell (upval), a5 (val), InExpAmpWizardController (upval)
        -- upvalues: FStringTriggerAgeCheckUpsellIncludingVPCAmpFeature (upval), FStringCoreContentAmpNameSpace (upval)
        -- upvalues: OpenAmpWizardContainer (upval), u50 (upval), manuallyInvokeAmpUpsell (upval)
        -- upvalues: FStringCommsFAEFeatureName (upval), FStringCommsFAENamespace (upval), AppPage (upval)
        -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), NavigateBack (upval)
        -- upvalues: NavigateDown (upval)
        local v1

        if a6 then
            v1 = a1 or SocialUpsellType.FacialAgeEstimation .. (a4 or "")

            local function vpcCompletionCallback(a1, a2_2)
                -- Line: 45
                -- upvalues: AccessResponseEnum (upval), a2 (upval), a3 (upval)
                if a1 ~= AccessResponseEnum.Granted then
                    if a3 then
                        a3()
                    end

                    return
                end

                if not a2 then
                    return
                end

                a2()
            end

            if FFlagEnableAEGIS2CommsFAEUpsell and a5 then
                return InExpAmpWizardController.OpenAmpWizardContainerInExp(FStringTriggerAgeCheckUpsellIncludingVPCAmpFeature, vpcCompletionCallback, nil, v1, nil, FStringCoreContentAmpNameSpace)
            end

            return a1_2:dispatch((OpenAmpWizardContainer(FStringTriggerAgeCheckUpsellIncludingVPCAmpFeature, vpcCompletionCallback, nil, v1, nil, FStringCoreContentAmpNameSpace)))
        end

        if FFlagEnableAEGIS2CommsFAEUpsell and a5 then
            local FacialAgeEstimation = a1 or SocialUpsellType.FacialAgeEstimation

            if u50 then
                return (manuallyInvokeAmpUpsell(FacialAgeEstimation, a2, a3))
            end

            return (InExpAmpWizardController.OpenAmpWizardContainerInExp(
                FStringCommsFAEFeatureName,
                function(a1, a2_2) -- Line: 84; upvalues: AccessResponseEnum (upval), a2 (upval), a3 (upval)
                    if a1 ~= AccessResponseEnum.Granted then
                        if a3 then
                            a3()
                        end

                        return
                    end

                    if not a2 then
                        return
                    end

                    a2()
                end,
                nil,
                FacialAgeEstimation,
                nil,
                FStringCommsFAENamespace
            ))
        end

        v1 = {
            name = AppPage.AmpWizardContainer,
            extraProps = {
                skipFacialAgeEstimationWebLinkModal = true,
                featureName = FStringCommsFAEFeatureName,
                nameSpace = FStringCommsFAENamespace,
                entryPointEventCtx = a1 or SocialUpsellType.FacialAgeEstimation,
                metadata = {source = a4},
                completionCallback = function(a1, a2_2)
                    -- Line: 112
                    -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), a1_2 (val)
                    -- upvalues: NavigateBack (upval), AccessResponseEnum (upval), a2 (upval), a3 (upval)
                    if not FFlagSignalsNavP3Dispatch then
                        a1_2:dispatch((NavigateBack(true)))
                    else
                        NavigationCommands.back(true)
                    end

                    if a1 ~= AccessResponseEnum.Granted then
                        if a3 then
                            a3()
                        end

                        return
                    end

                    if not a2 then
                        return
                    end

                    a2()
                end,
            },
        }

        if FFlagSignalsNavP3Dispatch then
            return NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
        end

        return a1_2:dispatch((NavigateDown(v1)))
    end
end