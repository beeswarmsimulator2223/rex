-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlayButtonLaunchChecks.usePlayButtonLaunchWithCloudClientOffer
-- Decompile time: 4.00 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
require(GamePlayButton.PlayButtonTypes)

local Parent = GamePlayButton.Parent
local React = require(Parent.React)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local unlockPlayIntent = require(Parent.DiscoveryAnalytics).Events.unlockPlayIntent

require(Parent.PlayabilityRodux)

local CloudClientOffer = require(Parent.CloudClientOffer)
local GetFFlagLuaAppEnableVirtualEventPlaceId = (require(Parent.SharedFlags)).GetFFlagLuaAppEnableVirtualEventPlaceId

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 14
    -- upvalues: useRoactService (val), AppEventIngestService (val), useDispatch (val), React (val)
    -- upvalues: CloudClientOffer (val), GetFFlagLuaAppEnableVirtualEventPlaceId (val), unlockPlayIntent (val)
    -- types: a5: string?
    local u8 = useRoactService(AppEventIngestService)
    local u10 = useDispatch()
    local u14 = React.useRef(nil)

    React.useEffect(
        function() -- Line: 26; upvalues: CloudClientOffer (upval), u14 (val)
            return function() -- Line: 27; upvalues: CloudClientOffer (upval), u14 (upval)
                if not CloudClientOffer.FFlagLuaAppCloudClientOfferSurvivesUnmount then
                    local current = u14.current

                    if current ~= nil then
                        CloudClientOffer.GetCloudClientOfferStore(false).cancel(current)
                    end
                end
            end
        end,
        {}
    )

    return React.useCallback(
        function(a1_2, a2_2, a3_2)
            -- Line: 38
            -- upvalues: GetFFlagLuaAppEnableVirtualEventPlaceId (upval), a2 (val), a3 (val), CloudClientOffer (upval)
            -- upvalues: a6 (val), u14 (val), u10 (val), unlockPlayIntent (upval), u8 (val), a1 (val), a4 (val)
            -- upvalues: a5 (val)
            -- types: a1_2: function?, a2_2: string?
            local v1
            local v2 = GetFFlagLuaAppEnableVirtualEventPlaceId()

            if not v2 then
                v1 = a3 ~= nil
            else
                v1 = false

                if a2 ~= nil then
                    v1 = a3 ~= nil
                end
            end

            if not v1 then
                if CloudClientOffer.FFlagLuaAppCloudClientOfferSurvivesUnmount then
                    CloudClientOffer.GetCloudClientOfferStore(false).cancelPending()
                end

                a6(a1_2, a2_2, a3_2)

                return
            end

            if a3_2 ~= nil and a3_2.hasShownUpsell == true then
                if CloudClientOffer.FFlagLuaAppCloudClientOfferSurvivesUnmount then
                    CloudClientOffer.GetCloudClientOfferStore(false).cancelPending()
                end

                a6(a1_2, a2_2, a3_2)

                return
            end

            local u26 = CloudClientOffer.GetCloudClientOfferStore(false)
            local v3 = u26.request(
                tostring(if not v2 then a3 else a2),
                function(a1) -- Line: 54; upvalues: u14 (upval), a6 (upval), a1_2 (val), a2_2 (val)
                    u14.current = nil

                    if a1.kind == "Stream" then
                        local v1 = {
                            reservationToken = a1.offer.reservationToken,
                            offerKind = a1.offer.kind,
                        }
                        a6(
                            a1_2,
                            a2_2,
                            {cloudClientReservation = v1}
                        )

                        return
                    end

                    if a1.kind == "Local" then
                        a6(a1_2, a2_2)
                    end
                end,
                function(a1_2)
                    -- Line: 69
                    -- upvalues: u14 (upval), u10 (upval), CloudClientOffer (upval), u26 (val), unlockPlayIntent (upval)
                    -- upvalues: u8 (upval), a1 (upval), a4 (upval), a5 (upval)
                    u14.current = nil
                    u10(CloudClientOffer.OpenCloudClientOfferSheet(u26, a1_2))

                    local v1 = unlockPlayIntent
                    local v2 = {universeId = a1, upsellName = a1_2.kind}
                    v2.playabilityStatus = a4 and a4.playabilityStatus or nil
                    v2.pageName = a5

                    v1(u8, v2)
                end
            )

            if v3 ~= nil then
                u14.current = v3
            end
        end,
        {a1, a2, a3, a4, a5, a6, u10, u8}
    )
end