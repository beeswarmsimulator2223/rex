-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Components.SessionActionButtons
-- Decompile time: 7.42 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local React = require(Parent.React)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local View = require(Parent.Foundation).View
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableWhatsNew = SharedFlags.FFlagEnableWhatsNew
local FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton
local isPioneerLaunch = require(Parent.PioneerUtils).isPioneerLaunch
local WhatsNewAnchor = if not FFlagEnableWhatsNew then
    nil
else
    require(Parent.WhatsNew).WhatsNewAnchor
local GetSessionActionButtonsStore = require(InExperienceSideSheet.Stores.GetSessionActionButtonsStore)
local FFlagPioneerSwitchServerNextToRespawn = require(InExperienceSideSheet.Flags).FFlagPioneerSwitchServerNextToRespawn

require(InExperienceSideSheet.Common.Types)

local buildSessionActionButtonLayout = require(InExperienceSideSheet.Utils.buildSessionActionButtonLayout)

local function getSessionActionButtonConfigs(a1)
    -- Line: 34
    -- upvalues: GetSessionActionButtonsStore (val), FFlagShowSwitchServerButton (val), isPioneerLaunch (val)
    -- upvalues: FFlagPioneerSwitchServerNextToRespawn (val)
    local v1, v2, v3
    local sessionActionButtonConfigs = GetSessionActionButtonsStore(a1).sessionActionButtonConfigs

    if FFlagShowSwitchServerButton then
        v1 = {}
        v2 = nil
        v3 = nil

        for k, n in sessionActionButtonConfigs, v2, v3 do
            if n.getIsHidden == nil or not n.getIsHidden(a1) then
                table.insert(v1, n)
            end
        end

        return v1
    end

    if isPioneerLaunch() and FFlagPioneerSwitchServerNextToRespawn then
        v1 = {}
        v2 = nil
        v3 = nil

        for i, j in sessionActionButtonConfigs, v2, v3 do
            if j.getIsHidden == nil or not j.getIsHidden(a1) then
                table.insert(v1, j)
            end
        end

        return v1
    end

    return sessionActionButtonConfigs
end

return React.memo(function(a1)
    -- Line: 50
    -- upvalues: SignalsReact (val), getSessionActionButtonConfigs (val), FFlagShowSwitchServerButton (val)
    -- upvalues: isPioneerLaunch (val), FFlagPioneerSwitchServerNextToRespawn (val)
    -- upvalues: buildSessionActionButtonLayout (val), React (val), View (val), FFlagEnableWhatsNew (val)
    -- upvalues: WhatsNewAnchor (val)
    -- types: a1: table
    local v1
    local v2 = SignalsReact.useSignalState(getSessionActionButtonConfigs)
    local v3 = v2

    if not FFlagShowSwitchServerButton and isPioneerLaunch() and not FFlagPioneerSwitchServerNextToRespawn then
        v3 = {}
        v1 = nil
        local v4 = nil

        for i, j in v2, v1, v4 do
            if j.getIsHidden == nil or not j.getIsHidden() then
                table.insert(v3, j)
            end
        end
    end

    local v5 = buildSessionActionButtonLayout(v3)
    v1 = React.createElement(
        View,
        {tag = "col gap-small size-full-0 auto-y", LayoutOrder = a1.layoutOrder},
        v5
    )

    if FFlagEnableWhatsNew then
        return React.createElement(
            WhatsNewAnchor,
            {anchorId = "LeaveRespawn", LayoutOrder = a1.layoutOrder},
            {SessionActions = v1}
        )
    end

    return v1
end)