-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.Nodes.AgreementConsentsNode
-- Decompile time: 18.66 ms

local v1
local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Button = Foundation.Button
local Checkbox = Foundation.Checkbox
local Divider = Foundation.Divider
local InputLabel = Foundation.InputLabel
local ScrollView = Foundation.ScrollView
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local useTokens = Foundation.Hooks.useTokens
local InlineRichText = require(Parent.InlineRichText)
local Renderer = InlineRichText.Renderer
local LinkBehavior = InlineRichText.Enums.LinkBehavior
local prepareRichTextCopy = InlineRichText.prepareRichTextCopy

require(AmpV2Wizard.Types)

local FullPageChrome = require(AmpV2Wizard.FullPageChrome)

local function renderRow(a1, a2)
    -- Line: 71
    -- upvalues: React (val), View (val), Checkbox (val), InputSize (val), Renderer (val)
    -- types: a1: table, a2: number
    return React.createElement(
        View,
        {tag = "row align-y-top gap-medium size-full-0 auto-y", LayoutOrder = a2},
        {
            Check = React.createElement(
                Checkbox,
                {
                    label = "",
                    LayoutOrder = 1,
                    isChecked = a1.checked[a2] == true,
                    onActivated = function() -- Line: 81; upvalues: a1 (val), a2 (val)
                        a1.toggleRow(a2)
                    end,
                    size = InputSize.Medium,
                    testId = ("amp-v2-wizard-consent-row-%*"):format(a2),
                }
            ),
            Label = React.createElement(
                Renderer,
                {
                    text = a1.labels[a2],
                    textStyle = a1.textStyle,
                    fontStyle = a1.fontStyle,
                    linkerOptions = a1.linkerOptions,
                    wrapperProps = {
                        tag = "fill size-full-0 auto-y",
                        LayoutOrder = 2,
                        selection = {Selectable = false},
                        onActivated = function() -- Line: 99; upvalues: a1 (val), a2 (val)
                            a1.toggleRow(a2)
                        end,
                    },
                    nodeProps = {LINK = {showUnderline = true}},
                }
            ),
        }
    )
end

local function renderSection(a1, a2, a3, a4)
    -- Line: 112
    -- upvalues: renderRow (val), React (val), View (val), InputLabel (val)
    -- types: a1: table, a2: string, a3: boolean, a4: number
    local v1
    local v2 = {}

    for i, j in a1.rows do
        if j.isRequired == a3 then
            v1 = ("Row_%*"):format(i)
            v2[v1] = (renderRow(a1, i))
        end
    end

    if next(v2) == nil then
        return nil
    end

    return React.createElement(
        View,
        {tag = "col gap-large size-full-0 auto-y", LayoutOrder = a4},
        {
            SectionLabel = React.createElement(
                InputLabel,
                {LayoutOrder = 1, Text = a2}
            ),
            Rows = React.createElement(
                View,
                {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = 2},
                v2
            ),
        }
    )
end

return function(a1)
    -- Line: 144
    -- upvalues: useTokens (val), React (val), LinkBehavior (val), prepareRichTextCopy (val), View (val)
    -- upvalues: ScrollView (val), Text (val), Checkbox (val), InputSize (val), Divider (val), renderSection (val)
    -- upvalues: Button (val), ButtonVariant (val), FullPageChrome (val)
    local v1
    local props = a1.props
    local report = a1.report
    local v2 = useTokens()
    local rows = props.rows

    if not rows then
        rows = {}
    end

    local u260, u262 = React.useState({})
    local v3 = 0
    local v4 = 0
    local v5 = 0
    local v6 = nil
    local v7 = nil

    for i, j in rows, v6, v7 do
        if u260[i] == true then
            v5 = v5 + 1
        end

        if j.isRequired then
            v3 = v3 + 1

            if v1 then
                v4 = v4 + 1
            end
        end
    end

    local u33 = false

    if #rows > 0 then
        u33 = v5 == #rows
    end

    v6 = v4 == v3
    local v8 = {u33, rows}
    v7 = React.useCallback(
        function() -- Line: 170; upvalues: u33 (val), rows (val), u262 (val)
            local v1 = not u33
            local v2 = {}

            for i in rows do
                v2[i] = v1
            end

            u262(v2)
        end,
        v8
    )
    local v9 = React.useCallback(
        function(a1) -- Line: 179; upvalues: u262 (val); types: a1: number
            u262(function(a1_2) -- Line: 180; upvalues: a1 (val)
                local v1 = table.clone(a1_2)
                v1[a1] = not a1_2[a1]

                return v1
            end)
        end,
        {}
    )
    local v10 = {rows, u260, report}
    v8 = React.useCallback(
        function() -- Line: 187; upvalues: rows (val), u260 (val), report (val)
            local v1 = {}

            for i, j in rows do
                if u260[i] then
                    table.insert(
                        v1,
                        {id = j.id, target = j.target}
                    )
                end
            end

            report(
                "Agree",
                {acceptedRows = v1}
            )
        end,
        v10
    )
    local v11 = {report}
    v1 = React.useCallback(
        function() -- Line: 197; upvalues: report (val)
            report("Back")
        end,
        v11
    )
    v10 = React.useMemo(
        function() -- Line: 201; upvalues: LinkBehavior (upval)
            return {
                evaluateLinkBehavior = function() -- Line: 203; upvalues: LinkBehavior (upval)
                    return LinkBehavior.Webview
                end,
            }
        end,
        {}
    )
    local v12 = {rows}
    local v13 = {
        rows = rows,
        labels = React.useMemo(
            function() -- Line: 209; upvalues: rows (val), prepareRichTextCopy (upval)
                local v1
                local v2 = {}
                local v3 = nil
                local v4 = nil

                for i, j in rows, v3, v4 do
                    v1 = if type(j.label) ~= "string" then "" else prepareRichTextCopy(j.label)
                    v2[i] = v1
                end

                return v2
            end,
            v12
        ),
        checked = u260,
        toggleRow = v9,
        linkerOptions = v10,
        textStyle = v2.Color.Content.Emphasis,
        fontStyle = v2.Typography.BodyMedium,
    }
    v12 = false

    if v14.transitions ~= nil then
        v12 = v14.transitions.Back ~= nil
    end

    return React.createElement(
        FullPageChrome,
        {title = props.headerTitle, onBack = if not v12 then nil else v1},
        {
            Content = React.createElement(
                View,
                {tag = "col size-full"},
                {
                    Body = React.createElement(
                        ScrollView,
                        {
                            LayoutOrder = 1,
                            flexItem = {FlexMode = Enum.UIFlexMode.Fill},
                            Size = UDim2.fromScale(1, 0),
                            scroll = {
                                ScrollingDirection = Enum.ScrollingDirection.Y,
                                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                                CanvasSize = UDim2.fromScale(0, 1),
                            },
                        },
                        {
                            Content = React.createElement(
                                View,
                                {
                                    tag = "col gap-xlarge size-full-0 auto-y padding-x-xlarge padding-y-xlarge",
                                },
                                {
                                    Intro = React.createElement(
                                        View,
                                        {tag = "col gap-none size-full-0 auto-y", LayoutOrder = 1},
                                        {
                                            Title = React.createElement(
                                                Text,
                                                {tag = "size-full-0 auto-y text-heading-medium text-wrap text-align-x-left text-align-y-top content-emphasis", LayoutOrder = 1, Text = props.title}
                                            ),
                                            Description = React.createElement(
                                                Text,
                                                {tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-left text-align-y-top content-default", LayoutOrder = 2, Text = props.description}
                                            ),
                                        }
                                    ),
                                    ConsentToAll = React.createElement(
                                        Checkbox,
                                        {
                                            testId = "amp-v2-wizard-consent-all",
                                            LayoutOrder = 2,
                                            label = props.consentToAllLabel,
                                            isChecked = u33,
                                            onActivated = v7,
                                            size = InputSize.Medium,
                                        }
                                    ),
                                    Separator = React.createElement(
                                        Divider,
                                        {LayoutOrder = 3}
                                    ),
                                    Required = renderSection(v13, props.requiredSectionLabel, true, 4),
                                    Optional = renderSection(v13, props.optionalSectionLabel, false, 5),
                                }
                            ),
                        }
                    ),
                    Footer = React.createElement(
                        View,
                        {
                            tag = "col gap-small size-full-0 auto-y padding-x-xlarge padding-bottom-large",
                            LayoutOrder = 2,
                        },
                        {
                            Agree = React.createElement(
                                Button,
                                {
                                    LayoutOrder = 1,
                                    text = props.agreeLabel,
                                    onActivated = v8,
                                    isDisabled = not v6,
                                    variant = ButtonVariant.Emphasis,
                                    size = InputSize.Medium,
                                    width = UDim.new(1, 0),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end