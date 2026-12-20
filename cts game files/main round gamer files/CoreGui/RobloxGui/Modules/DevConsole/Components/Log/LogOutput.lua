-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Log.LogOutput
-- Decompile time: 16.67 ms

local countContextLines
local CorePackages = game:GetService("CorePackages")
local TextService = game:GetService("TextService")
local Roact = require(CorePackages.Packages.Roact)
local u19 = game:DefineFastFlag("DevConsoleFixMultilineContext", false)
local Components = script.Parent.Parent.Parent.Components
local BannerButton = require(Components.BannerButton)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainWindow = Constants.DefaultFontSize.MainWindow
local Log = Constants.Font.Log
local IconHeight = Constants.LogFormatting.IconHeight
local TextFrameHeight = Constants.LogFormatting.TextFrameHeight
local TextFramePadding = Constants.LogFormatting.TextFramePadding
local MaxStringSize = Constants.LogFormatting.MaxStringSize

local function countTextLinesInKeyValuePair(a1, a2) -- Line: 25; types: a1: string, a2: string
    local v1
    _, v1 = string.gsub(("%*: %*"):format(a1, a2), "\n", "")

    return v1 + 1
end

function countContextLines(a1, a2)
    -- Line: 30
    -- upvalues: u19 (val), countContextLines (val)
    -- types: a1: table, a2: number
    local v1, v2
    local v3 = 0
    local v4 = nil
    local v5 = nil
    local v6 = a2

    for i, j in a1, v4, v5 do
        if i ~= "_expanded" then
            v2 = false

            if type(j) == "table" then
                v2 = v6 + 1 < 3
            end

            if not u19 or v2 then
                v3 = v3 + 1
            else
                _, v1 = string.gsub(("%*: %*"):format(tostring(i), (tostring(j))), "\n", "")
                v3 = v3 + (v1 + 1)
            end

            if v2 and j._expanded then
                v3 = v3 + countContextLines(j, v6 + 1)
            end
        end
    end

    return v3
end

local v1 = Roact.Component:extend("LogOutput")

function v1.init(a1, a2) -- Line: 52; upvalues: Roact (val)
    local initLogOutput = a2.initLogOutput and a2.initLogOutput()

    function a1.onCanvasChange() -- Line: 55; upvalues: a1 (val)
        local current = a1.ref.current

        if current then
            local CanvasPosition = current.CanvasPosition
            local AbsoluteSize = current.AbsoluteSize

            if a1.state.canvasPos ~= CanvasPosition or a1.state.absSize ~= AbsoluteSize then
                a1:setState({
                    canvasPos = CanvasPosition,
                    absSize = AbsoluteSize,
                    autoScroll = current.CanvasPosition.Y + current.AbsoluteSize.Y
                        == current.CanvasSize.Y.Offset,
                })
            end
        end
    end

    a1.ref = Roact.createRef()
    a1.state = {
        autoScroll = true,
        wordWrap = true,
        logData = initLogOutput,
        absSize = Vector2.new(),
        canvasPos = Vector2.new(),
    }
end

function v1.willUpdate(a1, a2, a3) -- Line: 85
    a1._canvasSignal:Disconnect()
    a1._absSizeSignal:Disconnect()
end

function v1.didUpdate(a1) -- Line: 90
    a1._canvasSignal = (a1.ref.current:GetPropertyChangedSignal("CanvasPosition")):Connect(a1.onCanvasChange)
    a1._absSizeSignal = (a1.ref.current:GetPropertyChangedSignal("AbsoluteSize")):Connect(a1.onCanvasChange)

    if a1.state.autoScroll then
        local current = a1.ref.current

        if current then
            current.CanvasPosition = Vector2.new(current.CanvasPosition.X, a1.ref.current.CanvasSize.Y.Offset + a1.ref.current.AbsoluteSize.Y)
        end
    end
end

function v1.didMount(a1) -- Line: 106; upvalues: TextFrameHeight (val), TextFramePadding (val)
    a1.logConnector = a1.props.targetSignal:Connect(function(a1_2)
        -- Line: 107
        -- upvalues: a1 (val), TextFrameHeight (upval), TextFramePadding (upval)
        if not a1.state.autoScroll and (a1_2:getSize()) == a1_2:getMaxSize() then
            local canvasPos = a1.state.canvasPos
            local Y = canvasPos.Y
            local v1 = a1_2:back()

            if v1 then
                local Y_2 = v1.Dims.Y
                local v2 = a1.state.absSize.X - TextFrameHeight

                if a1.state.wordWrap and v2 > 0 then
                    Y_2 = math.ceil(v1.Dims.Y * (math.ceil(v1.Dims.X / v2)))
                end

                Y = math.max(0, Y - Y_2 - TextFramePadding)
            end

            a1:setState({logData = a1_2, canvasPos = Vector2.new(canvasPos.X, Y)})

            return
        end

        a1:setState({logData = a1_2})
    end)
    a1._canvasSignal = (a1.ref.current:GetPropertyChangedSignal("CanvasPosition")):Connect(a1.onCanvasChange)
    a1._absSizeSignal = (a1.ref.current:GetPropertyChangedSignal("AbsoluteSize")):Connect(a1.onCanvasChange)

    if 0 < a1.ref.current.AbsoluteSize.Magnitude then
        a1:setState({absSize = a1.ref.current.AbsoluteSize})
    end
end

function v1.willUnmount(a1) -- Line: 151
    a1.logConnector:Disconnect()

    a1.logConnector = nil
end

function v1.render(a1)
    -- Line: 156
    -- upvalues: TextFrameHeight (val), Roact (val), BannerButton (val), MainWindow (val), Log (val), u19 (val)
    -- upvalues: TextFramePadding (val), countContextLines (val), Constants (val), IconHeight (val), MaxStringSize (val)
    -- upvalues: TextService (val)
    local v1
    local layoutOrder = a1.props.layoutOrder
    local size = a1.props.size
    local logData = a1.state.logData
    local absSize = a1.state.absSize
    local canvasPos = a1.state.canvasPos
    local wordWrap = a1.state.wordWrap
    local v2 = {}
    local v3 = 1
    local v4 = 0

    if a1.ref.current and logData then
        local CharCount, Context, Info, Message, Text, Y, addContextEntries, createElement_4, v5, v6, v7, v8, v9, v10
        local v11 = absSize.X - TextFrameHeight
        local v12 = -1
        v1 = 0

        local function createOnButtonPress(a1_2) -- Line: 175; upvalues: a1 (val); types: a1_2: table
            return function() -- Line: 176; upvalues: a1_2 (val), a1 (upval)
                a1_2.Expanded = not a1_2.Expanded
                a1:setState({})
            end
        end

        function addContextEntries(a1_2, a2, a3, a4, a5)
            -- Line: 182
            -- upvalues: Roact (upval), BannerButton (upval), MainWindow (upval), a1 (val), Log (upval)
            -- upvalues: addContextEntries (val), u19 (upval), TextFramePadding (upval)
            -- types: a1_2: table, a2: table, a3: userdata, a4: number, a5: table
            local i, v1, v2, v3

            if a4 >= 3 then
                return
            end

            local v4 = {}

            for i2 in a2 do
                if i2 ~= "_expanded" then
                    table.insert(v4, i2)
                end
            end

            table.sort(
                v4,
                function(a1, a2) -- Line: 198
                    return (tostring(a1)) < tostring(a2)
                end
            )

            local v5 = a4 * 20 + 20
            local v6 = nil
            local v7 = nil
            local v8, v9, v10, v11, v12 = a2, a5, a4, a3, a1_2

            for j, k in v4, v6, v7 do
                local u35 = v8[k]
                v9.i = v9.i + 1
                i = v9.i
                v1 = ("Ctx_%*_%*"):format(v10, (tostring(k)))

                if type(u35) ~= "table" then
                    if not u19 then
                        v12[v1] = (Roact.createElement(
                            "TextLabel",
                            {
                                BackgroundTransparency = 1,
                                Text = ("%*: %*"):format(tostring(k), (tostring(u35))),
                                TextSize = MainWindow,
                                Font = Log,
                                TextColor3 = v11,
                                Size = UDim2.new(1, 0, 0, MainWindow),
                                LayoutOrder = i,
                                TextXAlignment = Enum.TextXAlignment.Left,
                            },
                            {
                                Padding = Roact.createElement(
                                    "UIPadding",
                                    {PaddingLeft = UDim.new(0, v5 + 20)}
                                ),
                            }
                        ))
                    else
                        _, v3 = string.gsub(("%*: %*"):format(tostring(k), (tostring(u35))), "\n", "")
                        v2 = v3 + 1
                        v12[v1] = (Roact.createElement(
                            "TextLabel",
                            {
                                BackgroundTransparency = 1,
                                Text = ("%*: %*"):format(tostring(k), (tostring(u35))),
                                TextSize = MainWindow,
                                Font = Log,
                                TextColor3 = v11,
                                Size = UDim2.new(1, 0, 0, v2 * MainWindow + (v2 - 1) * TextFramePadding),
                                LayoutOrder = i,
                                TextXAlignment = Enum.TextXAlignment.Left,
                            },
                            {
                                Padding = Roact.createElement(
                                    "UIPadding",
                                    {PaddingLeft = UDim.new(0, v5 + 20)}
                                ),
                            }
                        ))
                    end
                elseif v10 + 1 < 3 then
                    v12[v1] = (Roact.createElement(
                        BannerButton,
                        {
                            isExpandable = true,
                            hideLines = true,
                            size = UDim2.new(1, 0, 0, MainWindow),
                            isExpanded = u35._expanded,
                            layoutOrder = i,
                            onButtonPress = function() -- Line: 218; upvalues: u35 (val), a1 (upval)
                                u35._expanded = not u35._expanded
                                a1:setState({})
                            end,
                        },
                        {
                            Label = Roact.createElement(
                                "TextLabel",
                                {
                                    BackgroundTransparency = 1,
                                    Text = ("%*: {...}"):format((tostring(k))),
                                    TextSize = MainWindow,
                                    Font = Log,
                                    TextColor3 = v11,
                                    Size = UDim2.new(1, -(v5 + 20), 1, 0),
                                    Position = UDim2.fromOffset(v5 + 20, 0),
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                }
                            ),
                        }
                    ))

                    if u35._expanded then
                        addContextEntries(v12, u35, v11, v10 + 1, v9)
                    end
                elseif not u19 then
                    v12[v1] = (Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            Text = ("%*: %*"):format(tostring(k), (tostring(u35))),
                            TextSize = MainWindow,
                            Font = Log,
                            TextColor3 = v11,
                            Size = UDim2.new(1, 0, 0, MainWindow),
                            LayoutOrder = i,
                            TextXAlignment = Enum.TextXAlignment.Left,
                        },
                        {
                            Padding = Roact.createElement(
                                "UIPadding",
                                {PaddingLeft = UDim.new(0, v5 + 20)}
                            ),
                        }
                    ))
                else
                    _, v3 = string.gsub(("%*: %*"):format(tostring(k), (tostring(u35))), "\n", "")
                    v2 = v3 + 1
                    v12[v1] = (Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            Text = ("%*: %*"):format(tostring(k), (tostring(u35))),
                            TextSize = MainWindow,
                            Font = Log,
                            TextColor3 = v11,
                            Size = UDim2.new(1, 0, 0, v2 * MainWindow + (v2 - 1) * TextFramePadding),
                            LayoutOrder = i,
                            TextXAlignment = Enum.TextXAlignment.Left,
                        },
                        {
                            Padding = Roact.createElement(
                                "UIPadding",
                                {PaddingLeft = UDim.new(0, v5 + 20)}
                            ),
                        }
                    ))
                end
            end
        end

        local v13 = logData:iterator()
        local v14 = v13:next()

        while v14 do
            local u32 = v14
            Message = u32.Message
            CharCount = u32.CharCount
            Y = u32.Dims.Y

            if wordWrap and v11 > 0 then
                Y = math.ceil(u32.Dims.Y * (math.ceil(u32.Dims.X / v11)))
            end

            v5 = 0

            if u32.Context then
                v5 = MainWindow + TextFramePadding

                if u32.Expanded then
                    v5 = v5 + (countContextLines(u32.Context, 0)) * (MainWindow + TextFramePadding)
                end
            end

            v6 = Y + v5
            v3 = v3 + 1

            if canvasPos.Y <= v4 + v6 then
                if v1 < absSize.Y then
                    Text = Constants.Color.Text
                    Info = ""

                    if u32.Type == Enum.MessageType.MessageOutput.Value then
                        Text = Constants.Color.Text
                    elseif u32.Type == Enum.MessageType.MessageInfo.Value then
                        Text = Constants.Color.HighlightBlue
                        Info = Constants.Image.Info
                    elseif u32.Type == Enum.MessageType.MessageWarning.Value then
                        Text = Constants.Color.WarningYellow
                        Info = Constants.Image.Warning
                    elseif u32.Type == Enum.MessageType.MessageError.Value then
                        Text = Constants.Color.ErrorRed
                        Info = Constants.Image.Error
                    end

                    v8 = {}

                    if u32.Context then
                        v8.Layout = Roact.createElement(
                            "UIListLayout",
                            {
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                Padding = UDim.new(0, TextFramePadding),
                            }
                        )
                        v8.Header = Roact.createElement(
                            BannerButton,
                            {
                                isExpandable = true,
                                layoutOrder = 0,
                                hideLines = true,
                                size = UDim2.new(1, 0, 0, MainWindow),
                                isExpanded = u32.Expanded,
                                onButtonPress = function() -- Line: 176; upvalues: u32 (val), a1 (val)
                                    u32.Expanded = not u32.Expanded
                                    a1:setState({})
                                end,
                            },
                            {
                                Label = Roact.createElement(
                                    "TextLabel",
                                    {
                                        Text = "Context: {...}",
                                        BackgroundTransparency = 1,
                                        TextSize = MainWindow,
                                        Font = Log,
                                        TextColor3 = Text,
                                        Size = UDim2.new(1, -20, 1, 0),
                                        Position = UDim2.fromOffset(20, 0),
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                    }
                                ),
                            }
                        )

                        if u32.Expanded then
                            addContextEntries(
                                v8,
                                u32.Context,
                                Text,
                                0,
                                {i = 0}
                            )
                        end
                    end

                    createElement_4 = Roact.createElement
                    v9 = {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, v6),
                        LayoutOrder = v3,
                    }
                    v10 = {
                        image = Roact.createElement(
                            "ImageLabel",
                            {
                                BackgroundTransparency = 1,
                                Image = Info,
                                Size = UDim2.new(0, IconHeight, 0, IconHeight),
                                Position = UDim2.new(0, IconHeight / 4, 0, (MainWindow - IconHeight) / 2),
                            }
                        ),
                        msg = Roact.createElement(
                            "TextLabel",
                            {
                                BackgroundTransparency = 1,
                                Text = Message,
                                TextColor3 = Text,
                                TextSize = MainWindow,
                                Font = Log,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                TextWrapped = wordWrap,
                                Size = UDim2.new(1, 0, 0, Y),
                                Position = UDim2.new(0, TextFrameHeight, 0, 0),
                            }
                        ),
                    }
                    Context = u32.Context
                        and Roact.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                Size = UDim2.new(1, -TextFrameHeight, 0, v5),
                                Position = UDim2.new(0, TextFrameHeight, 0, Y + TextFramePadding),
                            },
                            v8
                        )
                    v10.context = Context
                    v2[v3] = (createElement_4("Frame", v9, v10))
                end

                if not (v12 < 0) then
                    v1 = v1 + v6 + TextFramePadding
                else
                    v12 = v4
                end
            end

            v4 = v4 + v6 + TextFramePadding

            if not (CharCount < MaxStringSize) then
                v7 = string.format(" -- Could not display entire %d character message because message exceeds max displayable length of %d", CharCount, MaxStringSize)
                v14 = {
                    Message = v7,
                    CharCount = #v7,
                    Type = u32.Type,
                    Dims = TextService:GetTextSize(v7, MainWindow, Log, (Vector2.new())),
                }
            else
                v14 = v13:next()
            end
        end

        v2.UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, TextFramePadding),
            }
        )
        v2.WindowingPadding = Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.new(1, 0, 0, v12)}
        )
    end

    local createElement_10 = Roact.createElement
    v1 = {
        Size = size,
        BackgroundTransparency = 1,
        VerticalScrollBarInset = 1,
        ScrollBarThickness = 6,
        CanvasSize = UDim2.new(0, 0, 0, v4),
        CanvasPosition = canvasPos,
        LayoutOrder = layoutOrder,
    }
    v1[Roact.Ref] = a1.ref

    return createElement_10("ScrollingFrame", v1, v2)
end

return v1