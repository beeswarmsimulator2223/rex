-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.BuyRobuxRouting.BuyRobuxRouting["jest.config"]
-- Decompile time: 0.38 ms

local Parent = (script:FindFirstAncestor("BuyRobuxRouting")).Parent
return {
    displayName = "BuyRobuxRouting",
    setupFilesAfterEnv = {(require(Parent.Dev.JestConfigs)).setupFiles.LogHandler},
}