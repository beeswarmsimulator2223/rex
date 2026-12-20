-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.shareLink
-- Decompile time: 1.41 ms

local Parent = (script:FindFirstAncestor("ShareSheet")).Parent
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default

return function(a1) -- Line: 12; upvalues: default (val); types: a1: table
    default:shareUrl({context = a1.context, url = a1.url})
end