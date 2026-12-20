-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.AgentSpecDebug.AgentSpecDebugSheet
-- Decompile time: 21.36 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildExperienceAdvancedPreviewSpecs = require(Parent.SharedFlags).FFlagBuildExperienceAdvancedPreviewSpecs
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Sheet = Foundation.Sheet
local Button = Foundation.Button
local Divider = Foundation.Divider
local Icon = Foundation.Icon
local Loading = Foundation.Loading
local RadioGroup = Foundation.RadioGroup
local Text = Foundation.Text
local TextInput = Foundation.TextInput
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local u43 = Signals.createComputed(function() -- Line: 51
    return "NotReady"
end)
local u46 = Signals.createComputed(function() -- Line: 54
    return nil
end)

local function getRows(a1) -- Line: 58; upvalues: CreatorAgentChat (val)
    local v1 = {{value = "default", title = "Default (latest)", override = "", isPinned = false}}

    if a1 ~= nil then
        local title, v2, v3, v4
        local v5 = {}
        local v6 = {}
        local v7 = {}
        local v8 = nil
        local v9 = nil

        for i, j in a1.items, v8, v9 do
            v2 = if not (j.pinned == CreatorAgentChat.PreviewSpecs.PreviewSpecPinned.Hash) then
                ("pr-%*"):format(j.prNumber)
            else
                ("pr-%*-hash"):format(j.prNumber)

            if not v7[v2] then
                v7[v2] = true
                v3 = if j.pinned == nil then v6 else v5
                v4 = {value = v2}
                title = if j.title == "" then ("PR #%*"):format(j.prNumber) else j.title
                v4.title = title
                v4.description = ("#%* · %*"):format(j.prNumber, j.override)
                v4.override = j.override
                v4.isPinned = j.pinned ~= nil

                table.insert(v3, v4)
            end
        end

        for k, n in v5 do
            table.insert(v1, n)
        end

        for m, i5 in v6 do
            if m > 25 then
                break
            end

            table.insert(v1, i5)
        end
    end

    return v1
end

local function getSelectedValue(a1, a2, a3)
    -- Line: 99
    -- upvalues: CreatorAgentChat (val)
    -- types: a1: table, a2: string, a3: string?
    if CreatorAgentChat.experimentOverride.normalize(a2) == "" then
        return "default"
    end

    local value = ""
    local v1 = nil
    local v2 = nil
    local v3, v4 = a2, a3

    for i, j in a1, v1, v2 do
        if j.value ~= "default" and j.override == v3 then
            if value == "" or j.value == v4 then
                value = j.value
            end
        end
    end

    return value
end

return function(a1)
    -- Line: 116
    -- upvalues: Foundation (val), React (val), FFlagBuildExperienceAdvancedPreviewSpecs (val), CreatorAgentChat (val)
    -- upvalues: SignalsReact (val), u43 (val), u46 (val), getRows (val), Text (val), View (val), Icon (val)
    -- upvalues: IconName (val), IconSize (val), RadioGroup (val), InputSize (val), Divider (val)
    -- upvalues: getSelectedValue (val), Loading (val), Sheet (val), TextInput (val), Button (val)
    -- types: a1: table
    local createElement_2, u31, v1, v2, v3, v4, v5, v6, value
    local v7 = Foundation.Hooks.useTokens()
    local u271, u412 = React.useState(a1.specVersion or "")
    local u382 = FFlagBuildExperienceAdvancedPreviewSpecs

    if u382 then
        u382 = a1.specName ~= nil
    end

    local u394 = nil
    local u405 = nil

    if FFlagBuildExperienceAdvancedPreviewSpecs then
        local v8
        v6, v8 = React.useState(a1.specName or "build-on-mobile")
        u394 = v6
        u405 = v8
    end

    v6, u31 = React.useState(nil)
    React.useEffect(
        function() -- Line: 129; upvalues: u31 (val), CreatorAgentChat (upval)
            u31(CreatorAgentChat.PreviewSpecs.getPreviewSpecsStore(false).refreshPreviewSpecs())
        end,
        {}
    )

    local v9 = SignalsReact.useSignalState(if v6 == nil then u43 else v6.status)
    local u51 = SignalsReact.useSignalState(if v6 == nil then u46 else v6.data)
    local v10 = {u51}
    local u272 = React.useMemo(
        function() -- Line: 135; upvalues: getRows (upval), u51 (val)
            return (getRows(u51))
        end,
        v10
    )
    local v11, u419 = React.useState(nil)
    local v12 = {u272}
    local u280 = React.useCallback(
        function(a1) -- Line: 140; upvalues: u272 (val), u412 (val), u419 (val); types: a1: string
            for i, j in u272 do
                if j.value == a1 then
                    u412(j.override)
                    u419(a1)

                    return
                end
            end
        end,
        v12
    )

    if not u382 then
        if v9 == "Ready" then
            v12 = math.ceil(v7.Typography.TitleMedium.FontSize * v7.Typography.TitleMedium.LineHeight)
            v2 = {}
            v3 = nil
            v4 = nil

            for i, j in u272, v3, v4 do
                value = j.value
                createElement_2 = React.createElement
                v5 = {
                    Row = React.createElement(
                        View,
                        {
                            LayoutOrder = 1,
                            tag = "row align-y-center gap-medium size-full-0 auto-y padding-y-small",
                            onActivated = function() -- Line: 171; upvalues: u280 (val), j (val)
                                u280(j.value)
                            end,
                        },
                        {
                            Text = React.createElement(
                                View,
                                {LayoutOrder = 1, tag = "col fill gap-xsmall auto-y"},
                                {
                                    TitleRow = React.createElement(
                                        View,
                                        {
                                            LayoutOrder = 1,
                                            tag = "row align-y-top gap-xsmall size-full-0 auto-y",
                                        },
                                        {
                                            Title = React.createElement(
                                                Text,
                                                {LayoutOrder = 2, tag = "auto-xy text-title-medium text-wrap text-align-x-left content-emphasis", Text = j.title}
                                            ),
                                            Pin = if not j.isPinned then
                                                nil
                                            else
                                                React.createElement(
                                                    View,
                                                    {LayoutOrder = 1, tag = "row align-y-center auto-x", Size = UDim2.fromOffset(0, v12)},
                                                    {Icon = React.createElement(
                                                        Icon,
                                                        {name = IconName.Pin, size = IconSize.XSmall}
                                                    )}
                                                ),
                                        }
                                    ),
                                    Description = if not j.description then
                                        nil
                                    else
                                        React.createElement(
                                            Text,
                                            {
                                                LayoutOrder = 2,
                                                tag = "auto-xy text-body-medium text-wrap text-align-x-left",
                                                Text = j.description,
                                            }
                                        ),
                                }
                            ),
                            Radio = React.createElement(
                                RadioGroup.Item,
                                {
                                    LayoutOrder = 2,
                                    label = "",
                                    size = InputSize.Medium,
                                    value = j.value,
                                }
                            ),
                        }
                    ),
                    Divider = if not (i < #u272) then nil else React.createElement(
                        Divider,
                        {LayoutOrder = 2}
                    ),
                }
                v2[value] = (createElement_2(
                    View,
                    {tag = "col size-full-0 auto-y", LayoutOrder = i},
                    v5
                ))
            end

            v1 = React.createElement(
                RadioGroup.Root,
                {
                    Selectable = false,
                    tag = "size-full-0 auto-y",
                    onValueChanged = u280,
                    value = getSelectedValue(u272, u271, v11),
                },
                {
                    Rows = React.createElement(
                        View,
                        {tag = "col size-full-0 auto-y"},
                        v2
                    ),
                }
            )
        else
            v1 = if v9 ~= "Failed" then
                React.createElement(
                    View,
                    {tag = "row align-y-center gap-small size-full-0 auto-y"},
                    {
                        Spinner = React.createElement(
                            Loading,
                            {LayoutOrder = 1, size = IconSize.Small}
                        ),
                        Label = React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                Text = "Loading previews",
                                tag = "auto-xy text-body-medium",
                            }
                        ),
                    }
                )
            else
                React.createElement(
                    Text,
                    {
                        Text = "Preview list unavailable",
                        tag = "size-full-0 auto-y text-body-small text-align-x-left content-muted",
                    }
                )
        end
    elseif u394 == "build-on-mobile-advanced" then
        v1 = React.createElement(
            Text,
            {
                Text = "Enter the published build-on-mobile-advanced preview hash below.",
                tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default",
            }
        )
    elseif v9 == "Ready" then
        v12 = math.ceil(v7.Typography.TitleMedium.FontSize * v7.Typography.TitleMedium.LineHeight)
        v2 = {}
        v3 = nil
        v4 = nil

        for k, n in u272, v3, v4 do
            value = n.value
            createElement_2 = React.createElement
            v5 = {
                Row = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        tag = "row align-y-center gap-medium size-full-0 auto-y padding-y-small",
                        onActivated = function() -- Line: 171; upvalues: u280 (val), n (val)
                            u280(n.value)
                        end,
                    },
                    {
                        Text = React.createElement(
                            View,
                            {LayoutOrder = 1, tag = "col fill gap-xsmall auto-y"},
                            {
                                TitleRow = React.createElement(
                                    View,
                                    {
                                        LayoutOrder = 1,
                                        tag = "row align-y-top gap-xsmall size-full-0 auto-y",
                                    },
                                    {
                                        Title = React.createElement(
                                            Text,
                                            {
                                                LayoutOrder = 2,
                                                tag = "auto-xy text-title-medium text-wrap text-align-x-left content-emphasis",
                                                Text = n.title,
                                            }
                                        ),
                                        Pin = if not n.isPinned then
                                            nil
                                        else
                                            React.createElement(
                                                View,
                                                {LayoutOrder = 1, tag = "row align-y-center auto-x", Size = UDim2.fromOffset(0, v12)},
                                                {Icon = React.createElement(
                                                    Icon,
                                                    {name = IconName.Pin, size = IconSize.XSmall}
                                                )}
                                            ),
                                    }
                                ),
                                Description = if not n.description then
                                    nil
                                else
                                    React.createElement(
                                        Text,
                                        {
                                            LayoutOrder = 2,
                                            tag = "auto-xy text-body-medium text-wrap text-align-x-left",
                                            Text = n.description,
                                        }
                                    ),
                            }
                        ),
                        Radio = React.createElement(
                            RadioGroup.Item,
                            {
                                LayoutOrder = 2,
                                label = "",
                                size = InputSize.Medium,
                                value = n.value,
                            }
                        ),
                    }
                ),
                Divider = if not (k < #u272) then nil else React.createElement(
                    Divider,
                    {LayoutOrder = 2}
                ),
            }
            v2[value] = (createElement_2(
                View,
                {tag = "col size-full-0 auto-y", LayoutOrder = k},
                v5
            ))
        end

        v1 = React.createElement(
            RadioGroup.Root,
            {
                Selectable = false,
                tag = "size-full-0 auto-y",
                onValueChanged = u280,
                value = getSelectedValue(u272, u271, v11),
            },
            {
                Rows = React.createElement(
                    View,
                    {tag = "col size-full-0 auto-y"},
                    v2
                ),
            }
        )
    else
        v1 = if v9 ~= "Failed" then
            React.createElement(
                View,
                {tag = "row align-y-center gap-small size-full-0 auto-y"},
                {
                    Spinner = React.createElement(
                        Loading,
                        {LayoutOrder = 1, size = IconSize.Small}
                    ),
                    Label = React.createElement(
                        Text,
                        {LayoutOrder = 2, Text = "Loading previews", tag = "auto-xy text-body-medium"}
                    ),
                }
            )
        else
            React.createElement(
                Text,
                {
                    Text = "Preview list unavailable",
                    tag = "size-full-0 auto-y text-body-small text-align-x-left content-muted",
                }
            )
    end

    return (React.createElement(
        Sheet.Root,
        {
            isOpen = true,
            preferCenterSheet = true,
            onClose = a1.onClose,
            ref = a1.focusRootRef,
            testId = a1.testId,
        },
        {
            Header = React.createElement(
                Sheet.Header,
                {hasCloseAffordance = a1.hasCloseAffordance ~= false},
                {
                    Title = React.createElement(
                        Text,
                        {Text = "Agent Spec", tag = "auto-xy text-heading-small content-emphasis"}
                    ),
                }
            ),
            Content = React.createElement(
                Sheet.Content,
                nil,
                {List = v1}
            ),
            Actions = React.createElement(
                Sheet.Actions,
                nil,
                {
                    Form = React.createElement(
                        View,
                        {tag = "col gap-small size-full-0 auto-y"},
                        {
                            SpecName = if not u382 then
                                nil
                            else
                                React.createElement(
                                    RadioGroup.Root,
                                    {
                                        LayoutOrder = 0,
                                        testId = "AgentSpecDebug.SpecName",
                                        tag = "size-full-0 auto-y",
                                        value = u394,
                                        onValueChanged = function(a1)
                                            -- Line: 280
                                            -- upvalues: u405 (ref), u412 (val), u419 (val)
                                            -- types: a1: string
                                            if a1 == "build-on-mobile" or a1 == "build-on-mobile-advanced" then
                                                u405(a1)
                                                u412("")
                                                u419(nil)
                                            end
                                        end,
                                    },
                                    {
                                        Default = React.createElement(
                                            RadioGroup.Item,
                                            {
                                                LayoutOrder = 1,
                                                label = "Default spec",
                                                value = "build-on-mobile",
                                                testId = "AgentSpecDebug.SpecName.default",
                                            }
                                        ),
                                        Advanced = React.createElement(
                                            RadioGroup.Item,
                                            {
                                                LayoutOrder = 2,
                                                label = "Advanced spec",
                                                value = "build-on-mobile-advanced",
                                                testId = "AgentSpecDebug.SpecName.advanced",
                                            }
                                        ),
                                    }
                                ),
                            Input = React.createElement(
                                TextInput,
                                {
                                    LayoutOrder = 1,
                                    label = "specVersion",
                                    placeholder = "Leave empty for latest",
                                    text = u271,
                                    width = UDim.new(1, 0),
                                    onChanged = u412,
                                }
                            ),
                            Save = React.createElement(
                                Button,
                                {
                                    LayoutOrder = 2,
                                    text = "Save",
                                    size = InputSize.Large,
                                    variant = Foundation.Enums.ButtonVariant.Emphasis,
                                    width = UDim.new(1, 0),
                                    onActivated = function() -- Line: 317; upvalues: a1 (val), u271 (val), u382 (val), u394 (ref)
                                        a1.onSave(u271, if not u382 then nil else if u394 ~= "build-on-mobile-advanced" then nil else u394)
                                        a1.onClose()
                                    end,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    ))
end