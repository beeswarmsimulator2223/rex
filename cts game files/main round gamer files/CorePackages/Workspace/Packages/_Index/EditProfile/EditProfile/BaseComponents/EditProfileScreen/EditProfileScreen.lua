-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.BaseComponents.EditProfileScreen.EditProfileScreen
-- Decompile time: 1.73 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View
local EditProfileHeaderBar = require(EditProfile.BaseComponents.EditProfileHeaderBar)
local useProfileCardWidth = require(Parent.ProfilePlatformCommon).Hooks.useProfileCardWidth
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab
local FFlagSplitPaneFullBleedEditProfile = (require(Parent.SharedFlags)).FFlagSplitPaneFullBleedEditProfile

return function(a1)
    -- Line: 25
    -- upvalues: useProfileCardWidth (val), useLocalization (val), FFlagAXEnableProfileTab (val)
    -- upvalues: FFlagSplitPaneFullBleedEditProfile (val), React (val), View (val), EditProfileHeaderBar (val)
    -- types: a1: table
    local v1 = useProfileCardWidth()
    local v2 = useLocalization({title = a1.titleKey})
    local v3 = if FFlagAXEnableProfileTab then
        a1.fullBleed == true
    else
        FFlagSplitPaneFullBleedEditProfile and a1.fullBleed == true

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
                    "col bg-surface-0 anchor-top-right position-top-right items-start"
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
                {
                    onClose = a1.onClose,
                    headerText = v2.title,
                    onSave = a1.onSave,
                    isLoading = a1.isLoading,
                    isDisabled = a1.isDisabled,
                }
            ),
            Content = React.createElement(
                View,
                {tag = "col padding-xlarge gap-xxlarge size-full-0 auto-y"},
                a1.component
            ),
        }
    )
end