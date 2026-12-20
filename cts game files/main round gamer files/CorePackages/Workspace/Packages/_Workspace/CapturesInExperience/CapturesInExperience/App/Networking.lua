-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.App.Networking
-- Decompile time: 2.77 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local Lumberyak = require(Parent.Lumberyak)
local ContentSharingNetworking = require(Parent.ContentSharingNetworking)
local ShareLinksNetworking = require(Parent.ShareLinksNetworking)
local ShareLinksRodux = require(Parent.ShareLinksRodux)
local FFlagCreateMomentsToast = require(Parent_2.Flags.FFlagCreateMomentsToast)
local FFlagMomentsCaptureEndIxpEnabled = require(Parent_2.Flags.FFlagMomentsCaptureEndIxpEnabled)
local httpRequest = LuaSocialLibrariesDeps.httpRequest
local RoduxNetworking = LuaSocialLibrariesDeps.RoduxNetworking
local u36 = Lumberyak.Logger.new(nil, (require(Parent_2.Constants)).LoggerKey)
local v1 = RoduxNetworking.config({
    keyPath = "NetworkStatus",
    networkImpl = httpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 20; upvalues: u36 (val), httpRequest (val)
            u36:debug((("Request: [ requestMethod = %*, url = %* ]"):format(a2, a1)))
            return httpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
        end,
        maxRetryCount = game:DefineFastInt("CapturesMaxHttpRequestRetries", 2),
        maxWaitTime = game:DefineFastInt("CapturesMaxHttpRequestWaitTime", 8),
    }),
})
local v2 = {RoduxNetworking = v1}
v2.ContentSharingNetworking = if FFlagCreateMomentsToast then
    ContentSharingNetworking.config({roduxNetworking = v1})
else
    if not FFlagMomentsCaptureEndIxpEnabled then
        nil
    else
        ContentSharingNetworking.config({roduxNetworking = v1})
v2.ShareLinksNetworking = ShareLinksNetworking.config({roduxNetworking = v1})
v2.ShareLinksRodux = ShareLinksRodux.config({keyPath = "ShareLinks"})

return v2