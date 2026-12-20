-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.PeoplePicker.PeoplePickerList.usePeoplePickerListItemViewModel
-- Decompile time: 4.77 ms

local Parent = script:FindFirstAncestor("ShareSheet").Parent
local Foundation = require(Parent.Foundation)
local FriendsCommon = require(Parent.FriendsCommon)
local React = require(Parent.React)
local SocialCommon = require(Parent.SocialCommon)

require(script.Parent.PeoplePickerListView)

local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local useGetPresenceByUserId = FriendsCommon.Hooks.useGetPresenceByUserId
local convertToFoundationPresenceEnum = SocialCommon.Utils.convertToFoundationPresenceEnum

return function(a1)
    -- Line: 33
    -- upvalues: useTokens (val), useGetPresenceByUserId (val), convertToFoundationPresenceEnum (val), Foundation (val)
    -- upvalues: React (val), Icon (val), IconName (val), IconSize (val)
    -- types: a1: table
    local u2 = useTokens()
    local v1 = useGetPresenceByUserId(if a1.primaryUserId == "" then nil else if a1.secondUserId ~= nil then nil else a1.primaryUserId)
    local None = if not v1 then
        Foundation.Enums.UserPresence.None
    else
        if not v1.userPresenceType then
            Foundation.Enums.UserPresence.None
        else
            convertToFoundationPresenceEnum(v1.userPresenceType)
    local v2 = a1.isLoading == true
    local u28 = a1.testId or "people-picker-list-item"
    local isSelected = a1.isSelected
    local v3 = {isSelected, u28, u2}
    local v4 = React.useMemo(
        function()
            -- Line: 48
            -- upvalues: isSelected (val), React (upval), Icon (upval), IconName (upval), IconSize (upval), u2 (val)
            -- upvalues: u28 (val)
            if not isSelected then
                return nil
            end

            return React.createElement(
                Icon,
                {
                    name = IconName.Check,
                    size = IconSize.Large,
                    style = u2.Color.Content.Emphasis,
                    testId = ("%*--selected-check"):format(u28),
                }
            )
        end,
        v3
    )

    return {
        leading = {
            type = "Avatar",
            userId = a1.primaryUserId,
            secondUserId = a1.secondUserId,
            userPresence = None,
        },
        trailing = v4,
        title = a1.title,
        description = a1.description,
        isLoading = v2,
        onActivated = a1.onActivated,
        testId = u28,
    }
end