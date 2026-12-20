-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SnapScroll.SnapScroll
-- Decompile time: 0.41 ms

local FFlagSnapScrollOnSnapStart = require(script.Flags.FFlagSnapScrollOnSnapStart)
local snapMath = require(script.snapMath)
local useSnapScroll = require(script.useSnapScroll)

return {
    ["jest.config"] = script["jest.config"],
    FFlagSnapScrollOnSnapStart = FFlagSnapScrollOnSnapStart,
    snapMath = snapMath,
    useSnapScroll = useSnapScroll,
    FFlagSnapScrollInputModeSwitchFix = require(script.Flags.FFlagSnapScrollInputModeSwitchFix),
    FFlagSnapScrollFocusNavInput = require(script.Flags.FFlagSnapScrollFocusNavInput),
}