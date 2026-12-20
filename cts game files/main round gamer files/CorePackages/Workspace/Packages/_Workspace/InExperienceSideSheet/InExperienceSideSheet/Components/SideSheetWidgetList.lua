-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Components.SideSheetWidgetList
-- Decompile time: 2.56 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent

require(Parent.Chrome)

local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View
local FFlagKeepSideSheetOpenBesideMenu = (require(InExperienceSideSheet.Flags)).FFlagKeepSideSheetOpenBesideMenu

return React.memo(function(a1)
    -- Line: 25
    -- upvalues: SignalsReact (val), React (val), FFlagKeepSideSheetOpenBesideMenu (val), View (val)
    -- types: a1: table
    local id
    local v1 = SignalsReact.useSignalState(a1.integrationsGetter)

    if #v1 == 0 then
        return nil
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = a1

    for i, j in v1, v3, v4 do
        id = j.id
        v2[id] = (React.createElement(
            j.component,
            {
                layoutOrder = i,
                placement = v5.placement,
                sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then
                    nil
                else
                    j.integration.sideSheetOpenBehavior,
                firstIntegrationToFocusCallback = if i ~= 1 then nil else v5.firstIntegrationToFocusCallback,
            }
        ))
    end

    return React.createElement(
        View,
        {tag = "col size-full-0 auto-y", LayoutOrder = v5.layoutOrder},
        v2
    )
end)