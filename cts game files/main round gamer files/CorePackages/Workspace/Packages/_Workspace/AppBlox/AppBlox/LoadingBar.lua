-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.LoadingBar
-- Decompile time: 2.50 ms

local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local Parent = (script:FindFirstAncestor("AppBlox")).Parent
local Roact = require(Parent.Roact)
local u24 = Rect.new(1, 0, 2, 3)
local v1 = Roact.Component:extend("LoadingBar")

function v1.init(a1) -- Line: 16; upvalues: Roact (val)
    a1.barRef = Roact.createRef()
end

function v1.render(a1) -- Line: 20; upvalues: Roact (val), u24 (val)
    local ZIndex = a1.props.ZIndex
    local createElement = Roact.createElement
    local v1 = {
        Image = "rbxasset://textures/ui/LuaApp/9-slice/gr-loading-indicator.png",
        ScaleType = "Slice",
        SliceCenter = u24,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = ZIndex,
    }
    v1[Roact.Ref] = a1.barRef

    return createElement("ImageLabel", v1)
end

function v1.didMount(a1) -- Line: 34; upvalues: RunService (val), Workspace (val)
    a1.connection = RunService.RenderStepped:Connect(function() -- Line: 35; upvalues: Workspace (upval), a1 (val)
        local DistributedGameTime = Workspace.DistributedGameTime
        local current = a1.barRef.current
        local v1 = (1 - math.cos(2 * DistributedGameTime * 5.026548245743669)) * 7.5
        current.Size = UDim2.new(0, v1 + 4, 0, 4)
        current.Position = UDim2.new(0.5, math.cos(DistributedGameTime * 5.026548245743669) * 40 - v1 / 2 - 2, 0.5, 0)
    end)
end

function v1.willUnmount(a1) -- Line: 48
    a1.connection:Disconnect()
end

return v1