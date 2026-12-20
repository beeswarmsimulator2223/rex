-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Voice.VoiceEditor
-- Decompile time: 0.85 ms

local Parent = (script:FindFirstAncestor("MomentsCreation")).Parent
local React = require(Parent.React)
local VoiceEditorView = require(script.Parent.VoiceEditorView)
local useVoiceEditorViewModel = require(script.Parent.useVoiceEditorViewModel)

return function(a1) -- Line: 16; upvalues: useVoiceEditorViewModel (val), React (val), VoiceEditorView (val)
    return React.createElement(VoiceEditorView, (useVoiceEditorViewModel(a1)))
end