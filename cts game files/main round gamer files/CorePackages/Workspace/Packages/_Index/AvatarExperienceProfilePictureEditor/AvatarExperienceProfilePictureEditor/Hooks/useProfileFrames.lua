-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Hooks.useProfileFrames
-- Decompile time: 2.86 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local fetchInternal = require(AvatarExperienceProfilePictureEditor.Api.fetchInternal)
local EditProfileImageAnalytics = require(AvatarExperienceProfilePictureEditor.Analytics.EditProfileImageAnalytics)
local profileFramesWidgetsApi = require(AvatarExperienceProfilePictureEditor.Api.profileFramesWidgetsApi)
local mapWidgetContentToFrameItems = require(AvatarExperienceProfilePictureEditor.Utils.mapWidgetContentToFrameItems)

return function()
    -- Line: 22
    -- upvalues: React (val), profileFramesWidgetsApi (val), fetchInternal (val), mapWidgetContentToFrameItems (val)
    -- upvalues: EditProfileImageAnalytics (val)
    local v1, u4 = React.useState({})
    local v2, u9 = React.useState(true)
    local v3, u14 = React.useState(false)
    local u19 = React.useCallback(
        function()
            -- Line: 27
            -- upvalues: profileFramesWidgetsApi (upval), fetchInternal (upval), mapWidgetContentToFrameItems (upval)
            -- upvalues: u14 (val), u4 (val), u9 (val), EditProfileImageAnalytics (upval)
            local v1 = fetchInternal
            ;((profileFramesWidgetsApi.fetchProfileFramesWidgets(v1)):andThen(function(a1)
                -- Line: 30
                -- upvalues: mapWidgetContentToFrameItems (upval), u14 (upval), u4 (upval), u9 (upval)
                local widgetContent = if not a1 then
                    {}
                else
                    if not a1.widgetContent then {} else a1.widgetContent
                local hydrateResponseBody = if not a1 then nil else a1.hydrateResponseBody
                local v1 = mapWidgetContentToFrameItems.mapWidgetContentToFrameItems(widgetContent, hydrateResponseBody)

                u14(false)
                u4(v1)
                u9(false)
            end)):catch(function(a1)
                -- Line: 42
                -- upvalues: EditProfileImageAnalytics (upval), u14 (upval), u4 (upval), u9 (upval)
                EditProfileImageAnalytics.logFetchFailure({assetType = "frames"})
                u14(true)
                u4({})
                u9(false)
            end)
        end,
        {}
    )
    local v4 = {u19}
    local v5 = React.useCallback(
        function() -- Line: 52; upvalues: u9 (val), u14 (val), u19 (val)
            u9(true)
            u14(false)
            u19()
        end,
        v4
    )
    local v6 = {u19}

    React.useEffect(
        function() -- Line: 58; upvalues: u19 (val)
            u19()
        end,
        v6
    )

    return {frameItems = v1, isLoading = v2, hasError = v3, refetch = v5}
end