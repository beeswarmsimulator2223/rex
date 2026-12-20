-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.ChatVisibility
-- Decompile time: 0.96 ms

return (require((script:FindFirstAncestor("ExpChat")).Parent.Rodux)).combineReducers({
    isChatInputBarEnabled = require(script.isChatInputBarEnabled),
    isChatWindowEnabled = require(script.isChatWindowEnabled),
    isChatHotkeyEnabled = require(script.isChatHotkeyEnabled),
    isChannelBarEnabled = require(script.isChannelBarEnabled),
    transparency = require(script.transparency),
})