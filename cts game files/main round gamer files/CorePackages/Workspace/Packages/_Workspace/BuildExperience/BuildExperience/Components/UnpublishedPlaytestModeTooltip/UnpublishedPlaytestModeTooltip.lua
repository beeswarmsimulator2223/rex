-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.UnpublishedPlaytestModeTooltip.UnpublishedPlaytestModeTooltip
-- Decompile time: 7.12 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SharedFlags = require(Parent.SharedFlags)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local BuildAppStorage = require(BuildExperience.Storage.BuildAppStorage)
local BuildModeLaunch = require(Parent.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local EducationalTooltip = Foundation.EducationalTooltip
local OverlayProvider = Foundation.OverlayProvider
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local FIntUnpublishedPlaytestModeTooltipDisplayLimit = SharedFlags.FIntUnpublishedPlaytestModeTooltipDisplayLimit

local function getCanShow(a1)
    -- Line: 27
    -- upvalues: FIntUnpublishedPlaytestModeTooltipDisplayLimit (val), BuildModeLaunch (val), BuildAppStorage (val)
    local v1 = false

    if FIntUnpublishedPlaytestModeTooltipDisplayLimit > 0 then
        v1 = BuildModeLaunch:hasBuildMode()

        if v1 then
            v1 = false

            if BuildAppStorage.getUnpublishedPlaytestModeTooltipDisplayCount()
                < FIntUnpublishedPlaytestModeTooltipDisplayLimit then
                v1 = false

                if a1 ~= nil then
                    v1 = a1.current ~= nil
                end
            end
        end
    end

    return v1
end

return React.memo(function(a1)
    -- Line: 35
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val)
    -- upvalues: FIntUnpublishedPlaytestModeTooltipDisplayLimit (val), BuildModeLaunch (val), BuildAppStorage (val)
    -- upvalues: OverlayProvider (val), EducationalTooltip (val), PopoverSide (val), PopoverAlign (val)
    -- types: a1: table
    local v1 = useLocalization({
        description = LocalizationStrings.UNPUBLISHED_PLAYTEST_MODE_TOOLTIP_DESCRIPTION,
        title = LocalizationStrings.UNPUBLISHED_PLAYTEST_MODE_TOOLTIP_TITLE,
    })
    local useState = React.useState
    local anchorRef = a1.anchorRef
    local v2 = false

    if FIntUnpublishedPlaytestModeTooltipDisplayLimit > 0 then
        v2 = BuildModeLaunch:hasBuildMode()

        if v2 then
            v2 = false

            if BuildAppStorage.getUnpublishedPlaytestModeTooltipDisplayCount()
                < FIntUnpublishedPlaytestModeTooltipDisplayLimit then
                v2 = false

                if anchorRef ~= nil then
                    v2 = anchorRef.current ~= nil
                end
            end
        end
    end

    local u30, u31 = useState(v2)
    local u35 = React.useRef(false)
    local v3 = React.useCallback(
        function() -- Line: 43; upvalues: u31 (val)
            u31(false)
        end,
        {}
    )
    local useEffect = React.useEffect
    local v4 = {a1.anchorRef}

    useEffect(
        function()
            -- Line: 47
            -- upvalues: u31 (val), a1 (val), FIntUnpublishedPlaytestModeTooltipDisplayLimit (upval)
            -- upvalues: BuildModeLaunch (upval), BuildAppStorage (upval)
            local anchorRef = a1.anchorRef
            local v1 = false

            if FIntUnpublishedPlaytestModeTooltipDisplayLimit > 0 then
                v1 = BuildModeLaunch:hasBuildMode()

                if v1 then
                    v1 = false

                    if BuildAppStorage.getUnpublishedPlaytestModeTooltipDisplayCount()
                        < FIntUnpublishedPlaytestModeTooltipDisplayLimit then
                        v1 = false

                        if anchorRef ~= nil then
                            v1 = anchorRef.current ~= nil
                        end
                    end
                end
            end

            u31(v1)
        end,
        v4
    )

    v4 = {u30}
    React.useEffect(
        function() -- Line: 51; upvalues: u30 (val), u35 (val), BuildAppStorage (upval)
            if u30 and not u35.current then
                u35.current = true
                BuildAppStorage.incrementUnpublishedPlaytestModeTooltipDisplayCount()
            end
        end,
        v4
    )

    if not u30 then
        return nil
    end

    return React.createElement(
        OverlayProvider,
        nil,
        {
            Tooltip = React.createElement(
                EducationalTooltip,
                {
                    testId = "unpublished-playtest-mode-tooltip",
                    anchorRef = a1.anchorRef,
                    title = v1.title,
                    text = v1.description,
                    side = PopoverSide.Bottom,
                    align = PopoverAlign.Start,
                    isOpen = u30,
                    onClose = v3,
                    onPressedOutside = v3,
                    Visible = a1.isVisible,
                }
            ),
        }
    )
end)