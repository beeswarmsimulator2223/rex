-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Watermark
-- Decompile time: 0.66 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Roact = require(CorePackages.Packages.Roact)
local WatermarkComponent = require(script.WatermarkComponent)
local u18 = {}
u18.__index = u18

function u18.new() -- Line: 11; upvalues: u18 (val), Roact (val), WatermarkComponent (val), CoreGui (val)
    local v1 = setmetatable(
        {},
        u18
    )
    v1.root = Roact.createElement(WatermarkComponent)
    v1.element = Roact.mount(v1.root, CoreGui, "Watermark")

    return v1
end

return u18.new()