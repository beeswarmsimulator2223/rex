-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.ManageRecommendationsMenu.useManageRecommendationsMenuViewModel
-- Decompile time: 3.11 ms

local IAPExperience = script:FindFirstAncestor("IAPExperience")
local Parent = IAPExperience.Parent
local React = require(Parent.React)
local AccountSettingsEntryPoints = require(Parent.AccountSettingsEntryPoints)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local getAppContext = require(IAPExperience.Utility.getAppContext)
local FFlagPurchasePromptVLOPUpsellSettingsEntryPoint = require(IAPExperience.Flags.FFlagPurchasePromptVLOPUpsellSettingsEntryPoint)
local FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint = require(IAPExperience.Flags.FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint)
local ManageRecommendationsInputOwner = require(script.Parent.ManageRecommendationsInputOwner)

require(script.Parent.ManageRecommendationsMenuView)

local ManageRecommendationsSurfaceKey = require(script.Parent.ManageRecommendationsSurfaceKey)

local function getVisibleSurfaceKey(a1)
    -- Line: 32
    -- upvalues: getAppContext (val), FFlagPurchasePromptVLOPUpsellSettingsEntryPoint (val), UniversalAppPolicy (val)
    -- upvalues: ManageRecommendationsSurfaceKey (val)
    -- types: a1: boolean?
    if getAppContext() == "IN_EXPERIENCE" then
        if not FFlagPurchasePromptVLOPUpsellSettingsEntryPoint then
            return nil
        end

        if UniversalAppPolicy.getAppFeaturePolicies().getShowInContextPersonalizedRecommendationsInExperienceBuyRobux() then
            return ManageRecommendationsSurfaceKey.InExperience
        end

        return nil
    end

    local v1 = UniversalAppPolicy.getAppFeaturePolicies()

    if a1 then
        if v1.getShowInContextPersonalizedRecommendationsMarketplaceBuyRobux() then
            return ManageRecommendationsSurfaceKey.Marketplace
        end

        return nil
    end

    if v1.getShowInContextPersonalizedRecommendationsExperienceDetailsBuyRobux() then
        return ManageRecommendationsSurfaceKey.ExperienceDetails
    end

    return nil
end

return function(a1)
    -- Line: 61
    -- upvalues: FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint (val), React (val), getVisibleSurfaceKey (val)
    -- upvalues: getAppContext (val), UniversalAppPolicy (val), ManageRecommendationsSurfaceKey (val)
    -- upvalues: useLocalization (val), ManageRecommendationsInputOwner (val), AccountSettingsEntryPoints (val)
    -- types: a1: boolean?
    local InExperience, u34, v1, v2

    if not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
        InExperience = if not React.useMemo(
            function() -- Line: 72; upvalues: getAppContext (upval), UniversalAppPolicy (upval)
                local v1 = false

                if getAppContext() == "IN_EXPERIENCE" then
                    v1 = UniversalAppPolicy.getAppFeaturePolicies().getShowInContextPersonalizedRecommendationsInExperienceBuyRobux()
                end

                return v1
            end,
            {}
        ) then
            nil
        else
            ManageRecommendationsSurfaceKey.InExperience
    else
        v2 = {a1}
        InExperience = React.useMemo(
            function() -- Line: 67; upvalues: getVisibleSurfaceKey (upval), a1 (val)
                return (getVisibleSurfaceKey(a1))
            end,
            v2
        )
    end

    local v3 = useLocalization({
        label = if not (InExperience ~= nil) then nil else "Feature.BuyRobux.Action.ContentPersonalization",
    })
    v2, u34 = React.useState(false)
    local v4, u39 = React.useState(false)
    local u40 = v2 or v4
    local v5 = {u40}

    React.useEffect(
        function() -- Line: 88; upvalues: ManageRecommendationsInputOwner (upval), u40 (val)
            ManageRecommendationsInputOwner.setActive(u40)
        end,
        v5
    )

    React.useEffect(
        function() -- Line: 92; upvalues: ManageRecommendationsInputOwner (upval)
            return ManageRecommendationsInputOwner.reset
        end,
        {}
    )

    local v6 = React.useCallback(
        function() -- Line: 96; upvalues: u34 (val)
            u34(function(a1) -- Line: 97
                return not a1
            end)
        end,
        {}
    )
    local v7 = React.useCallback(
        function() -- Line: 102; upvalues: u34 (val)
            u34(false)
        end,
        {}
    )
    local v8 = {InExperience}
    v5 = React.useCallback(
        function()
            -- Line: 106
            -- upvalues: u34 (val), u39 (val), AccountSettingsEntryPoints (upval), InExperience (ref)
            u34(false)
            u39(true)

            AccountSettingsEntryPoints.openAccountSettings(
                AccountSettingsEntryPoints.Page.PersonalizedRecommendations,
                {
                    surfaceKey = InExperience,
                    onClosed = function() -- Line: 113; upvalues: u39 (upval)
                        u39(false)
                    end,
                }
            )
        end,
        v8
    )

    if not v1 then
        return nil
    end

    return {
        viewProps = {
            label = v3.label or "",
            isOpen = v2,
            onTriggerActivated = v6,
            onDismiss = v7,
            onItemActivated = v5,
            triggerRef = ManageRecommendationsInputOwner.setTrigger,
        },
        isActive = u40,
    }
end