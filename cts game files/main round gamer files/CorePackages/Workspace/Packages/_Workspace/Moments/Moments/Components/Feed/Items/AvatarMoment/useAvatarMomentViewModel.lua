-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.AvatarMoment.useAvatarMomentViewModel
-- Decompile time: 28.10 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local MomentsCommon = require(Parent.MomentsCommon)

require(script.Parent.AvatarMomentView)

local decodeInlineMomentScene = require(script.Parent.decodeInlineMomentScene)
local FeedContext = require(Moments.Components.Feed.FeedContext)

require(Moments.Components.Feed.FeedTypes)
require(Moments.Components.Feed.Items.Moment.MomentContext)

local MomentsHostContext = require(Moments.MomentsHostContext)
local observeGuiOnScreen = require(script.Parent.observeGuiOnScreen)
local VerticalPager = require(Moments.Components.VerticalPager)
local getAvatarSceneStage = require(script.Parent.getAvatarSceneStage)
local FFlagProfileRenderAvatarMoments = SharedFlags.FFlagProfileRenderAvatarMoments
local FFlagMomentsAvatarSceneStage = require(Moments.Flags.FFlagMomentsAvatarSceneStage)
local FFlagMomentsAvatarUnthrottleFramerate = require(Moments.Flags.FFlagMomentsAvatarUnthrottleFramerate)
local useAvatarMomentFramerateHold = require(script.Parent.useAvatarMomentFramerateHold)
local u93 = CFrame.new(0, 2000, 0)

local function disposeMomentScene(a1) -- Line: 50
    pcall(function() -- Line: 51; upvalues: a1 (val)
        a1.root.Parent = nil
    end)

    pcall(a1.dispose)
end

local function saveCamera(a1) -- Line: 57; types: a1: userdata
    return {
        instance = a1,
        cframe = a1.CFrame,
        focus = a1.Focus,
        fieldOfView = a1.FieldOfView,
        fieldOfViewMode = a1.FieldOfViewMode,
        cameraType = a1.CameraType,
    }
end

local function restoreCamera(a1) -- Line: 68; upvalues: Workspace (val); types: a1: table?
    if a1 ~= nil
        and a1.instance.Parent ~= nil
        and Workspace.CurrentCamera == a1.instance then
        a1.instance.CFrame = a1.cframe
        a1.instance.Focus = a1.focus
        a1.instance.FieldOfView = a1.fieldOfView
        a1.instance.FieldOfViewMode = a1.fieldOfViewMode
        a1.instance.CameraType = a1.cameraType
    end
end

return function(a1)
    -- Line: 79
    -- upvalues: FeedContext (val), SignalsReact (val), React (val), MomentsCommon (val), Signals (val)
    -- upvalues: FFlagMomentsAvatarUnthrottleFramerate (val), useAvatarMomentFramerateHold (val)
    -- upvalues: FFlagProfileRenderAvatarMoments (val), FFlagMomentsAvatarSceneStage (val), MomentsHostContext (val)
    -- upvalues: Workspace (val), u93 (val), RunService (val), decodeInlineMomentScene (val), Parent (val)
    -- upvalues: observeGuiOnScreen (val), getAvatarSceneStage (val), VerticalPager (val)
    -- types: a1: table
    local u120
    local u3 = FeedContext.useFeed()
    local getCurrentIndex = u3.getCurrentIndex

    assert(getCurrentIndex ~= nil, "Avatar Moments require the flag-gated feed index")

    local v1 = SignalsReact.useSignalState(getCurrentIndex)
    local u19 = React.useRef(0)
    local moment = a1.item.moment
    local u27 = MomentsCommon.Media.useMomentMediaController(moment.momentId)
    local v2 = {u27}
    local u37 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 87; upvalues: Signals (upval), u27 (val)
                return Signals.createComputed(function(a1) -- Line: 88; upvalues: u27 (upval)
                    local isPlaying = false

                    if u27 ~= nil then
                        isPlaying = u27.getState(a1).isPlaying
                    end

                    return isPlaying
                end)
            end,
            v2
        ))
    )
    local u41 = React.useRef(nil)
    local u45 = React.useRef(false)
    local u50 = if not FFlagMomentsAvatarUnthrottleFramerate then nil else useAvatarMomentFramerateHold(u45)
    local v3 = {u50}
    local u59 = React.useCallback(
        function(a1) -- Line: 99; upvalues: u41 (val), u45 (val), u50 (val); types: a1: boolean
            local current = u41.current

            if current ~= nil and u45.current ~= a1 then
                u45.current = a1

                if not a1 then
                    current.playhead.pause()
                else
                    current.playhead.play()
                end

                if u50 ~= nil then
                    u50.refresh()
                end
            end
        end,
        v3
    )
    local isPlaybackActive = u3.isPlaybackActive and v1 == a1.index
    local feedItemId = moment.recommendationMetadata.feedItemId
    local u74 = if FFlagProfileRenderAvatarMoments then
        React.useRef(nil)
    else
        if not FFlagMomentsAvatarSceneStage then nil else React.useRef(nil)
    local u84 = if not FFlagMomentsAvatarSceneStage then nil else React.useRef(nil)
    local u90 = if not FFlagMomentsAvatarSceneStage then nil else React.useRef(nil)
    local v4 = if not FFlagProfileRenderAvatarMoments then nil else MomentsHostContext.useMomentsHost()
    local v5 = true

    if v4 ~= nil then
        v5 = v4.isTopShell ~= false
    end

    if not FFlagProfileRenderAvatarMoments then
        u120 = isPlaybackActive
    else
        u120 = v5

        if u120 then
            u120 = v1 == a1.index
        end
    end

    local useEffect = React.useEffect
    local v6 = {
        u120,
        u27,
        a1.item.rbxmData,
        a1.item.outfit.source,
        moment.momentId,
        feedItemId,
        u3.recommendationSource,
        u59,
        u50,
    }

    useEffect(
        function()
            -- Line: 132
            -- upvalues: FFlagMomentsAvatarSceneStage (upval), u120 (val), u27 (val), u19 (val), Workspace (upval)
            -- upvalues: u93 (upval), RunService (upval), u50 (val), a1 (val), decodeInlineMomentScene (upval)
            -- upvalues: Parent (upval), MomentsCommon (upval), u3 (val), moment (val), feedItemId (val), u74 (val)
            -- upvalues: FFlagProfileRenderAvatarMoments (upval), u41 (val), u45 (val), observeGuiOnScreen (upval)
            -- upvalues: u59 (val)
            if FFlagMomentsAvatarSceneStage then
                return
            end

            if u120 and u27 ~= nil then
                local setExternalBaseReadiness = u27.setExternalBaseReadiness
                assert(setExternalBaseReadiness ~= nil, "Avatar Moments require external-base readiness")
                setExternalBaseReadiness("Loading")

                local v1 = u19
                v1.current = v1.current + 1
                local current = u19.current
                local u20 = nil
                local u21 = nil
                local u22 = nil
                local u23 = nil
                local u24 = nil

                local function showScene()
                    -- Line: 151
                    -- upvalues: u20 (ref), u23 (ref), Workspace (upval), u24 (ref), u22 (ref), u93 (upval)
                    -- upvalues: RunService (upval), u50 (upval)
                    local u0 = u20

                    if u0 ~= nil and u23 == nil then
                        local CurrentCamera = Workspace.CurrentCamera

                        if CurrentCamera == nil then
                            local Camera = Instance.new("Camera")
                            Camera.Name = "AvatarMomentCamera"
                            Camera.Parent = Workspace
                            Workspace.CurrentCamera = Camera
                            u24 = Camera
                            CurrentCamera = Camera
                        end

                        local u12 = CurrentCamera
                        u22 = {
                            instance = u12,
                            cframe = u12.CFrame,
                            focus = u12.Focus,
                            fieldOfView = u12.FieldOfView,
                            fieldOfViewMode = u12.FieldOfViewMode,
                            cameraType = u12.CameraType,
                        }
                        u0.root.Parent = Workspace

                        u0.root:PivotTo(u93)

                        if Workspace.CurrentCamera == u12 then
                            u12.CameraType = Enum.CameraType.Scriptable
                            u12.FieldOfViewMode = u0.camera.FieldOfViewMode
                            u12.FieldOfView = u0.camera.FieldOfView
                            u12.CFrame = u93 * u0.camera.CFrame
                            u12.Focus = u93 * u0.camera.Focus
                        end

                        u23 = RunService.RenderStepped:Connect(function()
                            -- Line: 170
                            -- upvalues: Workspace (upval), u12 (val), u0 (val), u93 (upval)
                            if Workspace.CurrentCamera ~= u12 then
                                return
                            end

                            u12.CameraType = Enum.CameraType.Scriptable
                            u12.FieldOfViewMode = u0.camera.FieldOfViewMode
                            u12.FieldOfView = u0.camera.FieldOfView
                            u12.CFrame = u93 * u0.camera.CFrame
                            u12.Focus = u93 * u0.camera.Focus
                        end)

                        if u50 ~= nil then
                            u50.setShown(true)
                        end
                    end
                end

                local function hideScene()
                    -- Line: 188
                    -- upvalues: u20 (ref), u23 (ref), u50 (upval), u22 (ref), Workspace (upval), u24 (ref)
                    local v1 = u20

                    if v1 ~= nil and u23 ~= nil then
                        u23:Disconnect()

                        u23 = nil

                        if u50 ~= nil then
                            u50.setShown(false)
                        end

                        v1.root.Parent = nil
                        local v2 = u22

                        if v2 ~= nil
                            and v2.instance.Parent ~= nil
                            and Workspace.CurrentCamera == v2.instance then
                            v2.instance.CFrame = v2.cframe
                            v2.instance.Focus = v2.focus
                            v2.instance.FieldOfView = v2.fieldOfView
                            v2.instance.FieldOfViewMode = v2.fieldOfViewMode
                            v2.instance.CameraType = v2.cameraType
                        end

                        u22 = nil

                        if u24 ~= nil then
                            if Workspace.CurrentCamera == u24 then
                                Workspace.CurrentCamera = nil
                            end

                            u24:Destroy()

                            u24 = nil
                        end
                    end
                end

                task.spawn(function()
                    -- Line: 210
                    -- upvalues: a1 (upval), decodeInlineMomentScene (upval), Parent (upval), current (val), u19 (upval)
                    -- upvalues: MomentsCommon (upval), u3 (upval), moment (upval), feedItemId (upval)
                    -- upvalues: setExternalBaseReadiness (val), u74 (upval), FFlagProfileRenderAvatarMoments (upval)
                    -- upvalues: u20 (ref), u41 (upval), u45 (upval), u21 (ref), observeGuiOnScreen (upval)
                    -- upvalues: showScene (val), hideScene (val), u59 (upval), u27 (upval)
                    local u0 = "validate-outfit"
                    local success, err = pcall(function()
                        -- Line: 212
                        -- upvalues: a1 (upval), u0 (ref), decodeInlineMomentScene (upval), Parent (upval)
                        local source = a1.item.outfit.source

                        if source.type ~= "outfit" then
                            error("Inline Avatar Moment requires an outfit annotation")
                        end

                        u0 = "decode-inline-scene"
                        local v1 = decodeInlineMomentScene(a1.item.rbxmData, source.id)
                        u0 = "create-moment-scene"

                        return (require(Parent.MomentScenes)).createMomentScene({type = v1.type, args = v1.args})
                    end)

                    if current ~= u19.current then
                        if success and err ~= nil then
                            pcall(function() -- Line: 51; upvalues: err (val)
                                err.root.Parent = nil
                            end)

                            pcall(err.dispose)
                        end

                        return
                    end

                    if success and err ~= nil then
                        local current_2 = if u74 == nil then nil else u74.current

                        if FFlagProfileRenderAvatarMoments and current_2 == nil then
                            MomentsCommon.Analytics.fireAnalyticsEvent(
                                MomentsCommon.Analytics.EventNames.AvatarMomentLoadFailed,
                                {
                                    stage = "attach-page",
                                    recommendationSource = u3.recommendationSource or "unknown",
                                    momentId = moment.momentId,
                                    feedItemId = feedItemId or "unknown",
                                }
                            )

                            setExternalBaseReadiness("Failed", "Avatar scene attach-page failed: page ref was not attached")

                            pcall(function() -- Line: 51; upvalues: err (val)
                                err.root.Parent = nil
                            end)

                            pcall(err.dispose)

                            return
                        end

                        u20 = err
                        u41.current = err
                        u45.current = false

                        if not FFlagProfileRenderAvatarMoments then
                            showScene()
                        else
                            u21 = observeGuiOnScreen(
                                current_2,
                                function(a1)
                                    -- Line: 267
                                    -- upvalues: showScene (upval), hideScene (upval)
                                    -- types: a1: boolean
                                    if a1 then
                                        showScene()
                                        return
                                    end

                                    hideScene()
                                end
                            )
                        end

                        setExternalBaseReadiness("Ready")
                        u59(u27.getState(false).isPlaying)

                        return
                    end

                    MomentsCommon.Analytics.fireAnalyticsEvent(
                        MomentsCommon.Analytics.EventNames.AvatarMomentLoadFailed,
                        {
                            stage = u0,
                            recommendationSource = u3.recommendationSource or "unknown",
                            momentId = moment.momentId,
                            feedItemId = feedItemId or "unknown",
                        }
                    )

                    local v1 = tostring(err)
                    setExternalBaseReadiness("Failed", (("Avatar scene %* failed: %*"):format(u0, v1)))
                end)

                return function()
                    -- Line: 281
                    -- upvalues: u19 (upval), u21 (ref), hideScene (val), u20 (ref), setExternalBaseReadiness (val)
                    -- upvalues: u41 (upval), u45 (upval)
                    local v1 = u19
                    v1.current = v1.current + 1

                    if u21 ~= nil then
                        u21()

                        u21 = nil
                    end

                    hideScene()

                    local u9 = u20
                    u20 = nil

                    if u9 ~= nil then
                        setExternalBaseReadiness("Loading")

                        if u41.current == u9 then
                            u41.current = nil
                            u45.current = false
                        end

                        pcall(function() -- Line: 51; upvalues: u9 (val)
                            u9.root.Parent = nil
                        end)

                        pcall(u9.dispose)
                    end
                end
            end
        end,
        v6
    )

    if FFlagMomentsAvatarSceneStage then
        React.useEffect(
            function() -- Line: 321; upvalues: u74 (val), getAvatarSceneStage (upval)
                local current

                if (if u74 == nil then nil else u74.current) == nil then
                    return nil
                end

                return getAvatarSceneStage().trackPage(current)
            end,
            {}
        )

        local u251 = SignalsReact.useSignalState((VerticalPager.usePagerItem()).getIsVisible)
        local u255 = React.useRef({readiness = "Loading"})
        local u259 = React.useRef(u27)
        u259.current = u27
        local u273 = React.useRef(u37)
        u273.current = u37
        local u278 = React.useCallback(
            function(a1, a2) -- Line: 346; upvalues: u255 (val), u259 (val); types: a1: string, a2: string?
                u255.current = {readiness = a1, failureReason = a2}
                local current = u259.current

                if current ~= nil then
                    local setExternalBaseReadiness = current.setExternalBaseReadiness
                    assert(setExternalBaseReadiness ~= nil, "Avatar Moments require external-base readiness")
                    setExternalBaseReadiness(a1, a2)
                end
            end,
            {}
        )
        local v7 = {u27, u278}

        React.useEffect(
            function() -- Line: 357; upvalues: u27 (val), u255 (val), u278 (val)
                if u27 ~= nil then
                    local current = u255.current
                    u278(current.readiness, current.failureReason)
                end
            end,
            v7
        )

        local useEffect_4 = React.useEffect
        v7 = {
            u251,
            a1.item.rbxmData,
            a1.item.outfit.source,
            moment.momentId,
            feedItemId,
            u3.recommendationSource,
            u278,
            u59,
            u50,
        }

        useEffect_4(
            function()
                -- Line: 366
                -- upvalues: u251 (val), u278 (val), u19 (val), a1 (val), decodeInlineMomentScene (upval)
                -- upvalues: Parent (upval), MomentsCommon (upval), u3 (val), moment (val), feedItemId (val), u74 (val)
                -- upvalues: u84 (val), u90 (val), u41 (val), u45 (val), getAvatarSceneStage (upval), u50 (val)
                -- upvalues: u59 (val), u273 (val)
                if not u251 then
                    return
                end

                u278("Loading")

                local v1 = u19
                v1.current = v1.current + 1
                local current = u19.current
                local u9 = nil
                local u10 = nil

                task.spawn(function()
                    -- Line: 377
                    -- upvalues: a1 (upval), decodeInlineMomentScene (upval), Parent (upval), current (val), u19 (upval)
                    -- upvalues: MomentsCommon (upval), u3 (upval), moment (upval), feedItemId (upval), u278 (upval)
                    -- upvalues: u74 (upval), u84 (upval), u90 (upval), u9 (ref), u41 (upval), u45 (upval), u10 (ref)
                    -- upvalues: getAvatarSceneStage (upval), u50 (upval), u59 (upval), u273 (upval)
                    local u0 = "validate-outfit"
                    local success, err = pcall(function()
                        -- Line: 379
                        -- upvalues: a1 (upval), u0 (ref), decodeInlineMomentScene (upval), Parent (upval)
                        local source = a1.item.outfit.source

                        if source.type ~= "outfit" then
                            error("Inline Avatar Moment requires an outfit annotation")
                        end

                        u0 = "decode-inline-scene"
                        local v1 = decodeInlineMomentScene(a1.item.rbxmData, source.id)
                        u0 = "create-moment-scene"

                        return (require(Parent.MomentScenes)).createMomentScene({type = v1.type, args = v1.args})
                    end)

                    if current ~= u19.current then
                        if success and err ~= nil then
                            pcall(function() -- Line: 51; upvalues: err (val)
                                err.root.Parent = nil
                            end)

                            pcall(err.dispose)
                        end

                        return
                    end

                    if success and err ~= nil then
                        local current_2 = if u74 == nil then nil else u74.current
                        local current_3 = if u84 == nil then nil else u84.current
                        local current_4 = if u90 == nil then nil else u90.current

                        if current_2 ~= nil and current_3 ~= nil and current_4 ~= nil then
                            u9 = err
                            u41.current = err
                            u45.current = false
                            u10 = (getAvatarSceneStage()).register({
                                scene = err,
                                page = current_2,
                                viewportFrame = current_3,
                                worldModel = current_4,
                            })

                            if u50 ~= nil then
                                u50.trackPage(current_2)
                            end

                            u278("Ready")
                            u59(u273.current)

                            return
                        end

                        MomentsCommon.Analytics.fireAnalyticsEvent(
                            MomentsCommon.Analytics.EventNames.AvatarMomentLoadFailed,
                            {
                                stage = "attach-page",
                                recommendationSource = u3.recommendationSource or "unknown",
                                momentId = moment.momentId,
                                feedItemId = feedItemId or "unknown",
                            }
                        )

                        u278("Failed", "Avatar scene attach-page failed: page refs were not attached")

                        pcall(function() -- Line: 51; upvalues: err (val)
                            err.root.Parent = nil
                        end)

                        pcall(err.dispose)

                        return
                    end

                    MomentsCommon.Analytics.fireAnalyticsEvent(
                        MomentsCommon.Analytics.EventNames.AvatarMomentLoadFailed,
                        {
                            stage = u0,
                            recommendationSource = u3.recommendationSource or "unknown",
                            momentId = moment.momentId,
                            feedItemId = feedItemId or "unknown",
                        }
                    )

                    local v1 = u278
                    local v2 = tostring(err)

                    v1("Failed", (("Avatar scene %* failed: %*"):format(u0, v2)))
                end)

                return function()
                    -- Line: 448
                    -- upvalues: u19 (upval), u50 (upval), u10 (ref), u9 (ref), u278 (upval), u41 (upval), u45 (upval)
                    local v1 = u19
                    v1.current = v1.current + 1

                    if u50 ~= nil then
                        u50.untrackPage()
                    end

                    if u10 ~= nil then
                        u10()

                        u10 = nil
                    end

                    local u11 = u9
                    u9 = nil

                    if u11 ~= nil then
                        u278("Loading")

                        if u41.current == u11 then
                            u41.current = nil
                            u45.current = false
                        end

                        pcall(function() -- Line: 51; upvalues: u11 (val)
                            u11.root.Parent = nil
                        end)

                        pcall(u11.dispose)
                    end
                end
            end,
            v7
        )
    end

    v6 = {u37, u59}
    React.useEffect(
        function() -- Line: 483; upvalues: u59 (val), u37 (val)
            u59(u37)
        end,
        v6
    )

    local recommendationMetadata = moment.recommendationMetadata
    local useMemo_2 = React.useMemo
    local v8 = {
        moment,
        a1.item.outfit,
        recommendationMetadata.feedItemId,
        recommendationMetadata.tracingId,
    }

    return {
        data = useMemo_2(
            function() -- Line: 489; upvalues: moment (val), recommendationMetadata (val), a1 (val)
                return {
                    kind = "avatar",
                    contentType = "Avatar",
                    momentId = moment.momentId,
                    creatorId = moment.creatorId,
                    description = moment.metadata.description,
                    isModerated = moment.isModerated == true,
                    feedItemId = recommendationMetadata.feedItemId,
                    feedSessionId = recommendationMetadata.tracingId,
                    outfit = a1.item.outfit,
                }
            end,
            v8
        ),
        moment = moment,
        pageRef = u74,
        viewportFrameRef = u84,
        worldModelRef = u90,
    }
end