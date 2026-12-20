-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Menu.DropdownMenuList
-- Decompile time: 6.87 ms

local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local withStyle = require(Parent.Core.Style.withStyle)
local BaseMenu = require(script.Parent.BaseMenu)
local validateButtonProps = require(script.Parent.validateButtonProps)
local validateColorInfo = require(Parent.Core.Style.Validator.validateColorInfo)
local v1 = Roact.PureComponent:extend("DropdownMenuList")
v1.validateProps = t.strictInterface({
    buttonProps = validateButtonProps,
    zIndex = t.optional(t.integer),
    open = t.boolean,
    showDropShadow = t.boolean,
    fixedListHeight = t.optional(t.number),
    openPositionY = t.UDim,
    closeBackgroundVisible = t.optional(t.boolean),
    screenSize = t.Vector2,
    onDismiss = t.optional(t.callback),
    buttonSize = t.UDim2,
    menuListBackground = t.optional(validateColorInfo),
    enableTokenOverride = t.optional(t.boolean),
    selectionOrder = t.optional(t.number),
    menuPositionFixed = t.optional(t.boolean),
})
v1.defaultProps = {
    zIndex = 2,
    closeBackgroundVisible = false,
    showDropShadow = false,
    enableTokenOverride = false,
    menuPositionFixed = false,
}

function v1.init(a1) -- Line: 50
    a1:setState({visible = false, absolutePosition = Vector2.new(0, 0)})

    function a1.setAbsolutePosition(a1_2) -- Line: 56; upvalues: a1 (val)
        a1:setState({absolutePosition = a1_2.AbsolutePosition})
    end

    function a1.dismissMenu() -- Line: 62; upvalues: a1 (val)
        if a1.state.visible then
            a1:setState({visible = false})
            a1.props.onDismiss()
        end
    end
end

function v1.render(a1) -- Line: 72; upvalues: withStyle (val), GuiService (val), Roact (val), BaseMenu (val)
    return withStyle(function(a1_2)
        -- Line: 73
        -- upvalues: GuiService (upval), a1 (val), Roact (upval), BaseMenu (upval)
        local GuiInset, GuiInset_2 = GuiService:GetGuiInset()
        local v1 = a1.state.absolutePosition + GuiInset
        local v2 = 0
        local v3 = 1
        local Y = a1.props.buttonSize.Y
        local X = a1.props.buttonSize.X
        local Y_2 = a1.state.absolutePosition.Y

        if a1.props.screenSize.Y / 2 < Y_2 then
            v2 = 1
            v3 = -1
            Y = UDim.new(0, 0)
        end

        local v4 = if v3 ~= 1 then
            Y - a1.props.openPositionY
        else
            Y + a1.props.openPositionY
        local v5 = UDim2.new(0, 0, v4.Scale, v4.Offset)

        if a1.props.screenSize.X < 640 and not a1.props.menuPositionFixed then
            v2 = 1
            v5 = UDim2.new(-a1.props.buttonSize.X.Scale / 2, -v1.X + a1.props.screenSize.X / 2 - a1.props.buttonSize.X.Offset / 2, 0, a1.props.screenSize.Y - v1.Y - GuiInset_2.Y - 24)
        end

        local Transparency = a1_2.Theme.Overlay.Transparency

        if not a1.props.closeBackgroundVisible then
            Transparency = 1
        end

        local createElement = Roact.createElement
        local v6 = {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Visible = a1.state.visible,
            ZIndex = a1.props.zIndex,
        }
        v6[Roact.Change.AbsolutePosition] = a1.setAbsolutePosition
        local v7 = {}
        local createElement_2 = Roact.createElement
        local v8 = {
            ZIndex = 1,
            Text = "",
            BorderSizePixel = 0,
            BackgroundColor3 = a1_2.Theme.Overlay.Color,
            BackgroundTransparency = Transparency,
            AutoButtonColor = false,
            Selectable = false,
            Position = UDim2.fromOffset(-v1.X, -v1.Y),
            Size = UDim2.fromOffset(a1.props.screenSize.X, a1.props.screenSize.Y),
        }
        v8[Roact.Event.Activated] = a1.dismissMenu
        v7.Background = createElement_2("TextButton", v8)
        v7.PositionFrame = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                ZIndex = 2,
                Size = UDim2.fromScale(1, 1),
                Position = v5,
            },
            {
                BaseMenu = Roact.createElement(
                    BaseMenu,
                    {
                        buttonProps = a1.props.buttonProps,
                        showDropShadow = a1.props.showDropShadow,
                        fixedListHeight = a1.props.fixedListHeight,
                        width = X,
                        position = UDim2.fromScale(0, 0),
                        anchorPoint = Vector2.new(0, v2),
                        background = a1.props.menuListBackground,
                        enableTokenOverride = a1.props.enableTokenOverride,
                        selectionOrder = a1.props.selectionOrder,
                    }
                ),
            }
        )

        return createElement("Frame", v6, v7)
    end)
end

function v1.didMount(a1) -- Line: 155
    if a1.props.open then
        a1:setState({visible = true})
    end
end

function v1.didUpdate(a1, a2, a3) -- Line: 163
    if a1.props.open ~= a2.open then
        if a1.props.open then
            a1:setState({visible = true})
            return
        end

        a1:setState({visible = false})
    end
end

return v1