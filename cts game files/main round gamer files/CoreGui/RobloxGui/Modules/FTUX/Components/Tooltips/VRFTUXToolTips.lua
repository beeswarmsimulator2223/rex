-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Components.Tooltips.VRFTUXToolTips
-- Decompile time: 3.31 ms

local CorePackages = game:GetService("CorePackages")
local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
local IsVRAppBuild = require(CorePackages.Workspace.Packages.AppCommonLib).IsVRAppBuild
local React = require(CorePackages.Packages.React)
local RunService = game:GetService("RunService")
local ToolTip = require(script.Parent.ToolTip)
local LuauPolyfill = require(CorePackages.Packages.LuauPolyfill)
local u35 = {}

local function onRenderStepped(a1) -- Line: 28; upvalues: IsVRAppBuild (val), u35 (val), VRHub (val)
    if IsVRAppBuild() then
        local ControllerModel, v1

        for k, v in pairs(u35) do
            ControllerModel = VRHub:GetControllerModel(v.Button.Controller)
            v1 = nil

            if ControllerModel then
                v1 = ControllerModel:getButtonPosition(v.Button.ButtonKeycode)
            end

            if v.Part then
                if ControllerModel == nil then
                    v.Part.Position = Vector3.new(-99999, -99999, -99999)
                elseif v1 ~= nil then
                    v.Part.Position = v1
                else
                    v.Part.Position = Vector3.new(-99999, -99999, -99999)
                end
            end
        end
    end
end

function spawnTooltipPart() -- Line: 49
    local Part = Instance.new("Part")
    Part.Name = "TooltipPart"
    Part.Position = Vector3.new(0, -100, 0)
    Part.Anchored = true
    Part.CanCollide = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.10000000149011612, 0.10000000149011612, 0.10000000149011612)
    Part.Parent = game.Workspace
    local BillboardGui = Instance.new("BillboardGui")
    BillboardGui.Parent = Part
    BillboardGui.Adornee = Part
    BillboardGui.AlwaysOnTop = true
    BillboardGui.Active = false
    BillboardGui.Size = UDim2.new(1, 0, 1, 0)

    return Part
end

function showTooltipText(a1) -- Line: 69; types: a1: table
    for i, v in ipairs(a1.Part:GetDescendants()) do
        if v:IsA("TextLabel") and v.Name == "Body" then
            v.ZIndex = 10
        end
    end
end

function Tooltips(a1)
    -- Line: 77
    -- upvalues: u35 (val), React (val), RunService (val), onRenderStepped (val), LuauPolyfill (val), ToolTip (val)
    -- types: a1: table
    local v1, v2

    for k, v in pairs(a1.tooltipButtons) do
        v1 = u35
        v2 = {Button = v, Part = spawnTooltipPart()}
        v1[k] = v2
    end

    React.useEffect(
        function() -- Line: 85; upvalues: u35 (upval)
            for k, v in pairs(u35) do
                showTooltipText(v)
            end
        end,
        {}
    )

    RunService.RenderStepped:Connect(onRenderStepped)

    return React.createElement(
        "Frame",
        {},
        (LuauPolyfill.Array.map(
            u35,
            function(a1_2, a2) -- Line: 96; upvalues: React (upval), ToolTip (upval), a1 (val)
                return (React.createElement(
                    ToolTip,
                    {
                        controllerPart = a1_2.Part,
                        tooltipText = a1.tooltipButtons[a2].Text,
                    }
                ))
            end
        ))
    )
end

return Tooltips