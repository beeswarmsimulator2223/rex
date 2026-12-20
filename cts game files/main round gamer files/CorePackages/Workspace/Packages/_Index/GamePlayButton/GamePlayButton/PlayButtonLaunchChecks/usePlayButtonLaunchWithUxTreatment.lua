-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlayButtonLaunchChecks.usePlayButtonLaunchWithUxTreatment
-- Decompile time: 5.11 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
require(GamePlayButton.PlayButtonTypes)

local Parent = GamePlayButton.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local unlockPlayIntent = require(Parent.DiscoveryAnalytics).Events.unlockPlayIntent
local OpenPlayButtonUpsellDialog = require(Parent.DiscoveryRouting).OpenPlayButtonUpsellDialog
local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local flaggedMutedError = require(Parent.Loggers).flaggedMutedError
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local PlayableUxTreatmentEnum = DiscoveryTypes.PlayableUxTreatmentEnum
local PlayabilityStatusEnum = DiscoveryTypes.PlayabilityStatusEnum

require(Parent.PlayabilityRodux)

local FFlagLuaAppCloudClientPlayButtonOffer = (require(Parent.SharedFlags)).FFlagLuaAppCloudClientPlayButtonOffer

local function asReconfirmLaunchModalData(a1) -- Line: 19; types: a1: table?
    if not a1 then
        return nil
    end

    if type(a1.titleText) == "string"
        and type(a1.bodyText) == "string"
        and type(a1.primaryActionText) == "string"
        and type(a1.secondaryActionText) == "string" then
        return a1
    end

    return nil
end

return function(a1, a2, a3, a4)
    -- Line: 43
    -- upvalues: useRoactService (val), AppEventIngestService (val), useDispatch (val), React (val)
    -- upvalues: unlockPlayIntent (val), PlayabilityStatusEnum (val), FFlagLuaAppCloudClientPlayButtonOffer (val)
    -- upvalues: PlayableUxTreatmentEnum (val), flaggedMutedError (val), OpenPlayButtonUpsellDialog (val)
    -- upvalues: CloseCentralOverlay (val)
    -- types: a4: string?
    local u6 = useRoactService(AppEventIngestService)
    local u8 = useDispatch()
    local v1 = {u6, a2, a1, a4}
    local u17 = React.useCallback(
        function(a1_2) -- Line: 52; upvalues: unlockPlayIntent (upval), u6 (val), a2 (val), a1 (val), a4 (val)
            local v1 = unlockPlayIntent
            local v2 = {universeId = a2, upsellName = a1_2}
            v2.playabilityStatus = a1 and a1.playabilityStatus or nil
            v2.pageName = a4

            v1(u6, v2)
        end,
        v1
    )

    return React.useCallback(
        function(a1_2, a2_2, a3_2)
            -- Line: 67
            -- upvalues: a1 (val), PlayabilityStatusEnum (upval), FFlagLuaAppCloudClientPlayButtonOffer (upval)
            -- upvalues: a3 (val), PlayableUxTreatmentEnum (upval), flaggedMutedError (upval), a2 (val), u17 (val)
            -- upvalues: u8 (val), OpenPlayButtonUpsellDialog (upval), CloseCentralOverlay (upval)
            -- types: a2_2: string?
            if a1
                and a1.playableUxTreatment
                and a1.playableUxTreatment.treatment
                and a1.playabilityStatus == PlayabilityStatusEnum.Playable then
                if a1.playableUxTreatment.treatment ~= PlayableUxTreatmentEnum.ReconfirmLaunchModal then
                    flaggedMutedError("PlayableUxTreatmentUnsupported", (("playableUxTreatment treatment %* is unsupported for universeId %*"):format(a1.playableUxTreatment.treatment, a2)))

                    if not FFlagLuaAppCloudClientPlayButtonOffer or a3_2 == nil then
                        a3(a1_2, a2_2)
                    else
                        a3(a1_2, a2_2, a3_2)
                    end

                    u17("GameLaunch")

                    return
                end

                local data = a1.playableUxTreatment.data
                local v1 = if not data
                    or type(data.titleText) ~= "string"
                        or type(data.bodyText) ~= "string"
                            or type(data.primaryActionText) ~= "string" then
                    nil
                else
                    if type(data.secondaryActionText) == "string" then data else nil

                if v1 then
                    u8(
                        OpenPlayButtonUpsellDialog(
                            v1.titleText,
                            v1.bodyText,
                            v1.primaryActionText,
                            v1.secondaryActionText,
                            function()
                                -- Line: 106
                                -- upvalues: u8 (upval), CloseCentralOverlay (upval)
                                -- upvalues: FFlagLuaAppCloudClientPlayButtonOffer (upval), a3 (upval), a1_2 (val)
                                -- upvalues: a2_2 (val)
                                u8(CloseCentralOverlay())

                                if FFlagLuaAppCloudClientPlayButtonOffer then
                                    a3(
                                        a1_2,
                                        a2_2,
                                        {hasShownUpsell = true}
                                    )
                                    return
                                end

                                a3(a1_2, a2_2)
                            end,
                            function() -- Line: 114; upvalues: u8 (upval), CloseCentralOverlay (upval)
                                u8(CloseCentralOverlay())
                            end,
                            function() -- Line: 117; upvalues: u8 (upval), CloseCentralOverlay (upval)
                                u8(CloseCentralOverlay())
                            end
                        )
                    )

                    u17("ReconfirmLaunchModal")

                    return
                end

                flaggedMutedError("PlayableUxTreatmentMissingData", (("playableUxTreatment data is missing for treatment %* on universeId %*"):format(PlayableUxTreatmentEnum.ReconfirmLaunchModal, a2)))

                if not FFlagLuaAppCloudClientPlayButtonOffer or a3_2 == nil then
                    a3(a1_2, a2_2)
                else
                    a3(a1_2, a2_2, a3_2)
                end

                u17("GameLaunch")

                return
            end

            if FFlagLuaAppCloudClientPlayButtonOffer and a3_2 ~= nil then
                a3(a1_2, a2_2, a3_2)
                return
            end

            a3(a1_2, a2_2)
        end,
        {a1, a2, a3, u17, u8}
    )
end