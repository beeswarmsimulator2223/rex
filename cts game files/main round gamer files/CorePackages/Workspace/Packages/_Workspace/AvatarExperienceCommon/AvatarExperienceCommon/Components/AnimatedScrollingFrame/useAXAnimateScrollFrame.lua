-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.AnimatedScrollingFrame.useAXAnimateScrollFrame
-- Decompile time: 0.95 ms

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local useAnimateScrollViewToSelection = require(Parent.AppBlox).useAnimateScrollViewToSelection
local v1 = game:DefineFastInt("AXAnimatedScrollingFrameScrollTimeMs", 200)
local u24 = if not (v1 > 0) then 0.2 else v1 / 1000

return function(a1, a2)
    -- Line: 12
    -- upvalues: useAnimateScrollViewToSelection (val), UserGameSettings (val), u24 (val)
    -- types: a1: table, a2: number?
    return useAnimateScrollViewToSelection(a1, if not UserGameSettings.ReducedMotion then if not a2 then u24 else a2 else 0)
end