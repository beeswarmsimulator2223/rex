-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.ChatLayout.reducer
-- Decompile time: 0.66 ms

return (require((script:FindFirstAncestor("ExpChat")).Parent.Rodux)).combineReducers({
    Alignment = require(script.Parent.alignment),
    ChatWindowSettings = require(script.Parent.windowSettings),
    ChatInputBarSettings = require(script.Parent.inputBarSettings),
    ChannelTabsSettings = require(script.Parent.channelTabsSettings),
})