-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.Components.IconTextMenu
-- Decompile time: 5.17 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ReactOtter = require(Parent.ReactOtter)
local useSemanticTokens = require(AvatarExperienceControlBar.Hooks.useSemanticTokens)

require(AvatarExperienceControlBar.ControlBarTypes)

local IconTextButton = require(AvatarExperienceControlBar.Components.Buttons.IconTextButton)
local ColorTextButton = require(AvatarExperienceControlBar.Components.Buttons.ColorTextButton)
local u37 = game:DefineFastFlag("AXDisableControlBarMenuAnimation", false)
local u38 = {dampingRatio = 1, frequency = 5}

return function(a1)
    -- Line: 30
    -- upvalues: useSemanticTokens (val), React (val), ReactOtter (val), u38 (val), IconTextButton (val)
    -- upvalues: ColorTextButton (val), Foundation (val), u37 (val)
    -- types: a1: table
    local v1 = useSemanticTokens()
    local v2, u7 = React.useBinding(0)
    local v3, u12 = ReactOtter.useAnimatedBinding(0)
    local u17 = #a1.items > 0

    return React.createElement(
        Foundation.View,
        {
            tag = "clip",
            Name = "IconTextMenu-Animation-Container",
            Size = if not u37 then
                React.joinBindings({X = v2, Y = v3}):map(function(a1) -- Line: 95
                    return UDim2.fromOffset(a1.X, (math.round(a1.Y)))
                end)
            else
                nil,
            AutomaticSize = if not u37 then nil else Enum.AutomaticSize.XY,
            Position = a1.Position,
            AnchorPoint = a1.AnchorPoint,
            LayoutOrder = a1.LayoutOrder,
        },
        {
            MenuContent = if not (#a1.items > 0) then
                nil
            else
                React.createElement(
                    Foundation.View,
                    {
                        tag = "auto-xy clip col clip padding-xsmall gap-xsmall",
                        backgroundStyle = v1.menuBackgroundStyle,
                        cornerRadius = UDim.new(0, a1.radius or v1.defaultIconTextMenuRadius),
                        ref = React.useRef(nil),
                        onAbsoluteSizeChanged = React.useCallback(
                            function(a1)
                                -- Line: 41
                                -- upvalues: u7 (val), u12 (val), ReactOtter (upval), u17 (val), u38 (upval)
                                local AbsoluteSize = a1.AbsoluteSize
                                u7(AbsoluteSize.X)
                                u12(ReactOtter.spring(if not u17 then 0 else AbsoluteSize.Y, u38))
                            end,
                            {u17}
                        ),
                    },
                    (React.useMemo(
                        function()
                            -- Line: 47
                            -- upvalues: a1 (val), React (upval), IconTextButton (upval), ColorTextButton (upval)
                            local v1
                            local v2 = {}

                            for i, j in a1.items do
                                if j.type == "icon" then
                                    v1 = ("IconTextMenuItem-%*"):format(j.id)
                                    v2[v1] = (React.createElement(
                                        IconTextButton,
                                        {
                                            icon = j.icon,
                                            text = j.text,
                                            iconSize = j.iconSize,
                                            disabled = j.disabled,
                                            onActivated = function() -- Line: 56; upvalues: a1 (upval), j (val)
                                                if a1.onItemActivated then
                                                    a1.onItemActivated(j.id)
                                                end

                                                if j.onActivated then
                                                    j.onActivated()
                                                end
                                            end,
                                            Visible = j.visible,
                                            LayoutOrder = i,
                                        }
                                    ))
                                elseif j.type == "color" then
                                    v1 = ("IconTextMenuItem-%*"):format(j.id)
                                    v2[v1] = (React.createElement(
                                        ColorTextButton,
                                        {
                                            colors = j.colors,
                                            colorSize = j.colorSize,
                                            size = j.size,
                                            text = j.text,
                                            disabled = j.disabled,
                                            onActivated = function() -- Line: 74; upvalues: a1 (upval), j (val)
                                                if a1.onItemActivated then
                                                    a1.onItemActivated(j.id)
                                                end

                                                if j.onActivated then
                                                    j.onActivated()
                                                end
                                            end,
                                            Visible = j.visible,
                                            LayoutOrder = i,
                                        }
                                    ))
                                end
                            end

                            return v2
                        end,
                        {a1.items, a1.onItemActivated}
                    ))
                ),
        }
    )
end