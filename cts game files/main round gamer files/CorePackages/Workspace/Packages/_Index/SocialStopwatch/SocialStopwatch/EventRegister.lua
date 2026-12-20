-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialStopwatch.SocialStopwatch.EventRegister
-- Decompile time: 0.99 ms

local Events = require(script.Parent.Events)
local EventModes = require(script.Parent.EventModes)
local v1 = {}
v1[Events.TestEvent] = {mode = EventModes.Default}
v1[Events.TestStrictEvent] = {mode = EventModes.Strict}
v1[Events.CaptureShared] = {mode = EventModes.Default}
v1[Events.CaptureTaken] = {mode = EventModes.Default}
v1[Events.ProfileOpened] = {mode = EventModes.Default}
v1[Events.JoinGameCardOpened] = {mode = EventModes.Default}
v1[Events.PYMKCarouselLoaded] = {mode = EventModes.Default}
v1[Events.AFPUserTileLoadFromHomeCarousel] = {mode = EventModes.Default}
v1[Events.CustomizeNameOpened] = {mode = EventModes.Default}
v1[Events.StaticShareLinkOpened] = {mode = EventModes.Default}
v1[Events.ShareLinkOpened] = {mode = EventModes.Default}

return v1