-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Types.ErrorKind
-- Decompile time: 0.67 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local Utils = GenericChallenges.Utils
local addRawValueMethodToEnum = require(Utils.addRawValueMethodToEnum)
local v1 = {Unknown = "Unknown", Invalidated = "Invalidated", Abandoned = "Abandoned", LoadFailed = "LoadFailed"}
local v2 = require(Parent.enumerate)(script.Name, v1)

addRawValueMethodToEnum(v2, v1)

return v2