-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdsEudsa.AdsEudsa.starterScript
-- Decompile time: 1.01 ms

local CoreGui = game:GetService("CoreGui")
local Parent_2 = script.Parent.Parent
local Roact = require(Parent_2.Roact)
local AdsEuDsaPromptHandler = require(script.Parent.AdsEuDsaPromptHandler)

return function() -- Line: 9; upvalues: Roact (val), AdsEuDsaPromptHandler (val), CoreGui (val)
    Roact.mount(Roact.createElement(AdsEuDsaPromptHandler), CoreGui, "AdsEuDsaPromptHandler")
end