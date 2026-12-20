-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DevShell.DevShell
-- Decompile time: 0.47 ms

local createShell = require(script.createShell)
local FFlagEnableDevShell = require(script.Flags.FFlagEnableDevShell)
local FFlagEnableMemoryShell = require(script.Flags.FFlagEnableMemoryShell)
local v1 = createShell({
    host = game:DefineFastString("DevShellHost", "ws://localhost:5013"),
    enabled = FFlagEnableDevShell or FFlagEnableMemoryShell,
})

return {
    ["jest.config"] = script["jest.config"],
    start = v1.start,
    stop = v1.stop,
    isConnected = v1.isConnected,
    registerMethods = v1.registerMethods,
    FFlagEnableMemoryShell = FFlagEnableMemoryShell,
}