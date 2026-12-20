-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ControlsPage.ControlLayoutSetter
-- Decompile time: 1.56 ms

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local Parent = script.Parent.Parent.Parent
local Controls = require(Parent.Resources.Controls)
local SetControlLayout = require(Parent.Actions.SetControlLayout)
local v1 = Roact.PureComponent:extend("ControlLayoutSetter")

function v1.init(a1) -- Line: 16; upvalues: Controls (val), UserInputService (val)
    local v1 = Controls.inputToControlTypeMap[UserInputService:GetLastInputType()]

    if v1 then
        a1.props.dispatchSetControlLayout(v1)
    end
end

function v1.render(a1) -- Line: 23
    return nil
end

function v1.didMount(a1) -- Line: 27; upvalues: UserInputService (val), Controls (val)
    a1.inputChangedConnection = UserInputService.LastInputTypeChanged:Connect(function(a1_2)
        -- Line: 28
        -- upvalues: Controls (upval), a1 (val)
        local v1 = Controls.inputToControlTypeMap[a1_2]

        if v1 then
            a1.props.dispatchSetControlLayout(v1)
        end
    end)
end

function v1.willUnmount(a1) -- Line: 39
    if a1.inputChangedConnection then
        a1.inputChangedConnection:Disconnect()
    end
end

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 45; upvalues: SetControlLayout (val)
        return {
            dispatchSetControlLayout = function(a1_2) -- Line: 47; upvalues: a1 (val), SetControlLayout (upval)
                a1(SetControlLayout(a1_2))
            end,
        }
    end
)(v1)