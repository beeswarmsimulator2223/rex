-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ChatSheet.ChatSheetLauncher
-- Decompile time: 5.98 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local ChatActionsRow = require(BuildExperience.Components.Chat.ChatActionsRow)
local TextArea = require(BuildExperience.FoundationFork.TextArea)
local FFlagBuildExperienceInExperienceEntryTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceInExperienceEntryTelemetry)
local getInExperienceEventIds = require(BuildExperience.Telemetry.getInExperienceEventIds)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local useHardwareInsets = require(script.Parent.useHardwareInsets)
local View = Foundation.View
local InputSize = Foundation.Enums.InputSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useOverlay = Foundation.Hooks.useOverlay
local useTokens = Foundation.Hooks.useTokens

local function noop() -- Line: 32
end

return function(a1)
    -- Line: 34
    -- upvalues: useLocalization (val), LocalizationStrings (val), useTokens (val), useOverlay (val)
    -- upvalues: useHardwareInsets (val), FFlagBuildExperienceInExperienceEntryTelemetry (val), React (val)
    -- upvalues: sendBuildExperienceEvent (val), getInExperienceEventIds (val), View (val), TextArea (val), noop (val)
    -- upvalues: InputSize (val), ChatActionsRow (val), StateLayerAffordance (val), ReactRoblox (val)
    -- types: a1: table
    local v1
    local v2 = useLocalization({composerPlaceholder = LocalizationStrings.CHAT_COMPOSER_PLACEHOLDER})
    local v3 = useTokens()
    local v4 = useOverlay()
    local bottom = useHardwareInsets(v4).bottom
    local Small = v3.Margin.Small

    if not FFlagBuildExperienceInExperienceEntryTelemetry then
        v1 = nil
    else
        local useCallback = React.useCallback
        local v5 = {a1.onActivated}
        v1 = useCallback(
            function()
                -- Line: 44
                -- upvalues: sendBuildExperienceEvent (upval), getInExperienceEventIds (upval), a1 (val)
                sendBuildExperienceEvent(
                    "CHAT_OPEN",
                    getInExperienceEventIds(),
                    {context = "chat_sheet_launcher", isInExperience = "true"}
                )

                a1.onActivated()
            end,
            v5
        )
    end

    local createElement = React.createElement
    local v6 = {
        tag = "size-full-0 auto-y",
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.new(1, 0, 0, 0),
    }
    local v7 = {
        Background = React.createElement(
            View,
            {
                tag = "bg-surface-100",
                ZIndex = 0,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.new(0, 0, 1, bottom),
                Size = UDim2.new(1, 0, 1, bottom),
                selection = {Selectable = false},
            }
        ),
    }
    local createElement_3 = React.createElement
    local v8 = {
        ZIndex = 1,
        tag = "col size-full-0 auto-y",
        padding = {
            top = UDim.new(0, Small),
            left = UDim.new(0, Small),
            right = UDim.new(0, Small),
            bottom = UDim.new(0, Small + bottom),
        },
        selection = {Selectable = false},
    }
    local v9 = {}
    local createElement_4 = React.createElement
    local v10 = {
        text = "",
        label = "",
        maxLines = 5,
        isDisabled = true,
        testId = "--chat-sheet-launcher-composer",
        onChanged = noop,
    }
    local placeholder = a1.placeholder or v2.composerPlaceholder
    v10.placeholder = placeholder
    v10.width = UDim.new(1, 0)
    v10.size = InputSize.Large
    v10.trailingElement = React.createElement(
        View,
        {tag = "auto-xy padding-x-xsmall padding-y-small"},
        {
            Actions = React.createElement(
                ChatActionsRow,
                {
                    isAssistantResponding = false,
                    isComposerEmpty = true,
                    onSend = noop,
                    onStop = noop,
                }
            ),
        }
    )
    v9.Composer = createElement_4(TextArea, v10)
    v7.Content = createElement_3(View, v8, v9)
    v7.TapTarget = React.createElement(
        View,
        {
            BackgroundTransparency = 1,
            ZIndex = 2,
            Position = UDim2.fromScale(0, 0),
            Size = UDim2.fromScale(1, 1),
            onActivated = v1 or a1.onActivated,
            testId = a1.testId or "chat-sheet-launcher",
            selection = {Selectable = false},
            stateLayer = {affordance = StateLayerAffordance.None},
        }
    )
    local v11 = createElement(View, v6, v7)

    if v4 == nil then
        return v11
    end

    return ReactRoblox.createPortal(v11, v4)
end