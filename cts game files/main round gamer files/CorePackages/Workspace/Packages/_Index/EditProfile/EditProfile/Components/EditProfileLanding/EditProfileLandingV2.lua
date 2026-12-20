-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.EditProfileLanding.EditProfileLandingV2
-- Decompile time: 7.26 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local Radius = Foundation.Enums.Radius
local IconButton = Foundation.IconButton
local List = Foundation.List
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useProfileCardWidth = require(Parent.ProfilePlatformCommon).Hooks.useProfileCardWidth
local UserTile = require(Parent.UserTile)
local EditProfileHeaderBar = require(EditProfile.BaseComponents.EditProfileHeaderBar)
local TextKeys = require(EditProfile.Common.TextKeys)
local FFlagEditProfileAlignBioTranslationKeys = require(EditProfile.Flags.FFlagEditProfileAlignBioTranslationKeys)
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab
local FFlagSplitPaneFullBleedEditProfile = require(Parent.SharedFlags).FFlagSplitPaneFullBleedEditProfile
local FFlagFixNonTruncatedText = require(EditProfile.Flags.FFlagFixNonTruncatedText)
local EditProfileProfileFramesSection = if not require(Parent.SharedFlags).FFlagEditProfileFramesEnabled then
    nil
else
    require(EditProfile.Components.EditProfileLanding.EditProfileProfileFramesSection)
local u82 = tonumber((game:DefineFastString("EditProfileLandingTrailingWidthRatio", "0.4"))) or 0.4
local u83 = {isContained = true, hasDivider = {hasDivider = true, isInset = false}}

local function renderRowTrailing(a1, a2, a3, a4)
    -- Line: 66
    -- upvalues: React (val), Skeleton (val), Radius (val), FFlagFixNonTruncatedText (val), Text (val), u82 (val)
    -- types: a1: boolean, a2: string, a3: number, a4: number?
    if a1 then
        return React.createElement(
            Skeleton,
            {Size = UDim2.new(0.3, 0, 0, a3), radius = Radius.Medium}
        )
    end

    if FFlagFixNonTruncatedText and a4 ~= nil then
        return React.createElement(
            Text,
            {
                tag = "auto-y text-body-small text-align-x-right text-truncate-end",
                Text = a2,
                Size = UDim2.new(0, a4 * u82, 0, 0),
            }
        )
    end

    return React.createElement(
        Text,
        {tag = "auto-xy text-body-small text-truncate-end", Text = a2}
    )
end

return function(a1)
    -- Line: 93
    -- upvalues: useProfileCardWidth (val), useTokens (val), FFlagAXEnableProfileTab (val)
    -- upvalues: FFlagSplitPaneFullBleedEditProfile (val), TextKeys (val), useLocalization (val)
    -- upvalues: FFlagEditProfileAlignBioTranslationKeys (val), React (val), View (val), EditProfileHeaderBar (val)
    -- upvalues: UserTile (val), IconButton (val), IconName (val), IconSize (val), ButtonVariant (val), List (val)
    -- upvalues: u83 (val), renderRowTrailing (val), FFlagFixNonTruncatedText (val)
    -- upvalues: EditProfileProfileFramesSection (val)
    -- types: a1: table
    local v1 = useProfileCardWidth()
    local v2 = useTokens()
    local v3 = if FFlagAXEnableProfileTab then
        a1.fullBleed == true
    else
        FFlagSplitPaneFullBleedEditProfile and a1.fullBleed == true
    local AgedUpDisplayName = if not a1.isPolicyEnabled then
        TextKeys.DisplayName
    else
        TextKeys.AgedUpDisplayName
    local v4 = {
        TopBarTitle = TextKeys.Title,
        UsernameLabel = TextKeys.Username,
        DisplayNameLabel = AgedUpDisplayName,
    }
    local Bio = if not FFlagEditProfileAlignBioTranslationKeys then TextKeys.About else TextKeys.Bio
    v4.BioLabel = Bio
    v4.BioPlaceholder = TextKeys.AboutPlaceholder
    local v5 = useLocalization(v4)
    local BioPlaceholder = if a1.bioText == "" then
        v5.BioPlaceholder
    else
        if a1.bioText == nil then
            v5.BioPlaceholder
        else
            string.gsub(a1.bioText, "\n", " ")
    local Size_400 = v2.Size.Size_400

    return React.createElement(
        View,
        {
            tag = if FFlagAXEnableProfileTab then
                {
                    ["col items-start bg-surface-0"] = true,
                    ["position-top-right anchor-top-right"] = not v3,
                    ["size-full-full"] = v3,
                }
            else
                if not FFlagSplitPaneFullBleedEditProfile then
                    "col items-start position-top-right anchor-top-right bg-surface-0"
                else
                    {
                        ["col items-start bg-surface-0"] = true,
                        ["position-top-right anchor-top-right"] = not v3,
                        ["size-full-full"] = v3,
                    },
            Size = if not v3 then UDim2.new(0, v1, 1, 0) else nil,
        },
        {
            TopBar = React.createElement(
                EditProfileHeaderBar,
                {onClose = a1.onClose, headerText = v5.TopBarTitle}
            ),
            EditableComponents = React.createElement(
                View,
                {tag = "col gap-xxlarge size-full-0 auto-y padding-xlarge"},
                {
                    AvatarEditRow = React.createElement(
                        View,
                        {tag = "size-full-2400", LayoutOrder = 1},
                        {
                            AvatarContainer = React.createElement(
                                View,
                                {tag = "position-center-center anchor-center-center size-2400-2400"},
                                {
                                    AvatarHeadshot = React.createElement(
                                        View,
                                        {tag = "size-full-full"},
                                        {
                                            UserTile = React.createElement(
                                                UserTile.UserTile,
                                                {userId = a1.userId, layoutMode = UserTile.LayoutMode.compact, onActivated = a1.settingButtonOnActivated.avatar}
                                            ),
                                        }
                                    ),
                                    EditAvatarIconButton = React.createElement(
                                        View,
                                        {
                                            tag = "position-bottom-right anchor-bottom-right auto-xy radius-circle bg-over-media-0",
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
                    TextComponentsList = React.createElement(
                        List.Root,
                        {
                            testId = "TextComponentsList",
                            LayoutOrder = 2,
                            isContained = u83.isContained,
                            hasDivider = u83.hasDivider,
                        },
                        {
                            EditDisplayNameRow = React.createElement(
                                List.Item,
                                {
                                    testId = "EditDisplayNameRow",
                                    LayoutOrder = 1,
                                    title = v5.DisplayNameLabel,
                                    trailing = renderRowTrailing(a1.areNamesLoading, a1.displayName, Size_400, if not FFlagFixNonTruncatedText then nil else v1),
                                    onActivated = if not a1.areNamesLoading then
                                        {
                                            onActivated = a1.settingButtonOnActivated.displayName,
                                        }
                                    else
                                        nil,
                                    ref = a1.firstItemRef,
                                }
                            ),
                            UsernameEditRow = React.createElement(
                                List.Item,
                                {
                                    testId = "UsernameEditRow",
                                    LayoutOrder = 2,
                                    title = v5.UsernameLabel,
                                    trailing = renderRowTrailing(a1.areNamesLoading, a1.username, Size_400, if not FFlagFixNonTruncatedText then nil else v1),
                                    onActivated = if not a1.areNamesLoading then
                                        {onActivated = a1.settingButtonOnActivated.username}
                                    else
                                        nil,
                                }
                            ),
                            BioEditRow = React.createElement(
                                List.Item,
                                {
                                    testId = "BioEditRow",
                                    LayoutOrder = 3,
                                    title = v5.BioLabel,
                                    trailing = renderRowTrailing(a1.isBioLoading, BioPlaceholder, Size_400, if not FFlagFixNonTruncatedText then nil else v1),
                                    onActivated = if not a1.isBioLoading then
                                        {onActivated = a1.settingButtonOnActivated.bio}
                                    else
                                        nil,
                                }
                            ),
                        }
                    ),
                    ProfileFramesList = if EditProfileProfileFramesSection == nil then
                        nil
                    else
                        React.createElement(
                            EditProfileProfileFramesSection,
                            {
                                layoutOrder = 3,
                                userId = a1.userId,
                                onActivated = a1.onProfileFramesActivated,
                            }
                        ),
                }
            ),
        }
    )
end