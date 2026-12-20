-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileShareLinks.ProfileShareLinks.Networking.Networking
-- Decompile time: 1.01 ms

local Parent = (script:FindFirstAncestor("ProfileShareLinks")).Parent
return {
    ShareLinksNetworking = (require(Parent.ShareLinksNetworking)).config({roduxNetworking = require(script.Parent.configuredRoduxNetworking)}),
}