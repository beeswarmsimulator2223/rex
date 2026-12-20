-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FloatingWindow.FloatingWindow["jest.config"]
-- Decompile time: 0.51 ms

local Parent = script.Parent.Parent
return {
    displayName = "FloatingWindow",
    setupFilesAfterEnv = {(require(Parent.Dev.JestConfigs)).setupFiles.RetryTimes},
}