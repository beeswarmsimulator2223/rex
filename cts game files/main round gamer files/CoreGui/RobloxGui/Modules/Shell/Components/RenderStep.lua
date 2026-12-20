-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.Components.RenderStep
-- Decompile time: 1.80 ms

local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local v1 = require(CorePackages.Packages.Roact).Component:extend("RenderStep")

function v1.render(a1) -- Line: 23
    return nil
end

function v1.didMount(a1) -- Line: 27; upvalues: RunService (val)
    RunService:BindToRenderStep(a1.props.name, a1.props.priority, a1.props.callback)
end

function v1.didUpdate(a1, a2) -- Line: 31; upvalues: RunService (val)
    if a1.props.callback ~= a2.callback or a1.props.name ~= a2.name then
        RunService:UnbindFromRenderStep(a2.name)
        RunService:BindToRenderStep(a1.props.name, a1.props.priority, a1.props.callback)
    end
end

function v1.willUnmount(a1) -- Line: 38; upvalues: RunService (val)
    RunService:UnbindFromRenderStep(a1.props.name)
end

return v1