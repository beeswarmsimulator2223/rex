-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Profiling.createReactProfilerContext
-- Decompile time: 1.21 ms

local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local Signal = (require(Parent.AppCommonLib)).Signal

require(script.Parent.types)

return function() -- Line: 8; upvalues: Signal (val)
    return {onRender = Signal.new(), onCommit = Signal.new()}
end