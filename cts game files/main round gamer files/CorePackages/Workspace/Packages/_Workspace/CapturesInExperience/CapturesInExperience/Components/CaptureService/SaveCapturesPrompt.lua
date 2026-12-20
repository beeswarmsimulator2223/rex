-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CaptureService.SaveCapturesPrompt
-- Decompile time: 34.01 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local UIBlox = require(Parent.UIBlox)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local CapturePromptItem = require(Parent_2.Components.CaptureService.CapturePromptItem)
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEffectOnce = RoactUtils.Hooks.useEffectOnce
local useLocalization = Localization.Hooks.useLocalization
local usePinInputStateWhileOpen = require(Parent_2.Hooks.usePinInputStateWhileOpen)
local useScreenSize = RobloxAppHooks.useScreenSize
local EventNames = require(Parent_2.Analytics.EventNames)
local SaveCapturesPromptFinished = require(Parent_2.Thunks.SaveCapturesPromptFinished)

require(Parent_2.Types)

local FFlagCapturePermissionsPromptFreeMouse = require(Parent_2.Flags.FFlagCapturePermissionsPromptFreeMouse)

local function v1(a1) -- Line: 54; types: a1: userdata
    local v1 = false

    if typeof(a1) == "Content" then
        v1 = false

        if a1.Object ~= nil then
            v1 = a1.Object:IsA("VideoCapture")
        end
    end

    return v1
end

local function v2(a1) -- Line: 58; types: a1: table
    local v1
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        v1 = false

        if typeof(j) == "Content" then
            v1 = false

            if j.Object ~= nil then
                v1 = j.Object:IsA("VideoCapture")
            end
        end

        if v1 then
            return true
        end
    end

    return false
end

return function(a1)
    -- Line: 69
    -- upvalues: useAnalytics (val), useDispatch (val), useScreenSize (val), React (val), useLocalization (val)
    -- upvalues: usePinInputStateWhileOpen (val), FFlagCapturePermissionsPromptFreeMouse (val), EventNames (val)
    -- upvalues: useEffectOnce (val), SaveCapturesPromptFinished (val), ButtonType (val), View (val)
    -- upvalues: CapturePromptItem (val), Text (val), Icon (val), InteractiveAlert (val)
    -- types: a1: table
    local u109, u129, u149, u156, u166, u173, u49, u68, useCallback_4, useCallback_5, v1, v2, v3, v4, v5, v6, v7
    local u2 = useAnalytics()
    local u4 = useDispatch()
    local u6 = useScreenSize()
    local u13, u14 = React.useState(Vector2.new(0, 0))
    local u21, u22 = React.useState(Vector2.new(0, 0))
    local u26, u27 = React.useState(1)
    local u31, u32 = React.useState({})
    local contents = a1.promptData.contents
    local enableInputDelayed = if a1.enableInputDelayed == nil then true else a1.enableInputDelayed
    local v8 = nil
    local v9 = nil

    for i, j in contents, v8, v9 do
        v3 = false

        if typeof(j) == "Content" then
            v3 = false

            if j.Object ~= nil then
                v3 = j.Object:IsA("VideoCapture")
            end
        end

        if v3 then
            u49 = true
            u68 = useLocalization({
                bodyText = "Feature.Captures.Body.SaveCapturesPrompt",
                no = "Feature.Captures.Action.NoThanks",
                title = "Feature.Captures.Title.SaveCapturesPrompt",
                yes = "Feature.Captures.Action.Save",
            })

            usePinInputStateWhileOpen(FFlagCapturePermissionsPromptFreeMouse)

            React.useEffect(
                function() -- Line: 93; upvalues: u2 (val), EventNames (upval)
                    u2.fireEvent(EventNames.SaveCapturesPromptViewed)
                end,
                {}
            )

            v1 = {u49}
            React.useEffect(
                function() -- Line: 97; upvalues: u49 (val), u2 (val), EventNames (upval)
                    if u49 then
                        u2.fireEvent(EventNames.SaveCapturesPromptVideoPrompted)
                    end
                end,
                v1
            )

            v1 = {contents}
            useEffectOnce(
                function() -- Line: 103; upvalues: contents (val), u32 (val)
                    local v1 = {}

                    for i, j in contents do
                        v1[i] = true
                    end

                    u32(v1)
                end,
                v1
            )

            v1 = {u26}
            u109 = React.useCallback(
                function(a1) -- Line: 111; upvalues: u32 (val), u26 (val); types: a1: boolean
                    u32(function(a1_2) -- Line: 112; upvalues: u26 (upval), a1 (val)
                        local v1 = table.clone(a1_2)
                        v1[u26] = a1

                        return v1
                    end)
                end,
                v1
            )
            v2 = {u14}
            v9 = React.useCallback(
                function(a1) -- Line: 119; upvalues: u14 (val); types: a1: userdata
                    u14(a1.AbsoluteSize)
                end,
                v2
            )
            v3 = {u22}
            u129 = React.useCallback(
                function(a1) -- Line: 123; upvalues: u22 (val); types: a1: userdata
                    u22(a1.AbsoluteSize)
                end,
                v3
            )
            useCallback_4 = React.useCallback
            v4 = {a1.promptData, a1.promptId, u31}
            u149 = useCallback_4(
                function()
                    -- Line: 127
                    -- upvalues: u31 (val), contents (val), u2 (val), EventNames (upval), u4 (val)
                    -- upvalues: SaveCapturesPromptFinished (upval), a1 (val)
                    local v1, v2
                    local v3 = 0
                    local v4 = 0
                    local v5 = false
                    local v6 = {}
                    local v7 = nil
                    local v8 = nil

                    for i, j in u31, v7, v8 do
                        v6[contents[i]] = j

                        if j then
                            v3 = v3 + 1
                            v1 = contents[i]
                            v2 = false

                            if typeof(v1) == "Content" then
                                v2 = false

                                if v1.Object ~= nil then
                                    v2 = v1.Object:IsA("VideoCapture")
                                end
                            end

                            if v2 then
                                v5 = true
                            end
                        end

                        v4 = v4 + 1
                    end

                    if v5 then
                        u2.fireEvent(EventNames.SaveCapturesPromptVideoAccepted)
                    end

                    u2.fireEvent(
                        EventNames.SaveCapturesPromptAccepted,
                        {savedCaptures = v3, totalCaptures = v4}
                    )

                    u4(SaveCapturesPromptFinished(a1.promptId, v6))
                end,
                v4
            )
            useCallback_5 = React.useCallback
            v5 = {a1.promptData, a1.promptId}
            u156 = useCallback_5(
                function()
                    -- Line: 156
                    -- upvalues: a1 (val), u2 (val), EventNames (upval), u4 (val), SaveCapturesPromptFinished (upval)
                    local v1, v2
                    local v3 = nil
                    local v4 = nil

                    for i, j in a1.promptData.contents, v3, v4 do
                        v2 = false

                        if typeof(j) == "Content" then
                            v2 = false

                            if j.Object ~= nil then
                                v2 = j.Object:IsA("VideoCapture")
                            end
                        end

                        if v2 then
                            if true then
                                u2.fireEvent(EventNames.SaveCapturesPromptVideoRejected)
                            end

                            u2.fireEvent(EventNames.SaveCapturesPromptRejected)

                            v1 = {}

                            for k, n in a1.promptData.contents do
                                v1[n] = false
                            end

                            u4(SaveCapturesPromptFinished(a1.promptId, v1))

                            return
                        end
                    end

                    if false then
                        u2.fireEvent(EventNames.SaveCapturesPromptVideoRejected)
                    end

                    u2.fireEvent(EventNames.SaveCapturesPromptRejected)

                    v1 = {}

                    for m, i5 in a1.promptData.contents do
                        v1[i5] = false
                    end

                    u4(SaveCapturesPromptFinished(a1.promptId, v1))
                end,
                v5
            )
            v6 = {u26}
            u166 = React.useCallback(
                function() -- Line: 170; upvalues: u27 (val), u26 (val)
                    u27((math.max(1, u26 - 1)))
                end,
                v6
            )
            v7 = {contents, u26}
            u173 = React.useCallback(
                function() -- Line: 174; upvalues: u27 (val), contents (val), u26 (val)
                    u27((math.min(#contents, u26 + 1)))
                end,
                v7
            )

            return React.createElement(
                InteractiveAlert,
                {
                    isMiddleContentFocusable = false,
                    bodyText = u68.bodyText,
                    buttonStackInfo = React.useMemo(
                        function()
                            -- Line: 178
                            -- upvalues: u156 (val), u68 (val), ButtonType (upval), enableInputDelayed (val), u149 (val)
                            return {
                                buttons = {
                                    {
                                        isDefaultChild = true,
                                        props = {onActivated = u156, text = u68.no},
                                    },
                                    {
                                        isDefaultChild = false,
                                        buttonType = ButtonType.PrimarySystem,
                                        props = {
                                            delayInputSeconds = 2,
                                            enableInputDelayed = enableInputDelayed,
                                            isDelayedInput = enableInputDelayed,
                                            onActivated = u149,
                                            text = u68.yes,
                                        },
                                    },
                                },
                            }
                        end,
                        {u68, u149, u156}
                    ),
                    middleContent = React.useCallback(
                        function()
                            -- Line: 204
                            -- upvalues: u13 (val), u21 (val), u6 (val), React (upval), View (upval), u129 (val)
                            -- upvalues: CapturePromptItem (upval), contents (val), u26 (val), u31 (val), u109 (val)
                            -- upvalues: Text (upval), u166 (val), Icon (upval), u173 (val)
                            local v1 = u13.Y - u21.Y
                            local v2 = u6.Y - 80 - v1
                            local createElement = React.createElement
                            local v3 = View
                            local v4 = {
                                Size = UDim2.new(1, 0, 0, 200),
                                sizeConstraint = {MaxSize = Vector2.new((1 / 0), v2)},
                                onAbsoluteSizeChanged = u129,
                            }
                            local v5 = {}
                            local createElement_2 = React.createElement
                            local v6 = {
                                content = contents[u26],
                                isSelected = u31[u26],
                                showCheckbox = #contents > 1,
                                updateSelected = u109,
                            }
                            v5.CapturePromptItem = createElement_2(CapturePromptItem, v6)
                            local createElement_3 = React.createElement
                            local v7 = {}
                            local createElement_4 = React.createElement
                            local v8 = {
                                tag = "bg-over-media-0 anchor-top-left auto-xy clip padding-x-small padding-y-xsmall position-top-left radius-circle",
                                Visible = #contents > 1,
                            }
                            local v9 = {
                                Count = React.createElement(
                                    Text,
                                    {
                                        tag = "auto-xy content-emphasis text-body-small",
                                        Text = ("%*/%*"):format(u26, #contents),
                                    }
                                ),
                            }
                            v7.CountView = createElement_4(View, v8, v9)
                            v7.PrevCaptureButton = if not (u26 > 1) then
                                nil
                            else
                                React.createElement(
                                    View,
                                    {
                                        tag = "bg-over-media-0 anchor-center-left auto-xy clip position-center-left radius-circle",
                                        onActivated = u166,
                                    },
                                    {
                                        CycleLeftIcon = React.createElement(
                                            Icon,
                                            {name = "icons/actions/cycleLeft"}
                                        ),
                                    }
                                )
                            v7.NextCaptureButton = if not (u26 < #contents) then
                                nil
                            else
                                React.createElement(
                                    View,
                                    {
                                        tag = "bg-over-media-0 anchor-center-right auto-xy clip position-center-right radius-circle",
                                        onActivated = u173,
                                    },
                                    {},
                                    {
                                        CycleRightIcon = React.createElement(
                                            Icon,
                                            {name = "icons/actions/cycleRight"}
                                        ),
                                    }
                                )
                            v5.Overlay = createElement_3(
                                View,
                                {LayoutOrder = 2, tag = "padding-small size-full", ZIndex = 2},
                                v7
                            )

                            return createElement(v3, v4, v5)
                        end,
                        {u13, contents, u21, u26, u129, u173, u166, u6, u31, u109}
                    ),
                    onAbsoluteSizeChanged = v9,
                    position = UDim2.fromScale(0.5, 0.5),
                    screenSize = u6,
                    title = u68.title,
                }
            )
        end
    end

    u49 = false
    u68 = useLocalization({
        bodyText = "Feature.Captures.Body.SaveCapturesPrompt",
        no = "Feature.Captures.Action.NoThanks",
        title = "Feature.Captures.Title.SaveCapturesPrompt",
        yes = "Feature.Captures.Action.Save",
    })

    usePinInputStateWhileOpen(FFlagCapturePermissionsPromptFreeMouse)

    React.useEffect(
        function() -- Line: 93; upvalues: u2 (val), EventNames (upval)
            u2.fireEvent(EventNames.SaveCapturesPromptViewed)
        end,
        {}
    )

    v1 = {u49}
    React.useEffect(
        function() -- Line: 97; upvalues: u49 (val), u2 (val), EventNames (upval)
            if u49 then
                u2.fireEvent(EventNames.SaveCapturesPromptVideoPrompted)
            end
        end,
        v1
    )

    v1 = {contents}
    useEffectOnce(
        function() -- Line: 103; upvalues: contents (val), u32 (val)
            local v1 = {}

            for i, j in contents do
                v1[i] = true
            end

            u32(v1)
        end,
        v1
    )

    v1 = {u26}
    u109 = React.useCallback(
        function(a1) -- Line: 111; upvalues: u32 (val), u26 (val); types: a1: boolean
            u32(function(a1_2) -- Line: 112; upvalues: u26 (upval), a1 (val)
                local v1 = table.clone(a1_2)
                v1[u26] = a1

                return v1
            end)
        end,
        v1
    )
    v2 = {u14}
    v9 = React.useCallback(
        function(a1) -- Line: 119; upvalues: u14 (val); types: a1: userdata
            u14(a1.AbsoluteSize)
        end,
        v2
    )
    v3 = {u22}
    u129 = React.useCallback(
        function(a1) -- Line: 123; upvalues: u22 (val); types: a1: userdata
            u22(a1.AbsoluteSize)
        end,
        v3
    )
    useCallback_4 = React.useCallback
    v4 = {a1.promptData, a1.promptId, u31}
    u149 = useCallback_4(
        function()
            -- Line: 127
            -- upvalues: u31 (val), contents (val), u2 (val), EventNames (upval), u4 (val)
            -- upvalues: SaveCapturesPromptFinished (upval), a1 (val)
            local v1, v2
            local v3 = 0
            local v4 = 0
            local v5 = false
            local v6 = {}
            local v7 = nil
            local v8 = nil

            for i, j in u31, v7, v8 do
                v6[contents[i]] = j

                if j then
                    v3 = v3 + 1
                    v1 = contents[i]
                    v2 = false

                    if typeof(v1) == "Content" then
                        v2 = false

                        if v1.Object ~= nil then
                            v2 = v1.Object:IsA("VideoCapture")
                        end
                    end

                    if v2 then
                        v5 = true
                    end
                end

                v4 = v4 + 1
            end

            if v5 then
                u2.fireEvent(EventNames.SaveCapturesPromptVideoAccepted)
            end

            u2.fireEvent(
                EventNames.SaveCapturesPromptAccepted,
                {savedCaptures = v3, totalCaptures = v4}
            )

            u4(SaveCapturesPromptFinished(a1.promptId, v6))
        end,
        v4
    )
    useCallback_5 = React.useCallback
    v5 = {a1.promptData, a1.promptId}
    u156 = useCallback_5(
        function()
            -- Line: 156
            -- upvalues: a1 (val), u2 (val), EventNames (upval), u4 (val), SaveCapturesPromptFinished (upval)
            local v1, v2
            local v3 = nil
            local v4 = nil

            for i, j in a1.promptData.contents, v3, v4 do
                v2 = false

                if typeof(j) == "Content" then
                    v2 = false

                    if j.Object ~= nil then
                        v2 = j.Object:IsA("VideoCapture")
                    end
                end

                if v2 then
                    if true then
                        u2.fireEvent(EventNames.SaveCapturesPromptVideoRejected)
                    end

                    u2.fireEvent(EventNames.SaveCapturesPromptRejected)

                    v1 = {}

                    for k, n in a1.promptData.contents do
                        v1[n] = false
                    end

                    u4(SaveCapturesPromptFinished(a1.promptId, v1))

                    return
                end
            end

            if false then
                u2.fireEvent(EventNames.SaveCapturesPromptVideoRejected)
            end

            u2.fireEvent(EventNames.SaveCapturesPromptRejected)

            v1 = {}

            for m, i5 in a1.promptData.contents do
                v1[i5] = false
            end

            u4(SaveCapturesPromptFinished(a1.promptId, v1))
        end,
        v5
    )
    v6 = {u26}
    u166 = React.useCallback(
        function() -- Line: 170; upvalues: u27 (val), u26 (val)
            u27((math.max(1, u26 - 1)))
        end,
        v6
    )
    v7 = {contents, u26}
    u173 = React.useCallback(
        function() -- Line: 174; upvalues: u27 (val), contents (val), u26 (val)
            u27((math.min(#contents, u26 + 1)))
        end,
        v7
    )

    return React.createElement(
        InteractiveAlert,
        {
            isMiddleContentFocusable = false,
            bodyText = u68.bodyText,
            buttonStackInfo = React.useMemo(
                function()
                    -- Line: 178
                    -- upvalues: u156 (val), u68 (val), ButtonType (upval), enableInputDelayed (val), u149 (val)
                    return {
                        buttons = {
                            {
                                isDefaultChild = true,
                                props = {onActivated = u156, text = u68.no},
                            },
                            {
                                isDefaultChild = false,
                                buttonType = ButtonType.PrimarySystem,
                                props = {
                                    delayInputSeconds = 2,
                                    enableInputDelayed = enableInputDelayed,
                                    isDelayedInput = enableInputDelayed,
                                    onActivated = u149,
                                    text = u68.yes,
                                },
                            },
                        },
                    }
                end,
                {u68, u149, u156}
            ),
            middleContent = React.useCallback(
                function()
                    -- Line: 204
                    -- upvalues: u13 (val), u21 (val), u6 (val), React (upval), View (upval), u129 (val)
                    -- upvalues: CapturePromptItem (upval), contents (val), u26 (val), u31 (val), u109 (val)
                    -- upvalues: Text (upval), u166 (val), Icon (upval), u173 (val)
                    local v1 = u13.Y - u21.Y
                    local v2 = u6.Y - 80 - v1
                    local createElement = React.createElement
                    local v3 = View
                    local v4 = {
                        Size = UDim2.new(1, 0, 0, 200),
                        sizeConstraint = {MaxSize = Vector2.new((1 / 0), v2)},
                        onAbsoluteSizeChanged = u129,
                    }
                    local v5 = {}
                    local createElement_2 = React.createElement
                    local v6 = {
                        content = contents[u26],
                        isSelected = u31[u26],
                        showCheckbox = #contents > 1,
                        updateSelected = u109,
                    }
                    v5.CapturePromptItem = createElement_2(CapturePromptItem, v6)
                    local createElement_3 = React.createElement
                    local v7 = {}
                    local createElement_4 = React.createElement
                    local v8 = {
                        tag = "bg-over-media-0 anchor-top-left auto-xy clip padding-x-small padding-y-xsmall position-top-left radius-circle",
                        Visible = #contents > 1,
                    }
                    local v9 = {
                        Count = React.createElement(
                            Text,
                            {
                                tag = "auto-xy content-emphasis text-body-small",
                                Text = ("%*/%*"):format(u26, #contents),
                            }
                        ),
                    }
                    v7.CountView = createElement_4(View, v8, v9)
                    v7.PrevCaptureButton = if not (u26 > 1) then
                        nil
                    else
                        React.createElement(
                            View,
                            {
                                tag = "bg-over-media-0 anchor-center-left auto-xy clip position-center-left radius-circle",
                                onActivated = u166,
                            },
                            {
                                CycleLeftIcon = React.createElement(
                                    Icon,
                                    {name = "icons/actions/cycleLeft"}
                                ),
                            }
                        )
                    v7.NextCaptureButton = if not (u26 < #contents) then
                        nil
                    else
                        React.createElement(
                            View,
                            {
                                tag = "bg-over-media-0 anchor-center-right auto-xy clip position-center-right radius-circle",
                                onActivated = u173,
                            },
                            {},
                            {
                                CycleRightIcon = React.createElement(
                                    Icon,
                                    {name = "icons/actions/cycleRight"}
                                ),
                            }
                        )
                    v5.Overlay = createElement_3(
                        View,
                        {LayoutOrder = 2, tag = "padding-small size-full", ZIndex = 2},
                        v7
                    )

                    return createElement(v3, v4, v5)
                end,
                {u13, contents, u21, u26, u129, u173, u166, u6, u31, u109}
            ),
            onAbsoluteSizeChanged = v9,
            position = UDim2.fromScale(0.5, 0.5),
            screenSize = u6,
            title = u68.title,
        }
    )
end