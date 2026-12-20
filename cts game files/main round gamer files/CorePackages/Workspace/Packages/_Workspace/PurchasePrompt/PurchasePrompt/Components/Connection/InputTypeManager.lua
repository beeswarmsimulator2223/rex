-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.Connection.InputTypeManager
-- Decompile time: 5.47 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local UserInputService = game:GetService("UserInputService")
local Roact = require(Parent.PurchasePromptDeps).Roact
local MouseIconOverrideService = require(Parent.CoreScriptsCommon).MouseIconOverrideService
local SetGamepadEnabled = require(PurchasePrompt.Actions.SetGamepadEnabled)
local PromptState = require(PurchasePrompt.Enums.PromptState)
local connectToStore = require(PurchasePrompt.connectToStore)
local ExternalEventConnection = require(script.Parent.ExternalEventConnection)
local u35 = {
    [Enum.UserInputType.Gamepad1] = true,
    [Enum.UserInputType.Gamepad2] = true,
    [Enum.UserInputType.Gamepad3] = true,
    [Enum.UserInputType.Gamepad4] = true,
}
local v1 = Roact.Component:extend("InputTypeManager")

function v1.init(a1) -- Line: 31; upvalues: u35 (val)
    local setGamepadEnabled = a1.props.setGamepadEnabled

    function a1.dispatchOnChange(a1_2) -- Line: 34; upvalues: u35 (upval), a1 (val), setGamepadEnabled (val)
        local v1

        if not not u35[a1_2] == a1.props.gamepadEnabled then
            return
        end

        setGamepadEnabled(v1)
    end

    a1.cursorOverridden = false
end

function v1.render(a1) -- Line: 50; upvalues: Roact (val), ExternalEventConnection (val), UserInputService (val)
    return Roact.createElement(
        ExternalEventConnection,
        {event = UserInputService.LastInputTypeChanged, callback = a1.dispatchOnChange}
    )
end

function v1.didUpdate(a1, a2, a3) -- Line: 57; upvalues: PromptState (val), MouseIconOverrideService (val)
    local v1 = false

    if a2.promptState == PromptState.None then
        v1 = a1.props.promptState ~= PromptState.None
    end

    local v2 = false

    if a2.promptState ~= PromptState.None then
        v2 = a1.props.promptState == PromptState.None
    end

    local v3 = a1.props.promptState ~= PromptState.None
    local ForceHide = a1.props.gamepadEnabled and Enum.OverrideMouseIconBehavior.ForceHide
        or Enum.OverrideMouseIconBehavior.ForceShow

    if v3 and a2.gamepadEnabled ~= a1.props.gamepadEnabled then
        if a1.cursorOverridden then
            MouseIconOverrideService.pop("PurchasePromptOverrideKey")
        end

        MouseIconOverrideService.push("PurchasePromptOverrideKey", ForceHide)

        a1.cursorOverridden = true

        return
    end

    if v1 then
        MouseIconOverrideService.push("PurchasePromptOverrideKey", ForceHide)

        a1.cursorOverridden = true

        return
    end

    if v2 then
        MouseIconOverrideService.pop("PurchasePromptOverrideKey")

        a1.cursorOverridden = false
    end
end

return (connectToStore(
    function(a1) -- Line: 84
        return {promptState = a1.promptState, gamepadEnabled = a1.gamepadEnabled}
    end,
    function(a1) -- Line: 91; upvalues: SetGamepadEnabled (val)
        return {
            setGamepadEnabled = function(a1_2) -- Line: 93; upvalues: a1 (val), SetGamepadEnabled (upval)
                a1(SetGamepadEnabled(a1_2))
            end,
        }
    end
)(v1))