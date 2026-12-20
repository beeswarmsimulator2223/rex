-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Style.Style.AppFoundationThemeName
-- Decompile time: 0.45 ms

local Parent = script:FindFirstAncestor("Style").Parent
require(Parent.Foundation)

local v1, v2 = require(Parent.Signals).createSignal(nil)

return {getAppFoundationThemeName = v1, setAppFoundationThemeName = v2}