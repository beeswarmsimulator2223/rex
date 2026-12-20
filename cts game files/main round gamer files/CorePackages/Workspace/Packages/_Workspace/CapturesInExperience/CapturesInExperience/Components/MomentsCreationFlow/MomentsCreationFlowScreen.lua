-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.MomentsCreationFlow.MomentsCreationFlowScreen
-- Decompile time: 15.76 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent

if not require(Parent.Flags.FFlagCapturesInExpUseMomentsCreation) then
    local Cryo = require(Parent_2.Cryo)
    local Dash = require(Parent_2.Dash)
    local Localization = require(Parent_2.Localization)
    local MomentsCreationFlow = require(Parent_2.MomentsCreationFlow)

    require(Parent_2.MomentsTypes)

    local React_2 = require(Parent_2.React)
    local RoactUtils_2 = require(Parent_2.RoactUtils)
    local useDispatch_2 = RoactUtils_2.Hooks.RoactRodux.useDispatch
    local useLocalization = Localization.Hooks.useLocalization
    local useSelector_2 = RoactUtils_2.Hooks.RoactRodux.useSelector
    local CreateMoment = require(Parent.Thunks.CreateMoment)
    local Constants_2 = require(Parent.Constants)
    local MomentsCreationFlowClosed_2 = require(Parent.Actions.MomentsCreationFlowClosed)
    local useAnalytics_2 = require(Parent.Analytics.useAnalytics)
    local CreationFlowContextProvider = MomentsCreationFlow.CreationFlowContextProvider
    local CreationFlowLocalization = MomentsCreationFlow.CreationFlowLocalization
    local CreationFlowScreen = MomentsCreationFlow.CreationFlowScreen
    local u126 = {
        [CreationFlowLocalization.CommunityStandardsText] = "Feature.Moments.Description.CommunityStandards",
        [CreationFlowLocalization.CreationTooltip] = "Feature.Moments.Tooltip.Creation",
        [CreationFlowLocalization.EditingCtaMusic] = "Feature.Moments.Action.AddMusic",
        [CreationFlowLocalization.EditingCtaTextOverlay] = "Feature.Moments.Action.AddText",
        [CreationFlowLocalization.EditingCtaTrimming] = "Feature.Moments.Action.TrimVideo",
        [CreationFlowLocalization.GeneralAllChipLabel] = "Feature.Moments.Label.All",
        [CreationFlowLocalization.GeneralCtaBack] = "Feature.Moments.Action.Back",
        [CreationFlowLocalization.GeneralCtaCancel] = "Feature.Moments.Action.Cancel",
        [CreationFlowLocalization.GeneralCtaDone] = "Feature.Moments.Action.Done",
        [CreationFlowLocalization.GeneralCtaLeave] = "Feature.Moments.Action.Leave",
        [CreationFlowLocalization.GeneralCtaOk] = "Feature.Moments.Action.Ok",
        [CreationFlowLocalization.GeneralCtaShowMore] = "Feature.Moments.Action.ShowMore",
        [CreationFlowLocalization.GeneralEmptyStateText] = "Feature.Moments.Description.NothingHereYet",
        [CreationFlowLocalization.GeneralPhotosChipLabel] = "Feature.Moments.Label.Photos",
        [CreationFlowLocalization.GeneralSearchPlaceholder] = "Feature.Moments.Label.Search",
        [CreationFlowLocalization.GeneralVideosChipLabel] = "Feature.Moments.Label.Videos",
        [CreationFlowLocalization.LeaveMomentCreationBody] = "Feature.Moments.Description.LeaveMomentsCreation",
        [CreationFlowLocalization.LeaveMomentCreationTitle] = "Feature.Moments.Title.LeaveMomentCreation",
        [CreationFlowLocalization.MusicNoResults] = "Feature.Moments.Description.NoMusicResults",
        [CreationFlowLocalization.PostRemovedTitle] = "Feature.Moments.Title.MomentRemoved",
        [CreationFlowLocalization.PublishingCtaContinue] = "Feature.Moments.Action.Continue",
        [CreationFlowLocalization.PublishingCtaPrimary] = "Feature.Moments.Action.Post",
        [CreationFlowLocalization.PublishingCtaReturn] = "Feature.Moments.Action.Back",
        [CreationFlowLocalization.PublishingCtaSecondary] = "Feature.Moments.Action.Back",
        [CreationFlowLocalization.PublishingDescription] = "Feature.Moments.Description.PublishMoment",
        [CreationFlowLocalization.StayFriendlyModeration] = "Feature.Moments.Description.StayFriendly",
    }

    return function()
        -- Line: 239
        -- upvalues: useAnalytics_2 (val), useDispatch_2 (val), useLocalization (val), u126 (val), useSelector_2 (val)
        -- upvalues: Constants_2 (val), React_2 (val), MomentsCreationFlowClosed_2 (val), CreateMoment (val), Dash (val)
        -- upvalues: Cryo (val), CreationFlowContextProvider (val), CreationFlowScreen (val)
        local u1 = useAnalytics_2()
        local u3 = useDispatch_2()
        local u6 = useLocalization(u126)
        local v1 = useSelector_2(function(a1) -- Line: 245; upvalues: Constants_2 (upval)
            return a1[Constants_2.RoduxKey].MomentsCreationFlow.IsOpen
        end)
        local v2 = useSelector_2(function(a1) -- Line: 249; upvalues: Constants_2 (upval)
            return a1[Constants_2.RoduxKey].MomentsCreationFlow.Capture
        end)
        local u15 = useSelector_2(function(a1) -- Line: 253; upvalues: Constants_2 (upval)
            return a1[Constants_2.RoduxKey].MomentsCreationFlow.SessionId
        end)
        local v3 = {u3}
        local v4 = React_2.useCallback(
            function() -- Line: 257; upvalues: u3 (val), MomentsCreationFlowClosed_2 (upval)
                u3(MomentsCreationFlowClosed_2())
            end,
            v3
        )
        local v5 = {u6}
        local v6 = React_2.useCallback(
            function(a1) -- Line: 261; upvalues: u6 (val)
                return u6[a1] or nil
            end,
            v5
        )
        local v7 = {u3}
        v3 = React_2.useCallback(
            function(a1, a2, a3) -- Line: 266; upvalues: u3 (val), CreateMoment (upval); types: a1: userdata
                u3(CreateMoment(a1, a2, a3))
            end,
            v7
        )

        if v1 and v2 then
            return React_2.createElement(
                CreationFlowContextProvider,
                {
                    captures = {v2},
                    exitCreationFlow = v4,
                    value = {
                        capturesPagesIsFinished = function() -- Line: 281
                            return true
                        end,
                        createMoment = v3,
                        fetchAdditionalCaptures = Dash.noop,
                        fetchInitialCaptures = Dash.noop,
                        fireEvent = function(a1, a2)
                            -- Line: 287
                            -- upvalues: u1 (val), Cryo (upval), u15 (val)
                            -- types: a1: string
                            local v1 = a2 or {}
                            local v2 = {creationSessionId = u15}

                            u1.fireEvent("XExp" .. a1, Cryo.Dictionary.join(v1, v2))
                        end,
                        getLocalization = v6,
                        getUserConfiguration = Dash.noop,
                        isTextFiltered = function() -- Line: 297
                            return false
                        end,
                        setScreenOrientation = Dash.noop,
                    },
                },
                {
                    Screen = React_2.createElement(
                        CreationFlowScreen,
                        {excludeGallery = true}
                    ),
                }
            )
        end

        return nil
    end
end

local MomentsCommon = require(Parent_2.MomentsCommon)
require(Parent_2.MomentsTypes)

local React = require(Parent_2.React)
local Responsive = require(Parent_2.Responsive)
local RoactUtils = require(Parent_2.RoactUtils)
local Signals = require(Parent_2.Signals)
local CoreGui = game:GetService("CoreGui")
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useStore = RoactUtils.Hooks.RoactRodux.useStore
local usePreferredInput = Responsive.usePreferredInput
local Constants = require(Parent.Constants)
local FFlagCapturesInExpMomentsCreationPortrait = require(Parent.Flags.FFlagCapturesInExpMomentsCreationPortrait)
local FFlagCapturesInExpStickersAndVoice = require(Parent.Flags.FFlagCapturesInExpStickersAndVoice)
local isCompactTouchInPortrait = require(Parent.Utils.isCompactTouchInPortrait)
local MomentsCreationFlowClosed = require(Parent.Actions.MomentsCreationFlowClosed)
local useAnalytics = require(Parent.Analytics.useAnalytics)
local usePortraitOrientationWhileOpen = require(Parent.Hooks.usePortraitOrientationWhileOpen)
local EventNames = MomentsCommon.Analytics.EventNames
local u71 = {
    [EventNames.EditingFlowNextButtonPressed] = true,
    [EventNames.EditingFlowReturnButtonPressed] = true,
}

local function isTextFiltered(a1) -- Line: 45; types: a1: string
    return false
end

local function MomentsCreationScreen(a1)
    -- Line: 49
    -- upvalues: Parent_2 (val), Parent (val), React (val), Signals (val)
    -- upvalues: FFlagCapturesInExpMomentsCreationPortrait (val), useStore (val), usePreferredInput (val)
    -- upvalues: isCompactTouchInPortrait (val), usePortraitOrientationWhileOpen (val), useDispatch (val)
    -- upvalues: useAnalytics (val), useSelector (val), Constants (val), u71 (val), MomentsCreationFlowClosed (val)
    -- upvalues: FFlagCapturesInExpStickersAndVoice (val), isTextFiltered (val), CoreGui (val)
    -- types: a1: table
    local MomentsCreation = require(Parent_2.MomentsCreation)
    local CreateMoment = require(Parent.Thunks.CreateMoment)
    local CreationFlowScreen = MomentsCreation.CreationFlowScreen
    local GetCreationFlowStore = MomentsCreation.Stores.GetCreationFlowStore
    local v1, u17 = React.useState(function() -- Line: 55; upvalues: GetCreationFlowStore (val)
        return GetCreationFlowStore(false).getSelectedCapture(false)
    end)
    local v2 = {GetCreationFlowStore}

    React.useEffect(
        function() -- Line: 58; upvalues: Signals (upval), u17 (val), GetCreationFlowStore (val)
            return Signals.createEffect(function(a1) -- Line: 59; upvalues: u17 (upval), GetCreationFlowStore (upval)
                u17(GetCreationFlowStore(a1).getSelectedCapture(a1))
            end)
        end,
        v2
    )

    local u26 = v1 == a1.expectedCapture

    if FFlagCapturesInExpMomentsCreationPortrait then
        local u29 = useStore()
        local u31 = usePreferredInput()
        local v3 = React.useState(function()
            -- Line: 76
            -- upvalues: isCompactTouchInPortrait (upval), u31 (val), u29 (val)
            return isCompactTouchInPortrait(u31, u29:getState().ScreenSize)
        end)

        usePortraitOrientationWhileOpen(u26 and v3)
    end

    local u41 = useDispatch()
    local fireEvent = useAnalytics().fireEvent
    local u47 = useSelector(function(a1) -- Line: 85; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].MomentsCreationFlow.SessionId
    end)
    local registerAnalyticsListener = MomentsCreation.registerAnalyticsListener
    local v4 = {GetCreationFlowStore, fireEvent, registerAnalyticsListener, u47}

    React.useLayoutEffect(
        function()
            -- Line: 91
            -- upvalues: registerAnalyticsListener (val), u47 (val), u71 (upval), GetCreationFlowStore (val)
            -- upvalues: fireEvent (val)
            return registerAnalyticsListener(function(a1, a2)
                -- Line: 92
                -- upvalues: u47 (upval), u71 (upval), GetCreationFlowStore (upval), fireEvent (upval)
                -- types: a1: string, a2: table?
                local v1 = table.clone(
                    a2 or {}
                )
                v1.creationSessionId = u47

                if u71[a1] then
                    v1.editFlowState = GetCreationFlowStore(false).getStep(false)
                end

                fireEvent("XExp" .. a1, v1)
            end)
        end,
        v4
    )

    v4 = {u41}
    local u67 = React.useCallback(
        function() -- Line: 102; upvalues: u41 (val), MomentsCreationFlowClosed (upval)
            u41(MomentsCreationFlowClosed())
        end,
        v4
    )
    local v5 = {u41, CreateMoment}
    local u76 = React.useCallback(
        function(a1, a2, a3, a4, a5, a6)
            -- Line: 108
            -- upvalues: u41 (val), CreateMoment (val)
            -- types: a1: userdata, a3: string, a4: string?, a5: number?, a6: boolean?
            u41(CreateMoment(a1, a2, a3, a4, nil, a6))
        end,
        v5
    )
    local v6 = {u76, u67}
    v4 = React.useMemo(
        function()
            -- Line: 121
            -- upvalues: u76 (val), FFlagCapturesInExpStickersAndVoice (upval), u67 (val), isTextFiltered (upval)
            -- upvalues: CoreGui (upval)
            return {
                disableDrafts = true,
                publishDebounceSeconds = 0.5,
                createMoment = u76,
                disableExperimentExposure = not FFlagCapturesInExpStickersAndVoice,
                exitCreationFlow = u67,
                isTextFiltered = isTextFiltered,
                toolKinds = if not FFlagCapturesInExpStickersAndVoice then {"trim", "music", "text"} else nil,
                excludeToolKinds = {"reframe"},
                ttsAudioParent = if not FFlagCapturesInExpStickersAndVoice then nil else CoreGui,
            }
        end,
        v6
    )
    local v7 = {u26, u41, MomentsCreation}

    React.useEffect(
        function()
            -- Line: 143
            -- upvalues: u26 (val), FFlagCapturesInExpStickersAndVoice (upval), MomentsCreation (val), u41 (val)
            -- upvalues: MomentsCreationFlowClosed (upval)
            if not u26 then
                if FFlagCapturesInExpStickersAndVoice then
                    MomentsCreation.resetCreationFlow(MomentsCreation.Enums.CreationFlowState.Preview)
                end

                u41(MomentsCreationFlowClosed())
            end
        end,
        v7
    )

    if not u26 then
        return nil
    end

    return React.createElement(
        CreationFlowScreen,
        {excludeGallery = true, host = v4}
    )
end

return function() -- Line: 162; upvalues: useSelector (val), Constants (val), React (val), MomentsCreationScreen (val)
    local v1 = useSelector(function(a1) -- Line: 163; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].MomentsCreationFlow.IsOpen
    end)
    local v2 = useSelector(function(a1) -- Line: 166; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].MomentsCreationFlow.Capture
    end)

    if v1 and v2 ~= nil then
        return React.createElement(
            MomentsCreationScreen,
            {expectedCapture = v2}
        )
    end

    return nil
end