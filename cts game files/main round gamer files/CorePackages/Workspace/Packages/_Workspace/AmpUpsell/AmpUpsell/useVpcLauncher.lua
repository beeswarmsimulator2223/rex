-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.useVpcLauncher
-- Decompile time: 13.86 ms

local Parent = script.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local useDispatch = require(Parent_2.RoactUtils).Hooks.RoactRodux.useDispatch
local SharedFlags = require(Parent_2.SharedFlags)

require(Parent.Common.Types)

local GetFFlagEnableAmpVPCPrologue = require(Parent.Flags.GetFFlagEnableAmpVPCPrologue)
local GetFFlagEnableReusableVPCPrologue = require(Parent.Flags.GetFFlagEnableReusableVPCPrologue)

return function()
    -- Line: 35
    -- upvalues: useDispatch (val), React (val), SharedFlags (val), Parent_2 (val), GetFFlagEnableAmpVPCPrologue (val)
    -- upvalues: GetFFlagEnableReusableVPCPrologue (val), Parent (val)
    local u1 = useDispatch()
    local u5 = game.GameId ~= 0

    return React.useCallback(
        function(a1)
            -- Line: 39
            -- upvalues: u5 (val), SharedFlags (upval), Parent_2 (upval), GetFFlagEnableAmpVPCPrologue (upval)
            -- upvalues: GetFFlagEnableReusableVPCPrologue (upval), u1 (val), Parent (upval)
            -- types: a1: table
            local request = a1.request
            local legacy = a1.legacy
            local launchAmpUpsell = nil

            if not u5 and not a1.inExperience and SharedFlags.FFlagEnableAmpV2Wizard then
                local v1 = require(Parent_2.UniversalAppPolicy).getAppFeaturePolicies()

                if v1.getUseAmpV2WizardForVpc()
                    and table.find(v1.getAmpV2VpcExcludedRequestTypes(), request.requestType)
                        == nil then
                    local AmpV2Wizard = require(Parent_2.AmpV2Wizard)

                    if AmpV2Wizard.FFlagAmpV2WizardTerminalOutcome then
                        launchAmpUpsell = AmpV2Wizard.launchAmpUpsell
                    end
                end
            end

            if not launchAmpUpsell then
                local function onLegacyComplete(a1_2, a2)
                    -- Line: 115
                    -- upvalues: a1 (val), SharedFlags (upval), Parent_2 (upval), u1 (upval), legacy (val)
                    if a1.popBeforeLegacyCompletion then
                        if not SharedFlags.FFlagSignalsNavP3Dispatch then
                            u1(require(Parent_2.NavigationRodux).Thunks.NavigateBack(true))
                        else
                            require(Parent_2.RobloxAppNavigation).NavigationCommands.back(true)
                        end
                    end

                    legacy.completionCallback(a1_2, a2)
                end

                if a1.legacyUseStandalone then
                    require(Parent.Components.InExpAmpWizardController).OpenAmpWizardContainerInExp(legacy.featureName, onLegacyComplete, legacy.recourseData, legacy.entryPointEventCtx, legacy.extraParameters, legacy.nameSpace, nil, nil, nil, legacy.usePrologue, legacy.prologueOptions)
                    return
                end

                u1(require(Parent.Common.OpenAmpWizardContainer)(legacy.featureName, onLegacyComplete, legacy.recourseData, legacy.entryPointEventCtx, legacy.extraParameters, legacy.nameSpace, nil, nil, nil, legacy.usePrologue, legacy.prologueOptions))

                return
            end

            local prologueOptions = legacy.prologueOptions
            local u33 = false

            if legacy.usePrologue == true then
                u33 = GetFFlagEnableAmpVPCPrologue()
            end

            local config = if not u33 then
                nil
            else
                if not GetFFlagEnableReusableVPCPrologue() then
                    nil
                else
                    if not prologueOptions then nil else prologueOptions.config
            local odpEventUniverseId = if not prologueOptions then
                nil
            else
                prologueOptions.odpEventUniverseId
            local universeId = if not request.requestDetails then
                nil
            else
                request.requestDetails.universeId
            local FFlagLuaAppOdpPrologueAnalytics = SharedFlags.FFlagLuaAppOdpPrologueAnalytics

            if FFlagLuaAppOdpPrologueAnalytics then
                FFlagLuaAppOdpPrologueAnalytics = true

                if legacy.entryPointEventCtx ~= "parentalEntrySettings" then
                    FFlagLuaAppOdpPrologueAnalytics = false

                    if legacy.entryPointEventCtx == "gameJoinContentMaturityLock" then
                        if odpEventUniverseId == nil then
                            FFlagLuaAppOdpPrologueAnalytics = false

                            if universeId ~= nil then
                                FFlagLuaAppOdpPrologueAnalytics = tostring(universeId) ~= ""
                            end
                        else
                            FFlagLuaAppOdpPrologueAnalytics = true

                            if odpEventUniverseId == "" then
                                FFlagLuaAppOdpPrologueAnalytics = false

                                if universeId ~= nil then
                                    FFlagLuaAppOdpPrologueAnalytics = tostring(universeId) ~= ""
                                end
                            end
                        end
                    end
                end
            end

            local v2 = u1
            local v3 = {
                surface = a1.surface or "AmpWizardContainer",
                odpEventContext = legacy.entryPointEventCtx,
                odpEventUniverseId = odpEventUniverseId,
                onEvent = function(a1)
                    -- Line: 81
                    -- upvalues: u33 (val), FFlagLuaAppOdpPrologueAnalytics (val), prologueOptions (val)
                    if u33
                        and not FFlagLuaAppOdpPrologueAnalytics
                        and a1.node == "Prologue"
                        and prologueOptions ~= nil then
                        if a1.outcome ~= "ODP" and a1.outcome ~= "Remote" then
                            if a1.outcome == "Cancel" and prologueOptions.onCancel then
                                prologueOptions.onCancel()
                            end

                            return
                        end

                        if not prologueOptions.onConfirm then
                            return
                        end

                        prologueOptions.onConfirm()
                    end
                end,
            }
            local v4 = {
                flow = {
                    name = "VPC",
                    props = {
                        requestType = request.requestType,
                        requestDetails = request.requestDetails,
                    },
                },
            }
            local v5 = {usePrologue = u33}
            v5.prologueCopy = if not config then
                nil
            else
                if config.titleText ~= nil or config.bodyText ~= nil then
                    {
                        title = config.titleText,
                        description = config.bodyText,
                        confirmLabel = config.confirmText,
                    }
                else
                    if config.confirmText == nil then
                        nil
                    else
                        {
                            title = config.titleText,
                            description = config.bodyText,
                            confirmLabel = config.confirmText,
                        }
            v4.extraProps = v5
            v2 = v2((launchAmpUpsell(v3, v4, true)))

            return v2:andThen(function(a1_2) -- Line: 109; upvalues: a1 (val)
                a1.onComplete(a1_2)
                return a1_2
            end)
        end,
        {u1, u5}
    )
end