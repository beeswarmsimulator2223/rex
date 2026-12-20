-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Hooks.useAvatarCompatibility
-- Decompile time: 9.78 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent

require(Parent.DataHydration)

local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local FFlagAvatarWorkshopCompatibilityWarnings = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopCompatibilityWarnings)
local AvatarCompatibilityState = require(AvatarWorkshop.Enums.AvatarCompatibilityState)

require(AvatarWorkshop.Stores.AvatarStateTypes)

local getExperienceAvatarSupportStore = require(AvatarWorkshop.Stores.Getters.getExperienceAvatarSupportStore)
local createAvatarSettingsFilter = require(AvatarWorkshop.PreBuildFilters.AvatarSettings.createAvatarSettingsFilter)
local createExperienceAvatarSupportFilter = require(AvatarWorkshop.PreBuildFilters.ExperienceAvatarSupport.createExperienceAvatarSupportFilter)

require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)

local getAppliedExperienceAvatarSupport = require(AvatarWorkshop.Utils.AvatarCompatibility.getAppliedExperienceAvatarSupport)
local getAvatarCompatibilityState = require(AvatarWorkshop.Utils.AvatarCompatibility.getAvatarCompatibilityState)
local isAvatarStateAffected = require(AvatarWorkshop.Utils.AvatarCompatibility.isAvatarStateAffected)

require(AvatarWorkshop.Stores.Creators.createExperienceAvatarSupportStore)
require(AvatarWorkshop.Utils.ExperienceAvatarSettings.ExperienceAvatarSettingsTypes)

local getInExperienceAvatarSettings = require(AvatarWorkshop.Utils.ExperienceAvatarSettings.getInExperienceAvatarSettings)
local useSignalState = SignalsReact.useSignalState

local function dropsClassifiedParts(a1) -- Line: 41
    local v1 = false

    if a1 ~= nil then
        if a1.unobservedAssetTypes == nil then
            v1 = true

            if a1.isLayeredClothingObserved ~= false then
                v1 = a1.isFacialAnimationObserved == false
            end
        else
            v1 = true

            if not (#a1.unobservedAssetTypes > 0) then
                v1 = true

                if a1.isLayeredClothingObserved ~= false then
                    v1 = a1.isFacialAnimationObserved == false
                end
            end
        end
    end

    return v1
end

local function changesAvatarInPlace(a1, a2) -- Line: 52
    local animationPacksMode = a1.animationPacksMode
    local v1 = true

    if a1.scaleLimits == nil then
        v1 = false

        if a2 ~= nil then
            if a2.unobservedAssetTypes == nil then
                v1 = true

                if a2.isLayeredClothingObserved ~= false then
                    v1 = a2.isFacialAnimationObserved == false
                end
            else
                v1 = true

                if not (#a2.unobservedAssetTypes > 0) then
                    v1 = true

                    if a2.isLayeredClothingObserved ~= false then
                        v1 = a2.isFacialAnimationObserved == false
                    end
                end
            end
        end

        if not v1 then
            v1 = false

            if animationPacksMode ~= nil then
                v1 = true

                if animationPacksMode ~= Enum.AvatarSettingsAnimationPacksMode.StandardR15 then
                    v1 = animationPacksMode == Enum.AvatarSettingsAnimationPacksMode.StandardR6
                end
            end
        end
    end

    return v1
end

return function(a1)
    -- Line: 66
    -- upvalues: useSignalState (val), getExperienceAvatarSupportStore (val), React (val)
    -- upvalues: getInExperienceAvatarSettings (val), getAvatarCompatibilityState (val)
    -- upvalues: FFlagAvatarWorkshopCompatibilityWarnings (val), getAppliedExperienceAvatarSupport (val)
    -- upvalues: createExperienceAvatarSupportFilter (val), createAvatarSettingsFilter (val)
    -- upvalues: AvatarCompatibilityState (val), isAvatarStateAffected (val)
    local u3 = useSignalState(getExperienceAvatarSupportStore)
    local v1 = u3.getSupport()
    local u8 = useSignalState(v1.status)
    local u11 = useSignalState(v1.data)
    local v2 = {u3}

    React.useEffect(
        function() -- Line: 73; upvalues: u3 (val)
            u3.fetch()
        end,
        v2
    )

    return React.useMemo(
        function()
            -- Line: 77
            -- upvalues: getInExperienceAvatarSettings (upval), getAvatarCompatibilityState (upval), u8 (val), u11 (val)
            -- upvalues: a1 (val), FFlagAvatarWorkshopCompatibilityWarnings (upval)
            -- upvalues: getAppliedExperienceAvatarSupport (upval), createExperienceAvatarSupportFilter (upval)
            -- upvalues: createAvatarSettingsFilter (upval), AvatarCompatibilityState (upval)
            -- upvalues: isAvatarStateAffected (upval)
            local u73
            local v1 = getInExperienceAvatarSettings()
            local v2 = getAvatarCompatibilityState(u8, u11, v1, a1)

            if not FFlagAvatarWorkshopCompatibilityWarnings then
                return {state = v2}
            end

            local v3 = getAppliedExperienceAvatarSupport(u11)
            local animationPacksMode = v1.animationPacksMode
            local v4 = true

            if v1.scaleLimits == nil then
                v4 = false

                if v3 ~= nil then
                    if v3.unobservedAssetTypes == nil then
                        v4 = true

                        if v3.isLayeredClothingObserved ~= false then
                            v4 = v3.isFacialAnimationObserved == false
                        end
                    else
                        v4 = true

                        if not (#v3.unobservedAssetTypes > 0) then
                            v4 = true

                            if v3.isLayeredClothingObserved ~= false then
                                v4 = v3.isFacialAnimationObserved == false
                            end
                        end
                    end
                end

                if not v4 then
                    v4 = false

                    if animationPacksMode ~= nil then
                        v4 = true

                        if animationPacksMode ~= Enum.AvatarSettingsAnimationPacksMode.StandardR15 then
                            v4 = animationPacksMode == Enum.AvatarSettingsAnimationPacksMode.StandardR6
                        end
                    end
                end
            end

            local u37 = {}
            u37[1] = (createExperienceAvatarSupportFilter(v3))
            u37[2] = createAvatarSettingsFilter(v1)
            local u55 = v2 == AvatarCompatibilityState.Modified

            if not u55 then
                local v5 = false

                if v3 ~= nil then
                    if v3.unobservedAssetTypes == nil then
                        v5 = true

                        if v3.isLayeredClothingObserved ~= false then
                            v5 = v3.isFacialAnimationObserved == false
                        end
                    else
                        v5 = true

                        if not (#v3.unobservedAssetTypes > 0) then
                            v5 = true

                            if v3.isLayeredClothingObserved ~= false then
                                v5 = v3.isFacialAnimationObserved == false
                            end
                        end
                    end
                end

                u73 = if not v5 then "inPlace" else "assets"
            else
                u73 = "full"
            end

            local u91 = not u55

            if u91 then
                u91 = false

                if v2 ~= nil then
                    u91 = false

                    if v2 ~= AvatarCompatibilityState.PresetAvatars then
                        u91 = v4
                    end
                end
            end

            local u92 = {}
            setmetatable(
                u92,
                {__mode = "k"}
            )

            return {
                state = v2,
                isAvatarAffected = function(a1)
                    -- Line: 107
                    -- upvalues: u55 (val), u91 (val), u92 (val), isAvatarStateAffected (upval), u37 (val), u73 (val)
                    if not u55 and not u91 then
                        return false
                    end

                    local v1 = u92[a1]

                    if v1 == nil then
                        u92[a1] = (isAvatarStateAffected(a1, u37, u73))
                    end

                    return v1
                end,
            }
        end,
        {u8, u11, a1}
    )
end