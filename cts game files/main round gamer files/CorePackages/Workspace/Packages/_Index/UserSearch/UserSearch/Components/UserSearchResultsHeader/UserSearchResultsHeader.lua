-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Components.UserSearchResultsHeader.UserSearchResultsHeader
-- Decompile time: 1.59 ms

local Parent = script:FindFirstAncestor("UserSearch").Parent
local React = require(Parent.React)
local CollectionHeader = require(Parent.CollectionViews).CollectionHeader
local View = (require(Parent.Foundation)).View
local useGetPersonalizationSettingItem = (require(Parent.SocialCommon)).Hooks.useGetPersonalizationSettingItem

local function openPersonalizationSettings(a1) -- Line: 20; upvalues: Parent (val); types: a1: string
    local AccountSettingsEntryPoints = require(Parent.AccountSettingsEntryPoints)
    AccountSettingsEntryPoints.openAccountSettings(
        AccountSettingsEntryPoints.Page.PersonalizedRecommendations,
        {surfaceKey = a1}
    )
end

return function(a1)
    -- Line: 29
    -- upvalues: useGetPersonalizationSettingItem (val), openPersonalizationSettings (val), React (val), View (val)
    -- upvalues: CollectionHeader (val)
    -- types: a1: table
    local u6 = useGetPersonalizationSettingItem({
        surfaceKey = a1.personalizationSettingsSurfaceKey or "",
        openPersonalizationSettings = openPersonalizationSettings,
    })
    local v1 = {u6}
    local v2 = React.useMemo(
        function() -- Line: 34; upvalues: u6 (val)
            if u6 then
                return {u6}
            end

            return nil
        end,
        v1
    )

    if not v2 then
        return nil
    end

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y", LayoutOrder = a1.layoutOrder},
        {
            Header = React.createElement(
                CollectionHeader,
                {title = a1.title, menuItems = v2}
            ),
        }
    )
end