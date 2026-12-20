-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Api.profileFramesWidgetsApi
-- Decompile time: 3.85 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local Http = require(Parent.Http)
local HttpService = game:GetService("HttpService")
local Promise = require(Parent.Promise)
local AvatarExperienceCatalog = require(Parent.AvatarExperienceCatalog)
local Enums = require(AvatarExperienceProfilePictureEditor.Common.Enums)
local getWidgetListInfo = AvatarExperienceCatalog.Api.getWidgetListInfo

local function extractWidgetContent(a1) -- Line: 35
    local content
    local v1 = {}

    if a1 == nil then
        return v1
    end

    local widgets = a1.widgets

    if widgets == nil then
        return v1
    end

    for k, v in pairs(widgets) do
        content = v.content

        if content ~= nil then
            for i, j in content do
                table.insert(
                    v1,
                    {type = j.type, id = j.id}
                )
            end
        end
    end

    return v1
end

local function hydrateWidgetContent(a1, a2)
    -- Line: 63
    -- upvalues: HttpService (val), Http (val), Enums (val)
    -- types: a1: function, a2: table
    if #a2 == 0 then
        return nil
    end

    local v1 = HttpService:JSONEncode({Content = a2})

    return (a1(
        ("%*marketplace-widgets/v1/widgets/hydrate"):format(Http.Url.APIS_URL),
        Enums.RequestMethods.POST,
        {postBody = v1}
    )):andThen(function(a1) -- Line: 73
        return a1.responseBody
    end)
end

local function processWidgetsResponseAndHydrate(a1, a2)
    -- Line: 79
    -- upvalues: extractWidgetContent (val), Promise (val), hydrateWidgetContent (val)
    -- types: a1: function
    local u4 = extractWidgetContent(a2)

    if #u4 == 0 then
        return Promise.resolve({widgetListInfo = a2, widgetContent = u4})
    end

    return (hydrateWidgetContent(a1, u4)):andThen(function(a1) -- Line: 90; upvalues: a2 (val), u4 (val)
        return {widgetListInfo = a2, hydrateResponseBody = a1, widgetContent = u4}
    end)
end

local function toGetWidgetListInfoRequestImpl(a1) -- Line: 99; types: a1: function
    return function(a1_2, a2) -- Line: 100; upvalues: a1 (val); types: a1_2: string, a2: string
        return a1(a1_2, a2)
    end
end

return {
    PROFILE_FRAMES_WIDGET_CONTEXT = "catalog-tab:profile-frames",
    buildHydrateUrl = function() -- Line: 31; upvalues: Http (val)
        return (("%*marketplace-widgets/v1/widgets/hydrate"):format(Http.Url.APIS_URL))
    end,
    extractWidgetContent = extractWidgetContent,
    fetchProfileFramesWidgets = function(a1, a2)
        -- Line: 105
        -- upvalues: HttpService (val), getWidgetListInfo (val), processWidgetsResponseAndHydrate (val)
        -- types: a1: function, a2: table?
        local requestId = if not a2 then
            HttpService:GenerateGUID(false)
        else
            if not a2.requestId then HttpService:GenerateGUID(false) else a2.requestId
        return (getWidgetListInfo(
            function(a1_2, a2) -- Line: 100; upvalues: a1 (val); types: a1_2: string, a2: string
                return a1(a1_2, a2)
            end,
            requestId,
            "catalog-tab:profile-frames",
            nil
        )):andThen(function(a1_2) -- Line: 114; upvalues: processWidgetsResponseAndHydrate (upval), a1 (val)
            return processWidgetsResponseAndHydrate(a1, a1_2)
        end)
    end,
}