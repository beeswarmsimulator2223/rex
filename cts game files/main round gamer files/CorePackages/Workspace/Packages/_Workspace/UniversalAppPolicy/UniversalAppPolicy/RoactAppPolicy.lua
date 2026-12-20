-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UniversalAppPolicy.UniversalAppPolicy.RoactAppPolicy
-- Decompile time: 1.14 ms

local Parent = script.Parent.Parent
local PolicyProvider = require(Parent.PolicyProvider)
local Logger = (require(Parent.Loggers)).Logger
local UniversalAppPolicy = require(script.Parent.UniversalAppPolicy)

PolicyProvider.Logger:setParent(Logger)

return UniversalAppPolicy