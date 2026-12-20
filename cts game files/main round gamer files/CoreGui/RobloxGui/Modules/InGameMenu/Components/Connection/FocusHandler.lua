-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Connection.FocusHandler
-- Decompile time: 6.27 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local t = InGameMenuDependencies.t
local Roact = InGameMenuDependencies.Roact
local Cryo = InGameMenuDependencies.Cryo
local GetFFlagIGMGamepadSelectionHistory = require(script.Parent.Parent.Parent.Flags.GetFFlagIGMGamepadSelectionHistory)
local FocusHandlerContext = require(script.Parent.FocusHandlerUtils.FocusHandlerContext)
local u26 = 1
local u31 = Roact.PureComponent:extend("FocusHandler")
local strictInterface = t.strictInterface
local v1 = {
    isFocused = t.boolean,
    didFocus = t.optional(t.callback),
    didBlur = t.optional(t.callback),
}
v1.shouldForgetPreviousSelection = GetFFlagIGMGamepadSelectionHistory() and t.optional(t.boolean)
    or nil
v1.currentHandlerId = GetFFlagIGMGamepadSelectionHistory() and t.optional(t.number) or nil
v1.candidateHandlerId = GetFFlagIGMGamepadSelectionHistory() and t.optional(t.number) or nil
v1.previousSelections = GetFFlagIGMGamepadSelectionHistory() and t.table or nil
v1.requestFocusForHandlerId = GetFFlagIGMGamepadSelectionHistory() and t.callback or nil
v1.forgetLastSelectionForHandlerId = GetFFlagIGMGamepadSelectionHistory() and t.callback or nil
v1.blurCurrentFocusHandler = GetFFlagIGMGamepadSelectionHistory() and t.callback or nil
v1[Roact.Children] = (t.optional(t.table))
u31.validateProps = strictInterface(v1)

if GetFFlagIGMGamepadSelectionHistory() then
    function u31.init(a1) -- Line: 50; upvalues: u26 (ref)
        a1.id = u26
        u26 = u26 + 1
    end
end

function u31.render(a1) -- Line: 56; upvalues: Roact (val)
    return Roact.createFragment(a1.props[Roact.Children])
end

if not GetFFlagIGMGamepadSelectionHistory() then
    function u31.didMount(a1) -- Line: 67
        if a1.props.isFocused then
            a1.props.didFocus()
        end
    end
else
    function u31.didMount(a1) -- Line: 61
        if a1.props.isFocused then
            a1.props.requestFocusForHandlerId(a1.id)
        end
    end
end

if not GetFFlagIGMGamepadSelectionHistory() then
    function u31.didUpdate(a1, a2) -- Line: 135
        if a1.props.isFocused and not a2.isFocused and a1.props.didFocus then
            a1.props.didFocus()
            return
        end

        if not a1.props.isFocused and a2.isFocused and a1.props.didBlur then
            a1.props.didBlur()
        end
    end
else
    function u31.didUpdate(a1, a2) -- Line: 75
        local shouldForgetPreviousSelection = a1.props.shouldForgetPreviousSelection
            and not a2.shouldForgetPreviousSelection
        local v1 = a1.props.previousSelections[a1.id]

        if shouldForgetPreviousSelection or v1 ~= nil and not v1:IsDescendantOf(game) then
            a1.props.forgetLastSelectionForHandlerId(a1.id)

            v1 = nil
        end

        local v2 = false

        if a1.props.candidateHandlerId ~= a1.id then
            v2 = a1.props.candidateHandlerId ~= nil
        end

        local v3 = false

        if a2.candidateHandlerId ~= a1.id then
            v3 = a2.candidateHandlerId ~= nil
        end

        local v4 = false

        if a1.props.currentHandlerId == a1.id then
            v4 = a2.currentHandlerId ~= a1.id
        end

        local v5 = false

        if a1.props.currentHandlerId == nil then
            v5 = false

            if a2.currentHandlerId ~= nil then
                v5 = a2.currentHandlerId ~= a1.id
            end
        end

        local isFocused = v5 and not v2 and a1.props.isFocused
        local isFocused_2 = not a2.isFocused and a1.props.isFocused
        local v6 = a2.isFocused and not a1.props.isFocused or v2 and not v3
        local v7 = false

        if a2.currentHandlerId == a1.id then
            v7 = a1.props.currentHandlerId ~= a1.id
        end

        if isFocused_2 or isFocused then
            a1.props.requestFocusForHandlerId(a1.id)
        elseif v4 and a1.props.didFocus then
            a1.props.didFocus(v1)
        end

        if v6 and a1.props.currentHandlerId == a1.id then
            a1.props.blurCurrentFocusHandler(a1.id, a1.props.shouldForgetPreviousSelection)
        end

        if v7 and a1.props.didBlur then
            a1.props.didBlur()
        end
    end
end

if not GetFFlagIGMGamepadSelectionHistory() then
    function u31.willUnmount(a1) -- Line: 156
        if a1.props.isFocused and a1.props.didBlur then
            a1.props.didBlur()
        end
    end
else
    function u31.willUnmount(a1) -- Line: 145
        if not a1.props.isFocused then
            a1.props.forgetLastSelectionForHandlerId(a1.id)
            return
        end

        a1.props.blurCurrentFocusHandler(a1.id, true)

        if not a1.props.didBlur then
            return
        end

        a1.props.didBlur()
    end
end

if GetFFlagIGMGamepadSelectionHistory() then
    return function(a1) -- Line: 164; upvalues: Roact (val), FocusHandlerContext (val), u31 (val), Cryo (val)
        return Roact.createElement(
            FocusHandlerContext.Consumer,
            {
                render = function(a1_2) -- Line: 166; upvalues: Roact (upval), u31 (upval), Cryo (upval), a1 (val)
                    return Roact.createElement(
                        u31,
                        Cryo.Dictionary.join(
                            a1,
                            {
                                currentHandlerId = a1_2.currentHandlerId,
                                previousSelections = a1_2.previousSelections,
                                requestFocusForHandlerId = a1_2.requestFocusForHandlerId,
                                forgetLastSelectionForHandlerId = a1_2.forgetLastSelectionForHandlerId,
                                blurCurrentFocusHandler = a1_2.blurCurrentFocusHandler,
                                candidateHandlerId = a1_2.candidateHandlerId,
                            }
                        )
                    )
                end,
            }
        )
    end
end

return u31