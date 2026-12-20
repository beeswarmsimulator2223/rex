-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Reducers.CameraButton
-- Decompile time: 1.68 ms

local AvatarExperienceRodux = script:FindFirstAncestor("AvatarExperienceRodux")
local Parent = AvatarExperienceRodux.Parent
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)

require(AvatarExperienceRodux.Types.RoduxTypes)

local SetCameraButtonStatus = require(AvatarExperienceRodux.Actions.SetCameraButtonStatus)
local SetCameraButtonErrorOccurred = require(AvatarExperienceRodux.Actions.SetCameraButtonErrorOccurred)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetCameraButtonStatus.name] = function(a1, a2) -- Line: 25; upvalues: Cryo (val)
    return (Cryo.Dictionary.join(
        a1,
        {enabled = a2.status}
    ))
end

v1[SetCameraButtonErrorOccurred.name] = function(a1, a2) -- Line: 32; upvalues: Cryo (val)
    return (Cryo.Dictionary.join(
        a1,
        {errorOccurred = a2.errorOccurred}
    ))
end

return (createReducer(
    {enabled = false, errorOccurred = false},
    v1
))