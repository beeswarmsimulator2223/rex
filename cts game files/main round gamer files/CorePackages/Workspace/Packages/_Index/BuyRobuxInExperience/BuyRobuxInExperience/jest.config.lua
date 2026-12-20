-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.BuyRobuxInExperience.BuyRobuxInExperience["jest.config"]
-- Decompile time: 0.32 ms

local Parent = (script:FindFirstAncestor("BuyRobuxInExperience")).Parent
return {
    displayName = "BuyRobuxInExperience",
    setupFilesAfterEnv = {(require(Parent.Dev.JestConfigs)).setupFiles.LogHandler},
}