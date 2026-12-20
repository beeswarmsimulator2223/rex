-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.SideNavigation.SystemMenuButton
-- Decompile time: 3.48 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local t = InGameMenuDependencies.t
local Roact = InGameMenuDependencies.Roact
local CloseMenuButton = require(script.Parent.CloseMenuButton)
local GameIconButton = require(script.Parent.GameIconButton)
local v1 = Roact.PureComponent:extend("SystemMenuButton")
v1.validateProps = t.strictInterface({
    on = t.optional(t.boolean),
    anchorPoint = t.optional(t.Vector2),
    position = t.optional(t.UDim2),
    layoutOrder = t.optional(t.integer),
    onActivated = t.callback,
    onClose = t.callback,
    canCaptureFocus = t.optional(t.boolean),
})
v1.defaultProps = {on = false, canCaptureFocus = false}

function v1:tryCaptureFocus(a2) -- Line: 28; upvalues: GuiService (val)
    if not self.props.canCaptureFocus then
        if self.props.canCaptureFocus
            and self.props.on ~= a2.on
            and self.state.isIconFocused then
            GuiService.SelectedCoreObject = self.iconRef:getValue()
        end
    elseif not a2.canCaptureFocus
        or self.props.canCaptureFocus
            and self.props.on ~= a2.on and self.state.isIconFocused then
        GuiService.SelectedCoreObject = self.iconRef:getValue()
    end
end

function v1.init(a1) -- Line: 37; upvalues: Roact (val)
    a1.iconRef = Roact.createRef()
    a1:setState({isIconFocused = false})

    function a1.onIconSelectionGained() -- Line: 44; upvalues: a1 (val)
        a1:setState({isIconFocused = true})
    end

    function a1.onIconSelectionLost() -- Line: 50; upvalues: a1 (val)
        a1:setState({isIconFocused = false})
    end
end

function v1.didMount(a1) -- Line: 57
    a1:tryCaptureFocus({canCaptureFocus = false})
end

function v1.didUpdate(a1, a2) -- Line: 62
    a1:tryCaptureFocus(a2)
end

function v1.render(a1) -- Line: 66; upvalues: Roact (val), CloseMenuButton (val), GameIconButton (val)
    local v1

    if a1.props.on then
        local createElement = Roact.createElement
        v1 = {
            onActivated = a1.props.onClose,
            layoutOrder = a1.props.layoutOrder,
            AnchorPoint = a1.props.anchorPoint,
            Position = a1.props.position,
            onSelectionGained = a1.onIconSelectionGained,
            onSelectionLost = a1.onIconSelectionLost,
        }
        v1[Roact.Ref] = a1.iconRef

        return createElement(CloseMenuButton, v1)
    end

    local createElement_2 = Roact.createElement
    v1 = {
        onActivated = a1.props.onActivated,
        layoutOrder = a1.props.layoutOrder,
        anchorPoint = a1.props.anchorPoint,
        position = a1.props.position,
        onSelectionGained = a1.onIconSelectionGained,
        onSelectionLost = a1.onIconSelectionLost,
    }
    v1[Roact.Ref] = a1.iconRef

    return createElement_2(GameIconButton, v1)
end

return v1