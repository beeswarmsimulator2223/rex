-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.IGMControllerBar2
-- Decompile time: 2.10 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local ControllerBar = InGameMenuDependencies.UIBlox.App.Bar.ControllerBar
local Parent = script.Parent.Parent
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local RoactRodux = InGameMenuDependencies.RoactRodux
local Constants = require(Parent.Resources.Constants)
local IncrementControllerBar = require(Parent.Actions.IncrementControllerBar)
local DecrementControllerBar = require(Parent.Actions.DecrementControllerBar)
local v1 = Roact.PureComponent:extend("IGMControllerBar2")
v1.validateProps = t.strictInterface({
    rightHints = t.table,
    leftHint = t.table,
    incrementControllerBar = t.callback,
    decrementControllerBar = t.callback,
})

function v1.init(a1) -- Line: 24
    a1.props.incrementControllerBar()
end

function v1.willUnmount(a1) -- Line: 28
    a1.props.decrementControllerBar()
end

function v1.render(a1) -- Line: 32; upvalues: Roact (val), CoreGui (val), Constants (val), ControllerBar (val)
    return Roact.createElement(
        Roact.Portal,
        {target = CoreGui},
        {
            IGMControllerBar = Roact.createElement(
                "ScreenGui",
                {DisplayOrder = Constants.DisplayOrder.ControllerBar},
                {
                    ControllerBar = Roact.createElement(
                        ControllerBar,
                        {
                            rightHints = a1.props.rightHints,
                            leftHint = a1.props.leftHint,
                        }
                    ),
                }
            ),
        }
    )
end

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 48; upvalues: IncrementControllerBar (val), DecrementControllerBar (val)
        return {
            incrementControllerBar = function() -- Line: 50; upvalues: a1 (val), IncrementControllerBar (upval)
                a1(IncrementControllerBar())
            end,
            decrementControllerBar = function() -- Line: 53; upvalues: a1 (val), DecrementControllerBar (upval)
                a1(DecrementControllerBar())
            end,
        }
    end
)(v1)