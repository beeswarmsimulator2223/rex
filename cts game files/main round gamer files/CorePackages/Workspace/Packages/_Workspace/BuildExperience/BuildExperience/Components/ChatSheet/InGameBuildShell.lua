-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ChatSheet.InGameBuildShell
-- Decompile time: 40.88 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CoreGuiCommon = require(Parent.CoreGuiCommon)
local Display = require(Parent.Display)
local Foundation = require(Parent.Foundation)
local Motion = require(Parent.Motion)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local BuildPillMenuPageHost = require(BuildExperience.Components.BuildPillMenu.BuildPillMenuPageHost)
local InGameBuildShellComposer = require(script.Parent.InGameBuildShellComposer)

require(BuildExperience.PromptQueue.PromptQueueUiTypes)

local PublishSheetController = require(BuildExperience.Components.PublishSheet.PublishSheetController)
local getCurrentExperienceProject = require(BuildExperience.utils.getCurrentExperienceProject)
local useHardwareInsets = require(script.Parent.useHardwareInsets)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceComposerDictation = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local FFlagBuildPublishSheetReturnOnBack = require(BuildExperience.Flags.FFlagBuildPublishSheetReturnOnBack)
local FFlagBuildExperienceLibraryAppTheme = require(Parent.SharedFlags).FFlagBuildExperienceLibraryAppTheme
local FFlagBuildExperienceInExperienceEntryTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceInExperienceEntryTelemetry)
local getInExperienceEventIds = require(BuildExperience.Telemetry.getInExperienceEventIds)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperienceInGameShellComposer = require(Parent.SharedFlags).FFlagBuildExperienceInGameShellComposer
local useGamePermissions = require(BuildExperience.useGamePermissions)
local Image = Foundation.Image
local IconButton = Foundation.IconButton
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useOverlay = Foundation.Hooks.useOverlay
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens

local function noop() -- Line: 101
end

local function createToolbarButtons(a1, a2, a3, a4)
    -- Line: 103
    -- upvalues: FFlagBuildCheckGamePermissions (val), React (val), IconButton (val), IconName (val), noop (val)
    -- upvalues: InputSize (val), ButtonVariant (val), FFlagBuildExperienceInExperienceEntryTelemetry (val)
    -- upvalues: sendBuildExperienceEvent (val), getInExperienceEventIds (val)
    -- types: a1: table, a2: function, a3: string
    local v1, v2
    local v3 = FFlagBuildCheckGamePermissions and not a4.canEditOnBuild

    if a1.isSelecting then
        v1 = {}
        local createElement = React.createElement
        v2 = {LayoutOrder = 1, icon = IconName.X}
        local onSelectionCancelled = a1.onSelectionCancelled or noop
        v2.onActivated = onSelectionCancelled
        v2.size = InputSize.Medium
        v2.testId = ("%*-cancel-selection"):format(a3)
        v2.variant = ButtonVariant.Utility
        v1.Cancel = createElement(IconButton, v2)
        v1.Confirm = if a1.onSelectionConfirmed == nil then
            nil
        else
            React.createElement(
                IconButton,
                {
                    LayoutOrder = 2,
                    icon = IconName.CheckLarge,
                    isDisabled = v3,
                    onActivated = a1.onSelectionConfirmed,
                    size = InputSize.Medium,
                    testId = ("%*-confirm-selection"):format(a3),
                    variant = ButtonVariant.Utility,
                }
            )

        return v1
    end

    v1 = {
        Chat = React.createElement(
            IconButton,
            {
                LayoutOrder = 1,
                icon = IconName.Nebula,
                onActivated = if not FFlagBuildExperienceInExperienceEntryTelemetry then
                    a1.onActivated
                else
                    function()
                        -- Line: 139
                        -- upvalues: sendBuildExperienceEvent (upval), getInExperienceEventIds (upval), a1 (val)
                        sendBuildExperienceEvent(
                            "CHAT_OPEN",
                            getInExperienceEventIds(),
                            {context = "in_game_toolbar", isInExperience = "true"}
                        )

                        a1.onActivated()
                    end,
                size = InputSize.Medium,
                testId = ("%*-chat"):format(a3),
                variant = ButtonVariant.Utility,
            }
        ),
    }
    local createElement_4 = React.createElement
    v2 = {LayoutOrder = 2, icon = IconName.CursorStars, isDisabled = v3}
    local onSelectionActivated = a1.onSelectionActivated or noop
    v2.onActivated = onSelectionActivated
    v2.size = InputSize.Medium
    v2.testId = ("%*-select"):format(a3)
    v2.variant = ButtonVariant.Utility
    v1.Select = createElement_4(IconButton, v2)
    local createElement_5 = React.createElement
    v2 = {LayoutOrder = 3, icon = IconName.FrameCameraCenter, isDisabled = v3}
    local onCaptureActivated = a1.onCaptureActivated or noop
    v2.onActivated = onCaptureActivated
    v2.size = InputSize.Medium
    v2.testId = ("%*-capture"):format(a3)
    v2.variant = ButtonVariant.Utility
    v1.Capture = createElement_5(IconButton, v2)
    v1.Publish = React.createElement(
        IconButton,
        {
            LayoutOrder = 4,
            icon = IconName.ArrowUpRightFromSquare,
            isDisabled = FFlagBuildCheckGamePermissions and not a4.canPublish,
            onActivated = a2,
            size = InputSize.Medium,
            testId = ("%*-publish"):format(a3),
            variant = ButtonVariant.Utility,
        }
    )

    if a1.isLibraryMode then
        v1.Select = nil
        v1.Capture = nil
    end

    return v1
end

return function(a1)
    -- Line: 186
    -- upvalues: React (val), FFlagBuildCheckGamePermissions (val), useGamePermissions (val)
    -- upvalues: getCurrentExperienceProject (val), FFlagBuildExperienceInExperienceEntryTelemetry (val)
    -- upvalues: sendBuildExperienceEvent (val), getInExperienceEventIds (val), useTokens (val), usePreferences (val)
    -- upvalues: useOverlay (val), useHardwareInsets (val), Display (val), CoreGuiCommon (val), SignalsReact (val)
    -- upvalues: Motion (val), FFlagBuildExperienceLibraryAppTheme (val), Foundation (val)
    -- upvalues: FFlagBuildExperienceInGameShellComposer (val), View (val), noop (val), StateLayerAffordance (val)
    -- upvalues: createToolbarButtons (val), Image (val), InGameBuildShellComposer (val)
    -- upvalues: FFlagBuildExperienceComposerDictation (val), PublishSheetController (val)
    -- upvalues: FFlagBuildPublishSheetReturnOnBack (val), BuildPillMenuPageHost (val)
    -- types: a1: table
    local composer, v1, v2
    local v3, u5 = React.useState(false)
    local v4, u10 = React.useState(nil)
    local v5, u15 = React.useState(nil)
    local v6 = if not FFlagBuildCheckGamePermissions then
        nil
    else
        useGamePermissions({universeId = getCurrentExperienceProject().universeId})
    local v7 = React.useCallback(
        function()
            -- Line: 194
            -- upvalues: getCurrentExperienceProject (upval), FFlagBuildExperienceInExperienceEntryTelemetry (upval)
            -- upvalues: sendBuildExperienceEvent (upval), getInExperienceEventIds (upval), u15 (val), u5 (val)
            local v1 = getCurrentExperienceProject()

            if v1.universeId == nil then
                return
            end

            if FFlagBuildExperienceInExperienceEntryTelemetry then
                sendBuildExperienceEvent(
                    "PUBLISH_CLICK",
                    getInExperienceEventIds(),
                    {context = "in_game_toolbar", isInExperience = "true"}
                )
            end

            u15({isNewGameTarget = false, universeId = v1.universeId, placeId = v1.placeId})
            u5(true)
        end,
        {}
    )
    local v8 = React.useCallback(
        function() -- Line: 213; upvalues: u5 (val)
            u5(false)
        end,
        {}
    )
    local v9 = React.useCallback(
        function() -- Line: 216; upvalues: u10 (val)
            u10(nil)
        end,
        {}
    )
    local v10 = React.useCallback(
        function(a1, a2) -- Line: 219; upvalues: u10 (val); types: a1: string, a2: table
            u10({
                type = "screen",
                screen = a1,
                target = {
                    universeId = a2.universeId,
                    placeId = a2.placeId,
                    sessionId = a2.sessionId,
                    isNewGameTarget = a2.isNewGameTarget or false,
                },
            })
        end,
        {}
    )
    local u48 = useTokens()
    local reducedMotion = usePreferences().reducedMotion
    local v11 = useOverlay()
    local v12 = useHardwareInsets(v11)
    local v13 = Display.GetDisplayStore(false)
    local u65 = CoreGuiCommon.Stores.GetKeepOutAreasStore(false)
    local v14 = SignalsReact.useSignalState(v13.getGuiInset)
    local v15, v16 = React.useState(nil)
    local v17 = SignalsReact.useSignalState(v13.getViewportSize)
    local v18 = SignalsReact.useSignalState(v13.getDisplaySize)
    local u86 = v17.Y < v17.X
    local u91 = false

    if v18 ~= nil then
        u91 = v18 ~= Enum.DisplaySize.Small
    end

    local u99 = u91

    if not u99 then
        u99 = a1.isVisible ~= false
    end

    local v19, u104 = React.useState(nil)
    local v20 = React.useCallback(
        function(a1) -- Line: 245; upvalues: u104 (val); types: a1: userdata?
            u104(a1)
        end,
        {}
    )
    local Size_1200 = u48.Size.Size_1200
    local v21 = {reducedMotion, u48}
    local u124 = React.useMemo(
        function() -- Line: 249; upvalues: Motion (upval), reducedMotion (val), u48 (val)
            return {
                visible = Motion.createState(
                    {progress = 1},
                    {
                        default = Motion.transition({
                            duration = if not reducedMotion then u48.Time.Time_300 else 0,
                            easingStyle = u48.Ease.StandardOut,
                        }),
                    }
                ),
                hidden = Motion.createState(
                    {progress = 0},
                    {
                        default = Motion.transition({
                            duration = if not reducedMotion then u48.Time.Time_100 else 0,
                            easingStyle = u48.Ease.StandardIn,
                        }),
                    }
                ),
            }
        end,
        v21
    )
    local v22, u133 = Motion.useMotion(if not u99 then u124.hidden else u124.visible)
    local u138, u139 = React.useState(u99)
    local useEffect = React.useEffect
    local v23 = {u133, u124, u99, a1.onInsetsChanged}

    useEffect(
        function() -- Line: 273; upvalues: u99 (val), u133 (val), u124 (val), a1 (val), u139 (val)
            local u0 = false

            if u99 then
                u139(true)
                u133(u124.visible)
            else
                u133(
                    u124.hidden,
                    {
                        onAnimationComplete = function(a1_2) -- Line: 277; upvalues: u0 (ref), a1 (upval), u139 (upval)
                            if not u0 and a1_2 == true then
                                if a1.onInsetsChanged ~= nil then
                                    a1.onInsetsChanged(0, 0, 0)
                                end

                                u139(false)
                            end
                        end,
                    }
                )
            end

            return function() -- Line: 290; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v23
    )

    local u155, u156 = React.useState(0)
    local u160, u161 = React.useState(0)
    local v24 = React.useCallback(
        function(a1) -- Line: 297; upvalues: u156 (val); types: a1: userdata
            u156(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v25 = {u65}
    local v26 = React.useCallback(
        function(a1) -- Line: 300; upvalues: u161 (val), u65 (val); types: a1: userdata
            u161(a1.AbsoluteSize.X)
            u65.setKeepOutArea("build-shell-right-inset", a1.AbsolutePosition, a1.AbsoluteSize)
        end,
        v25
    )
    local useCallback_8 = React.useCallback
    local v27 = {u86, a1.onInsetsChanged, u91}
    local v28 = useCallback_8(
        function(a1_2) -- Line: 308; upvalues: a1 (val), u86 (val), u91 (val); types: a1_2: userdata
            if a1.onInsetsChanged ~= nil then
                a1.onInsetsChanged(0, if not u86 then 0 else if u91 then 0 else a1_2.AbsoluteSize.X, if u86 then 0 else if u91 then 0 else a1_2.AbsoluteSize.Y)
            end
        end,
        v27
    )
    local useEffect_2 = React.useEffect
    local v29 = {a1.onInsetsChanged, u91}

    useEffect_2(
        function() -- Line: 317; upvalues: u91 (val), a1 (val)
            if u91 and a1.onInsetsChanged ~= nil then
                a1.onInsetsChanged(0, 0, 0)
            end
        end,
        v29
    )

    v29 = {u86, u138, u65, u91}
    React.useEffect(
        function() -- Line: 322; upvalues: u138 (val), u86 (val), u91 (val), u65 (val)
            if not u138 or not u86 or u91 then
                u65.removeKeepOutArea("build-shell-right-inset")
            end
        end,
        v29
    )

    v29 = {u65}
    React.useEffect(
        function() -- Line: 327; upvalues: u65 (val)
            return function() -- Line: 328; upvalues: u65 (upval)
                u65.removeKeepOutArea("build-shell-right-inset")
            end
        end,
        v29
    )

    local progress = v22.progress
    v27 = progress:map(function(a1) -- Line: 333; upvalues: u160 (val); types: a1: number
        return UDim2.new(1, u160 * (1 - a1), 0, 0)
    end)
    v29 = progress:map(function(a1) -- Line: 336; upvalues: u160 (val); types: a1: number
        return UDim2.new(1, -u160 * a1 + 1, 0, 0)
    end)
    local v30 = progress:map(function(a1) -- Line: 339; upvalues: u155 (val); types: a1: number
        return UDim2.new(0, 0, 1, u155 * (1 - a1))
    end)
    local v31 = progress:map(function(a1) -- Line: 342; upvalues: u155 (val); types: a1: number
        return UDim2.new(0, -1, 1, -u155 * a1 + 1)
    end)
    local v32 = progress:map(function(a1)
        -- Line: 345
        -- upvalues: u86 (val), u160 (val), u155 (val)
        -- types: a1: number
        return UDim2.new(1, -(if not u86 then 0 else u160) * a1 + 1, 1, -(if not u86 then u155 else 0) * a1 + 1)
    end)
    local v33 = progress:map(function(a1)
        -- Line: 350
        -- upvalues: u91 (val), u86 (val), u160 (val), u155 (val)
        -- types: a1: number
        if u91 then
            return UDim2.fromOffset(0, 0)
        end

        return UDim2.fromOffset((if not u86 then 0 else u160) * a1, (if not u86 then u155 else 0) * a1)
    end)
    local u241 = FFlagBuildExperienceLibraryAppTheme

    if u241 then
        u241 = a1.keepToolbarDark == true
    end

    if not FFlagBuildExperienceLibraryAppTheme then
        v1 = nil
    else
        v2 = {u241}
        v1 = React.useMemo(
            function() -- Line: 361; upvalues: u241 (val), Foundation (upval)
                if u241 then
                    return (Foundation.Utility.getTokens(Foundation.Enums.ColorMode.Dark))
                end

                return nil
            end,
            v2
        )
    end

    local Surface_100 = if v1 == nil then
        u48.Color.Surface.Surface_100
    else
        v1.Color.Surface.Surface_100
    v2 = progress:map(function(a1) -- Line: 368; upvalues: Surface_100 (val); types: a1: number
        return {
            Color3 = Surface_100.Color3,
            Transparency = 1 - (1 - Surface_100.Transparency) * a1,
        }
    end)
    local v34 = (if not FFlagBuildExperienceInGameShellComposer then
        nil
    else
        if a1.isSelecting then nil else a1.composer)
        ~= nil
    local createElement = React.createElement
    local v35 = {tag = "size-full", Visible = u138, testId = a1.testId or "in-game-build-shell"}
    local v36 = {
        FloatingToolbarBounds = if not u91 then
            nil
        else
            React.createElement(
                View,
                {
                    testId = "in-game-build-shell-floating-toolbar-bounds",
                    Position = UDim2.fromOffset(v12.left + u48.Padding.Large, v12.top + u48.Padding.Large),
                    Size = UDim2.new(1, -(v12.left + v12.right + u48.Padding.Large * 2), 1, -(v12.top + v12.bottom + u48.Padding.Large * 2)),
                    ref = v20,
                },
                {
                    Toolbar = React.createElement(
                        View,
                        {
                            ZIndex = 1000,
                            tag = "col align-x-center gap-xsmall position-center-right anchor-center-right auto-xy padding-xsmall radius-medium bg-surface-100",
                            testId = "in-game-build-shell-floating-toolbar",
                            Visible = u99,
                            onActivated = noop,
                            stateLayer = {affordance = StateLayerAffordance.None},
                        },
                        {
                            DragDetector = React.createElement(
                                "UIDragDetector",
                                {
                                    BoundingBehavior = Enum.UIDragDetectorBoundingBehavior.EntireObject,
                                    BoundingUI = v19,
                                    DragStyle = Enum.UIDragDetectorDragStyle.TranslatePlane,
                                    ReferenceUIInstance = v19,
                                    ResponseStyle = Enum.UIDragDetectorResponseStyle.Scale,
                                }
                            ),
                            Buttons = React.createElement(React.Fragment, nil, (createToolbarButtons(a1, v7, "in-game-build-shell-floating", v6))),
                            DragAffordance = React.createElement(
                                View,
                                {
                                    LayoutOrder = 6,
                                    tag = "position-center-center anchor-center-center auto-xy padding-xxsmall",
                                },
                                {
                                    Icon = React.createElement(
                                        Image,
                                        {
                                            Image = "component_assets/dragger_small",
                                            tag = "position-center-center anchor-center-center size-600-400 content-muted",
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        InsetReporter = React.createElement(
            View,
            {testId = "in-game-build-shell-inset-reporter", Size = v33, onAbsoluteSizeChanged = v28}
        ),
    }
    v36.RightInset = if not u86 or u91 then
        nil
    else
        React.createElement(
            View,
            {
                ZIndex = 1000,
                tag = "col align-x-center align-y-center gap-xsmall anchor-top-right size-0-full auto-x bg-surface-100",
                testId = "in-game-build-shell-right-toolbar",
                Position = v27,
                padding = {
                    left = UDim.new(0, u48.Padding.Small),
                    right = UDim.new(0, (math.max(v12.right, u48.Padding.Small))),
                },
                onAbsolutePositionChanged = v26,
                onAbsoluteSizeChanged = v26,
            },
            (createToolbarButtons(a1, v7, "in-game-build-shell-landscape", v6))
        )
    v36.TopRightInnerCorner = if not u86 or u91 then
        nil
    else
        React.createElement(
            View,
            {
                ZIndex = 1000,
                tag = "anchor-top-right clip",
                testId = "in-game-build-shell-top-right-inner-corner",
                Position = v29,
                Size = UDim2.fromOffset(Size_1200, Size_1200),
            },
            {
                Image = React.createElement(
                    Image,
                    {
                        Image = "rbxasset://textures/ui/AvatarExperience/CircleCutoutLargeNoBorder.png",
                        ZIndex = 1000,
                        testId = "in-game-build-shell-top-right-inner-corner-image",
                        Position = UDim2.fromOffset(-Size_1200, 0),
                        Size = UDim2.fromOffset(Size_1200 * 2, Size_1200 * 2),
                        imageStyle = v2,
                    }
                ),
            }
        )
    v36.BottomLeftInnerCorner = if u91 or u86 then
        nil
    else
        if u155 ~= 0 then
            React.createElement(
                View,
                {
                    ZIndex = 1000,
                    tag = "anchor-bottom-left clip",
                    testId = "in-game-build-shell-bottom-left-inner-corner",
                    Position = v31,
                    Size = UDim2.fromOffset(Size_1200, Size_1200),
                },
                {
                    Image = React.createElement(
                        Image,
                        {
                            Image = "rbxasset://textures/ui/AvatarExperience/CircleCutoutLargeNoBorder.png",
                            ZIndex = 1000,
                            testId = "in-game-build-shell-bottom-left-inner-corner-image",
                            Position = UDim2.fromOffset(0, -Size_1200),
                            Size = UDim2.fromOffset(Size_1200 * 2, Size_1200 * 2),
                            imageStyle = v2,
                        }
                    ),
                }
            )
        else
            nil
    v36.BottomRightInnerCorner = if u91 then
        nil
    else
        if u86 or u155 ~= 0 then
            React.createElement(
                View,
                {
                    ZIndex = 1000,
                    tag = "anchor-bottom-right clip",
                    testId = "in-game-build-shell-bottom-right-inner-corner",
                    Position = v32,
                    Size = UDim2.fromOffset(Size_1200, Size_1200),
                },
                {
                    Image = React.createElement(
                        Image,
                        {
                            Image = "rbxasset://textures/ui/AvatarExperience/CircleCutoutLargeNoBorder.png",
                            ZIndex = 1000,
                            testId = "in-game-build-shell-bottom-right-inner-corner-image",
                            Position = UDim2.fromOffset(-Size_1200, -Size_1200),
                            Size = UDim2.fromOffset(Size_1200 * 2, Size_1200 * 2),
                            imageStyle = v2,
                        }
                    ),
                }
            )
        else
            nil
    local createElement_14 = React.createElement
    local v37 = {
        tag = "row align-x-center align-y-center gap-xsmall anchor-bottom-left size-full-0 auto-y bg-surface-100",
        testId = "in-game-build-shell-bottom-inset",
        Position = v30,
    }
    v37.Visible = not u86 and not u91
    v37.onAbsoluteSizeChanged = v24
    local v38 = if not v34 then
        {
            top = UDim.new(0, u48.Padding.Small),
            left = UDim.new(0, u48.Padding.Large),
            right = UDim.new(0, u48.Padding.Large),
            bottom = UDim.new(0, u48.Margin.Small + v12.bottom),
        }
    else
        {
            top = UDim.new(0, u48.Margin.Small),
            left = UDim.new(0, u48.Margin.Small),
            right = UDim.new(0, u48.Margin.Small),
            bottom = UDim.new(0, u48.Margin.Small + v12.bottom),
        }
    v37.padding = v38

    if composer == nil then
        v38 = createToolbarButtons(a1, v7, "in-game-build-shell", v6)
    else
        v38 = {}
        local createElement_15 = React.createElement
        local v39 = {
            testIdPrefix = "in-game-build-shell",
            draftText = composer.draftText,
            placeholder = composer.placeholder,
            attachmentCount = composer.attachmentCount,
            attachmentCountText = composer.attachmentCountText,
            promptQueue = composer.promptQueue,
            isAttachingDisabled = FFlagBuildCheckGamePermissions and not v6.canEditOnBuild,
            showAttachTools = not a1.isLibraryMode,
        }
        local onComposerActivated = a1.onComposerActivated or a1.onActivated
        v39.onActivated = onComposerActivated
        v39.onCaptureActivated = a1.onComposerCaptureActivated
        v39.onSelectionActivated = a1.onComposerSelectionActivated
        v39.onDictationActivated = if not FFlagBuildExperienceComposerDictation then
            nil
        else
            a1.onComposerDictationActivated
        v38.Composer = createElement_15(InGameBuildShellComposer, v39)
    end

    v36.BottomBar = createElement_14(View, v37, v38)
    local v40 = createElement(View, v35, v36)
    local v41 = v12.top + v14.top

    if u241 then
        v35 = if v11 == nil then nil else v11:FindFirstAncestorWhichIsA("ScreenGui")
        v40 = React.createElement(
            View,
            {testId = "in-game-build-shell-dark-toolbar-scope", Size = UDim2.fromScale(1, 1)},
            {
                DarkToolbar = React.createElement(
                    Foundation.FoundationProvider,
                    {
                        colorMode = Foundation.Enums.ColorMode.Dark,
                        overlayGui = {DisplayOrder = if v35 == nil then nil else v35.DisplayOrder},
                        preferences = {reducedMotion = reducedMotion},
                    },
                    v40
                ),
            }
        )
    end

    local createElement_18 = React.createElement
    local Fragment = React.Fragment
    local v42 = {Shell = v40}
    v42.PublishOverlay = if v5 == nil or a1.isLibraryMode then
        nil
    else
        React.createElement(
            View,
            {
                ZIndex = 2,
                testId = "in-game-build-shell-publish-overlay",
                Position = UDim2.fromOffset(0, v41),
                Size = UDim2.new(1, 0, 1, -v41),
                ref = v16,
            }
        )

    if v5 == nil then
        v37 = nil
    else
        local OverlayProvider, createElement_20, createElement_21, v43, v44, v45

        if a1.isLibraryMode then
            createElement_20 = React.createElement
            OverlayProvider = Foundation.OverlayProvider
            v43 = {gui = if not a1.isLibraryMode then v15 else nil}
            v44 = {}
            createElement_21 = React.createElement
            v45 = {
                showPreviewButton = false,
                isOpen = v3,
                target = v5,
                onClose = v8,
                navigateToSubPage = v10,
            }
            v45.isCovered = if not FFlagBuildPublishSheetReturnOnBack then nil else v4 ~= nil
            v44.Controller = createElement_21(PublishSheetController, v45)
            v37 = createElement_20(OverlayProvider, v43, v44)
        elseif v15 == nil then
            v37 = nil
        else
            createElement_20 = React.createElement
            OverlayProvider = Foundation.OverlayProvider
            v43 = {gui = if not a1.isLibraryMode then v15 else nil}
            v44 = {}
            createElement_21 = React.createElement
            v45 = {
                showPreviewButton = false,
                isOpen = v3,
                target = v5,
                onClose = v8,
                navigateToSubPage = v10,
            }
            v45.isCovered = if not FFlagBuildPublishSheetReturnOnBack then nil else v4 ~= nil
            v44.Controller = createElement_21(PublishSheetController, v45)
            v37 = createElement_20(OverlayProvider, v43, v44)
        end
    end

    v42.PublishSheet = v37
    v42.PublishPage = if v5 == nil then
        nil
    else
        React.createElement(
            BuildPillMenuPageHost,
            {activePage = v4, target = v5, onClose = v9}
        )

    return createElement_18(Fragment, nil, v42)
end