-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IdentityVerification.IdentityVerification.Utils.IDVApiProvider
-- Decompile time: 6.94 ms

local IdentityVerification = script:FindFirstAncestor("IdentityVerification")
local Parent = IdentityVerification.Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UrlBase = require(Parent.UrlBuilder).UrlBase
local Fetch = require(Parent.Fetch)
local Promise = require(Parent.Promise)
local fetch = Fetch.fetch
local Response = Fetch.Response
local Cryo = require(Parent.Cryo)
local UniversalFeatureRestrictions = require(Parent.UniversalFeatureRestrictions)
local showFeatureRestriction = UniversalFeatureRestrictions.showFeatureRestriction
local AbuseVector = UniversalFeatureRestrictions.AbuseVector
local buildAgeVerificationFeatureRestrictionOverrides = require(IdentityVerification.Utils.buildAgeVerificationFeatureRestrictionOverrides)
local FFlagEnableFeatureRestrictionOnAgeVerificationAttempt = require(IdentityVerification.Flags.FFlagEnableFeatureRestrictionOnAgeVerificationAttempt)
local u47 = UrlBuilder.new({
    path = "age-verification-service/v1/persona-id-verification/verified-status",
    base = UrlBase.APIS,
    query = {token = "{token}"},
})
local u51 = UrlBuilder.new({
    path = "age-verification-service/v1/persona-id-verification/start-verification",
    base = UrlBase.APIS,
})
local u57 = UrlBuilder.new({
    path = "age-verification-service/v1/persona-id-verification/start-liveness-verification",
    base = UrlBase.APIS,
})()

local function getHttpStatusFromWrappedNetworkingError(a1) -- Line: 46
    if type(a1) == "table" then
        return a1.StatusCode or a1.responseCode or a1.status or a1.statusCode
    end

    return nil
end

local function maybeShowAgeVerificationFeatureRestriction(a1)
    -- Line: 59
    -- upvalues: FFlagEnableFeatureRestrictionOnAgeVerificationAttempt (val), showFeatureRestriction (val)
    -- upvalues: AbuseVector (val), buildAgeVerificationFeatureRestrictionOverrides (val)
    -- types: a1: number?
    if FFlagEnableFeatureRestrictionOnAgeVerificationAttempt and a1 == 403 then
        showFeatureRestriction(AbuseVector.AgeVerification, buildAgeVerificationFeatureRestrictionOverrides())
    end
end

local function startVerification(a1, a2)
    -- Line: 152
    -- upvalues: u51 (val), u57 (val), fetch (val), Promise (val), HttpService (val), Cryo (val), Response (val)
    -- upvalues: FFlagEnableFeatureRestrictionOnAgeVerificationAttempt (val), showFeatureRestriction (val)
    -- upvalues: AbuseVector (val), buildAgeVerificationFeatureRestrictionOverrides (val)
    -- types: a1: table?, a2: string?
    local u4 = a2

    if not u4 then
        u4 = u51()
    end

    local u8 = u4 ~= u57
    local u9 = fetch

    return Promise.new(function(a1_2, a2)
        -- Line: 157
        -- upvalues: u9 (val), u4 (val), HttpService (upval), Cryo (upval), a1 (val), Response (upval), u8 (val)
        -- upvalues: FFlagEnableFeatureRestrictionOnAgeVerificationAttempt (upval), showFeatureRestriction (upval)
        -- upvalues: AbuseVector (upval), buildAgeVerificationFeatureRestrictionOverrides (upval)
        local v1 = {method = "POST"}
        local v2 = a1 or {}
        v1.body = HttpService:JSONEncode(
            (Cryo.Dictionary.join(
                {generatedLink = true},
                v2
            ))
        )
        v1.headers = {["Content-Type"] = "application/json", Accept = "application/json"}
        local v3 = (u9(u4, v1)):catch(function() -- Line: 166; upvalues: Response (upval)
            return Response.error()
        end):expect()

        if v3.ok then
            local v4 = v3:json():catch(function() -- Line: 182
                return nil
            end):expect()

            if not v4 then
                a2("Failed to decode HTTP response as JSON for IDV Verification")
                return
            end

            a1_2({
                emailSent = v4.emailSent,
                sessionIdentifier = v4.sessionIdentifier,
                daysUntilNextVerification = v4.daysUntilNextVerification,
                verificationLink = v4.verificationLink,
                sessionToken = v4.sessionToken,
            })

            return
        end

        if u8 then
            local status = v3.status

            if FFlagEnableFeatureRestrictionOnAgeVerificationAttempt and status == 403 then
                showFeatureRestriction(AbuseVector.AgeVerification, buildAgeVerificationFeatureRestrictionOverrides())
            end
        end

        a2(string.format("Got start-verification HTTP Response: %d", v3.status))
    end)
end

return {
    startVerification = startVerification,
    startVerificationWithWrappedNetworking = function(a1, a2)
        -- Line: 114
        -- upvalues: Promise (val), u51 (val), Cryo (val), HttpService (val)
        -- upvalues: FFlagEnableFeatureRestrictionOnAgeVerificationAttempt (val), showFeatureRestriction (val)
        -- upvalues: AbuseVector (val), buildAgeVerificationFeatureRestrictionOverrides (val)
        -- types: a2: table?
        return Promise.new(function(a1_2, a2_2)
            -- Line: 115
            -- upvalues: u51 (upval), Cryo (upval), a2 (val), a1 (val), HttpService (upval)
            -- upvalues: FFlagEnableFeatureRestrictionOnAgeVerificationAttempt (upval), showFeatureRestriction (upval)
            -- upvalues: AbuseVector (upval), buildAgeVerificationFeatureRestrictionOverrides (upval)
            local v1 = u51()
            local v2 = a2 or {}
            local v3 = Cryo.Dictionary.join(
                {generatedLink = true},
                v2
            )

            ;((a1(
                v1,
                "POST",
                {postBody = HttpService:JSONEncode(v3)}
            )):catch(function(a1)
                -- Line: 123
                -- upvalues: FFlagEnableFeatureRestrictionOnAgeVerificationAttempt (upval)
                -- upvalues: showFeatureRestriction (upval), AbuseVector (upval)
                -- upvalues: buildAgeVerificationFeatureRestrictionOverrides (upval), a2_2 (val)
                local StatusCode = if type(a1) ~= "table" then
                    nil
                else
                    a1.StatusCode or a1.responseCode or a1.status or a1.statusCode

                if FFlagEnableFeatureRestrictionOnAgeVerificationAttempt and StatusCode == 403 then
                    showFeatureRestriction(AbuseVector.AgeVerification, buildAgeVerificationFeatureRestrictionOverrides())
                end

                a2_2("Got error on start-verificatin")
            end)):andThen(function(a1) -- Line: 129; upvalues: a2_2 (val), a1_2 (val)
                if a1 and a1[1] then
                    local v1 = a1[1]

                    if not v1 then
                        a2_2("Failed to decode HTTP response as JSON for IDV Verification")
                        return
                    end

                    a1_2({
                        emailSent = v1.emailSent,
                        sessionIdentifier = v1.sessionIdentifier,
                        daysUntilNextVerification = v1.daysUntilNextVerification,
                        verificationLink = v1.verificationLink,
                        sessionToken = v1.sessionToken,
                    })

                    return
                end

                a2_2("Got start-verification HTTP with no valid response")
            end)
        end)
    end,
    startLivenessVerification = function(a1) -- Line: 203; upvalues: startVerification (val), u57 (val); types: a1: table?
        return startVerification(a1, u57)
    end,
    getVerifiedStatus = function(a1) -- Line: 71; upvalues: fetch (val), Promise (val), u47 (val), Response (val)
        local u1 = fetch
        return Promise.new(function(a1_2, a2) -- Line: 73; upvalues: u47 (upval), a1 (val), u1 (val), Response (upval)
            local v1 = (u1(
                u47({token = a1}),
                {method = "GET"}
            )):catch(function() -- Line: 76; upvalues: Response (upval)
                return Response.error()
            end):expect()

            if not v1.ok then
                a2(string.format("Got verified-status verification HTTP Response: %d", v1.status))
                return
            end

            local v2 = v1:json():catch(function() -- Line: 90
                return nil
            end):expect()

            if not v2 then
                a2("Failed to decode HTTP response as JSON for get IDV Verification status")
                return
            end

            a1_2({
                isPending = v2.isPending,
                sessionStatus = v2.sessionStatus,
                sessionErrorCode = v2.sessionErrorCode,
                isVerified = v2.isVerified,
                ageEstimationNextStep = v2.ageEstimationNextStep,
            })
        end)
    end,
}