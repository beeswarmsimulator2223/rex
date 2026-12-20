-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCompatibility.VrCompatibility
-- Decompile time: 2.61 ms

local VRReadyWrapper = require(script.VRReadyWrapper)
local RoundedCornersFrame = require(script.RoundedCornersFrame)

return {
    VRReadyWrapper = VRReadyWrapper,
    VRConstants = require(script.Constants),
    RoundedCornersFrame = RoundedCornersFrame,
    ["jest.config"] = script["jest.config"],
}