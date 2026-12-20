-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.EditProfileLanding.EditProfileLanding
-- Decompile time: 5.00 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconButton = Foundation.IconButton
local View = Foundation.View
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useProfileCardWidth = require(Parent.ProfilePlatformCommon).Hooks.useProfileCardWidth
local UserTile = require(Parent.UserTile)
local EditComponentRow = require(EditProfile.BaseComponents.EditComponentRow)
local EditProfileHeaderBar = require(EditProfile.BaseComponents.EditProfileHeaderBar)
local TextKeys = require(EditProfile.Common.TextKeys)
local FFlagEditProfileAlignBioTranslationKeys = require(EditProfile.Flags.FFlagEditProfileAlignBioTranslationKeys)
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab
local FFlagSplitPaneFullBleedEditProfile = (require(Parent.SharedFlags)).FFlagSplitPaneFullBleedEditProfile

return function(a1)
    -- Line: 44
    -- upvalues: useProfileCardWidth (val), FFlagAXEnableProfileTab (val), FFlagSplitPaneFullBleedEditProfile (val)
    -- upvalues: TextKeys (val), useLocalization (val), FFlagEditProfileAlignBioTranslationKeys (val), React (val)
    -- upvalues: View (val), EditProfileHeaderBar (val), UserTile (val), IconButton (val), IconName (val)
    -- upvalues: IconSize (val), ButtonVariant (val), EditComponentRow (val)
    -- types: a1: table
    local v1 = useProfileCardWidth()
    local v2 = if FFlagAXEnableProfileTab then
        a1.fullBleed == true
    else
        FFlagSplitPaneFullBleedEditProfile and a1.fullBleed == true
    local AgedUpDisplayName = if not a1.isPolicyEnabled then
        TextKeys.DisplayName
    else
        TextKeys.AgedUpDisplayName
    local v3 = {
        TopBarTitle = TextKeys.Title,
        UsernameLabel = TextKeys.Username,
        DisplayNameLabel = AgedUpDisplayName,
    }
    local Bio = if not FFlagEditProfileAlignBioTranslationKeys then TextKeys.About else TextKeys.Bio
    v3.BioLabel = Bio
    v3.BioPlaceholder = TextKeys.AboutPlaceholder
    local v4 = useLocalization(v3)
    local createElement = React.createElement
    local v5 = {
        tag = if FFlagAXEnableProfileTab then
            {
                ["col items-start bg-surface-0"] = true,
                ["position-top-right anchor-top-right"] = not v2,
                ["size-full-full"] = v2,
            }
        else
            if not FFlagSplitPaneFullBleedEditProfile then
                "col items-start position-top-right anchor-top-right bg-surface-0"
            else
                {
                    ["col items-start bg-surface-0"] = true,
                    ["position-top-right anchor-top-right"] = not v2,
                    ["size-full-full"] = v2,
                },
        Size = if not v2 then UDim2.new(0, v1, 1, 0) else nil,
    }
    local v6 = {
        TopBar = React.createElement(
            EditProfileHeaderBar,
            {onClose = a1.onClose, headerText = v4.TopBarTitle}
        ),
    }
    local createElement_3 = React.createElement
    local v7 = {
        AvatarEditRow = React.createElement(
            View,
            {tag = "size-full-2400", LayoutOrder = 1},
            {
                AvatarContainer = React.createElement(
                    View,
                    {tag = "size-2400-2400 position-center-center anchor-center-center"},
                    {
                        AvatarHeadshot = React.createElement(
                            View,
                            {tag = "size-full-full"},
                            {
                                UserTile = React.createElement(
                                    UserTile.UserTile,
                                    {
                                        userId = a1.userId,
                                        layoutMode = UserTile.LayoutMode.compact,
                                        onActivated = a1.settingButtonOnActivated.avatar,
                                    }
                                ),
                            }
                        ),
                        EditAvatarIconButton = React.createElement(
                            View,
                            {
                                tag = "position-bottom-right anchor-bottom-right auto-xy bg-over-media-0 radius-circle",
                            },
                            {
                                IconButton = React.createElement(
                                    IconButton,
                                    {
                                        isCircular = true,
                                        icon = IconName.PhotoCamera,
                                        size = IconSize.Small,
                                        onActivated = a1.settingButtonOnActivated.avatar,
                                        variant = ButtonVariant.Standard,
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        ),
    }
    local createElement_10 = React.createElement
    local v8 = {
        EditDisplayNameRow = React.createElement(
            EditComponentRow,
            {
                layoutOrder = 1,
                label = v4.DisplayNameLabel,
                currentValue = a1.displayName,
                onActivated = if not a1.areNamesLoading then
                    a1.settingButtonOnActivated.displayName
                else
                    function() -- Line: 117
                    end,
                shouldShimmer = a1.areNamesLoading,
                forwardRef = a1.firstItemRef,
            }
        ),
    }
    v8.UsernameEditRow = React.createElement(
        EditComponentRow,
        {
            layoutOrder = 2,
            label = v4.UsernameLabel,
            currentValue = a1.username,
            onActivated = a1.settingButtonOnActivated.username,
            shouldShimmer = a1.areNamesLoading,
        }
    )
    local createElement_13 = React.createElement
    local v9 = {layoutOrder = 3, label = v4.BioLabel}
    local bioText = if a1.bioText == "" then
        v4.BioPlaceholder
    else
        if a1.bioText == nil then v4.BioPlaceholder else a1.bioText
    v9.currentValue = bioText
    v9.onActivated = a1.settingButtonOnActivated.bio
    v9.shouldShimmer = a1.isBioLoading
    v8.BioEditRow = createElement_13(EditComponentRow, v9)
    v7.TextComponentsList = createElement_10(
        View,
        {tag = "col size-full-0 auto-y bg-surface-100 radius-medium", LayoutOrder = 2},
        v8
    )
    v6.EditableComponents = createElement_3(
        View,
        {tag = "col padding-xlarge gap-xxlarge size-full-0 auto-y"},
        v7
    )

    return createElement(View, v5, v6)
end