-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.InGameAvatarPreview.useInGameAvatarPreviewViewModel
-- Decompile time: 6.59 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local DataHydration = require(Parent.DataHydration)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local FFlagAvatarWorkshopCompatibilityWarnings = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopCompatibilityWarnings)
local FFlagAvatarWorkshopDisableExperienceAvatarClassification = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopDisableExperienceAvatarClassification)
local FFlagAvatarWorkshopPreviewCategoryFocus = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewCategoryFocus)
local FFlagAvatarWorkshopPreviewAnimations = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewAnimations)
local FFlagAvatarWorkshopPreviewPanZoom = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewPanZoom)

require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)

local createAvatarSettingsFilter = require(AvatarWorkshop.PreBuildFilters.AvatarSettings.createAvatarSettingsFilter)
local createExperienceAvatarSupportFilter = require(AvatarWorkshop.PreBuildFilters.ExperienceAvatarSupport.createExperienceAvatarSupportFilter)

require(AvatarWorkshop.Stores.Creators.createExperienceAvatarSupportStore)

local getExperienceAvatarSupportStore = require(AvatarWorkshop.Stores.Getters.getExperienceAvatarSupportStore)
local getAppliedExperienceAvatarSupport = require(AvatarWorkshop.Utils.AvatarCompatibility.getAppliedExperienceAvatarSupport)
local getInExperienceAvatarSettings = require(AvatarWorkshop.Utils.ExperienceAvatarSettings.getInExperienceAvatarSettings)

require(AvatarWorkshop.Components.AvatarPreview.useAvatarPreviewViewModel)

local DataStatus = DataHydration.DataStatus
local useSignalState = SignalsReact.useSignalState

local function readInExperienceAvatarSettings() -- Line: 48; upvalues: getInExperienceAvatarSettings (val)
    return getInExperienceAvatarSettings()
end

return function(a1)
    -- Line: 53
    -- upvalues: React (val), readInExperienceAvatarSettings (val), useSignalState (val)
    -- upvalues: getExperienceAvatarSupportStore (val), FFlagAvatarWorkshopCompatibilityWarnings (val)
    -- upvalues: getAppliedExperienceAvatarSupport (val), FFlagAvatarWorkshopDisableExperienceAvatarClassification (val)
    -- upvalues: createExperienceAvatarSupportFilter (val), createAvatarSettingsFilter (val), DataStatus (val)
    -- upvalues: FFlagAvatarWorkshopPreviewCategoryFocus (val), FFlagAvatarWorkshopPreviewPanZoom (val)
    -- upvalues: FFlagAvatarWorkshopPreviewAnimations (val)
    local v1
    local u4 = React.useState(readInExperienceAvatarSettings)
    local u7 = useSignalState(getExperienceAvatarSupportStore)
    local v2 = u7.getSupport()
    local v3 = useSignalState(v2.status)
    local u15 = useSignalState(v2.data)
    local v4 = {u15}
    local u21 = React.useMemo(
        function()
            -- Line: 59
            -- upvalues: FFlagAvatarWorkshopCompatibilityWarnings (upval), getAppliedExperienceAvatarSupport (upval)
            -- upvalues: u15 (val), FFlagAvatarWorkshopDisableExperienceAvatarClassification (upval)
            if FFlagAvatarWorkshopCompatibilityWarnings then
                return getAppliedExperienceAvatarSupport(u15)
            end

            if u15 and FFlagAvatarWorkshopDisableExperienceAvatarClassification then
                return {supportType = u15.supportType, forcedRigType = u15.forcedRigType}
            end

            return u15
        end,
        v4
    )
    local v5 = {u7}

    React.useEffect(
        function() -- Line: 72; upvalues: u7 (val)
            u7.fetch()
        end,
        v5
    )

    v5 = {u21}
    local u33 = React.useMemo(
        function() -- Line: 76; upvalues: createExperienceAvatarSupportFilter (upval), u21 (val)
            return createExperienceAvatarSupportFilter(u21)
        end,
        v5
    )
    local v6 = {u4}
    local u39 = React.useMemo(
        function() -- Line: 80; upvalues: createAvatarSettingsFilter (upval), u4 (val)
            return createAvatarSettingsFilter(u4)
        end,
        v6
    )
    local preBuildFilters = a1.preBuildFilters
    local v7 = {preBuildFilters, u33, u39}
    v6 = React.useMemo(
        function() -- Line: 85; upvalues: preBuildFilters (val), u33 (val), u39 (val)
            local v1
            table.insert(
                if not preBuildFilters then {} else table.clone(preBuildFilters),
                u33
            )

            table.insert(v1, u39)

            return v1
        end,
        v7
    )
    local v8 = true

    if v3 ~= DataStatus.Ready then
        v8 = v3 == DataStatus.Failed
    end

    v7 = {}

    if not v8 then
        v1 = nil
    else
        v1 = {avatarState = a1.avatarState, preBuildFilters = v6}
        v1.followsCategory = if not FFlagAvatarWorkshopPreviewCategoryFocus then nil else true
        v1.pageData = if not FFlagAvatarWorkshopPreviewCategoryFocus then nil else a1.pageData
        v1.allowsPanZoom = if not FFlagAvatarWorkshopPreviewPanZoom then nil else true
        v1.playsPreviewAnimations = if not FFlagAvatarWorkshopPreviewAnimations then nil else true
        v1.LayoutOrder = a1.LayoutOrder
    end

    v7.previewProps = v1
    v7.LayoutOrder = a1.LayoutOrder
    v7.currentRigType = a1.avatarState.rigType

    return v7
end