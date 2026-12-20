-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience
-- Decompile time: 1.30 ms

local EventManager = require(script.EventManager)
local Communication = require(script.Communication)

require(script.Types)

return {
    Constants = require(script.Constants),
    Actions = require(script.Actions),
    Analytics = require(script.Analytics),
    Utils = require(script.Utils),
    installReducer = require(script.Reducers),
    Models = require(script.Models),
    Middlewares = require(script.Middlewares),
    EventManager = EventManager,
    Communication = Communication,
    PartyAudioPlayer = require(script.Modules.PartyAudioPlayer),
}