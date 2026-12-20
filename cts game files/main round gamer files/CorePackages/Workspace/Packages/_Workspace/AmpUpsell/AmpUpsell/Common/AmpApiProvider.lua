-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Common.AmpApiProvider
-- Decompile time: 8.70 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UrlBase = require(Parent.UrlBuilder).UrlBase
local Fetch = require(Parent.Fetch)
local Promise = require(Parent.Promise)
local SharedFlags = require(Parent.SharedFlags)
local fetch = Fetch.fetch
local Response = Fetch.Response
local AccessResponseEnum = require(AmpUpsell.Common.Enums).AccessResponseEnum

require(AmpUpsell.Common.Types)

local gql = require(Parent.ApolloClient).gql
local Base64 = require(Parent.AuthCommon).Utils.Base64
local GetFFlagAmpGqlPassSuccessfulActions = require(AmpUpsell.Flags.GetFFlagAmpGqlPassSuccessfulActions)
local FFlagAllowAmpV2FeatureAccessCall = SharedFlags.FFlagAllowAmpV2FeatureAccessCall
local u61 = UrlBuilder.new({
    path = "access-management/v1/upsell-feature-access",
    base = UrlBase.APIS,
    query = {
        {name = "featureName", value = "{featureName}", optional = false},
        {name = "successfulActions", value = "{successfulActions}", optional = false},
        {name = "nameSpace", value = "{nameSpace}", optional = true},
        {name = "extraParameters", value = "{extraParameters}", optional = true},
    },
})
local u70 = UrlBuilder.new({
    path = "access-management/v1/feature-access",
    base = UrlBase.APIS,
    query = if not FFlagAllowAmpV2FeatureAccessCall then
        {featureNames = "{featureNames}"}
    else
        {featureNames = "{featureNames}", nameSpace = "{nameSpace}"},
})

local function getUpsellFeatureAccessFromFeatureName(a1, a2, a3, a4)
    -- Line: 54
    -- upvalues: fetch (val), Promise (val), u61 (val), Response (val)
    -- types: a1: string, a2: table, a3: string?, a4: string?
    local u4 = fetch
    return Promise.new(function(a1_2, a2_2)
        -- Line: 61
        -- upvalues: a2 (val), u61 (upval), a1 (val), a3 (val), a4 (val), u4 (val), Response (upval)
        local v1 = table.concat(a2, ",")
        local v2 = (u4(
            u61({featureName = a1, successfulActions = v1, nameSpace = a3, extraParameters = a4}),
            {method = "GET"}
        )):catch(function() -- Line: 70; upvalues: Response (upval)
            return Response.error()
        end):expect()

        if v2.status == 304 then
            a2_2("Got Response: 304")
            return
        end

        if not v2.ok then
            a2_2("Failed to find upsell feature access values")
            return
        end

        local v3 = v2:json():catch(function() -- Line: 88
            return nil
        end):expect()

        if not v3 then
            a2_2("Failed to decode HTTP response as JSON for AMP Upsell Feature Access API")
            return
        end

        a1_2({
            access = v3.access,
            recourse = v3.recourse,
            recourses = v3.recourses,
            shouldPrompt = v3.shouldPrompt,
        })
    end)
end

return {
    upsellFeatureAccess = function(a1, a2, a3, a4)
        -- Line: 107
        -- upvalues: Base64 (val), HttpService (val), fetch (val), Promise (val), u61 (val), Response (val)
        -- upvalues: AccessResponseEnum (val)
        -- types: a1: string, a2: table, a3: string?, a4: table?
        local u12 = if not a4 then nil else Base64.Encode(HttpService:JSONEncode(a4))
        local u13 = fetch

        return ((Promise.new(function(a1_2, a2_2)
            -- Line: 61
            -- upvalues: a2 (val), u61 (upval), a1 (val), a3 (val), u12 (val), u13 (val), Response (upval)
            local v1 = table.concat(a2, ",")
            local v2 = (u13(
                u61({
                    featureName = a1,
                    successfulActions = v1,
                    nameSpace = a3,
                    extraParameters = u12,
                }),
                {method = "GET"}
            )):catch(function() -- Line: 70; upvalues: Response (upval)
                return Response.error()
            end):expect()

            if v2.status == 304 then
                a2_2("Got Response: 304")
                return
            end

            if not v2.ok then
                a2_2("Failed to find upsell feature access values")
                return
            end

            local v3 = v2:json():catch(function() -- Line: 88
                return nil
            end):expect()

            if not v3 then
                a2_2("Failed to decode HTTP response as JSON for AMP Upsell Feature Access API")
                return
            end

            a1_2({
                access = v3.access,
                recourse = v3.recourse,
                recourses = v3.recourses,
                shouldPrompt = v3.shouldPrompt,
            })
        end)):catch(function(a1) -- Line: 117; upvalues: AccessResponseEnum (upval)
            return {access = AccessResponseEnum.Error}
        end):expect())
    end,
    upsellFeatureAccessGql = function(a1, a2, a3, a4, a5)
        -- Line: 189
        -- upvalues: gql (val), Base64 (val), HttpService (val), GetFFlagAmpGqlPassSuccessfulActions (val)
        -- upvalues: AccessResponseEnum (val)
        -- types: a2: string, a3: table, a4: string?, a5: table?
        local v1 = gql(require(script.Parent.GetUpsellFeatureAccess))
        local v2 = if not a5 then nil else Base64.Encode(HttpService:JSONEncode(a5))
        local v3 = (a1:query({
            fetchPolicy = "network-only",
            query = v1,
            variables = {
                featureName = a2,
                successfulActions = if not GetFFlagAmpGqlPassSuccessfulActions() then {} else a3,
                nameSpace = a4,
                extraParameters = v2,
            },
        })):catch(function(a1) -- Line: 211; upvalues: AccessResponseEnum (upval)
            return {access = AccessResponseEnum.Error}
        end):expect()

        if v3.data and v3.data.getUpsellFeatureAccess.featureAccess then
            return v3.data.getUpsellFeatureAccess.featureAccess
        end

        return {access = AccessResponseEnum.Error}
    end,
    getFeatureAccess = function(a1, a2)
        -- Line: 126
        -- upvalues: fetch (val), Promise (val), FFlagAllowAmpV2FeatureAccessCall (val), u70 (val), Response (val)
        -- upvalues: AccessResponseEnum (val)
        -- types: a1: table, a2: string?
        local u2 = fetch
        return ((Promise.new(function(a1_2, a2_2)
            -- Line: 128
            -- upvalues: a1 (val), FFlagAllowAmpV2FeatureAccessCall (upval), u70 (upval), a2 (val), u2 (val)
            -- upvalues: Response (upval)
            local v1 = table.concat(a1, ",")
            local v2 = (u2(
                if not FFlagAllowAmpV2FeatureAccessCall then
                    u70({featureNames = v1})
                else
                    u70({featureNames = v1, nameSpace = if not a2 then "" else a2}),
                {method = "GET"}
            )):catch(function() -- Line: 140; upvalues: Response (upval)
                return Response.error()
            end):expect()

            if v2.status == 304 then
                a2_2("Got Response: 304")
                return
            end

            if not v2.ok then
                a2_2("Failed to find get feature access values")
                return
            end

            local v3 = v2:json():catch(function() -- Line: 158
                return nil
            end):expect()

            if not v3 then
                a2_2("Failed to decode HTTP response as JSON for AMP Upsell Feature Access API")
                return
            end

            local v4 = {}

            for i, j in v3.features do
                table.insert(
                    v4,
                    {feature = j.featureName, access = j.access}
                )
            end

            a1_2({featureAccessList = v4})
        end)):catch(function(a1) -- Line: 181; upvalues: AccessResponseEnum (upval)
            return {access = AccessResponseEnum.Error}
        end):expect())
    end,
}