-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Stores.GetMomentsCapabilities.createMomentsCapabilities
-- Decompile time: 5.86 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Signals = require(Parent.Signals)
local SharedFlags = require(Parent.SharedFlags)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsCommentsIxpEnabled = SharedFlags.FFlagMomentsCommentsIxpEnabled
local FFlagAXAvatarMomentsCreation = SharedFlags.FFlagAXAvatarMomentsCreation
local FFlagDebugForceEnableMoments = require(MomentsCommon.Flags.FFlagDebugForceEnableMoments)
local FFlagMomentsParentTimeLimit = require(MomentsCommon.Flags.FFlagMomentsParentTimeLimit)
local GetFIntMomentsNonInfiniteScrollLimit = require(MomentsCommon.Flags.GetFIntMomentsNonInfiniteScrollLimit)
local createComputed = Signals.createComputed
local GetAppPolicyStore = (require(Parent.UniversalAppPolicy)).GetAppPolicyStore

return function()
    -- Line: 73
    -- upvalues: GetFIntMomentsNonInfiniteScrollLimit (val), createComputed (val), FFlagDebugForceEnableMoments (val)
    -- upvalues: GetAppPolicyStore (val), FFlagAXAvatarMomentsCreation (val), FFlagMomentsComments (val)
    -- upvalues: FFlagMomentsCommentsIxpEnabled (val), FFlagMomentsParentTimeLimit (val), MomentsCommon (val)
    local v1, v2, v3, v4
    local u4 = math.max(1, (GetFIntMomentsNonInfiniteScrollLimit()))

    local function policyCapability(a1)
        -- Line: 79
        -- upvalues: createComputed (upval), FFlagDebugForceEnableMoments (upval), GetAppPolicyStore (upval)
        -- types: a1: string
        return createComputed(function(a1_2)
            -- Line: 80
            -- upvalues: FFlagDebugForceEnableMoments (upval), GetAppPolicyStore (upval), a1 (val)
            if FFlagDebugForceEnableMoments then
                return true
            end

            return table.find(((GetAppPolicyStore(false)).getAppPolicy(a1_2)).getMomentsFeatureList(), a1)
                ~= nil
        end)
    end

    local v5 = createComputed
    local u7 = "moments_access"
    v5 = v5(function(a1)
        -- Line: 80
        -- upvalues: FFlagDebugForceEnableMoments (upval), GetAppPolicyStore (upval), u7 (val)
        if FFlagDebugForceEnableMoments then
            return true
        end

        return table.find(((GetAppPolicyStore(false)).getAppPolicy(a1)).getMomentsFeatureList(), u7)
            ~= nil
    end)
    local v6 = createComputed
    local u11 = "influencer_content"
    v6 = v6(function(a1)
        -- Line: 80
        -- upvalues: FFlagDebugForceEnableMoments (upval), GetAppPolicyStore (upval), u11 (val)
        if FFlagDebugForceEnableMoments then
            return true
        end

        return table.find(((GetAppPolicyStore(false)).getAppPolicy(a1)).getMomentsFeatureList(), u11)
            ~= nil
    end)
    local v7 = createComputed
    local u15 = "moments_creation"
    v7 = v7(function(a1)
        -- Line: 80
        -- upvalues: FFlagDebugForceEnableMoments (upval), GetAppPolicyStore (upval), u15 (val)
        if FFlagDebugForceEnableMoments then
            return true
        end

        return table.find(((GetAppPolicyStore(false)).getAppPolicy(a1)).getMomentsFeatureList(), u15)
            ~= nil
    end)

    if not FFlagAXAvatarMomentsCreation then
        v4 = nil
    else
        v4 = createComputed
        local u20 = "avatar_creation"
        v4 = v4(function(a1)
            -- Line: 80
            -- upvalues: FFlagDebugForceEnableMoments (upval), GetAppPolicyStore (upval), u20 (val)
            if FFlagDebugForceEnableMoments then
                return true
            end

            return table.find(((GetAppPolicyStore(false)).getAppPolicy(a1)).getMomentsFeatureList(), u20)
                ~= nil
        end)
    end

    local v8 = createComputed
    local u25 = "auto_play"
    v8 = v8(function(a1)
        -- Line: 80
        -- upvalues: FFlagDebugForceEnableMoments (upval), GetAppPolicyStore (upval), u25 (val)
        if FFlagDebugForceEnableMoments then
            return true
        end

        return table.find(((GetAppPolicyStore(false)).getAppPolicy(a1)).getMomentsFeatureList(), u25)
            ~= nil
    end)
    local v9 = createComputed
    local u29 = "engagement_metrics"
    v9 = v9(function(a1)
        -- Line: 80
        -- upvalues: FFlagDebugForceEnableMoments (upval), GetAppPolicyStore (upval), u29 (val)
        if FFlagDebugForceEnableMoments then
            return true
        end

        return table.find(((GetAppPolicyStore(false)).getAppPolicy(a1)).getMomentsFeatureList(), u29)
            ~= nil
    end)
    local v10 = createComputed
    local u33 = "moments_react"
    v10 = v10(function(a1)
        -- Line: 80
        -- upvalues: FFlagDebugForceEnableMoments (upval), GetAppPolicyStore (upval), u33 (val)
        if FFlagDebugForceEnableMoments then
            return true
        end

        return table.find(((GetAppPolicyStore(false)).getAppPolicy(a1)).getMomentsFeatureList(), u33)
            ~= nil
    end)
    local v11 = FFlagMomentsComments or FFlagMomentsCommentsIxpEnabled

    if not v11 then
        v1 = nil
    else
        v1 = createComputed
        local u40 = "comments_read"
        v1 = v1(function(a1)
            -- Line: 80
            -- upvalues: FFlagDebugForceEnableMoments (upval), GetAppPolicyStore (upval), u40 (val)
            if FFlagDebugForceEnableMoments then
                return true
            end

            return table.find(((GetAppPolicyStore(false)).getAppPolicy(a1)).getMomentsFeatureList(), u40)
                ~= nil
        end)
    end

    if not v11 then
        v2 = nil
    else
        v2 = createComputed
        local u46 = "comments_write"
        v2 = v2(function(a1)
            -- Line: 80
            -- upvalues: FFlagDebugForceEnableMoments (upval), GetAppPolicyStore (upval), u46 (val)
            if FFlagDebugForceEnableMoments then
                return true
            end

            return table.find(((GetAppPolicyStore(false)).getAppPolicy(a1)).getMomentsFeatureList(), u46)
                ~= nil
        end)
    end

    if not v11 then
        v3 = nil
    else
        v3 = createComputed
        local u52 = "comments_react"
        v3 = v3(function(a1)
            -- Line: 80
            -- upvalues: FFlagDebugForceEnableMoments (upval), GetAppPolicyStore (upval), u52 (val)
            if FFlagDebugForceEnableMoments then
                return true
            end

            return table.find(((GetAppPolicyStore(false)).getAppPolicy(a1)).getMomentsFeatureList(), u52)
                ~= nil
        end)
    end

    return {
        getHasMomentsAccess = v5,
        getIsInfluencerContentEnabled = v6,
        getCanCreateMoments = v7,
        getCanCreateAvatarMoments = v4,
        getIsAutoPlayEnabled = v8,
        getIsEngagementMetricsEnabled = v9,
        getCanReactToMoments = v10,
        getCanReadComments = v1,
        getCanWriteComments = v2,
        getCanReactToComments = v3,
        getCanShowPersonalizedRecommendationsEntryPoint = createComputed(function(a1) -- Line: 122; upvalues: GetAppPolicyStore (upval)
            return GetAppPolicyStore(false).getAppPolicy(a1).getShowInContextPersonalizedRecommendationsMomentsFeed()
        end),
        getIsInfiniteScrollEnabled = createComputed(function(a1)
            -- Line: 128
            -- upvalues: FFlagDebugForceEnableMoments (upval), GetAppPolicyStore (upval)
            if FFlagDebugForceEnableMoments then
                return true
            end

            local v1 = GetAppPolicyStore(false).getAppPolicy(a1).getMomentsFeatureList()

            if next(v1) == nil then
                return true
            end

            return table.find(v1, "infinite_scroll") ~= nil
        end),
        getMaxMomentsBeforeEndState = createComputed(function(a1) -- Line: 142; upvalues: u4 (val)
            return u4
        end),
        getHasDailyLimit = if not FFlagMomentsParentTimeLimit then
            nil
        else
            createComputed(function(a1) -- Line: 147; upvalues: MomentsCommon (upval), GetAppPolicyStore (upval)
                if require(MomentsCommon.Flags.FFlagDebugForceMomentsDailyLimit) then
                    return true
                end

                return table.find(((GetAppPolicyStore(false)).getAppPolicy(a1)).getMomentsFeatureList(), "moments_daily_limit")
                    ~= nil
            end),
    }
end