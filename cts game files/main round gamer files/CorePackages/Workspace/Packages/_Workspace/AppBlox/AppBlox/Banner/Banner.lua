-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.Banner.Banner
-- Decompile time: 13.84 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local BannerBadge = require(script.Parent.BannerBadge)
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local u26 = {isContained = true}
u26.width = UDim.new(1, 0)
u26.tags = {container = "col auto-y"}

return React.memo(function(a1)
    -- Line: 48
    -- upvalues: Cryo (val), u26 (val), React (val), Button (val), Foundation (val), BannerBadge (val), IconButton (val)
    -- upvalues: View (val), Icon (val), Image (val), Text (val)
    -- types: a1: table
    local v1, v2
    local u6 = Cryo.Dictionary.join(u26, a1)
    local v3 = "col auto-y"

    if u6.isContained then
        v3 = v3 .. " radius-medium padding-large stroke-standard stroke-default bg-shift-100"
    end

    local badges = u6.badges

    if badges then
        badges = #u6.badges > 0
    end

    local buttons = u6.buttons

    if buttons then
        buttons = false

        if #u6.buttons < 2 then
            buttons = not u6.image
                and not u6.body and not badges and not u6.onDismiss
        end
    end

    local useMemo = React.useMemo
    local v4 = {u6.buttons}
    local v5 = useMemo(
        function() -- Line: 63; upvalues: u6 (val), React (upval), Button (upval), Cryo (upval), Foundation (upval)
            local v1 = {}

            if u6.buttons and #u6.buttons > 0 then
                local v2

                for i, j in u6.buttons do
                    v2 = "banner-button-" .. i
                    v1[v2] = (React.createElement(
                        Button,
                        Cryo.Dictionary.join(
                            {
                                LayoutOrder = i + 1,
                                size = Foundation.Enums.InputSize.Small,
                                testId = "--banner-button-" .. i,
                            },
                            j
                        )
                    ))
                end
            end

            return v1
        end,
        v4
    )
    local useMemo_2 = React.useMemo
    local v6 = {u6.badges}
    local v7 = useMemo_2(
        function() -- Line: 80; upvalues: u6 (val), React (upval), BannerBadge (upval), Cryo (upval)
            local v1 = {}

            if u6.badges then
                local v2

                for i, v in ipairs(u6.badges) do
                    v2 = "banner-badge-" .. i
                    v1[v2] = (React.createElement(
                        BannerBadge,
                        Cryo.Dictionary.join(
                            {testId = "--banner-badge-" .. i, LayoutOrder = i + 1},
                            v
                        )
                    ))
                end
            end

            return v1
        end,
        v6
    )
    local useMemo_3 = React.useMemo
    local v8 = {u6.onDismiss, badges}
    v4 = useMemo_3(
        function()
            -- Line: 96
            -- upvalues: u6 (val), React (upval), IconButton (upval), badges (val), Foundation (upval)
            if not u6.onDismiss then
                return nil
            end

            return (React.createElement(
                IconButton,
                {
                    isCircular = true,
                    testId = if not badges then "--banner-dismiss" else "--banner-badges-dismiss",
                    LayoutOrder = if not badges then 3 else 1,
                    icon = Foundation.Enums.IconName.XSmall,
                    variant = Foundation.Enums.ButtonVariant.Utility,
                    onActivated = u6.onDismiss,
                }
            ))
        end,
        v8
    )
    local createElement = React.createElement
    local v9 = {
        testId = "--banner",
        LayoutOrder = u6.LayoutOrder,
        Size = UDim2.new(u6.width.Scale, u6.width.Offset, 0, 0),
        tag = v3,
    }
    local v10 = {}

    if not badges then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {
                tag = "row auto-y size-full-0 flex-between gap-large align-y-center padding-bottom-large",
                LayoutOrder = 2,
            },
            {
                Badges = React.createElement(
                    View,
                    {LayoutOrder = 1, testId = "--banner-badges", tag = "row auto-xy gap-small fill"},
                    v7
                ),
                Dismiss = if not v4 then
                    nil
                else
                    React.createElement(
                        View,
                        {tag = "auto-xy", LayoutOrder = 2},
                        {Dismiss = v4}
                    ),
            }
        )
    end

    v10.BadgesRow = v1
    local createElement_4 = React.createElement
    local v11 = {
        Icon = if not u6.icon or u6.image then
            nil
        else
            React.createElement(
                Icon,
                {
                    testId = "--banner-icon",
                    LayoutOrder = 1,
                    size = Foundation.Enums.IconSize.Large,
                    name = u6.icon,
                    variant = u6.iconVariant,
                    style = u6.iconStyle,
                }
            ),
    }
    v11.Image = if not u6.image then
        nil
    else
        React.createElement(
            View,
            {tag = "auto-xy flex-none bg-shift-100 radius-medium"},
            {
                Image = React.createElement(
                    Image,
                    {
                        testId = "--banner-image",
                        tag = "size-1800",
                        Image = u6.image,
                        ScaleType = Enum.ScaleType.Fit,
                    }
                ),
            }
        )
    local createElement_8 = React.createElement
    local v12 = {
        Title = React.createElement(
            Text,
            {
                testId = "--banner-title",
                tag = "auto-xy text-title-medium content-emphasis fill text-wrap text-align-x-left",
                LayoutOrder = 1,
                Text = u6.title,
            }
        ),
    }
    v12.InlineButton = if not buttons or not u6.buttons or not u6.buttons[1] then
        nil
    else
        React.createElement(
            Button,
            Cryo.Dictionary.join(
                {tag = "auto-xy shrink", LayoutOrder = 2, testId = "--banner-button-inline"},
                u6.buttons[1]
            )
        )

    if buttons then
        v2 = nil
    else
        v2 = React.createElement(
            View,
            {tag = "auto-xy col gap-large shrink", LayoutOrder = 2},
            {
                Body = if not u6.body then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            testId = "--banner-body",
                            tag = "auto-xy text-body-medium content-default text-wrap text-align-x-left",
                            LayoutOrder = 1,
                            RichText = true,
                            Text = u6.body,
                        }
                    ),
                Buttons = React.createElement(
                    View,
                    {
                        tag = "row auto-xy grow gap-small wrap",
                        LayoutOrder = 2,
                        testId = "--banner-buttons",
                    },
                    v5
                ),
            }
        )
    end

    v12.Subcontent = v2
    v11.Content = createElement_8(
        View,
        {
            LayoutOrder = 2,
            tag = {
                ["auto-xy gap-small align-x-left fill"] = true,
                ["col flex-fill"] = not buttons,
                ["row align-y-center flex-between"] = buttons,
            },
        },
        v12
    )
    v11.Dismiss = if badges then nil else v4
    v10.ContentRow = createElement_4(
        View,
        {
            LayoutOrder = 3,
            tag = {["row auto-y size-full-0 gap-large"] = true, ["align-y-center"] = buttons},
        },
        v11
    )

    return createElement(View, v9, v10)
end)