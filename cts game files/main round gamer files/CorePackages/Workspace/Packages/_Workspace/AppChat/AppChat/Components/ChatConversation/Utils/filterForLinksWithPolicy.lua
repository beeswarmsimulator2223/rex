-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Utils.filterForLinksWithPolicy
-- Decompile time: 0.81 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local ArgCheck = require(Parent.ArgCheck)
local filterForLinks = require(script.Parent.filterForLinks)
local u14 = {
    "roblox.com",
    "sitetest%d%.robloxlabs.com",
    "gametest%d%.robloxlabs.com",
    "roblox.cn",
    "roblox.qq.com",
    "roblox%-cn.com",
}

return function(a1) -- Line: 18; upvalues: ArgCheck (val), filterForLinks (val), u14 (val)
    ArgCheck.isType(a1, "table", "filterForLinks.text")
    return filterForLinks(a1, u14)
end