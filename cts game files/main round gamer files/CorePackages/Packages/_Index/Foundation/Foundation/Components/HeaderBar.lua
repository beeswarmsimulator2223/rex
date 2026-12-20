-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.HeaderBar
-- Decompile time: 0.51 ms

local Actions = require(script.Actions)
local Content = require(script.Content)
local Leading = require(script.Leading)

return {
    Root = require(script.HeaderBar),
    Leading = Leading,
    Trailing = require(script.Trailing),
    Content = Content,
    Actions = Actions,
}