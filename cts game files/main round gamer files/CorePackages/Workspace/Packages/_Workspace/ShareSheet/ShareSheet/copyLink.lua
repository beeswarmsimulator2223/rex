-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.copyLink
-- Decompile time: 0.98 ms

local Parent = (script:FindFirstAncestor("ShareSheet")).Parent
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default

return function(a1) -- Line: 12; upvalues: default (val); types: a1: table
    default:setClipboardText({context = a1.context, text = a1.url})
end