-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.Collections.SduiOptionSelectorRow
-- Decompile time: 0.80 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local FFlagSduiOptionSelectorFeed = require(Parent.SharedFlags).FFlagSduiOptionSelectorFeed
local OptionSelectorFeedContext = require(script.Parent.OptionSelectorFeedContext)
local useOptionSelectorRow = require(script.Parent.useOptionSelectorRow)

return React.memo(function(a1)
    -- Line: 8
    -- upvalues: FFlagSduiOptionSelectorFeed (val), React (val), OptionSelectorFeedContext (val)
    -- upvalues: useOptionSelectorRow (val)
    return (useOptionSelectorRow(a1, if not FFlagSduiOptionSelectorFeed then nil else React.useContext(OptionSelectorFeedContext)))
end)