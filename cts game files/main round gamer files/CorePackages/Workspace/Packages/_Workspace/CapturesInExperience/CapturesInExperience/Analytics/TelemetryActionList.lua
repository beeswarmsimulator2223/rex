-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Analytics.TelemetryActionList
-- Decompile time: 22.10 ms

local Parent = script.Parent.Parent.Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local SupportedTelemetryBackends = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends
local EventTypes = SocialLuaAnalytics.Analytics.Enums.EventTypes
local Contexts = SocialLuaAnalytics.Analytics.Enums.Contexts
local EventNames = require(script.Parent.EventNames)
local v1 = {
    defaults = {
        links = "",
        throttlingThousandths = game:DefineFastInt("CapturesTelemetryThrottlingThousandths", 1000),
    },
}
v1[EventNames.CapturesActivatedInGameMenu] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.CapturesActivatedChrome] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.CapturesCaptureCreated] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                captureType = function(a1) -- Line: 35
                    return a1
                end,
                triggerSource = function(a1) -- Line: 38
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.CapturesCarouselOpened] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.CapturesCarouselVideoExpanded] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.CapturesCarouselVideoMuteButtonActivated] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.CapturesCarouselVideoShrank] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.CapturesDeactivatedInGameMenu] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.CapturesDeactivatedChrome] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.CapturesEntrypointActivated] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                entrypointType = function(a1) -- Line: 92
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.CapturesEntrypointLatency] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryStat}}}
v1[EventNames.CapturesLegacyVideoRecordingDuration] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryStat}}}
v1[EventNames.CapturesPageOpenedInGameMenu] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.CapturesShareFromNonStandardServer] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.CapturesShareLatency] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryStat,
            dynamicCustomFields = {
                externalShareSource = function(a1) -- Line: 132
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.CapturesShareToastButtonActivated] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.CapturesVideoCaptureStarted] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                triggerType = function(a1) -- Line: 151
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.CapturesVideoCaptureStopped] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                triggerType = function(a1) -- Line: 163
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.ShareCaptureGenerateLinkFailed] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.ShareCapturePromptAccepted] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.ShareCapturePromptRejected] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.CapturePermissionsPromptAccepted] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.CapturePermissionsPromptRejected] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.CapturePermissionsPromptViewed] = {backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}}}
v1[EventNames.XExpEditingFlowDescriptionEdited] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 216; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpEditingFlowDescriptionEdited,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 224
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpEditingFlowGalleryItemSelected] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 235; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpEditingFlowGalleryItemSelected,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 243
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpEditingFlowGalleryNoCapturesAvailable] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 254; upvalues: EventTypes (val)
                return EventTypes.UserSeen
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpEditingFlowGalleryNoCapturesAvailable,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 262
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpEditingFlowMusicBackButtonPressed] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 273; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpEditingFlowMusicBackButtonPressed,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 281
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpEditingFlowMusicButtonPressed] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 292; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpEditingFlowMusicButtonPressed,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 300
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpEditingFlowMusicDoneButtonPressed] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 311; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpEditingFlowMusicDoneButtonPressed,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 319
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpEditingFlowMusicSelected] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 330; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpEditingFlowMusicSelected,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 338
                    return a1
                end,
                musicAssetId = function(a1) -- Line: 341
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpEditingFlowNextButtonPressed] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 352; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpEditingFlowNextButtonPressed,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 360
                    return a1
                end,
                editFlowState = function(a1) -- Line: 363
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpEditingFlowReturnButtonPressed] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 374; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpEditingFlowReturnButtonPressed,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 382
                    return a1
                end,
                editFlowState = function(a1) -- Line: 385
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpEditingFlowTextOverlayBackButtonPressed] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 396; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpEditingFlowTextOverlayBackButtonPressed,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 404
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpEditingFlowTextOverlayButtonPressed] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 415; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpEditingFlowTextOverlayButtonPressed,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 423
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpEditingFlowTextOverlayDoneButtonPressed] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 434; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpEditingFlowTextOverlayDoneButtonPressed,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 442
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpEditingFlowTrimBackButtonPressed] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 453; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpEditingFlowTrimBackButtonPressed,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 461
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpEditingFlowTrimButtonPressed] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 472; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpEditingFlowTrimButtonPressed,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 480
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpEditingFlowTrimDoneButtonPressed] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 491; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpEditingFlowTrimDoneButtonPressed,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 499
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpMomentCreationStarted] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 510; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpMomentCreationStarted,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 518
                    return a1
                end,
                source = function(a1) -- Line: 521
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpMomentsEditingFlowContinueToDescriptionButtonPressed] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 532; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpMomentsEditingFlowContinueToDescriptionButtonPressed,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 540
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpMomentsEditingFlowContinueToEditButtonPressed] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 551; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpMomentsEditingFlowContinueToEditButtonPressed,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 559
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpMomentsEditingFlowExited] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 570; upvalues: EventTypes (val)
                return EventTypes.UserSeen
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpMomentsEditingFlowExited,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 578
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.XExpMomentsEditingFlowPublished] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 589; upvalues: EventTypes (val)
                return EventTypes.UserSeen
            end,
            staticCustomFields = {
                eventContext = Contexts.Moments,
                action = EventNames.XExpMomentsEditingFlowPublished,
            },
            dynamicCustomFields = {
                creationSessionId = function(a1) -- Line: 597
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.CapturesCreateMomentToastViewed] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 608; upvalues: EventTypes (val)
                return EventTypes.UserSeen
            end,
            staticCustomFields = {
                eventContext = Contexts.Captures,
                btn = EventNames.CapturesCreateMomentToastViewed,
            },
        },
    },
}
v1[EventNames.CapturesCreateMomentToastButtonActivated] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 622; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Captures,
                btn = EventNames.CapturesCreateMomentToastButtonActivated,
            },
        },
    },
}
v1[EventNames.CapturesCarouselCreateMomentActivated] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 636; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Captures,
                btn = EventNames.CapturesCarouselCreateMomentActivated,
            },
        },
    },
}
v1[EventNames.CapturesControlsGalleryButtonClicked] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 650; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Captures,
                btn = EventNames.CapturesControlsGalleryButtonClicked,
            },
            dynamicCustomFields = {
                galleryButtonContent = function(a1) -- Line: 658
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.CapturesCreateMomentToastDownloadActivated] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 669; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Captures,
                btn = EventNames.CapturesCreateMomentToastDownloadActivated,
            },
        },
    },
}
v1[EventNames.CapturesCreateMomentToastShareActivated] = {
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 683; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.Captures,
                btn = EventNames.CapturesCreateMomentToastShareActivated,
            },
        },
    },
}

return v1