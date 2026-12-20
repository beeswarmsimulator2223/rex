-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarPreview.CurrentAvatarPreviewView
-- Decompile time: 2.40 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FFlagAvatarWorkshopPreviewCategoryFocus = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewCategoryFocus)
local InGameAvatarPreviewContainer = require(AvatarWorkshop.Components.InGameAvatarPreview.InGameAvatarPreviewContainer)

require(AvatarWorkshop.Stores.AvatarStateTypes)
require(AvatarWorkshop.Constants.InventoryPagesData)

return function(a1)
    -- Line: 24
    -- upvalues: React (val), Foundation (val), InGameAvatarPreviewContainer (val)
    -- upvalues: FFlagAvatarWorkshopPreviewCategoryFocus (val)
    -- types: a1: table
    local createElement = React.createElement
    local View = Foundation.View
    local v1 = {}
    local v2 = if a1.avatarState then
        React.createElement(
            InGameAvatarPreviewContainer,
            {
                avatarState = a1.avatarState,
                pageData = if not FFlagAvatarWorkshopPreviewCategoryFocus then nil else a1.pageData,
            }
        )
    else
        if not a1.loadFailed then
            React.createElement(
                Foundation.View,
                {
                    tag = "row align-x-center align-y-center size-full",
                    testId = "avatar-workshop-avatar-preview-loading",
                },
                {Loading = React.createElement(Foundation.Loading)}
            )
        else
            React.createElement(
                Foundation.View,
                {tag = "size-full padding-large", testId = "avatar-workshop-avatar-preview-error"},
                {
                    ErrorState = React.createElement(
                        Foundation.Empty,
                        {
                            text = a1.loadErrorText,
                            button = {text = a1.tryAgainText, onActivated = a1.onTryAgain},
                        }
                    ),
                }
            )
    v1.Preview = v2

    return createElement(
        View,
        {tag = "size-full-full", testId = "avatar-workshop-avatar-preview"},
        v1
    )
end