-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon
-- Decompile time: 1.35 ms

local Enums = require(script.Enums)
local Actions = require(script.Actions)

require(script.Components.CarouselUserTile.CarouselUserTile)

return {
    ["jest.config"] = script["jest.config"],
    Actions = Actions,
    Components = require(script.Components),
    Enums = Enums,
    Utils = require(script.Utils),
    Hooks = require(script.Hooks),
}