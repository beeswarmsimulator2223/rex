-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders.Snapshot3D.Flags
-- Decompile time: 1.07 ms

local Parent = (script:FindFirstAncestor("MomentScenes")).Parent
local SafeFlags = require(Parent.SafeFlags)

local function getEngineFeature(a1) -- Line: 10; types: a1: string
    local success, err = pcall(function() -- Line: 11; upvalues: a1 (val)
        return game:GetEngineFeature(a1)
    end)
    return success and err == true
end

local v1 = {MomentScenesSnapshot3D = SafeFlags.createGetFFlag("MomentScenesSnapshot3D")()}
local u15 = "CaptureServiceGetScreenshotCaptureObject"
local success, err = pcall(function() -- Line: 11; upvalues: u15 (val)
    return game:GetEngineFeature(u15)
end)
v1.CaptureServiceGetScreenshotCaptureObject = success and err == true
local u25 = "CaptureServiceScene3DSnapshot"
local success_2, err_2 = pcall(function() -- Line: 11; upvalues: u25 (val)
    return game:GetEngineFeature(u25)
end)
v1.CaptureServiceScene3DSnapshot = success_2 and err_2 == true

return v1