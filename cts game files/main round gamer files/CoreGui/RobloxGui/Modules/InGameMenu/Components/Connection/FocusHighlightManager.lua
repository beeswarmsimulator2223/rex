-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Connection.FocusHighlightManager
-- Decompile time: 1.81 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent.Parent
local InputType = (require(Parent.Resources.Constants)).InputType
local GetFFlagIGMGamepadSelectionHistory = require(Parent.Flags.GetFFlagIGMGamepadSelectionHistory)
local FocusHandler = require(script.Parent.FocusHandler)
local v1 = Roact.PureComponent:extend("FocusHighlightManager")
v1.validateProps = t.strictInterface({menuOpen = t.boolean, inputType = t.string})

function v1.render(a1)
    -- Line: 22
    -- upvalues: GetFFlagIGMGamepadSelectionHistory (val), Roact (val), FocusHandler (val), InputType (val)
    -- upvalues: GuiService (val)
    if GetFFlagIGMGamepadSelectionHistory() then
        return Roact.createElement(
            FocusHandler,
            {
                isFocused = not a1.props.menuOpen or a1.props.inputType ~= InputType.Gamepad,
                didFocus = function() -- Line: 26; upvalues: GuiService (upval)
                    GuiService.SelectedCoreObject = nil
                end,
            }
        )
    end

    local createElement_2 = Roact.createElement
    local v1 = {}
    local menuOpen = a1.props.menuOpen and a1.props.inputType == InputType.Gamepad
    v1.isFocused = menuOpen

    function v1.didBlur() -- Line: 33; upvalues: GuiService (upval)
        GuiService.SelectedCoreObject = nil
    end

    return createElement_2(FocusHandler, v1)
end

return RoactRodux.UNSTABLE_connect2(function(a1) -- Line: 40
    return {menuOpen = a1.isMenuOpen, inputType = a1.displayOptions.inputType}
end)(v1)