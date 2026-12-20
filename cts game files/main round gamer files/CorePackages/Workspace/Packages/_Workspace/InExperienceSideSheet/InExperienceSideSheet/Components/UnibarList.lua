-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Components.UnibarList
-- Decompile time: 2.57 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View
local GetIntegrationsStore = require(InExperienceSideSheet.Stores.GetIntegrationsStore)
local UnibarItem = require(InExperienceSideSheet.Components.UnibarItem)

local function getIntegrations(a1) -- Line: 18; upvalues: GetIntegrationsStore (val)
    return GetIntegrationsStore(a1).getUnibarIntegrations(a1)
end

return React.memo(function(a1)
    -- Line: 23
    -- upvalues: SignalsReact (val), getIntegrations (val), React (val), UnibarItem (val), View (val)
    -- types: a1: table
    local id
    local v1 = SignalsReact.useSignalState(getIntegrations)

    if #v1 == 0 then
        return nil
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in v1, v3, v4 do
        id = j.id
        v2[id] = (React.createElement(
            UnibarItem,
            {
                label = j.integration.label,
                layoutOrder = i,
                onActivated = j.activated,
                icon = j.component,
                notification = j.integration.notification,
                disableGamepadDirections = if i ~= 1 then nil else {left = true},
            }
        ))
    end

    return React.createElement(
        View,
        {tag = "auto-xy row gap-xsmall align-y-center", LayoutOrder = a1.layoutOrder},
        v2
    )
end)