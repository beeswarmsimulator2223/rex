-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes
-- Decompile time: 6.14 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local SharedFlags = require(Parent.SharedFlags)
local t = require(Parent.t)
local FFlagAddThumbnailSelectorReport = SharedFlags.FFlagAddThumbnailSelectorReport
local v1 = {
    componentType = t.literal("dropdown"),
    isOptional = t.boolean,
    formDataKey = t.string,
    requirementMessage = t.string,
    dropdown = t.interface({
        prompt = t.string,
        placeholder = t.string,
        items = t.array(
            t.interface({
                label = t.string,
                formDataValue = t.union(t.number, t.string),
            })
        ),
    }),
}
local v2 = {
    componentType = t.literal("freeComment"),
    isOptional = t.boolean,
    formDataKey = t.string,
    requirementMessage = t.string,
    freeComment = t.interface({prompt = t.string, placeholder = t.string}),
}
local v3 = {
    componentType = t.literal("paragraph"),
    isOptional = t.boolean,
    formDataKey = t.optional(t.string),
    paragraph = t.interface({
        text = t.string,
        links = t.optional(
            t.map(
                t.string,
                t.interface({label = t.string, linkButtonLabel = t.string, url = t.string})
            )
        ),
    }),
}
local v4 = {
    componentType = t.literal("selector"),
    isOptional = t.boolean,
    formDataKey = t.string,
    requirementMessage = t.string,
    selector = t.interface({prompt = t.string}),
}
local v5 = {
    componentType = t.literal("link"),
    isOptional = t.boolean,
    formDataKey = t.optional(t.string),
    link = t.interface({label = t.string, linkButtonLabel = t.string, url = t.string}),
}
local v6 = {type = t.literal("configurableComponentList")}
local interface_8 = t.interface
local v7 = {}
local v8 = if not FFlagAddThumbnailSelectorReport then
    t.array(t.union(t.interface(v1), t.interface(v2), t.interface(v3), t.interface(v5)))
else
    t.array(t.union(t.interface(v1), t.interface(v2), t.interface(v3), t.interface(v4), t.interface(v5)))
v7.components = v8
v6.configurableComponentList = interface_8(v7)
local v9 = t.union(t.interface(v6))

return {
    AbuseReportBeduiContextStatus = {Loading = "Loading", Success = "Success", Error = "Error"},
    BeduiDataTypeInterface = {
        rootStepId = t.number,
        nodes = t.array(
            t.interface({
                title = t.string,
                subtitle = t.string,
                actionInfo = t.interface({
                    actionLabel = t.optional(t.string),
                    predefinedNextStepId = t.number,
                    shouldSubmit = t.optional(t.boolean),
                }),
                stepId = t.number,
                internalStepName = t.string,
                isCompletionStep = t.optional(t.boolean),
                innerContentConfig = t.optional(v9),
                footerContentConfig = t.optional(v9),
            })
        ),
    },
    ComponentType = {
        Dropdown = "dropdown",
        FreeComment = "freeComment",
        Paragraph = "paragraph",
        WebViewLink = "link",
        Selector = if not FFlagAddThumbnailSelectorReport then nil else "selector",
    },
    ContentConfigType = {InnerContentConfig = "innerContentConfig", FooterContentConfig = "footerContentConfig"},
    InnerContentConfigType = {ConfigurableComponentList = "configurableComponentList"},
    NotificationType = {OpenCustomWebView = 20},
}