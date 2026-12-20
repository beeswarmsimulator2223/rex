-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PopForcePickerView
-- Decompile time: 9.30 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local PopForcePickerModel = require(script.Parent.PopForcePickerModel)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local Popover = Foundation.Popover
local IconName = Foundation.Enums.IconName
local u23 = {Transparency = 0}
u23.Color3 = Color3.fromRGB(66, 49, 17)
local u29 = {Transparency = 0}
u29.Color3 = Color3.fromRGB(255, 222, 128)
local u39 = Color3.fromRGB(255, 205, 77)

local function PickerRow(a1)
    -- Line: 50
    -- upvalues: React (val), View (val), u23 (val), u39 (val), Icon (val), IconName (val), u29 (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-small size-full-0 auto-y padding-small radius-small",
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId,
            onActivated = a1.onActivated,
            selection = {Selectable = true},
            backgroundStyle = if not a1.selected then a1.tokens.Color.Surface.Surface_100 else u23,
            stroke = {
                Color = if not a1.selected then
                    a1.tokens.Color.Stroke.Default.Color3
                else
                    u39,
                Transparency = if not a1.selected then 1 else 0,
                Thickness = a1.tokens.Stroke.Standard,
            },
        },
        {
            Choice = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = IconName.Check,
                    size = a1.tokens.Size.Size_400,
                    style = if not a1.selected then {Transparency = 1} else u29,
                    testId = a1.testId .. "-check",
                }
            ),
            Location = React.createElement(
                View,
                {LayoutOrder = 2, tag = "col fill gap-xxsmall size-0-0 auto-y"},
                {
                    Name = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "size-full-0 auto-y text-label-medium text-wrap",
                            Text = a1.name,
                            textStyle = if not a1.selected then
                                a1.tokens.Color.Content.Emphasis
                            else
                                u29,
                        }
                    ),
                    Detail = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-small text-wrap content-muted",
                            Text = a1.detail,
                        }
                    ),
                }
            ),
            Ping = if not a1.ping then
                nil
            else
                React.createElement(
                    Text,
                    {
                        LayoutOrder = 3,
                        tag = "auto-xy text-label-small",
                        Text = a1.ping,
                        textStyle = a1.pingStyle,
                    }
                ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 98
    -- upvalues: PopForcePickerModel (val), React (val), PickerRow (val), View (val), u23 (val), u39 (val), Text (val)
    -- upvalues: u29 (val), Icon (val), IconName (val), Popover (val), Foundation (val)
    -- types: a1: table
    local Muted, popCode, v1
    local tokens = a1.tokens
    local v2 = a1.forcedPop ~= ""
    local v3 = PopForcePickerModel.getDisplayCode(a1.forcedPop)
    local v4 = {
        Auto = React.createElement(
            PickerRow,
            {
                LayoutOrder = 0,
                name = "Automatic matchmaking",
                detail = "Let Roblox choose a server",
                testId = "pop-picker-auto",
                selected = not v2,
                tokens = tokens,
                onActivated = function() -- Line: 110; upvalues: a1 (val)
                    a1.onSelect("")
                end,
            }
        ),
    }
    local v5 = nil
    local v6 = nil

    for i, j in a1.rows, v5, v6 do
        Muted = if j.rttMs ~= nil then
            if not (j.rttMs < 80) then
                if not (j.rttMs < 160) then
                    tokens.Color.System.Alert
                else
                    tokens.Color.System.Warning
            else
                tokens.Color.System.Success
        else
            tokens.Color.Content.Muted
        popCode = j.popCode
        v4[popCode] = (React.createElement(
            PickerRow,
            {
                LayoutOrder = i,
                name = PopForcePickerModel.getLocationName(j.popCode),
                detail = PopForcePickerModel.getDisplayCode(j.popCode),
                ping = PopForcePickerModel.formatPing(j.rttMs),
                pingStyle = Muted,
                selected = j.popCode == a1.forcedPop,
                tokens = tokens,
                testId = "pop-picker-row-" .. j.popCode,
                onActivated = function() -- Line: 130; upvalues: a1 (val), j (val)
                    a1.onSelect(j.popCode)
                end,
            }
        ))
    end

    local createElement_2 = React.createElement
    local Fragment = React.Fragment
    local v7 = {}
    local createElement_3 = React.createElement
    local v8 = {
        testId = "pop-force-picker",
        tag = "row align-y-center gap-xsmall auto-xy padding-small radius-small",
        LayoutOrder = a1.LayoutOrder,
        ref = a1.anchorRef,
        onActivated = a1.onToggleMenu,
        selection = {Selectable = true},
        backgroundStyle = if not v2 then tokens.Color.Surface.Surface_200 else u23,
        stroke = {
            Color = if not v2 then tokens.Color.Stroke.Default.Color3 else u39,
            Transparency = if not v2 then tokens.Color.Stroke.Default.Transparency else 0,
            Thickness = tokens.Stroke.Standard,
        },
    }
    local v9 = {
        Label = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "auto-xy text-label-small",
                Text = if not v2 then if not a1.compact then "Server: Auto" else "Auto" else v3,
                textStyle = if not v2 then tokens.Color.Content.Emphasis else u29,
            }
        ),
    }
    local createElement_5 = React.createElement
    local v10 = {
        LayoutOrder = 2,
        name = IconName.ChevronSmallDown,
        size = tokens.Size.Size_400,
        style = if not v2 then tokens.Color.Content.Emphasis else u29,
    }
    v9.Chevron = createElement_5(Icon, v10)
    v7.Trigger = createElement_3(View, v8, v9)

    if not a1.isOpen then
        v1 = nil
    else
        local createElement_6 = React.createElement
        local Root = Popover.Root
        v9 = {
            Anchor = React.createElement(
                Popover.Anchor,
                {anchorRef = a1.anchorRef}
            ),
        }
        local createElement_8 = React.createElement
        local Content = Popover.Content
        v10 = {
            hasArrow = false,
            side = {
                position = Foundation.Enums.PopoverSide.Bottom,
                offset = tokens.Padding.Small,
            },
            align = Foundation.Enums.PopoverAlign.End,
            onPressedOutside = a1.onClose,
            backgroundStyle = tokens.Color.Surface.Surface_200,
            radius = Foundation.Enums.Radius.Medium,
            ref = a1.focusRef,
        }
        local v11 = {}
        local createElement_9 = React.createElement
        local ScrollView = Foundation.ScrollView
        local v12 = {
            testId = "pop-picker-menu",
            Size = UDim2.fromOffset(a1.menuSize.X, a1.menuSize.Y),
            onAbsoluteCanvasSizeChanged = a1.onCanvasSizeChanged,
        }
        v12.scroll = {
            CanvasSize = UDim2.fromOffset(0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
        }
        local v13 = {}
        local createElement_10 = React.createElement
        local v14 = {
            Title = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    Text = "Choose your server location",
                    tag = "size-full-0 auto-y text-label-large text-wrap content-emphasis",
                }
            ),
        }
        v14.Subtitle = React.createElement(
            Text,
            {
                LayoutOrder = 2,
                Text = "Server ping · lowest first",
                tag = "size-full-0 auto-y text-body-small text-wrap content-muted",
            }
        )
        v14.Rows = React.createElement(
            View,
            {
                LayoutOrder = 3,
                tag = "col gap-small size-full-0 auto-y",
                padding = UDim.new(0, tokens.Stroke.Standard),
            },
            v4
        )
        v14.More = if not a1.hasMore then
            nil
        else
            React.createElement(
                Foundation.Button,
                {
                    LayoutOrder = 4,
                    testId = "pop-picker-show-all",
                    text = if not a1.showAll then "Show all locations" else "Show closest five",
                    variant = Foundation.Enums.ButtonVariant.Utility,
                    size = Foundation.Enums.InputSize.Small,
                    onActivated = a1.onToggleShowAll,
                }
            )
        v14.Empty = if #a1.rows ~= 0 then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 5,
                    Text = "No server ping samples yet. Reopen to refresh.",
                    tag = "size-full-0 auto-y text-body-small text-wrap content-muted",
                }
            )
        v14.Error = if not a1.errorText then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 6,
                    tag = "size-full-0 auto-y text-body-small text-wrap content-alert",
                    Text = a1.errorText,
                }
            )
        v14.Hint = React.createElement(
            Text,
            {
                LayoutOrder = 7,
                Text = "Applies to all experiences until you choose Auto or restart Roblox.",
                tag = "size-full-0 auto-y text-body-small text-wrap content-muted",
            }
        )
        v13.Panel = createElement_10(
            View,
            {tag = "col gap-small size-full-0 auto-y padding-medium"},
            v14
        )
        v11.MenuScroll = createElement_9(ScrollView, v12, v13)
        v9.Content = createElement_8(Content, v10, v11)
        v1 = createElement_6(
            Root,
            {isOpen = true},
            v9
        )
    end

    v7.Menu = v1

    return createElement_2(Fragment, nil, v7)
end)