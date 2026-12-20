-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlayButtonLaunchChecks.useAgeVerificationOverlayCallback
-- Decompile time: 3.17 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local IXPService = game:GetService("IXPService")

require(GamePlayButton.PlayButtonTypes)

local Parent = GamePlayButton.Parent
local React = require(Parent.React)
local useRoactService = (require(Parent.RobloxAppHooks)).useRoactService
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local VoiceChat = require(Parent.VoiceChat)
local OpenCentralOverlayForVerifiedEnableVoice = VoiceChat.AgeVerificationOverlay.OpenCentralOverlayForVerifiedEnableVoice
local ApiPostRecordUserSeenModal = VoiceChat.AgeVerificationOverlay.ApiPostRecordUserSeenModal
local SetShowAgeVerificationOverlay = VoiceChat.AgeVerificationOverlay.SetShowAgeVerificationOverlay
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local GetFStringVoiceUpsellLayer = require(Parent.SharedFlags).GetFStringVoiceUpsellLayer
local FFlagLuaAppCloudClientPlayButtonOffer = (require(Parent.SharedFlags)).FFlagLuaAppCloudClientPlayButtonOffer

return function(a1, a2, a3)
    -- Line: 23
    -- upvalues: useRoactService (val), RoactNetworking (val), useDispatch (val), useAppPolicy (val), useSelector (val)
    -- upvalues: React (val), GetFStringVoiceUpsellLayer (val), IXPService (val)
    -- upvalues: OpenCentralOverlayForVerifiedEnableVoice (val), FFlagLuaAppCloudClientPlayButtonOffer (val)
    -- upvalues: ApiPostRecordUserSeenModal (val), SetShowAgeVerificationOverlay (val)
    local u5 = useRoactService(RoactNetworking)
    local u7 = useDispatch()
    local u10 = useAppPolicy(function(a1) -- Line: 30
        return {
            RequireExplicitVoiceConsent = a1.RequireExplicitVoiceConsent(),
            showVoiceOptInOverlayEnabled = a1.getShowVoiceUpsellV2(),
        }
    end)
    local v1 = useSelector(function(a1_2) -- Line: 37; upvalues: a1 (val)
        if a1_2.ShowAgeVerificationOverlay[a1] ~= nil then
            return a1_2.ShowAgeVerificationOverlay[a1]
        end

        return {}
    end)
    local isPlaceEnabledForVoice = v1.isPlaceEnabledForVoice
    local isUniverseEnabledForVoice = v1.isUniverseEnabledForVoice
    local showVoiceOptInOverlay = v1.showVoiceOptInOverlay
    local elegibleToSeeVoiceUpsell = v1.elegibleToSeeVoiceUpsell

    return (React.useCallback(
        function(a1_2, a2_2)
            -- Line: 50
            -- upvalues: isUniverseEnabledForVoice (val), elegibleToSeeVoiceUpsell (val)
            -- upvalues: GetFStringVoiceUpsellLayer (upval), IXPService (upval), showVoiceOptInOverlay (val), u10 (val)
            -- upvalues: u7 (val), OpenCentralOverlayForVerifiedEnableVoice (upval)
            -- upvalues: FFlagLuaAppCloudClientPlayButtonOffer (upval), a2 (val), ApiPostRecordUserSeenModal (upval)
            -- upvalues: u5 (val), SetShowAgeVerificationOverlay (upval), a1 (val), isPlaceEnabledForVoice (val)
            -- upvalues: a3 (val)
            -- types: a2_2: string?
            if isUniverseEnabledForVoice and elegibleToSeeVoiceUpsell then
                local v1 = GetFStringVoiceUpsellLayer()

                if v1 ~= "" then
                    IXPService:LogUserLayerExposure(v1)
                end
            end

            if showVoiceOptInOverlay and u10.showVoiceOptInOverlayEnabled then
                u7(
                    OpenCentralOverlayForVerifiedEnableVoice({
                        launchGame = function()
                            -- Line: 59
                            -- upvalues: FFlagLuaAppCloudClientPlayButtonOffer (upval), a2 (upval), a1_2 (val)
                            -- upvalues: a2_2 (val)
                            if FFlagLuaAppCloudClientPlayButtonOffer then
                                a2(
                                    a1_2,
                                    a2_2,
                                    {hasShownUpsell = true}
                                )
                                return
                            end

                            a2(a1_2, a2_2)
                        end,
                        RequireExplicitVoiceConsent = u10.RequireExplicitVoiceConsent,
                        postUserSeenModal = function() -- Line: 67; upvalues: u7 (upval), ApiPostRecordUserSeenModal (upval), u5 (upval)
                            return u7(ApiPostRecordUserSeenModal.Fetch(u5))
                        end,
                        setShowVoiceOptIn = function(a1_2)
                            -- Line: 70
                            -- upvalues: u7 (upval), SetShowAgeVerificationOverlay (upval), a1 (upval)
                            -- upvalues: isPlaceEnabledForVoice (upval), isUniverseEnabledForVoice (upval)
                            -- types: a1_2: table
                            u7(SetShowAgeVerificationOverlay(a1, isPlaceEnabledForVoice, isUniverseEnabledForVoice, a1_2.voiceEnabled, a1_2.showVoiceOptInOverlay))
                        end,
                    })
                )
                return
            end

            a3(a1_2, a2_2)
        end,
        {
            u5,
            a1,
            isPlaceEnabledForVoice,
            isUniverseEnabledForVoice,
            showVoiceOptInOverlay,
            u10.showVoiceOptInOverlayEnabled,
            u10.RequireExplicitVoiceConsent,
            v1.isVoiceEnabled,
            a2,
            a3,
            elegibleToSeeVoiceUpsell,
        }
    ))
end