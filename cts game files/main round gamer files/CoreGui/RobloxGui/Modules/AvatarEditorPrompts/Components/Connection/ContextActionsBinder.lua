-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.Connection.ContextActionsBinder
-- Decompile time: 2.71 ms

local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local Parent_2 = script.Parent.Parent.Parent
local CloseOpenPrompt = require(Parent_2.Thunks.CloseOpenPrompt)
local v1 = Roact.PureComponent:extend("ContextActionsBinder")
v1.validateProps = t.strictInterface({promptOpen = t.boolean, closeOpenPrompt = t.callback})

function v1.init(a1) -- Line: 27
    a1.actionsBound = false
end

function v1:bindActions() -- Line: 31; upvalues: ContextActionService (val), GuiService (val)
    if self.actionsBound then
        return
    end

    self.actionsBound = true
    local Escape = Enum.KeyCode.Escape

    ContextActionService:BindCoreAction(
        "CloseAvatarEditorPrompt",
        function(a1, a2, a3) -- Line: 38; upvalues: GuiService (upval), self (val)
            if GuiService.MenuIsOpen or a2 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass
            end

            self.props.closeOpenPrompt()

            return Enum.ContextActionResult.Sink
        end,
        false,
        Escape
    )
end

function v1:unbindActions() -- Line: 51; upvalues: ContextActionService (val)
    if not self.actionsBound then
        return
    end

    self.actionsBound = false
    ContextActionService:UnbindCoreAction("CloseAvatarEditorPrompt")
end

function v1.didMount(a1) -- Line: 61
    if a1.props.promptOpen then
        a1:bindActions()
    end
end

function v1.render(a1) -- Line: 67
    return nil
end

function v1.didUpdate(a1, a2, a3) -- Line: 71
    if a1.props.promptOpen ~= a2.promptOpen then
        if a1.props.promptOpen then
            a1:bindActions()
            return
        end

        a1:unbindActions()
    end
end

function v1.willUnmount(a1) -- Line: 81
    if a1.actionsBound then
        a1:unbindActions()
    end
end

return RoactRodux.connect(
    function(a1) -- Line: 87
        return {promptOpen = a1.promptInfo.promptType ~= nil}
    end,
    function(a1) -- Line: 93; upvalues: CloseOpenPrompt (val)
        return {
            closeOpenPrompt = function() -- Line: 95; upvalues: a1 (val), CloseOpenPrompt (upval)
                return a1(CloseOpenPrompt)
            end,
        }
    end
)(v1)