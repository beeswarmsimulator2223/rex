-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.KeyLabel.KeyLabel
-- Decompile time: 6.19 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local UserInputService = require(Foundation.Utility.Wrappers).Services.UserInputService
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local ReactUtils = require(Parent.ReactUtils)
local getVisualForKey = require(script.Parent.getVisualForKey)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local CircularProgressBar = require(Foundation.Components.CircularProgressBar)
local Image = require(Foundation.Components.Image)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local EventConnection = ReactUtils.EventConnection
local u60 = {holdTime = 1, resetTime = 0.5}
local u61 = {testId = "--foundation-key-label"}
local u71 = Rect.new(Vector2.new(10, 9), Vector2.new(25, 25))

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 58
        -- upvalues: withDefaults (val), u61 (val), u60 (val), useTokens (val), React (val), ReactOtter (val)
        -- upvalues: getVisualForKey (val), View (val), withCommonProps (val), Image (val), u71 (val), Text (val)
        -- upvalues: CircularProgressBar (val), EventConnection (val), UserInputService (val)
        local v1
        local u5 = withDefaults(a1, u61)
        local u11 = if not u5.holdBehavior then nil else withDefaults(u5.holdBehavior, u60)
        local v2 = useTokens()
        local u17, u18 = React.useState(nil)
        local u20 = nil
        local v3, v4 = ReactOtter.useAnimatedBinding(
            0,
            function(a1)
                -- Line: 66
                -- upvalues: u11 (val), u17 (val), u20 (ref), ReactOtter (upval), u18 (val)
                -- types: a1: number
                if u11 and a1 == 1 and u17 then
                    u20(
                        ReactOtter.ease(
                            0,
                            {
                                duration = u11.resetTime,
                                easingStyle = Enum.EasingStyle.Linear,
                            }
                        )
                    )

                    u18(nil)
                    u11.onEndHold(true)
                end
            end
        )
        local u28 = v3
        u20 = v4
        v3 = getVisualForKey(u5.keyCode)
        v4 = v3.keyVisualType == "Image"
        local createElement = React.createElement
        local v5 = withCommonProps(
            u5,
            {Size = u5.Size, ref = a2}
        )
        local v6 = {}
        local createElement_2 = React.createElement
        local v7 = {
            tag = "position-center-center anchor-center-center",
            Image = if not v4 then "icons/controls/keys/key_single" else v3.key,
            Size = v3.size,
        }
        v7.ScaleType = if v4 then nil else Enum.ScaleType.Slice
        local Emphasis = if not u17 then
            v2.Color.Content.Muted
        else
            v2.Color.Content.Emphasis
        v7.imageStyle = Emphasis
        v7.slice = if v4 then nil else {center = u71}
        local v8 = {
            CustomPadding = if v4 then nil else React.createElement(
                "UIPadding",
                {PaddingBottom = UDim.new(0, 3)}
            ),
        }

        if v4 then
            v1 = nil
        else
            local createElement_4 = React.createElement
            local v9 = {tag = "size-full-full auto-xy text-body-medium text-align-x-center", Text = v3.key}
            local Emphasis_2 = if not u17 then
                v2.Color.Content.Muted
            else
                v2.Color.Content.Emphasis
            v9.textStyle = Emphasis_2
            v1 = createElement_4(Text, v9)
        end

        v8.Text = v1
        v6.Image = createElement_2(Image, v7, v8)
        v6.Indicator = if not u11 or not (0 < u11.holdTime) then
            nil
        else
            React.createElement(
                CircularProgressBar,
                {
                    tag = "size-full-full",
                    progress = u28,
                    testId = ("%*--indicator"):format(u5.testId),
                },
                {}
            )
        v6.InputBeganConnection = if not u11 then
            nil
        else
            React.createElement(
                EventConnection,
                {
                    event = UserInputService.InputBegan,
                    callback = function(a1)
                        -- Line: 126
                        -- upvalues: u17 (val), u5 (val), u11 (val), u18 (val), u20 (ref), ReactOtter (upval), u28 (ref)
                        -- types: a1: userdata
                        if u17 then
                            return
                        end

                        if a1.KeyCode == u5.keyCode then
                            if u11.onBeginHold then
                                u11.onBeginHold()
                            end

                            if u11.holdTime == 0 then
                                u11.onEndHold(true)
                                return
                            end

                            u18(a1)

                            u20(
                                ReactOtter.ease(
                                    1,
                                    {
                                        duration = (1 - u28:getValue()) * u11.holdTime,
                                        easingStyle = Enum.EasingStyle.Linear,
                                    }
                                )
                            )
                        end
                    end,
                }
            )
        v6.InputEndedConnection = if not u11 then
            nil
        else
            React.createElement(
                EventConnection,
                {
                    event = UserInputService.InputEnded,
                    callback = function(a1)
                        -- Line: 152
                        -- upvalues: u17 (val), u11 (val), u18 (val), u20 (ref), ReactOtter (upval), u28 (ref)
                        -- types: a1: userdata
                        if a1 == u17 then
                            if u11.onEndHold then
                                u11.onEndHold(false)
                            end

                            u18(nil)

                            u20(
                                ReactOtter.ease(
                                    0,
                                    {
                                        duration = (u28:getValue()) * u11.resetTime,
                                        easingStyle = Enum.EasingStyle.Linear,
                                    }
                                )
                            )
                        end
                    end,
                }
            )

        return (createElement(View, v5, v6))
    end)
)