-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts["jest.config"]
-- Decompile time: 1.32 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "TrustedContacts",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        TrustedContacts.TestHelpers.NetworkImplHandler,
        JestConfigs.setupFiles.RemoveLeakedScreenGuis,
        JestConfigs.setupFiles.RetryTimes,
    },
}