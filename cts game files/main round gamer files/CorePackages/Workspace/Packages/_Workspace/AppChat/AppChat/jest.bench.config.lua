-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat["jest.bench.config"]
-- Decompile time: 0.77 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return JestConfigs.createBenchmarkConfig(
    "AppChatBenchmarks",
    {
        setupFilesAfterEnv = {
            JestConfigs.setupFiles.UIBloxInitializer,
            JestConfigs.setupFiles.createPromiseRejectionHandler(),
            AppChat.setupJest,
            AppChat.setupLogger,
        },
    }
)