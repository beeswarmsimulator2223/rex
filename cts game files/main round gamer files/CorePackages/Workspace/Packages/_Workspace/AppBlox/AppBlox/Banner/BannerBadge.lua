-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.Banner.BannerBadge
-- Decompile time: 5.09 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Icon = Foundation.Icon
local View = Foundation.View
local Text = Foundation.Text
local withDefaults = Foundation.Utility.withDefaults
local withCommonProps = Foundation.Utility.withCommonProps
local IconSize = Foundation.Enums.IconSize
local IconPosition = Foundation.Enums.IconPosition
local u25 = {testId = "--badge"}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 54
        -- upvalues: withDefaults (val), u25 (val), useTokens (val), IconSize (val), React (val), IconPosition (val)
        -- upvalues: Icon (val), View (val), withCommonProps (val), Text (val)
        local u5 = withDefaults(a1, u25)
        local v1 = useTokens()
        local XSmall = IconSize.XSmall
        local useMemo = React.useMemo
        local v2 = {u5.icon}
        local v3 = useMemo(
            function() -- Line: 61; upvalues: u5 (val), IconPosition (upval)
                if typeof(u5.icon) == "string" then
                    return {name = u5.icon, position = IconPosition.Left}
                end

                return u5.icon
            end,
            v2
        )
        local v4 = false

        if u5.text ~= nil then
            v4 = #u5.text > 0
        end

        local v5 = {
            container = {
                tag = "radius-circle row align-y-center align-x-center gap-xsmall",
                backgroundStyle = v1.Color.Shift.Shift_300,
            },
        }
        v5.text = {tag = "auto-xy text-label-small"}
        v5.content = {style = v1.Color.Content.Emphasis}

        if v4 then
            v5.container.tag = v5.container.tag .. " size-0-600 auto-x padding-x-small"
        else
            v5.container.tag = v5.container.tag .. " size-600"
        end

        local v6 = nil

        if v3 ~= nil then
            v6 = React.createElement(
                Icon,
                {
                    name = v3.name,
                    variant = v3.variant,
                    size = XSmall,
                    style = v5.content.style,
                    LayoutOrder = if v3.position ~= IconPosition.Left then 3 else 1,
                    testId = ("%*--icon"):format(u5.testId),
                }
            )
        end

        return React.createElement(
            View,
            withCommonProps(
                u5,
                {
                    backgroundStyle = v5.container.backgroundStyle,
                    tag = v5.container.tag,
                    ref = a2,
                }
            ),
            {
                Icon = v6,
                Text = if not v4 then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            RichText = true,
                            LayoutOrder = 2,
                            Text = u5.text,
                            textStyle = v5.content.style,
                            tag = v5.text.tag,
                            testId = ("%*--text"):format(u5.testId),
                        }
                    ),
            }
        )
    end)
)