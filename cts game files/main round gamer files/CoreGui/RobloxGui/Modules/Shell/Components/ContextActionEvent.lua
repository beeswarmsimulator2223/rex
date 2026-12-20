-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.Components.ContextActionEvent
-- Decompile time: 3.39 ms

local ContextActionService = game:GetService("ContextActionService")
local CorePackages = game:GetService("CorePackages")
local v1 = require(CorePackages.Packages.Roact).Component:extend("ContextActionEvent")

function v1.render(a1) -- Line: 29
    return nil
end

function v1.didMount(a1) -- Line: 33; upvalues: ContextActionService (val)
    if not a1.props.actionPriority then
        local name_2 = a1.props.name
        local callback_2 = a1.props.callback
        local binds_2 = a1.props.binds

        ContextActionService:BindCoreAction(name_2, callback_2, false, (unpack(binds_2)))

        return
    end

    local name = a1.props.name
    local callback = a1.props.callback
    local v1 = 2000 + a1.props.actionPriority
    local binds = a1.props.binds

    ContextActionService:BindCoreActionAtPriority(name, callback, false, v1, (unpack(binds)))
end

function v1.didUpdate(a1, a2) -- Line: 41; upvalues: ContextActionService (val)
    if a1.props.callback == a2.callback and a1.props.name == a2.name then
        return
    end

    ContextActionService:UnbindCoreAction(a2.name)

    if not a1.props.actionPriority then
        local name_3 = a1.props.name
        local callback_2 = a1.props.callback
        local binds_2 = a1.props.binds

        ContextActionService:BindCoreAction(name_3, callback_2, false, (unpack(binds_2)))

        return
    end

    local name_2 = a1.props.name
    local callback = a1.props.callback
    local v1 = 2000 + a1.props.actionPriority
    local binds = a1.props.binds

    ContextActionService:BindCoreActionAtPriority(name_2, callback, false, v1, (unpack(binds)))
end

function v1.willUnmount(a1) -- Line: 52; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction(a1.props.name)
end

return v1