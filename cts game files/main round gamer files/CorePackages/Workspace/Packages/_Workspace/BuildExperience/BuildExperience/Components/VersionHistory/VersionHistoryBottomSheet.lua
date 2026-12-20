-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionHistory.VersionHistoryBottomSheet
-- Decompile time: 15.73 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)

require(Parent.RobloxAppLocales)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceUpdateVerbiage = require(BuildExperience.Flags.FFlagBuildExperienceUpdateVerbiage)
local FIntBuildExperienceVersionHistoryLoadMoreViewportPercent = require(BuildExperience.Flags.FIntBuildExperienceVersionHistoryLoadMoreViewportPercent)
local LatestVersionCardView = require(script.Parent.LatestVersionCard.LatestVersionCardView)
local LiveVersionCardView = require(script.Parent.LiveVersionCard.LiveVersionCardView)
local RestoreVersionDialog = require(script.Parent.RestoreVersionDialog)
local VersionHistoryCard = require(script.Parent.VersionHistoryCard)
local VersionHistorySection = require(script.Parent.VersionHistorySection)
local useScrollEndReached = require(script.Parent.useScrollEndReached)
local VersionHistoryUtils = require(script.Parent.VersionHistoryUtils)
local useScrollPerformanceTracker = require(BuildExperience.Telemetry.useScrollPerformanceTracker)
local Checkbox = Foundation.Checkbox
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View
local useLocalization = Localization.Hooks.useLocalization
local useScaledValue = Foundation.Hooks.useScaledValue
local VERSION_HISTORY_VERSIONS_TITLE = LocalizationStrings.VERSION_HISTORY_VERSIONS_TITLE

local function VersionHistoryContent(a1)
    -- Line: 59
    -- upvalues: useScrollPerformanceTracker (val), useScrollEndReached (val)
    -- upvalues: FIntBuildExperienceVersionHistoryLoadMoreViewportPercent (val), React (val), Sheet (val)
    -- types: a1: table
    useScrollPerformanceTracker("LuaApp_Build_VersionHistory_Scroll", a1.scrollingFrameRef)
    useScrollEndReached(a1.scrollingFrameRef, FIntBuildExperienceVersionHistoryLoadMoreViewportPercent / 100, a1.onEndReached)

    return React.createElement(
        Sheet.Content,
        {scrollingFrameRef = a1.scrollingFrameRef},
        a1.children
    )
end

return function(a1)
    -- Line: 76
    -- upvalues: React (val), useLocalization (val), LocalizationStrings (val), VERSION_HISTORY_VERSIONS_TITLE (val)
    -- upvalues: FFlagBuildExperienceUpdateVerbiage (val), Localization (val), LatestVersionCardView (val)
    -- upvalues: VersionHistoryCard (val), View (val), Checkbox (val), Text (val), useScaledValue (val)
    -- upvalues: VersionHistorySection (val), LiveVersionCardView (val), Sheet (val), VersionHistoryContent (val)
    -- upvalues: RestoreVersionDialog (val), VersionHistoryUtils (val)
    -- types: a1: table
    local u2 = a1.testId or "version-history-bottom-sheet"
    local v1 = React.useRef(nil)
    local v2 = a1.scrollingFrameRef or v1
    local u12, u13 = React.useState(nil)
    local u17, u18 = React.useState(false)
    local u22, v3 = React.useState(true)
    local v4 = useLocalization({
        allVersions = LocalizationStrings.VERSION_HISTORY_ALL_VERSIONS,
        hideAutosaved = LocalizationStrings.VERSION_HISTORY_HIDE_AUTOSAVED,
        published = LocalizationStrings.VERSION_HISTORY_PUBLISHED,
        title = VERSION_HISTORY_VERSIONS_TITLE,
    })
    local v5 = nil

    if FFlagBuildExperienceUpdateVerbiage then
        v5 = React.useContext(Localization.LocalizationRoactContext)
    end

    local hideAutosaved = v4.hideAutosaved
    local title = v4.title
    local useCallback = React.useCallback
    local v6 = {a1.onClose}
    local v7 = useCallback(
        function() -- Line: 98; upvalues: u13 (val), a1 (val)
            u13(nil)
            a1.onClose()
        end,
        v6
    )
    local u57 = React.useCallback(
        function(a1) -- Line: 103; upvalues: u13 (val); types: a1: table
            u13(a1)
        end,
        {}
    )
    local v8 = {u17}
    v6 = React.useCallback(
        function() -- Line: 107; upvalues: u17 (val), u13 (val)
            if u17 then
                return
            end

            u13(nil)
        end,
        v8
    )
    local useCallback_4 = React.useCallback
    local v9 = {u12, a1.isRestoreDisabled, a1.onRestore, a1.onRestoreStarted, u17}
    local v10 = useCallback_4(
        function() -- Line: 115; upvalues: u12 (val), a1 (val), u17 (val), u18 (val), u13 (val)
            if u12 == nil then
                return
            end

            if not a1.isRestoreDisabled and not u17 then
                u18(true)

                local v1 = a1.onRestore(u12)

                if v1 == nil then
                    u18(false)
                    return
                end

                ;(v1:andThen(function() -- Line: 129; upvalues: u18 (upval), u13 (upval), a1 (upval)
                    u18(false)
                    u13(nil)

                    if a1.onRestoreStarted ~= nil then
                        a1.onRestoreStarted()
                    end
                end)):catch(function() -- Line: 136; upvalues: u18 (upval)
                    u18(false)
                end)
            end
        end,
        v9
    )
    local useMemo = React.useMemo
    local v11 = {a1.entries, a1.isRestoreDisabled, a1.latestVersion, u22, u57, u2}
    v8 = useMemo(
        function()
            -- Line: 150
            -- upvalues: a1 (val), React (upval), LatestVersionCardView (upval), u22 (val), u2 (val)
            -- upvalues: VersionHistoryCard (upval), u57 (val)
            local v1, v2
            local v3 = {}

            if a1.latestVersion ~= nil then
                v3.LatestVersionCard = React.createElement(LatestVersionCardView, a1.latestVersion)
            end

            local v4 = nil
            local v5 = nil

            for i, j in a1.entries, v4, v5 do
                if not v1 then
                    if not u22 or not j.isAutosaved then
                        v2 = ("%*-card-%*"):format(u2, j.id)
                        v3[j.id] = (React.createElement(
                            VersionHistoryCard,
                            {
                                layoutOrder = i,
                                versionLabel = j.versionLabel,
                                title = j.title,
                                description = j.description,
                                badgeText = j.badgeText,
                                isRestoreDisabled = a1.isRestoreDisabled,
                                onRestore = function() -- Line: 171; upvalues: u57 (upval), j (val)
                                    u57(j)
                                end,
                                testId = v2,
                            }
                        ))
                    end
                elseif i ~= 1 and (not u22 or not j.isAutosaved) then
                    v2 = ("%*-card-%*"):format(u2, j.id)
                    v3[j.id] = (React.createElement(
                        VersionHistoryCard,
                        {
                            layoutOrder = i,
                            versionLabel = j.versionLabel,
                            title = j.title,
                            description = j.description,
                            badgeText = j.badgeText,
                            isRestoreDisabled = a1.isRestoreDisabled,
                            onRestore = function() -- Line: 171; upvalues: u57 (upval), j (val)
                                u57(j)
                            end,
                            testId = v2,
                        }
                    ))
                end
            end

            return v3
        end,
        v11
    )
    v9 = React.createElement(
        View,
        {LayoutOrder = 1, tag = "row size-full-0 auto-y"},
        {
            Checkbox = React.createElement(
                Checkbox,
                {
                    label = hideAutosaved,
                    isChecked = u22,
                    onActivated = v3,
                    testId = ("%*-autosave-filter"):format(u2),
                }
            ),
        }
    )
    v11 = if not a1.statusText then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "size-full-0 auto-y padding-bottom-medium text-body-medium text-wrap text-align-x-left content-default",
                Text = a1.statusText,
            }
        )
    local v12 = React.createElement(
        View,
        {LayoutOrder = 3, tag = "col gap-medium size-full-0 auto-y padding-bottom-large"},
        v8
    )
    local allVersions = v4.allVersions
    local published = v4.published
    local v13 = useScaledValue(32)
    local v14 = {}
    local createElement_4 = React.createElement
    local v15 = {
        tag = "col size-full-0 auto-y",
        layout = {FillDirection = Enum.FillDirection.Vertical, Padding = UDim.new(0, v13)},
        testId = ("%*-sections"):format(u2),
    }
    local v16 = {
        Published = if not a1.liveVersion then
            nil
        else
            React.createElement(
                VersionHistorySection,
                {layoutOrder = 1, title = published, testId = ("%*-published"):format(u2)},
                {
                    LiveVersionCard = React.createElement(LiveVersionCardView, a1.liveVersion),
                }
            ),
        AllVersions = React.createElement(
            VersionHistorySection,
            {layoutOrder = 2, title = allVersions, testId = ("%*-all-versions"):format(u2)},
            {AutosaveFilter = v9, Status = v11, Cards = v12}
        ),
    }
    v14.Sections = createElement_4(View, v15, v16)
    local createElement_7 = React.createElement
    local Fragment = React.Fragment
    v15 = {}
    local createElement_8 = React.createElement
    local Root = Sheet.Root
    local v17 = {
        defaultSnapPointIndex = 2,
        isOpen = if a1.isOpen ~= nil then a1.isOpen else true,
        snapPoints = {0.5, 1},
        onClose = v7,
        testId = u2,
    }
    v15.Sheet = createElement_8(
        Root,
        v17,
        {
            Header = React.createElement(
                Sheet.Header,
                {hasCloseAffordance = true},
                {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            Text = title,
                            tag = {
                                ["shrink auto-xy text-wrap text-align-x-left content-emphasis"] = true,
                                ["text-heading-medium"] = true,
                            },
                        }
                    ),
                }
            ),
            Content = React.createElement(
                VersionHistoryContent,
                {scrollingFrameRef = v2, onEndReached = a1.onEndReached},
                v14
            ),
        }
    )

    if not u12 then
        v16 = nil
    else
        local createElement_12 = React.createElement
        v17 = {isOpen = true}
        local versionLabel = if not FFlagBuildExperienceUpdateVerbiage or not v5 then
            u12.versionLabel
        else
            v5:Format(
                LocalizationStrings.VERSION_HISTORY_RESTORE_DIALOG_TITLE,
                {
                    VERSION = VersionHistoryUtils.formatVersionNumber(u12.versionNumber, v5),
                }
            )
        v17.title = versionLabel
        local description = if not FFlagBuildExperienceUpdateVerbiage or not v5 then
            u12.description
        else
            v5:Format(
                LocalizationStrings.VERSION_HISTORY_RESTORE_DIALOG_DESCRIPTION,
                {
                    VERSION = VersionHistoryUtils.formatVersionNumber(u12.versionNumber, v5),
                    CREATED_DATE = VersionHistoryUtils.formatDate(u12.createdTime, v4[Localization.RobloxLocaleIdKey]),
                }
            )
        v17.description = description
        v17.isLoading = u17
        v17.onRestore = v10
        v17.onCancel = v6
        v16 = createElement_12(RestoreVersionDialog, v17)
    end

    v15.RestoreDialog = v16

    return createElement_7(Fragment, nil, v15)
end