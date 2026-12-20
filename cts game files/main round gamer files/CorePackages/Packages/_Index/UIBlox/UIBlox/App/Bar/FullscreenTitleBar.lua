-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Bar.FullscreenTitleBar
-- Decompile time: 9.61 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local normalizeFontFace = require(Parent_3.Foundation).Utility.normalizeFontFace
local Roact = require(Parent_3.Roact)
local Otter = require(Parent_3.Otter)
local t = require(Parent_3.t)
local IconButton = require(Parent.Button.IconButton)
local Images = require(Parent.ImageSet.Images)
local IconSize = require(Parent.ImageSet.Enum.IconSize)
local getIconSize = require(Parent.ImageSet.getIconSize)
local ControlState = require(Parent_3.UIBlox.Core.Control.Enum.ControlState)
local withStyle = require(Parent_2.Core.Style.withStyle)
local ThreeSectionBar = require(Parent_2.Core.Bar.ThreeSectionBar)
local lerp = require(Parent_3.UIBlox.Utility.lerp)
local divideTransparency = require(Parent_3.UIBlox.Utility.divideTransparency)
local u68 = UDim2.new(0, 0, 0, -88)
local u72 = UDim2.fromOffset(0, 0)
local u73 = {frequency = 5}
local v1 = Roact.PureComponent:extend("FullscreenTitleBar")
v1.validateProps = t.strictInterface({
    title = t.string,
    isTriggered = t.optional(t.boolean),
    onDisappear = t.optional(t.callback),
    onHover = t.optional(t.callback),
    exitFullscreen = t.optional(t.callback),
    closeRoblox = t.optional(t.callback),
})

function v1.init(a1) -- Line: 58; upvalues: Roact (val), ControlState (val), u68 (val), u72 (val), Otter (val)
    local v1
    local v2, v3 = Roact.createBinding(if not a1.props.isTriggered then 0 else 1)
    a1.progress = v2
    local v4 = v3
    v2, v3 = Roact.createBinding(ControlState.Default)
    a1.exitControlState = v2
    a1.setExitControlState = v3
    v2, v3 = Roact.createBinding(ControlState.Default)
    a1.closeControlState = v2
    a1.setCloseControlState = v3
    a1.titleBarPosition = a1.progress:map(function(a1) -- Line: 66; upvalues: u68 (upval), u72 (upval)
        return u68:lerp(u72, a1)
    end)
    a1.progressMotor = Otter.createSingleMotor(v1)

    a1.progressMotor:onStep(v4)
end

function v1.render(a1)
    -- Line: 74
    -- upvalues: withStyle (val), lerp (val), Roact (val), ControlState (val), divideTransparency (val)
    -- upvalues: normalizeFontFace (val), IconButton (val), Images (val), IconSize (val), getIconSize (val)
    -- upvalues: ThreeSectionBar (val)
    return withStyle(function(a1_2)
        -- Line: 75
        -- upvalues: a1 (val), lerp (upval), Roact (upval), ControlState (upval), divideTransparency (upval)
        -- upvalues: normalizeFontFace (upval), IconButton (upval), Images (upval), IconSize (upval)
        -- upvalues: getIconSize (upval), ThreeSectionBar (upval)
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local BackgroundUIDefault = Theme.BackgroundUIDefault
        local TextEmphasis = Theme.TextEmphasis
        local Header2 = Font.Header2
        local u8 = Header2.RelativeSize * Font.BaseSize
        local v1 = a1.progress:map(function(a1) -- Line: 85; upvalues: BackgroundUIDefault (val), lerp (upval)
            return lerp(1, BackgroundUIDefault.Transparency, a1)
        end)
        local u26 = (Roact.joinBindings({progress = a1.progress, controlState = a1.exitControlState})):map(function(a1)
            -- Line: 93
            -- upvalues: Theme (val), ControlState (upval), lerp (upval), divideTransparency (upval)
            return lerp(1, divideTransparency(Theme.ContextualPrimaryDefault.Transparency, if a1.controlState ~= ControlState.Pressed then 1 else 2), a1.progress)
        end)
        local u38 = (Roact.joinBindings({progress = a1.progress, controlState = a1.closeControlState})):map(function(a1)
            -- Line: 102
            -- upvalues: Theme (val), ControlState (upval), lerp (upval), divideTransparency (upval)
            return lerp(1, divideTransparency(Theme.ContextualPrimaryDefault.Transparency, if a1.controlState ~= ControlState.Pressed then 1 else 2), a1.progress)
        end)
        local u44 = a1.progress:map(function(a1) -- Line: 108; upvalues: TextEmphasis (val), lerp (upval)
            return lerp(1, TextEmphasis.Transparency, a1)
        end)
        local createElement = Roact.createElement
        local v2 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = a1.titleBarPosition,
            Size = UDim2.new(1, 0, 0, 88),
        }
        local v3 = {}
        local createElement_2 = Roact.createElement
        local v4 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.new(1, 0, 0, 64),
        }
        v4[Roact.Event.MouseLeave] = a1.props.onDisappear
        v4[Roact.Event.MouseEnter] = a1.props.onHover
        v3.BarFrame = createElement_2(
            "Frame",
            v4,
            {
                ThreeSectionBar = Roact.createElement(
                    ThreeSectionBar,
                    {
                        barHeight = 64,
                        marginLeft = 20,
                        marginRight = 20,
                        BackgroundColor3 = BackgroundUIDefault.Color,
                        BackgroundTransparency = v1,
                        contentPaddingLeft = UDim.new(0, 12),
                        renderLeft = function() -- Line: 152; upvalues: getIconSize (upval), IconSize (upval), Roact (upval)
                            local v1 = getIconSize(IconSize.Medium)
                            return Roact.createFragment({
                                First = Roact.createElement(
                                    "ImageLabel",
                                    {
                                        BackgroundTransparency = 1,
                                        Size = UDim2.fromOffset(v1, v1),
                                    }
                                ),
                                Second = Roact.createElement(
                                    "ImageLabel",
                                    {
                                        BackgroundTransparency = 1,
                                        Size = UDim2.fromOffset(v1, v1),
                                    }
                                ),
                            })
                        end,
                        renderCenter = function()
                            -- Line: 113
                            -- upvalues: Roact (upval), normalizeFontFace (upval), Header2 (val), u8 (val), a1 (upval)
                            -- upvalues: TextEmphasis (val), u44 (val)
                            return Roact.createElement(
                                "TextLabel",
                                {
                                    BackgroundTransparency = 1,
                                    TextWrapped = false,
                                    FontFace = normalizeFontFace(Header2.Font),
                                    Size = UDim2.new(1, 0, 0, u8),
                                    Text = a1.props.title,
                                    TextColor3 = TextEmphasis.Color,
                                    TextSize = u8,
                                    TextTransparency = u44,
                                    TextTruncate = Enum.TextTruncate.AtEnd,
                                }
                            )
                        end,
                        contentPaddingRight = UDim.new(0, 12),
                        renderRight = function()
                            -- Line: 127
                            -- upvalues: Roact (upval), IconButton (upval), Images (upval), IconSize (upval), u26 (val)
                            -- upvalues: a1 (upval), u38 (val)
                            return Roact.createFragment({
                                ExitButton = Roact.createElement(
                                    IconButton,
                                    {
                                        layoutOrder = 1,
                                        icon = Images["icons/actions/previewShrink"],
                                        iconSize = IconSize.Medium,
                                        iconTransparency = u26,
                                        onActivated = a1.props.exitFullscreen,
                                        onStateChanged = function(a1_2, a2) -- Line: 135; upvalues: a1 (upval)
                                            a1.setExitControlState(a2)
                                        end,
                                    }
                                ),
                                CloseButton = Roact.createElement(
                                    IconButton,
                                    {
                                        layoutOrder = 2,
                                        icon = Images["icons/navigation/close"],
                                        iconSize = IconSize.Medium,
                                        iconTransparency = u38,
                                        onActivated = a1.props.closeRoblox,
                                        onStateChanged = function(a1_2, a2) -- Line: 145; upvalues: a1 (upval)
                                            a1.setCloseControlState(a2)
                                        end,
                                    }
                                ),
                            })
                        end,
                    }
                ),
            }
        )
        v3.ShadowFrame = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                BackgroundTransparency = BackgroundUIDefault.Transparency,
                BackgroundColor3 = BackgroundUIDefault.Color,
                Position = UDim2.fromOffset(0, 64),
                Size = UDim2.new(1, 0, 0, 24),
            },
            {
                UIGradient = Roact.createElement(
                    "UIGradient",
                    {
                        Rotation = 90,
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.new(0, 0, 0)),
                            (ColorSequenceKeypoint.new(1, Color3.new(0, 0, 0))),
                        }),
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0.75),
                            (NumberSequenceKeypoint.new(1, 1)),
                        }),
                    }
                ),
            }
        )

        return createElement("Frame", v2, v3)
    end)
end

function v1.didMount(a1) -- Line: 216
    a1.progressMotor:start()
end

function v1.didUpdate(a1, a2, a3) -- Line: 220; upvalues: Otter (val), u73 (val)
    if a2.isTriggered ~= a1.props.isTriggered then
        a1.progressMotor:setGoal((Otter.spring(if not a1.props.isTriggered then 0 else 1, u73)))
    end
end

function v1.willUnmount(a1) -- Line: 227
    a1.progressMotor:destroy()
end

return v1