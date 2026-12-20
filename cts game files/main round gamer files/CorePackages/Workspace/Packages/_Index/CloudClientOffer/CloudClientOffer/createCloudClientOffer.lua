-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CloudClientOffer.CloudClientOffer.createCloudClientOffer
-- Decompile time: 10.12 ms

local CloudClientOffer = script:FindFirstAncestor("CloudClientOffer")
local Parent = CloudClientOffer.Parent
local Signals = require(Parent.Signals)

require(CloudClientOffer.CloudClientServiceAdapter)
require(CloudClientOffer.CloudClientExperiment)
require(CloudClientOffer.Stores.GetCloudClientSessionStore.createCloudClientSessionStore)

local FFlagLuaAppCloudClientOfferDryRun = require(CloudClientOffer.Flags.FFlagLuaAppCloudClientOfferDryRun)
local FFlagLuaAppCloudClientOfferSurvivesUnmount = require(CloudClientOffer.Flags.FFlagLuaAppCloudClientOfferSurvivesUnmount)
local FFlagLuaAppCloudClientOfferDecisionTelemetry = require(CloudClientOffer.Flags.FFlagLuaAppCloudClientOfferDecisionTelemetry)

local function getRefusalKey(a1, a2) -- Line: 63; types: a1: string, a2: string
    return (("%*/%*"):format(a1, a2))
end

return function(a1)
    -- Line: 67
    -- upvalues: Signals (val), FFlagLuaAppCloudClientOfferDryRun (val)
    -- upvalues: FFlagLuaAppCloudClientOfferSurvivesUnmount (val), FFlagLuaAppCloudClientOfferDecisionTelemetry (val)
    -- types: a1: table
    local tryCandidate
    local service = a1.service
    local experiment = a1.experiment
    local session = a1.session
    local candidates = a1.candidates
    local v1, u9 = Signals.createSignal(nil)
    local u10 = nil
    local u11 = nil
    local u12 = nil
    local u13 = 0
    local u14 = nil
    local u15 = false

    local function decide(a1) -- Line: 82; upvalues: u11 (ref), u12 (ref), u10 (ref), u9 (val); types: a1: table
        local v1 = u11
        u11 = nil
        u12 = nil

        if u10 ~= nil then
            u10 = nil
            u9(nil)
        end

        if v1 ~= nil then
            v1(a1)
        end
    end

    local function releaseHeldOffer() -- Line: 95; upvalues: u10 (ref), service (val)
        local v1 = u10

        if v1 ~= nil then
            service.releaseReservation(v1.reservationToken)
        end
    end

    function tryCandidate(a1, a2, a3)
        -- Line: 102
        -- upvalues: u15 (ref), u13 (ref), candidates (val), u11 (ref), u12 (ref), u10 (ref), u9 (val)
        -- upvalues: tryCandidate (val), session (val), service (val), FFlagLuaAppCloudClientOfferDryRun (upval)
        -- upvalues: experiment (val)
        -- types: a1: string, a2: number, a3: number
        local function isStale() -- Line: 103; upvalues: u15 (upval), a3 (val), u13 (upval)
            return u15 or a3 ~= u13
        end

        local u5 = candidates[a2]

        if u5 == nil then
            local v1 = u11
            u11 = nil
            u12 = nil

            if u10 ~= nil then
                u10 = nil
                u9(nil)
            end

            if v1 ~= nil then
                v1({kind = "Local"})
            end

            return
        end

        local u28 = ("%*/%*"):format(u5.kind, a1)
        local u29 = {kind = u5.kind}

        if session.isPlaceRefused(u28) then
            if not u15 and not (a3 ~= u13) then
                tryCandidate(a1, a2 + 1, a3)
            end

            return
        end

        local function onReserved(a1)
            -- Line: 123
            -- upvalues: u15 (upval), a3 (val), u13 (upval), service (upval), u5 (val), u10 (upval), u9 (upval)
            -- upvalues: u12 (upval)
            -- types: a1: string
            if u15 or a3 ~= u13 then
                service.releaseReservation(a1)
                return
            end

            local v1 = {kind = u5.kind, reservationToken = a1}
            u10 = v1

            u9(v1)

            local v2 = u12

            if v2 ~= nil then
                v2(v1)
            end
        end

        local function onReservationFailed(a1_2)
            -- Line: 140
            -- upvalues: u15 (upval), a3 (val), u13 (upval), FFlagLuaAppCloudClientOfferDryRun (upval), u11 (upval)
            -- upvalues: u12 (upval), u10 (upval), u9 (upval), session (upval), u28 (val), tryCandidate (upval)
            -- upvalues: a1 (val), a2 (val)
            if u15 or a3 ~= u13 then
                return
            end

            if FFlagLuaAppCloudClientOfferDryRun
                and a1_2.kind == "Unavailable"
                and a1_2.reason == "DryRun" then
                local v1 = u11
                u11 = nil
                u12 = nil

                if u10 ~= nil then
                    u10 = nil
                    u9(nil)
                end

                if v1 ~= nil then
                    v1({kind = "Local"})
                end

                return
            end

            if a1_2.kind == "Ineligible" then
                session.markPlaceRefused(u28)
            end

            if not u15 and not (a3 ~= u13) then
                tryCandidate(a1, a2 + 1, a3)
            end
        end

        ;(service.checkEligibility(u29)):andThen(
            function(a1_2)
                -- Line: 158
                -- upvalues: u15 (upval), a3 (val), u13 (upval), tryCandidate (upval), a1 (val), a2 (val)
                -- upvalues: experiment (upval), u11 (upval), u12 (upval), u10 (upval), u9 (upval), service (upval)
                -- upvalues: u29 (val), onReserved (val), onReservationFailed (val)
                -- types: a1_2: boolean
                if u15 or a3 ~= u13 then
                    return
                end

                if not a1_2 then
                    if not u15 and not (a3 ~= u13) then
                        tryCandidate(a1, a2 + 1, a3)
                    end

                    return
                end

                experiment.logExposure()

                if experiment.isTreatment() then
                    (service.makeReservation(a1, u29)):andThen(onReserved, onReservationFailed)
                    return
                end

                local v1 = u11
                u11 = nil
                u12 = nil

                if u10 ~= nil then
                    u10 = nil
                    u9(nil)
                end

                if v1 ~= nil then
                    v1({kind = "Local"})
                end
            end,
            function()
                -- Line: 111
                -- upvalues: u15 (upval), a3 (val), u13 (upval), tryCandidate (upval), a1 (val), a2 (val)
                if not u15 and not (a3 ~= u13) then
                    tryCandidate(a1, a2 + 1, a3)
                end
            end
        )
    end

    local u27 = service.onReservationExpired(function(a1)
        -- Line: 244
        -- upvalues: u10 (ref), u15 (ref), u11 (ref), u12 (ref), u9 (val)
        -- types: a1: string
        local v1 = u10

        if not u15 and v1 ~= nil and v1.reservationToken == a1 then
            local v2 = u11
            u11 = nil
            u12 = nil

            if u10 ~= nil then
                u10 = nil
                u9(nil)
            end

            if v2 ~= nil then
                v2({kind = "Stay", expired = true})
            end
        end
    end)

    return {
        getHeldOffer = v1,
        request = function(a1, a2, a3)
            -- Line: 175
            -- upvalues: FFlagLuaAppCloudClientOfferSurvivesUnmount (upval), u15 (ref), u10 (ref), u11 (ref), u14 (ref)
            -- upvalues: u13 (ref), u12 (ref), tryCandidate (val)
            -- types: a1: string, a2: function, a3: function
            if not FFlagLuaAppCloudClientOfferSurvivesUnmount then
                if not u15 and u11 == nil then
                    u13 = u13 + 1
                    u11 = a2
                    u12 = a3

                    tryCandidate(a1, 1, u13)

                    return u13
                end

                return nil
            end

            if not u15 and u10 == nil then
                if u11 ~= nil and u14 == a1 then
                    return nil
                end

                u14 = a1
                u13 = u13 + 1
                u11 = a2
                u12 = a3

                tryCandidate(a1, 1, u13)

                return u13
            end

            return nil
        end,
        cancel = function(a1)
            -- Line: 193
            -- upvalues: u15 (ref), u13 (ref), u10 (ref), u11 (ref), u12 (ref)
            -- types: a1: number
            if not u15 and a1 == u13 and u10 == nil and u11 ~= nil then
                u13 = u13 + 1
                u11 = nil
                u12 = nil
            end
        end,
        cancelPending = function() -- Line: 202; upvalues: u15 (ref), u10 (ref), u11 (ref), u13 (ref), u12 (ref)
            if not u15 and u10 == nil and u11 ~= nil then
                u13 = u13 + 1
                u11 = nil
                u12 = nil
            end
        end,
        accept = function()
            -- Line: 211
            -- upvalues: u10 (ref), u15 (ref), FFlagLuaAppCloudClientOfferDecisionTelemetry (upval), service (val)
            -- upvalues: u11 (ref), u12 (ref), u9 (val)
            local v1 = u10

            if not u15 and v1 ~= nil then
                if FFlagLuaAppCloudClientOfferDecisionTelemetry then
                    service.reportDecision(v1.reservationToken, "accepted")
                end

                local v2 = {kind = "Stream", offer = v1}
                local v3 = u11
                u11 = nil
                u12 = nil

                if u10 ~= nil then
                    u10 = nil
                    u9(nil)
                end

                if v3 ~= nil then
                    v3(v2)
                end
            end
        end,
        decline = function()
            -- Line: 222
            -- upvalues: u15 (ref), u10 (ref), FFlagLuaAppCloudClientOfferDecisionTelemetry (upval), service (val)
            -- upvalues: u11 (ref), u12 (ref), u9 (val)
            if not u15 and u10 ~= nil then
                if FFlagLuaAppCloudClientOfferDecisionTelemetry then
                    service.reportDecision(u10.reservationToken, "rejected")
                end

                local v1 = u10

                if v1 ~= nil then
                    service.releaseReservation(v1.reservationToken)
                end

                local v2 = u11
                u11 = nil
                u12 = nil

                if u10 ~= nil then
                    u10 = nil
                    u9(nil)
                end

                if v2 ~= nil then
                    v2({kind = "Local"})
                end
            end
        end,
        dismiss = function()
            -- Line: 233
            -- upvalues: u15 (ref), u10 (ref), FFlagLuaAppCloudClientOfferDecisionTelemetry (upval), service (val)
            -- upvalues: u11 (ref), u12 (ref), u9 (val)
            if not u15 and u10 ~= nil then
                if FFlagLuaAppCloudClientOfferDecisionTelemetry then
                    service.reportDecision(u10.reservationToken, "dismissed")
                end

                local v1 = u10

                if v1 ~= nil then
                    service.releaseReservation(v1.reservationToken)
                end

                local v2 = u11
                u11 = nil
                u12 = nil

                if u10 ~= nil then
                    u10 = nil
                    u9(nil)
                end

                if v2 ~= nil then
                    v2({kind = "Stay", expired = false})
                end
            end
        end,
        dispose = function() -- Line: 252; upvalues: u15 (ref), u11 (ref), u12 (ref), u10 (ref), service (val), u27 (val)
            u15 = true
            u11 = nil
            u12 = nil
            local v1 = u10

            if v1 ~= nil then
                service.releaseReservation(v1.reservationToken)
            end

            u10 = nil
            u27:Disconnect()
        end,
    }
end