-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSessionization.InExperienceSessionization
-- Decompile time: 0.85 ms

local Parent = script.Parent
local SessionServiceWrapper = (require(Parent.SessionizationUtil)).SessionServiceWrapper
local SessionType = require(script.SessionType)
local v1 = require(script.ExperienceMenuSessionManager).new(SessionServiceWrapper)

return {
    ["jest.config"] = script["jest.config"],
    SessionType = SessionType,
    ExperienceMenuSessionManagerInstance = v1,
}