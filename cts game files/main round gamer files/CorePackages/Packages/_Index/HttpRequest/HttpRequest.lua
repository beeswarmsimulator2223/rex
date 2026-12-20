-- Script path: game:GetService("CorePackages").Packages._Index.HttpRequest.HttpRequest
-- Decompile time: 0.32 ms

return {
    config = require(script.httpRequestCreator),
    requestFunctions = require(script.RequestFunctions),
    startNewSession = (require(script.HttpSession)).startNewSession,
}