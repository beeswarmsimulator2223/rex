-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Networking.ProfileRoduxNetworking
-- Decompile time: 0.76 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local RoduxNetworking = require(Parent.RoduxNetworking)
local httpRequest = LuaSocialLibrariesDeps.httpRequest

return (RoduxNetworking.config({
    keyPath = (require(EditProfile.Common.Constants)).RODUX_KEY .. ".NetworkStatus",
    networkImpl = httpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 11; upvalues: httpRequest (val)
            return httpRequest.requestFunctions.RequestInternal(a1, a2, a3)
        end,
        maxRetryCount = game:DefineFastInt("EditProfileMaxHttpRetries", 5),
    }),
}))