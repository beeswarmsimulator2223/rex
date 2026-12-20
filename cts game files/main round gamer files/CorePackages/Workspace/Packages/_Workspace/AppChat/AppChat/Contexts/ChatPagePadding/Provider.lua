-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Contexts.ChatPagePadding.Provider
-- Decompile time: 1.04 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Context = require(script.Parent.Context)

return function(a1) -- Line: 19; upvalues: React (val), Context (val), Cryo (val); types: a1: table
    return React.createElement(
        Context.Provider,
        {
            value = Cryo.Dictionary.join(
                {top = 0, right = 12, bottom = 0, left = 12},
                a1.value
            ),
        },
        a1.children
    )
end