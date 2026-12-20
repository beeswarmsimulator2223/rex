-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialStopwatch.SocialStopwatch
-- Decompile time: 0.42 ms

local Events = require(script.Events)
require(script.Types)

local v1 = require(script.initializeStopwatch)()

return {
    ["jest.config"] = script["jest.config"],
    Events = Events,
    Stopwatch = v1,
    TestUtils = {resetStopwatchState = v1._unsafeClearEventLog},
}