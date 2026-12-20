-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupsList.GroupListItem
-- Decompile time: 15.08 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local useAbbreviatedNumberLocalization = Localization.Hooks.useAbbreviatedNumberLocalization
local VerifiedBadges = require(Parent.VerifiedBadges)
local UserLib = require(Parent.UserLib)
local Constants = UserLib.Utils.Constants
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local Chip = Foundation.Chip
local ChipSize = Foundation.Enums.ChipSize
local EmojiWrapper = VerifiedBadges.EmojiWrapper
local TextKeys = require(Groups.Common.TextKeys)

require(Groups.Common.Types)

local useMembersFollowersLabel = require(Groups.Hooks.useMembersFollowersLabel)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local FFlagLuaAppAddTestIdsForArrow = (require(Parent.SharedFlags)).FFlagLuaAppAddTestIdsForArrow

return React.memo(function(a1)
    -- Line: 40
    -- upvalues: useGroupsWrapperContext (val), useAbbreviatedNumberLocalization (val), useMembersFollowersLabel (val)
    -- upvalues: useLocalization (val), TextKeys (val), React (val), getRbxthumbWithTypeSizeAndOptions (val)
    -- upvalues: Constants (val), FFlagLuaAppAddTestIdsForArrow (val), Chip (val), ChipSize (val), View (val)
    -- upvalues: Image (val), EmojiWrapper (val), VerifiedBadges (val), Text (val)
    -- types: a1: table
    local u2 = useGroupsWrapperContext()
    local group = a1.group

    if not group then
        return nil
    end

    local v1 = group.memberCount or 0
    local v2 = useAbbreviatedNumberLocalization(if not (v1 > 0) then nil else v1)
    local v3 = useMembersFollowersLabel({
        capitalize = false,
        hasSocialModules = group.hasSocialModules or false,
        count = v1,
        truncatedCount = v2,
    })
    local u25 = useLocalization({owned = TextKeys.LabelOwned})
    local id = group.id
    local useMemo = React.useMemo
    local v4 = {id, group.thumbnail}
    local v5 = useMemo(
        function()
            -- Line: 64
            -- upvalues: group (val), getRbxthumbWithTypeSizeAndOptions (upval), id (val), Constants (upval)
            if group.thumbnail and group.thumbnail ~= "" then
                return group.thumbnail
            end

            return getRbxthumbWithTypeSizeAndOptions(tostring(id), Constants.RbxthumbTypes.GroupIcon, 150)
        end,
        v4
    )
    local useCallback = React.useCallback
    local v6 = {u2.navigateTo.groupDetails, id}
    local v7 = useCallback(
        function() -- Line: 75; upvalues: id (val), u2 (val)
            if id then
                u2.navigateTo.groupDetails(id)
            end
        end,
        v6
    )
    v4 = if not FFlagLuaAppAddTestIdsForArrow then
        nil
    else
        ("--communities-list-%*-item"):format(a1.slot or "joined")
    v6 = if not a1.showMemberCount then nil else if group.memberCount == nil then nil else v3
    local useMemo_2 = React.useMemo
    local v8 = {a1.showRank, group.isOwner, group.role, u25.owned}
    local v9 = useMemo_2(
        function()
            -- Line: 87
            -- upvalues: a1 (val), group (val), React (upval), Chip (upval), u25 (val), ChipSize (upval)
            if not a1.showRank then
                return nil
            end

            if group.isOwner then
                return React.createElement(
                    Chip,
                    {
                        LayoutOrder = 3,
                        isChecked = true,
                        text = u25.owned,
                        size = ChipSize.Small,
                        onActivated = function() -- Line: 98
                        end,
                    }
                )
            end

            local name = if not group.role then
                nil
            else
                if not group.role.name then
                    nil
                else
                    if group.role.name == "" then nil else group.role.name

            if name then
                return React.createElement(
                    Chip,
                    {
                        LayoutOrder = 3,
                        text = name,
                        size = ChipSize.Small,
                        onActivated = function() -- Line: 107
                        end,
                    }
                )
            end

            return nil
        end,
        v8
    )
    local createElement = React.createElement
    local v10 = {
        tag = "row size-full-0 auto-y gap-large align-y-center padding-small radius-medium",
        LayoutOrder = a1.layoutOrder,
        onActivated = v7,
    }
    v10.testId = if not v4 then nil else ("%*-%*"):format(v4, id)
    local v11 = {
        Thumbnail = React.createElement(
            Image,
            {
                LayoutOrder = 1,
                tag = "radius-medium bg-surface-100",
                testId = if not v4 then nil else ("%*-thumbnail-%*"):format(v4, id),
                Image = v5,
                Size = UDim2.fromOffset(38, 38),
            }
        ),
    }
    local createElement_3 = React.createElement
    local v12 = {}
    local createElement_4 = React.createElement
    local v13 = {}
    local v14 = if not group.groupHasVerifiedBadge then
        React.createElement(
            Text,
            {
                tag = "auto-xy text-align-x-left content-default text-title-medium text-no-wrap text-truncate-end",
                LayoutOrder = 1,
                Text = group.name or "",
            }
        )
    else
        React.createElement(
            EmojiWrapper,
            {layoutOrder = 1, emoji = VerifiedBadges.emoji.verified},
            {
                NameText = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-align-x-left content-default text-title-medium text-no-wrap text-truncate-end padding-right-small",
                        Text = group.name or "",
                    }
                ),
            }
        )
    v13.Name = v14
    v12.NameRow = createElement_4(
        View,
        {tag = "row auto-y size-full-0 align-y-center", LayoutOrder = 1},
        v13
    )
    local v15 = v6
        and React.createElement(
            Text,
            {
                tag = "auto-xy text-align-x-left content-muted text-no-wrap text-truncate-end text-body-medium",
                LayoutOrder = 2,
                Text = v6,
            }
        )
        or nil
    v12.Meta = v15
    v11.Details = createElement_3(
        View,
        {LayoutOrder = 2, tag = "col size-full-0 auto-y fill"},
        v12
    )
    v11.RoleChip = v9

    return createElement(View, v10, v11)
end)