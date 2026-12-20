-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.CreationFlowScreen.StepStub
-- Decompile time: 1.14 ms

local Parent = script:FindFirstAncestor("MomentsCreation").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Text = Foundation.Text
local View = Foundation.View

return function(a1) -- Line: 19; upvalues: React (val), View (val), Text (val); types: a1: string
    return function(a1_2) -- Line: 20; upvalues: React (upval), View (upval), Text (upval), a1 (val)
        return React.createElement(
            View,
            {tag = "col align-x-center align-y-center size-full"},
            {
                Label = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-body-medium text-align-x-center content-default",
                        Text = ("%* placeholder"):format(a1),
                    }
                ),
            }
        )
    end
end