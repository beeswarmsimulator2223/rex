-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Components.ChatLineReportSelectionModalOld
-- Decompile time: 6.18 ms

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local Parent = ChatLineReporting.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local UIBlox = require(Parent.UIBlox)
local useLayerCollector = UIBlox.Core.Layout.LayerCollector.useLayerCollector
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Constants = require(ChatLineReporting.Common.Constants)
local ChatLineReportInfo = require(ChatLineReporting.Components.ChatLineReportInfo)
local ChatLineReportModalWindow = require(ChatLineReporting.Components.ChatLineReportModalWindow)
local ChatLineReportSelectableLine = require(ChatLineReporting.Components.ChatLineReportSelectableLine)
local isSystemMessage = require(ChatLineReporting.Common.isSystemMessage)
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Foundation = require(Parent.Foundation)
local Empty = Foundation.Empty
local RadioGroup = Foundation.RadioGroup
local ScrollView = Foundation.ScrollView
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility

local function createChildren(a1, a2, a3, a4)
    -- Line: 36
    -- upvalues: isSystemMessage (val), React (val), RadioGroup (val), ChatLineReportSelectableLine (val)
    local v1 = {}
    local v2 = {}
    local v3 = -1

    for k, v in pairs(a1) do
        if not isSystemMessage(v) then
            v3 = v3 + 1
            v2[k] = v3

            table.insert(
                v1,
                (React.createElement(
                    RadioGroup.Item,
                    {
                        value = k,
                        label = React.createElement(
                            ChatLineReportSelectableLine,
                            {message = v, localizedText = a3, scrollViewSizeX = a4}
                        ),
                    }
                ))
            )
        end
    end

    return v1, v2
end

local function useAbsoluteSizeListener(a1, a2) -- Line: 63; upvalues: React (val); types: a1: function, a2: table?
    local u5 = React.useRef(nil)
    local u9 = React.useRef(a1)
    u9.current = a1

    return React.useCallback(
        function(a1) -- Line: 71; upvalues: a2 (val), u5 (val), u9 (val); types: a1: userdata?
            if a2 then
                a2.current = a1
            end

            if u5.current then
                u5.current:Disconnect()

                u5.current = nil
            end

            if a1 then
                u5.current = (a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 80
                    -- upvalues: u9 (upval), a1 (val)
                    u9.current(a1)
                end)
            end
        end,
        {}
    )
end

return function(a1)
    -- Line: 87
    -- upvalues: React (val), useLocalization (val), Constants (val), createChildren (val), Cryo (val)
    -- upvalues: useLayerCollector (val), useAbsoluteSizeListener (val), ChatLineReportModalWindow (val)
    -- upvalues: ButtonType (val), ChatLineReportInfo (val), Empty (val), ScrollView (val), ScrollBarVisibility (val)
    -- upvalues: RadioGroup (val)
    -- types: a1: table
    local u4, u5 = React.useState(false)
    local v1, u10 = React.useState(0)
    local u14 = React.useRef(nil)
    local v2, u19 = React.useState(0)
    local u23 = React.useRef(nil)
    local v3 = useLocalization(Constants.ChatLineLocalizationKeys)
    local v4, u34 = createChildren(a1.messages, a1.setSelectedMessage, v3, v2)
    local v5 = Cryo.isEmpty(v4)
    local v6 = useLayerCollector()
    local absoluteSize = v6.absoluteSize
    local v7 = useAbsoluteSizeListener(function(a1) -- Line: 101; upvalues: u10 (val)
        u10(a1.AbsoluteSize.Y)
    end)
    local v8 = useAbsoluteSizeListener(
        function(a1) -- Line: 104; upvalues: u19 (val)
            u19(a1.AbsoluteSize.X)
        end,
        u14
    )
    local useEffect = React.useEffect
    local v9 = {u14.current}

    useEffect(
        function() -- Line: 109; upvalues: u14 (val), u23 (val), Constants (upval)
            if u14.current then
                local ScrollingFrame = u14.current:FindFirstChildWhichIsA("ScrollingFrame", true)

                if ScrollingFrame then
                    u23.current = ScrollingFrame
                    u23.current.CanvasPosition = Vector2.new(0, Constants.SelectionModalCanvasPositionTopPadding)
                    u23.current.Selectable = false
                end
            end
        end,
        v9
    )

    v9 = {u4, u5}
    local v10 = React.useCallback(
        function() -- Line: 121; upvalues: u5 (val), u4 (val)
            u5(not u4)
        end,
        v9
    )
    local createElement = React.createElement
    local v11 = {
        screenSize = Vector2.new(absoluteSize.X, absoluteSize.Y - v6.insets.top),
        position = UDim2.new(0.5, 0, 0, v6.insets.top + Constants.SelectionModalPositionOffset),
        anchorPoint = Vector2.new(0.5, 0),
        title = v3.ChatSelectionModalTitle,
        onCloseClicked = a1.onBack,
        onInfoClicked = v10,
    }
    v11.buttonStackProps = {
        buttons = {
            {
                buttonType = ButtonType.Secondary,
                props = {
                    onActivated = a1.onContinue,
                    text = v3.ChatSelectionModalButton,
                    isDisabled = v5 or a1.selectedMessage == nil,
                },
            },
        },
    }
    local v12 = {
        infoView = React.createElement(
            ChatLineReportInfo,
            {visible = u4}
        ),
    }
    local v13 = if not v5 then
        React.createElement(
            ScrollView,
            {
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, (math.min(absoluteSize.Y - v6.insets.top - Constants.SelectionModalScreenSizeOffset, v1 + Constants.SelectionModalRadioGroupOffset, if not a1.maxContentHeight then (1 / 0) else a1.maxContentHeight))),
                scroll = {
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    CanvasSize = UDim2.new(1, 0, 0, 0),
                    scrollBarVisibility = ScrollBarVisibility.Always,
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                },
                ref = v8,
            },
            {
                UIPadding = React.createElement(
                    "UIPadding",
                    {PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12)}
                ),
                RadioGroup = React.createElement(
                    RadioGroup.Root,
                    {
                        onValueChanged = function(a1_2) -- Line: 175; upvalues: a1 (val), Constants (upval), u34 (val)
                            a1.setSelectedMessage(a1.messages[a1_2])

                            a1.analyticsDispatch({
                                type = Constants.AnalyticsActions.SetChatLineSelected,
                                selected_chat_line_index = u34[a1_2],
                            })
                        end,
                        ref = v7,
                    },
                    v4
                ),
            }
        )
    else
        React.createElement(
            Empty,
            {}
        )
    v12.messageView = v13

    return createElement(ChatLineReportModalWindow, v11, v12)
end