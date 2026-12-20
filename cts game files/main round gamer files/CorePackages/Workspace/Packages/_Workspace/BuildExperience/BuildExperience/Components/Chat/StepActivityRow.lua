-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.StepActivityRow
-- Decompile time: 28.63 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local Markdown = require(Parent.Markdown)
local React = require(Parent.React)
local ChatScrollAnchorContext = require(BuildExperience.Chat.ChatScrollAnchorContext)
local FFlagBuildExperienceStepTextAnimation = require(BuildExperience.Flags.FFlagBuildExperienceStepTextAnimation)
local FFlagBuildExperienceTurnWorkTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceTurnWorkTelemetry)
local TurnWorkTelemetryContext = require(BuildExperience.Chat.TurnWorkTelemetryContext)
local FFlagBuildExperienceChatAccordionScrollAnchor = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local HeightReveal = if not FFlagBuildExperienceStepTextAnimation then
    nil
else
    require(script.Parent.HeightReveal)
local escapeRichText = require(BuildExperience.utils.escapeRichText)
local getMarkdownRendererProps = require(BuildExperience.utils.getMarkdownRendererProps)

require(BuildExperience.Chat.chatTypes)

local MarkdownViewer = Markdown.Components.MarkdownViewer
local Icon = Foundation.Icon
local Progress = Foundation.Progress
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local ProgressShape = Foundation.Enums.ProgressShape
local ProgressSize = Foundation.Enums.ProgressSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

local function colorToHex(a1) -- Line: 66
    return (("#%*"):format((a1.Color3:ToHex())))
end

local function getBodyText(a1, a2) -- Line: 73; upvalues: escapeRichText (val); types: a1: string?, a2: table?
    if a2 ~= nil and #a2 ~= 0 then
        local v1
        local v2 = {}

        if a1 ~= nil then
            table.insert(v2, (escapeRichText(a1)))
        end

        local v3 = nil
        local v4 = nil

        for i, j in a2, v3, v4 do
            v1 = {(("<b>%*</b>"):format((escapeRichText(j.question))))}

            for k, n in j.answers do
                table.insert(v1, (("<font transparency=\"0.3\">%*</font>"):format((escapeRichText(n)))))
            end

            table.insert(v2, (table.concat(v1, "\n")))
        end

        return table.concat(v2, "\n\n")
    end

    return a1
end

return function(a1)
    -- Line: 92
    -- upvalues: Foundation (val), React (val), getBodyText (val), getMarkdownRendererProps (val)
    -- upvalues: FFlagBuildExperienceChatAccordionScrollAnchor (val), ChatScrollAnchorContext (val)
    -- upvalues: FFlagBuildExperienceTurnWorkTelemetry (val), TurnWorkTelemetryContext (val), escapeRichText (val)
    -- upvalues: FFlagBuildExperienceStepTextAnimation (val), View (val), Text (val), MarkdownViewer (val)
    -- upvalues: StateLayerAffordance (val), Icon (val), IconName (val), IconSize (val), Progress (val)
    -- upvalues: ProgressShape (val), ProgressSize (val), HeightReveal (val)
    -- types: a1: table
    local createElement, v1, v2, v3, v4
    local u4 = Foundation.Hooks.useTokens()
    local v5 = React.useBinding(0)
    local Size_500 = u4.Size.Size_500
    local body = a1.body
    local answers = a1.answers
    local v6 = false

    if answers ~= nil then
        v6 = #answers > 0
    end

    local v7 = getBodyText(body, answers)
    local markdown = a1.markdown
    local v8 = true

    if v7 == nil then
        v8 = markdown ~= nil
    end

    local v9 = {u4}
    local v10 = React.useMemo(
        function() -- Line: 102; upvalues: getMarkdownRendererProps (upval), u4 (val)
            return getMarkdownRendererProps(u4, u4.Color.Content.Muted)
        end,
        v9
    )
    local u40 = a1.isExpanded == true
    local onToggle = a1.onToggle
    local u48 = if not FFlagBuildExperienceChatAccordionScrollAnchor then nil else React.useRef(nil)
    local u54 = if not FFlagBuildExperienceChatAccordionScrollAnchor then
        nil
    else
        React.useContext(ChatScrollAnchorContext)
    local u60 = if not FFlagBuildExperienceTurnWorkTelemetry then
        nil
    else
        React.useContext(TurnWorkTelemetryContext)
    local index = a1.index

    if FFlagBuildExperienceTurnWorkTelemetry then
        local u75 = u40 and v8
        local u79 = React.useRef(index)
        u79.current = index
        v2 = {u60, u75}

        React.useEffect(
            function() -- Line: 124; upvalues: u60 (val), u75 (val), u79 (val)
                if u60 ~= nil and u75 then
                    local current = u79.current
                    local u7 = u60.openStepSpan(current)

                    return function() -- Line: 130; upvalues: u60 (upval), u7 (val)
                        u60.closeStepSpan(u7)
                    end
                end

                return nil
            end,
            v2
        )
    end

    local v11 = if not FFlagBuildExperienceTurnWorkTelemetry then
        {u54, onToggle}
    else
        {u54, onToggle, u60, index, u40}
    local v12 = React.useCallback(
        function()
            -- Line: 136
            -- upvalues: FFlagBuildExperienceChatAccordionScrollAnchor (upval), u54 (val), u48 (val), u60 (val)
            -- upvalues: index (val), u40 (val), onToggle (val)
            if FFlagBuildExperienceChatAccordionScrollAnchor and u54 ~= nil and u48 ~= nil then
                u54(u48.current)
            end

            if u60 ~= nil then
                u60.recordStepToggle(index, not u40)
            end

            if onToggle ~= nil then
                onToggle()
            end
        end,
        v11
    )
    v1, v11 = string.match(a1.title, "^(%S+)%s+(.*)$")
    local v13 = ("<b>%*</b>"):format((escapeRichText(v1 or a1.title)))

    if v11 ~= nil and v11 ~= "" then
        v13 = v13
            .. (" <font color=\"%*\">%*</font>"):format(("#%*"):format((u4.Color.Content.Muted.Color3:ToHex())), (escapeRichText(v11)))
    end

    if FFlagBuildExperienceStepTextAnimation then
        createElement = React.createElement
        v3 = {
            Gutter = React.createElement(
                View,
                {LayoutOrder = 1, tag = "self-stretch", Size = UDim2.fromOffset(Size_500, 0)},
                {
                    Rail = if a1.isLast ~= true then
                        React.createElement(
                            View,
                            {
                                testId = "StepActivityRow.Rail",
                                tag = "bg-shift-400",
                                AnchorPoint = Vector2.new(0.5, 0),
                                Position = UDim2.fromScale(0.5, 0),
                                Size = UDim2.new(0, 1, 1, 0),
                            }
                        )
                    else
                        if not v6 then
                            nil
                        else
                            React.createElement(
                                View,
                                {
                                    testId = "StepActivityRow.Rail",
                                    tag = "bg-shift-400",
                                    AnchorPoint = Vector2.new(0.5, 0),
                                    Position = UDim2.fromScale(0.5, 0),
                                    Size = UDim2.new(0, 1, 1, 0),
                                }
                            ),
                }
            ),
        }
        v3.Content = React.createElement(
            View,
            {LayoutOrder = 2, tag = "col gap-small fill auto-y"},
            {
                Text = if v7 == nil then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            testId = "StepActivityRow.Body",
                            tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted",
                            RichText = v6,
                            Text = v7,
                        }
                    ),
                Markdown = if markdown == nil then
                    nil
                else
                    React.createElement(
                        MarkdownViewer,
                        {
                            Markdown = markdown,
                            WrapperProps = {
                                LayoutOrder = 2,
                                tag = "col size-full-0 auto-y text-body-small content-muted",
                                testId = "StepActivityRow.Markdown",
                            },
                            MarkdownRendererProps = v10,
                        }
                    ),
            }
        )
        v2 = createElement(
            View,
            {LayoutOrder = 2, tag = "row gap-small size-full-0 auto-y padding-y-xxsmall"},
            v3
        )
    elseif not u40 then
        v2 = nil
    elseif v7 ~= nil then
        createElement = React.createElement
        v3 = {
            Gutter = React.createElement(
                View,
                {LayoutOrder = 1, tag = "self-stretch", Size = UDim2.fromOffset(Size_500, 0)},
                {
                    Rail = if a1.isLast ~= true then
                        React.createElement(
                            View,
                            {
                                testId = "StepActivityRow.Rail",
                                tag = "bg-shift-400",
                                AnchorPoint = Vector2.new(0.5, 0),
                                Position = UDim2.fromScale(0.5, 0),
                                Size = UDim2.new(0, 1, 1, 0),
                            }
                        )
                    else
                        if not v6 then
                            nil
                        else
                            React.createElement(
                                View,
                                {
                                    testId = "StepActivityRow.Rail",
                                    tag = "bg-shift-400",
                                    AnchorPoint = Vector2.new(0.5, 0),
                                    Position = UDim2.fromScale(0.5, 0),
                                    Size = UDim2.new(0, 1, 1, 0),
                                }
                            ),
                }
            ),
        }
        v3.Content = React.createElement(
            View,
            {LayoutOrder = 2, tag = "col gap-small fill auto-y"},
            {
                Text = if v7 == nil then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            testId = "StepActivityRow.Body",
                            tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted",
                            RichText = v6,
                            Text = v7,
                        }
                    ),
                Markdown = if markdown == nil then
                    nil
                else
                    React.createElement(
                        MarkdownViewer,
                        {
                            Markdown = markdown,
                            WrapperProps = {
                                LayoutOrder = 2,
                                tag = "col size-full-0 auto-y text-body-small content-muted",
                                testId = "StepActivityRow.Markdown",
                            },
                            MarkdownRendererProps = v10,
                        }
                    ),
            }
        )
        v2 = createElement(
            View,
            {LayoutOrder = 2, tag = "row gap-small size-full-0 auto-y padding-y-xxsmall"},
            v3
        )
    elseif markdown == nil then
        v2 = nil
    else
        createElement = React.createElement
        v3 = {
            Gutter = React.createElement(
                View,
                {LayoutOrder = 1, tag = "self-stretch", Size = UDim2.fromOffset(Size_500, 0)},
                {
                    Rail = if a1.isLast ~= true then
                        React.createElement(
                            View,
                            {
                                testId = "StepActivityRow.Rail",
                                tag = "bg-shift-400",
                                AnchorPoint = Vector2.new(0.5, 0),
                                Position = UDim2.fromScale(0.5, 0),
                                Size = UDim2.new(0, 1, 1, 0),
                            }
                        )
                    else
                        if not v6 then
                            nil
                        else
                            React.createElement(
                                View,
                                {
                                    testId = "StepActivityRow.Rail",
                                    tag = "bg-shift-400",
                                    AnchorPoint = Vector2.new(0.5, 0),
                                    Position = UDim2.fromScale(0.5, 0),
                                    Size = UDim2.new(0, 1, 1, 0),
                                }
                            ),
                }
            ),
        }
        v3.Content = React.createElement(
            View,
            {LayoutOrder = 2, tag = "col gap-small fill auto-y"},
            {
                Text = if v7 == nil then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            testId = "StepActivityRow.Body",
                            tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted",
                            RichText = v6,
                            Text = v7,
                        }
                    ),
                Markdown = if markdown == nil then
                    nil
                else
                    React.createElement(
                        MarkdownViewer,
                        {
                            Markdown = markdown,
                            WrapperProps = {
                                LayoutOrder = 2,
                                tag = "col size-full-0 auto-y text-body-small content-muted",
                                testId = "StepActivityRow.Markdown",
                            },
                            MarkdownRendererProps = v10,
                        }
                    ),
            }
        )
        v2 = createElement(
            View,
            {LayoutOrder = 2, tag = "row gap-small size-full-0 auto-y padding-y-xxsmall"},
            v3
        )
    end

    local createElement_7 = React.createElement
    v3 = {tag = "col size-full-0 auto-y"}
    v3.LayoutOrder = a1.LayoutOrder
    local v14 = {}
    local createElement_8 = React.createElement
    local v15 = {
        LayoutOrder = 1,
        tag = "row align-y-top gap-small size-full-0 auto-y",
        testId = "StepActivityRow.Summary",
        ref = u48,
        onActivated = if not v8 then nil else v12,
        stateLayer = {affordance = StateLayerAffordance.None},
    }
    local v16 = {}
    local createElement_9 = React.createElement
    local v17 = {
        LayoutOrder = 1,
        tag = "align-x-center align-y-center",
        Size = UDim2.fromOffset(Size_500, Size_500),
    }
    local v18 = {
        Check = if a1.isRunning == true or a1.isFailed == true then
            nil
        else
            React.createElement(
                Icon,
                {
                    testId = "StepActivityRow.Check",
                    name = IconName.Check,
                    size = IconSize.Medium,
                    style = u4.Color.Content.Default,
                }
            ),
    }
    v18.Failed = if a1.isRunning == true or a1.isFailed ~= true then
        nil
    else
        React.createElement(
            Icon,
            {
                testId = "StepActivityRow.Failed",
                name = IconName.X,
                size = IconSize.Medium,
                style = u4.Color.Content.Default,
            }
        )
    v18.Spinner = if a1.isRunning ~= true then
        nil
    else
        React.createElement(
            View,
            {tag = "auto-xy clip", GroupTransparency = v5},
            {
                Progress = React.createElement(
                    Progress,
                    {
                        testId = "StepActivityRow.Spinner",
                        shape = ProgressShape.Circle,
                        size = ProgressSize.Small,
                    }
                ),
            }
        )
    v16.Marker = createElement_9(View, v17, v18)
    v17 = {
        LayoutOrder = 2,
        RichText = true,
        testId = "StepActivityRow.Title",
        tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
        Text = v13,
    }
    v16.Title = React.createElement(Text, v17)

    if not v8 then
        v4 = nil
    else
        local createElement_15 = React.createElement
        v17 = {LayoutOrder = 3, Size = UDim2.fromOffset(u4.Size.Size_300, Size_500)}
        v18 = {}
        local createElement_16 = React.createElement
        local v19 = {
            testId = "StepActivityRow.Chevron",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
        }
        local ChevronSmallUp = if not u40 then IconName.ChevronSmallDown else IconName.ChevronSmallUp
        v19.name = ChevronSmallUp
        v19.size = IconSize.XSmall
        v19.style = u4.Color.Content.Muted
        v18.Icon = createElement_16(Icon, v19)
        v18.HitArea = React.createElement(
            View,
            {
                testId = "StepActivityRow.ChevronHitArea",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(u4.Size.Size_1000, u4.Size.Size_800),
                onActivated = v12,
                selection = {Selectable = false},
                stateLayer = {affordance = StateLayerAffordance.None},
            }
        )
        v4 = createElement_15(View, v17, v18)
    end

    v16.Chevron = v4
    v14.Step = createElement_8(View, v15, v16)
    v14.Body = if not FFlagBuildExperienceStepTextAnimation then
        v2
    else
        React.createElement(
            HeightReveal,
            {LayoutOrder = 2, isOpen = u40 and v8},
            {Body = v2}
        )
    v14.Connector = if a1.isLast == true then
        nil
    else
        React.createElement(
            View,
            {
                LayoutOrder = 3,
                tag = "align-x-center align-y-center",
                Size = UDim2.fromOffset(Size_500, u4.Size.Size_250),
            },
            {
                Line = React.createElement(
                    View,
                    {
                        testId = "StepActivityRow.Connector",
                        tag = "bg-shift-400",
                        Size = UDim2.fromOffset(1, u4.Size.Size_150),
                    }
                ),
            }
        )

    return createElement_7(View, v3, v14)
end