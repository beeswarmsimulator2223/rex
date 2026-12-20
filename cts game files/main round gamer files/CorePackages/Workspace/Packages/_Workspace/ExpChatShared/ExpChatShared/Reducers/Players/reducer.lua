-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Reducers.Players.reducer
-- Decompile time: 1.29 ms

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
return (require(ExpChatShared.Parent.Rodux)).combineReducers({
    byUserId = require(script.Parent.byUserId),
    byDisplayName = require(script.Parent.byDisplayName),
    byUsername = require(script.Parent.byUsername),
    charactersByUserId = if not require(ExpChatShared.Flags.getFFlagUseCharacterStore)() then
        require(script.Parent.charactersByUserId)
    else
        nil,
})