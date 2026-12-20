-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.AbuseReportTestHelpers
-- Decompile time: 25.16 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local RoactServices = require(Parent.RoactServices).RoactServices
local LoaderContext = require(GenericAbuseReporting.BeduiV2.Loaders.LoaderContext)
local MockProviders = require(GenericAbuseReporting.MockProviders)
local LoaderProvider = LoaderContext.LoaderProvider

local function findEventsBySubType(a1, a2, a3) -- Line: 263; types: a2: string, a3: function?
    local v1
    local v2 = {}
    local calls = a1.mock.calls
    local v3 = nil
    local v4 = nil
    local v5, v6 = a2, a3

    for i, j in calls, v3, v4 do
        v1 = j[2]

        if v1 and v1.sub_event_type == v5 then
            if v6 == nil or v6(v1) then
                table.insert(v2, j)
            end
        end
    end

    return v2
end

return {
    wrapInAbuseReportProviders = function(a1, a2)
        -- Line: 19
        -- upvalues: React (val), RoactServices (val), RoactNetworking (val), MockProviders (val), LoaderProvider (val)
        -- types: a2: table?
        local v1 = a2 or {}
        local createElement = React.createElement
        local ServiceProvider = RoactServices.ServiceProvider
        local v2 = {}
        local v3 = {}
        v3[RoactNetworking] = v1.networkImpl or {}
        v2.services = v3
        v3 = {}
        local createElement_2 = React.createElement
        local v4 = {}
        local createElement_3 = React.createElement
        local v5 = {}
        local loaders = v1.loaders or {}
        v5.loaders = loaders
        v5.open = if v1.loaderOpen == nil then true else v1.loaderOpen
        v4.LoaderCtx = createElement_3(
            LoaderProvider,
            v5,
            {Child = a1}
        )
        v3.Providers = createElement_2(MockProviders, nil, v4)

        return createElement(ServiceProvider, v2, v3)
    end,
    makeMinimalCloseConfig = function() -- Line: 39
        return {
            version = 1,
            resources = {},
            attributes = {},
            display = {closeButtonLabel = "Close"},
            nodes = {
                root = {
                    type = "paragraph",
                    title = "Root",
                    paragraph = "Root paragraph",
                    nextButtonText = "Continue",
                    next = {type = "close"},
                },
            },
            translations = {},
        }
    end,
    makeListParagraphConfig = function() -- Line: 60
        return {
            name = "test_list_paragraph",
            version = 1,
            resources = {},
            attributes = {},
            submission = {
                endpoint = "test",
                data = {
                    abuseVector = "test",
                    targetIdStr = "test",
                    category = "test",
                    comment = "test",
                    targetType = "user",
                },
            },
            display = {closeButtonLabel = "Close"},
            nodes = {
                root = {
                    type = "list",
                    eyebrow = "Report",
                    title = "Select an option",
                    nextButtonText = "Continue",
                    items = {{id = "test", label = "TestItem1"}},
                    next = {type = "close"},
                },
            },
            translations = {},
        }
    end,
    makeMomentCommentConfig = function() -- Line: 95
        return {
            name = "moment_comment",
            version = 5,
            attributeSchema = {
                abuseVector = {type = "string", required = true},
                entryPoint = {type = "string"},
                targetId = {type = "string", required = true, source = "caller"},
                channelId = {type = "string", required = true, source = "caller"},
                reportedUserId = {type = "string", required = true, source = "caller"},
            },
            attributes = {
                abuseVector = "moment_comment",
                entryPoint = "ua",
                targetId = "storybook-comment-id",
                channelId = "storybook-channel-id",
                reportedUserId = "1234567890",
            },
            resources = {
                abuseTypes = {
                    type = "listItem",
                    value = {
                        {
                            id = "ABUSE_CATEGORY_DATING_OR_SEXUAL_CONTENT",
                            label = {["$translate"] = "Label.AbuseRomanceSex"},
                        },
                        {
                            id = "ABUSE_CATEGORY_OFFSITE_LINKS",
                            label = {["$translate"] = "Label.AbuseOffPlatformLinks"},
                        },
                        {
                            id = "ABUSE_CATEGORY_PERSONAL_QUESTION",
                            label = {["$translate"] = "Label.AbusePersonalInformation"},
                        },
                        {
                            id = "ABUSE_CATEGORY_VIOLENCE_OR_TERRORISM",
                            label = {["$translate"] = "Label.AbuseViolence"},
                        },
                        {
                            id = "ABUSE_CATEGORY_SWEARING",
                            label = {["$translate"] = "Label.AbuseSwearing"},
                        },
                        {
                            id = "ABUSE_CATEGORY_DISCRIMINATION",
                            label = {["$translate"] = "Label.AbuseDiscrimination"},
                        },
                        {
                            id = "ABUSE_CATEGORY_BULLYING",
                            label = {["$translate"] = "Label.AbuseBullying"},
                        },
                        {
                            id = "ABUSE_CATEGORY_SCAMMING",
                            label = {["$translate"] = "Label.AbuseScamming"},
                        },
                    },
                },
            },
            display = {
                closeButtonLabel = {["$translate"] = "Action.Close"},
                titleDisclosure = {
                    tooltipTitle = {["$translate"] = "Title.HowReportsWork"},
                    tooltipText = {["$translate"] = "Description.HowReportsWork"},
                    closeButtonLabel = {["$translate"] = "Action.Close"},
                },
            },
            nodes = {
                root = {
                    type = "list",
                    required = true,
                    storeAs = "selectedAbuseType",
                    next = "summary",
                    title = {["$translate"] = "Title.WhatIssue"},
                    items = {["$resource"] = "abuseTypes"},
                    nextButtonText = {["$translate"] = "Action.Continue"},
                    errorText = {["$translate"] = "Label.GeneralError"},
                    retryButtonText = {["$translate"] = "Action.Retry"},
                },
                summary = {
                    type = "comment",
                    storeAs = "comment",
                    maxLength = 1000,
                    title = {["$translate"] = "Title.TellUsMore"},
                    textAreaLabel = {["$translate"] = "Label.TellUsMoreLabel"},
                    placeholder = {["$translate"] = "Label.TellUsMorePlaceholder"},
                    helperText = {["$translate"] = "Label.CharacterCountWithLimit"},
                    nextButtonText = {["$translate"] = "Action.Report"},
                    next = {type = "submitForm", onSuccess = "confirmation", onFailure = "generalError"},
                },
                confirmation = {
                    type = "confirmation",
                    title = {["$translate"] = "Title.ReportSent"},
                    message = {["$translate"] = "Description.ReportSent"},
                    nextButtonText = {["$translate"] = "Action.Ok"},
                    next = {type = "close"},
                },
                generalError = {
                    type = "paragraph",
                    title = {["$translate"] = "Title.SomethingWentWrong"},
                    paragraph = {["$translate"] = "Description.SomethingWentWrong"},
                    nextButtonText = {["$translate"] = "Action.Close"},
                    next = {type = "close"},
                },
            },
            submission = {
                target = {type = "default"},
                data = {
                    targetType = "asset",
                    abuseVector = {["$attribute"] = "abuseVector"},
                    targetIdStr = {["$attribute"] = "targetId"},
                    category = {["$store"] = "selectedAbuseType.id"},
                    comment = {["$store"] = "comment"},
                    custom = {
                        ENTRY_POINT = {["$attribute"] = "entryPoint"},
                        COMMUNICATION_CHANNEL_ID = {["$attribute"] = "channelId"},
                        COMMUNICATION_MESSAGE_ID = {["$attribute"] = "targetId"},
                        REPORT_TARGET_USER_ID = {["$attribute"] = "reportedUserId"},
                    },
                },
            },
            translations = {
                ["Action.Close"] = "Close",
                ["Action.Continue"] = "Continue",
                ["Action.Ok"] = "OK",
                ["Action.Report"] = "Report",
                ["Action.Retry"] = "Retry",
                ["Description.HowReportsWork"] = "We'll review your report and take appropriate action.",
                ["Description.ReportSent"] = "Thanks for helping keep Roblox safe.",
                ["Description.SomethingWentWrong"] = "We weren't able to submit your report. Please try again later.",
                ["Label.AbuseBullying"] = "Bullying",
                ["Label.AbuseDiscrimination"] = "Discrimination",
                ["Label.AbuseOffPlatformLinks"] = "Outside links and trading",
                ["Label.AbusePersonalInformation"] = "Sharing personal information",
                ["Label.AbuseRomanceSex"] = "Romance or sex",
                ["Label.AbuseScamming"] = "Scams",
                ["Label.AbuseSwearing"] = "Swearing",
                ["Label.AbuseViolence"] = "Extreme violence",
                ["Label.CharacterCountWithLimit"] = "{count}/{limit} characters",
                ["Label.GeneralError"] = "Something went wrong. Please try again later.",
                ["Label.TellUsMoreLabel"] = "Additional details",
                ["Label.TellUsMorePlaceholder"] = "Describe what happened",
                ["Title.HowReportsWork"] = "How reports work",
                ["Title.ReportSent"] = "Report sent",
                ["Title.SomethingWentWrong"] = "Something went wrong",
                ["Title.TellUsMore"] = "Tell us more",
                ["Title.WhatIssue"] = "What was the issue?",
            },
        }
    end,
    makeMalformedConfig = function() -- Line: 250
        return {
            version = 1,
            resources = {},
            attributes = {},
            display = {closeButtonLabel = "Close"},
            nodes = {},
            translations = {},
        }
    end,
    findEventsBySubType = findEventsBySubType,
    findRenderErrorEvents = function(a1) -- Line: 280; upvalues: findEventsBySubType (val)
        return (findEventsBySubType(
            a1,
            "Error",
            function(a1) -- Line: 281
                local error_detail = a1.error_detail and a1.error_detail.error_message
                local v1 = false

                if type(error_detail) == "string" then
                    v1 = error_detail:sub(1, 13) == "Render error:"
                end

                return v1
            end
        ))
    end,
    findFetchErrorEvents = function(a1) -- Line: 287; upvalues: findEventsBySubType (val)
        return (findEventsBySubType(
            a1,
            "Error",
            function(a1) -- Line: 288
                local error_detail = a1.error_detail and a1.error_detail.error_message
                local v1 = false

                if type(error_detail) == "string" then
                    v1 = error_detail:sub(1, 22) == "Failed to fetch config"
                end

                return v1
            end
        ))
    end,
}