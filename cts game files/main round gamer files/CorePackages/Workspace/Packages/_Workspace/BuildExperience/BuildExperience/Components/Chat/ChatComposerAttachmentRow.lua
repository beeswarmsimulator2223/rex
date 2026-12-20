-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatComposerAttachmentRow
-- Decompile time: 5.25 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(BuildExperience.Chat.chatTypes)

local FFlagBuildChatComposerImagesFirst = require(BuildExperience.Flags.FFlagBuildChatComposerImagesFirst)
local FFlagBuildChatPreviewImages = require(BuildExperience.Flags.FFlagBuildChatPreviewImages)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local CaptureTile = require(script.Parent.ChatAttachmentTile.CaptureTile)
local useAttachmentPreview = require(script.Parent.useAttachmentPreview)
local ScrollView = Foundation.ScrollView
local View = Foundation.View
local Visibility = Foundation.Enums.Visibility

return function(a1)
    -- Line: 26
    -- upvalues: FFlagBuildChatPreviewImages (val), useAttachmentPreview (val), FFlagBuildChatAttachmentTelemetry (val)
    -- upvalues: React (val), CaptureTile (val), ScrollView (val), Visibility (val), View (val)
    -- upvalues: FFlagBuildChatComposerImagesFirst (val)
    -- types: a1: table
    local v1
    local v2 = a1.testId or "ChatComposerAttachmentRow"
    local onRetryImage = a1.onRetryImage
    local v3 = if not FFlagBuildChatPreviewImages then
        nil
    else
        useAttachmentPreview(v2, if not FFlagBuildChatAttachmentTelemetry then nil else "Composer")
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1.images, v5, v6 do
        v1 = ("Image-%*"):format(i)
        v4[v1] = (React.createElement(
            CaptureTile,
            {
                LayoutOrder = i,
                image = j,
                onActivated = if not FFlagBuildChatPreviewImages then nil else v3.getOpenImagePreview(j),
                onRetry = if onRetryImage == nil then
                    nil
                else
                    function() -- Line: 39; upvalues: onRetryImage (val), i (val)
                        onRetryImage(i)
                    end,
                onRemove = function() -- Line: 43; upvalues: a1 (val), i (val)
                    a1.onRemoveImage(i)
                end,
                testId = ("%*.Image.%*"):format(v2, i),
            }
        ))
    end

    local createElement = React.createElement
    v6 = {
        tag = "size-full-0 auto-y",
        scroll = {
            AutomaticSize = Enum.AutomaticSize.Y,
            AutomaticCanvasSize = Enum.AutomaticSize.X,
            CanvasSize = UDim2.fromScale(0, 1),
            ScrollingDirection = Enum.ScrollingDirection.X,
            scrollBarVisibility = Visibility.None,
        },
    }
    v6.selection = {Selectable = false}
    v6.testId = v2
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {
        ResourceList = if a1.resourceList == nil then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "auto-xy",
                    LayoutOrder = if not FFlagBuildChatComposerImagesFirst then 1 else 2,
                },
                a1.resourceList
            ),
    }
    v8.Images = if not (#a1.images > 0) then
        nil
    else
        React.createElement(
            View,
            {
                tag = "row gap-small auto-xy",
                LayoutOrder = if not FFlagBuildChatComposerImagesFirst then 2 else 1,
            },
            v4
        )
    v7.Content = createElement_2(
        View,
        {tag = "row align-y-center gap-small auto-xy padding-large"},
        v8
    )
    v7.ImagePreview = if not FFlagBuildChatPreviewImages then nil else v3.sheet

    return createElement(ScrollView, v6, v7)
end