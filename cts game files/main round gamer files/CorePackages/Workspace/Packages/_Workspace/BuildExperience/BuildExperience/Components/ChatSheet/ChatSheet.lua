-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ChatSheet.ChatSheet
-- Decompile time: 0.70 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(BuildExperience.Chat.chatTypes)

local ChatSheetView = require(script.Parent.ChatSheetView)
local useChatSheetViewModel = require(script.Parent.useChatSheetViewModel)

return function(a1) -- Line: 14; upvalues: useChatSheetViewModel (val), React (val), ChatSheetView (val)
    return React.createElement(ChatSheetView, (useChatSheetViewModel(a1)))
end