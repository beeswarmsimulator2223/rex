-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Components.VerticalList
-- Decompile time: 7.78 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent

require(Parent.Chrome)

local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View
local VerticalItem = require(InExperienceSideSheet.Components.VerticalItem)
local Constants = require(InExperienceSideSheet.Common.Constants)
local getDidSideSheetOpenWithPeoplePage = require(InExperienceSideSheet.Utils.getDidSideSheetOpenWithPeoplePage)
local shouldShowInviteFriendsInSideSheet = require(InExperienceSideSheet.Utils.shouldShowInviteFriendsInSideSheet)
local SharedFlags = require(Parent.SharedFlags)
local FFlagAddInviteFriendsIntegration = SharedFlags.FFlagAddInviteFriendsIntegration
local FFlagHidePeoplePageInviteFriends = SharedFlags.FFlagHidePeoplePageInviteFriends
local Flags = require(InExperienceSideSheet.Flags)
local FFlagKeepSideSheetOpenBesideMenu = Flags.FFlagKeepSideSheetOpenBesideMenu
local FFlagSideSheetOpenPeoplePage = Flags.FFlagSideSheetOpenPeoplePage

return React.memo(function(a1)
    -- Line: 33
    -- upvalues: SignalsReact (val), FFlagSideSheetOpenPeoplePage (val), getDidSideSheetOpenWithPeoplePage (val)
    -- upvalues: FFlagHidePeoplePageInviteFriends (val), FFlagAddInviteFriendsIntegration (val)
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), Constants (val), shouldShowInviteFriendsInSideSheet (val)
    -- upvalues: React (val), VerticalItem (val), View (val)
    -- types: a1: table
    local id
    local v1 = SignalsReact.useSignalState(a1.integrationsGetter)
    local v2 = if not FFlagSideSheetOpenPeoplePage then
        false
    else
        SignalsReact.useSignalState(getDidSideSheetOpenWithPeoplePage)
    local v3 = not (FFlagHidePeoplePageInviteFriends and FFlagAddInviteFriendsIntegration)
    local v4 = {}
    local v5 = 0
    local v6 = nil
    local v7 = nil
    local v8 = a1

    for i, j in v1, v6, v7 do
        if not FFlagSideSheetOpenPeoplePage or not FFlagKeepSideSheetOpenBesideMenu or not v3 then
            if shouldShowInviteFriendsInSideSheet(j.id, v2, v3) then
                v5 = v5 + 1
                id = j.id
                v4[id] = (React.createElement(
                    VerticalItem,
                    {
                        integrationId = if not FFlagKeepSideSheetOpenBesideMenu then nil else j.id,
                        sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then
                            nil
                        else
                            j.integration.sideSheetOpenBehavior,
                        label = j.integration.label,
                        layoutOrder = v5,
                        onActivated = j.activated,
                        icon = j.component,
                        disableGamepadDirections = {left = true, right = not v8.allowRightFocusEscape},
                        firstIntegrationToFocusCallback = if v5 ~= 1 then nil else v8.firstIntegrationToFocusCallback,
                    }
                ))
            end
        elseif j.id ~= Constants.IntegrationIds.InviteFriends
            and shouldShowInviteFriendsInSideSheet(j.id, v2, v3) then
            v5 = v5 + 1
            id = j.id
            v4[id] = (React.createElement(
                VerticalItem,
                {
                    integrationId = if not FFlagKeepSideSheetOpenBesideMenu then nil else j.id,
                    sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then
                        nil
                    else
                        j.integration.sideSheetOpenBehavior,
                    label = j.integration.label,
                    layoutOrder = v5,
                    onActivated = j.activated,
                    icon = j.component,
                    disableGamepadDirections = {left = true, right = not v8.allowRightFocusEscape},
                    firstIntegrationToFocusCallback = if v5 ~= 1 then nil else v8.firstIntegrationToFocusCallback,
                }
            ))
        end
    end

    return React.createElement(
        View,
        {tag = "col gap-small size-full-0 auto-y", LayoutOrder = v8.layoutOrder},
        v4
    )
end)