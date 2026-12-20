-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Analytics.TelemetryActionList
-- Decompile time: 34.04 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local SupportedTelemetryBackends = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends
local EventTypes = SocialLuaAnalytics.Analytics.Enums.EventTypes
local Contexts = SocialLuaAnalytics.Analytics.Enums.Contexts
local EventNames = require(script.Parent.EventNames)
local ButtonNames = require(script.Parent.ButtonNames)
local FFlagTCLearnMoreLink = require(TrustedContacts.Flags.FFlagTCLearnMoreLink)
local FFlagTFUpdateAnalytics = require(TrustedContacts.Flags.FFlagTFUpdateAnalytics)
local v1 = {
    defaults = {
        links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/trusted_connections.proto",
        throttlingThousandths = game:DefineFastInt("TrustedContactsAnalyticsThrottlingThousandths", 10000),
    },
}
v1[EventNames.FriendsRenameInfoModalSeen] = {
    description = "Friends rename info modal mounted",
    lastUpdated = {25, 6, 4},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 25; upvalues: EventTypes (val)
                return EventTypes.UserSeen
            end,
            staticCustomFields = {eventContext = Contexts.FriendsRenameInfoModal},
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
v1[EventNames.TCUpsellModalSeen] = {
    description = "TC Upsell modal mounted",
    lastUpdated = {25, 6, 4},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 43; upvalues: EventTypes (val)
                return EventTypes.UserSeen
            end,
            staticCustomFields = {eventContext = Contexts.TCUpsellModal},
            dynamicCustomFields = {
                modalVariant = function(a1) -- Line: 50
                    return a1
                end,
                source = function(a1) -- Line: 53
                    return a1
                end,
            },
        },
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                modalVariant = function(a1) -- Line: 61
                    return a1
                end,
                source = function(a1) -- Line: 64
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.TCEducationModalSeen] = {
    description = "TC Education modal mounted",
    lastUpdated = {25, 6, 4},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 77; upvalues: EventTypes (val)
                return EventTypes.UserSeen
            end,
            staticCustomFields = {eventContext = Contexts.TCEducationModal},
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
v1[EventNames.FriendsRenameLearnMoreClicked] = {
    description = "Friends rename info modal learn more text clicked",
    lastUpdated = {25, 6, 4},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 95; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {eventContext = Contexts.FriendsRenameInfoModal, btn = ButtonNames.LearnMore},
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
v1[EventNames.TrustedFriendsModalOkClicked] = {
    description = "Trusted friends info modal ok button clicked",
    lastUpdated = {26, 3, 20},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 114; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {eventContext = Contexts.TCUpsellModal, btn = ButtonNames.Ok},
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
v1[EventNames.TCUpsellCloseClicked] = {
    description = "TC Upsell modal close button clicked",
    lastUpdated = {25, 6, 4},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 133; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {eventContext = Contexts.TCUpsellModal, btn = ButtonNames.Close},
            dynamicCustomFields = {
                modalVariant = function(a1) -- Line: 141
                    return a1
                end,
                source = function(a1) -- Line: 144
                    return a1
                end,
            },
        },
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                modalVariant = function(a1) -- Line: 152
                    return a1
                end,
                source = function(a1) -- Line: 155
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.TCUpsellAcceptTrustedConnectionClicked] = {
    description = "TC Upsell modal accept trusted connection button clicked",
    lastUpdated = {25, 9, 17},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 168; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.TCUpsellModal,
                btn = ButtonNames.AcceptTrustedConnection,
            },
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
v1[EventNames.TCUpsellAddTrustedConnectionClicked] = {
    description = "TC Upsell modal add trusted connection button clicked",
    lastUpdated = {25, 9, 17},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 187; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.TCUpsellModal,
                btn = ButtonNames.AddTrustedConnection,
            },
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
v1[EventNames.TCEducationGotItClicked] = {
    description = "TC Education modal got it button clicked",
    lastUpdated = {25, 6, 4},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 206; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {eventContext = Contexts.TCEducationModal, btn = ButtonNames.GotIt},
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
v1[EventNames.TCEducationCloseClicked] = {
    description = "TC Education modal close button clicked",
    lastUpdated = {25, 6, 4},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 225; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {eventContext = Contexts.TCEducationModal, btn = ButtonNames.Close},
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
v1[EventNames.TCUpsellCancelClicked] = {
    description = "TC Upsell modal cancel button clicked",
    lastUpdated = {25, 9, 17},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 244; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {eventContext = Contexts.TCUpsellModal, btn = ButtonNames.Cancel},
            dynamicCustomFields = {
                modalVariant = function(a1) -- Line: 252
                    return a1
                end,
                source = function(a1) -- Line: 255
                    return a1
                end,
            },
        },
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                modalVariant = function(a1) -- Line: 263
                    return a1
                end,
                source = function(a1) -- Line: 266
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.TCUpsellAddViaLinkClicked] = {
    description = "TC Upsell modal 'Add via link' button clicked",
    lastUpdated = {26, 1, 28},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 279; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {eventContext = Contexts.TCUpsellModal, btn = ButtonNames.AddViaLink},
            dynamicCustomFields = {
                modalVariant = function(a1) -- Line: 287
                    return a1
                end,
                source = function(a1) -- Line: 290
                    return a1
                end,
            },
        },
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                modalVariant = function(a1) -- Line: 298
                    return a1
                end,
                source = function(a1) -- Line: 301
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.TrustedFriendsVPCPrologueOpened] = {
    description = "Trusted Friends VPC Prologue open button clicked in TC modal",
    lastUpdated = {26, 2, 26},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 314; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {eventContext = Contexts.TCUpsellModal, btn = ButtonNames.OpenVPCPrologue},
            dynamicCustomFields = {
                modalVariant = function(a1) -- Line: 322
                    return a1
                end,
                source = function(a1) -- Line: 325
                    return a1
                end,
            },
        },
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                modalVariant = function(a1) -- Line: 333
                    return a1
                end,
                source = function(a1) -- Line: 336
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.TrustedFriendsVPCAskClicked] = {
    description = "Trusted Friends VPC Prologue Ask button clicked",
    lastUpdated = {26, 2, 26},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 349; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {eventContext = Contexts.TrustedFriendsVPCPrologue, btn = ButtonNames.Ask},
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
v1[EventNames.TrustedFriendsVPCCancelClicked] = {
    description = "Trusted Friends VPC Prologue Cancel button clicked",
    lastUpdated = {26, 2, 26},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 368; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {eventContext = Contexts.TrustedFriendsVPCPrologue, btn = ButtonNames.Cancel},
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
v1[EventNames.TCEducationManageConnectionsClicked] = {
    description = "TC Education modal manage connections button clicked",
    lastUpdated = {25, 6, 4},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 387; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.TCEducationModal,
                btn = ButtonNames.ManageConnections,
            },
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
v1[EventNames.TCStreamNotificationAcceptClicked] = {
    description = "TC stream notification accept CTA clicked",
    lastUpdated = {26, 1, 16},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 406; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.StreamNotification,
                btn = ButtonNames.AcceptTrustedConnection,
            },
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
v1[EventNames.TCToastNotificationAcceptClicked] = {
    description = "TC toast notification accept CTA clicked",
    lastUpdated = {26, 1, 16},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 425; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                eventContext = Contexts.ToastNotification,
                btn = ButtonNames.AcceptTrustedConnection,
            },
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
local TCUpsellIsATrustedConnectionNowToastShown = EventNames.TCUpsellIsATrustedConnectionNowToastShown
v1[TCUpsellIsATrustedConnectionNowToastShown] = if not FFlagTFUpdateAnalytics then
    nil
else
    {
        description = "TC Upsell modal 'is a trusted connection now' success toast shown",
        lastUpdated = {26, 6, 5},
        backendsList = {
            {
                type = SupportedTelemetryBackends.EventIngest,
                overrideName = function() -- Line: 445; upvalues: EventTypes (val)
                    return EventTypes.UserSeen
                end,
                staticCustomFields = {eventContext = Contexts.TCUpsellModal},
                dynamicCustomFields = {
                    modalVariant = function(a1) -- Line: 452
                        return a1
                    end,
                    source = function(a1) -- Line: 455
                        return a1
                    end,
                },
            },
            {
                type = SupportedTelemetryBackends.RobloxTelemetryCounter,
                dynamicCustomFields = {
                    modalVariant = function(a1) -- Line: 463
                        return a1
                    end,
                    source = function(a1) -- Line: 466
                        return a1
                    end,
                },
            },
        },
    }
local TCUpsellInvalidTrustedFriendState = EventNames.TCUpsellInvalidTrustedFriendState
v1[TCUpsellInvalidTrustedFriendState] = if not FFlagTFUpdateAnalytics then
    nil
else
    {
        description = "TC Upsell modal encountered an invalid trusted friend state",
        lastUpdated = {26, 6, 5},
        backendsList = {
            {
                type = SupportedTelemetryBackends.EventIngest,
                overrideName = function() -- Line: 481; upvalues: EventTypes (val)
                    return EventTypes.UserSeen
                end,
                staticCustomFields = {eventContext = Contexts.TCUpsellModal},
                dynamicCustomFields = {
                    modalVariant = function(a1) -- Line: 488
                        return a1
                    end,
                    source = function(a1) -- Line: 491
                        return a1
                    end,
                    tfActionsEnum = function(a1) -- Line: 494
                        return a1
                    end,
                },
            },
            {
                type = SupportedTelemetryBackends.RobloxTelemetryCounter,
                dynamicCustomFields = {
                    modalVariant = function(a1) -- Line: 502
                        return a1
                    end,
                    source = function(a1) -- Line: 505
                        return a1
                    end,
                    tfActionsEnum = function(a1) -- Line: 508
                        return a1
                    end,
                },
            },
        },
    }
local TCUpsellAgePrecheckTriggered = EventNames.TCUpsellAgePrecheckTriggered
v1[TCUpsellAgePrecheckTriggered] = if not FFlagTFUpdateAnalytics then
    nil
else
    {
        description = "TC Upsell facial age estimation precheck triggered",
        lastUpdated = {26, 6, 5},
        backendsList = {
            {
                type = SupportedTelemetryBackends.EventIngest,
                overrideName = function() -- Line: 523; upvalues: EventTypes (val)
                    return EventTypes.UserSeen
                end,
                staticCustomFields = {eventContext = Contexts.TCUpsellModal},
                dynamicCustomFields = {
                    source = function(a1) -- Line: 530
                        return a1
                    end,
                    tfActionsEnum = function(a1) -- Line: 533
                        return a1
                    end,
                },
            },
            {
                type = SupportedTelemetryBackends.RobloxTelemetryCounter,
                dynamicCustomFields = {
                    source = function(a1) -- Line: 541
                        return a1
                    end,
                    tfActionsEnum = function(a1) -- Line: 544
                        return a1
                    end,
                },
            },
        },
    }
local TCUpsellAgePrecheckSucceeded = EventNames.TCUpsellAgePrecheckSucceeded
v1[TCUpsellAgePrecheckSucceeded] = if not FFlagTFUpdateAnalytics then
    nil
else
    {
        description = "TC Upsell facial age estimation precheck succeeded",
        lastUpdated = {26, 6, 5},
        backendsList = {
            {
                type = SupportedTelemetryBackends.EventIngest,
                overrideName = function() -- Line: 559; upvalues: EventTypes (val)
                    return EventTypes.UserSeen
                end,
                staticCustomFields = {eventContext = Contexts.TCUpsellModal},
                dynamicCustomFields = {
                    source = function(a1) -- Line: 566
                        return a1
                    end,
                    tfActionsEnum = function(a1) -- Line: 569
                        return a1
                    end,
                },
            },
            {
                type = SupportedTelemetryBackends.RobloxTelemetryCounter,
                dynamicCustomFields = {
                    source = function(a1) -- Line: 577
                        return a1
                    end,
                    tfActionsEnum = function(a1) -- Line: 580
                        return a1
                    end,
                },
            },
        },
    }
local TCUpsellAgePrecheckFailed = EventNames.TCUpsellAgePrecheckFailed
v1[TCUpsellAgePrecheckFailed] = if not FFlagTFUpdateAnalytics then
    nil
else
    {
        description = "TC Upsell facial age estimation precheck failed",
        lastUpdated = {26, 6, 5},
        backendsList = {
            {
                type = SupportedTelemetryBackends.EventIngest,
                overrideName = function() -- Line: 595; upvalues: EventTypes (val)
                    return EventTypes.UserSeen
                end,
                staticCustomFields = {eventContext = Contexts.TCUpsellModal},
                dynamicCustomFields = {
                    source = function(a1) -- Line: 602
                        return a1
                    end,
                    tfActionsEnum = function(a1) -- Line: 605
                        return a1
                    end,
                },
            },
            {
                type = SupportedTelemetryBackends.RobloxTelemetryCounter,
                dynamicCustomFields = {
                    source = function(a1) -- Line: 613
                        return a1
                    end,
                    tfActionsEnum = function(a1) -- Line: 616
                        return a1
                    end,
                },
            },
        },
    }
local TCUpsellLearnMoreClicked = EventNames.TCUpsellLearnMoreClicked
v1[TCUpsellLearnMoreClicked] = if not FFlagTCLearnMoreLink then
    nil
else
    {
        description = "Learn more link clicked",
        lastUpdated = {12, 3, 26},
        backendsList = {
            {
                type = SupportedTelemetryBackends.EventIngest,
                overrideName = function() -- Line: 631; upvalues: EventTypes (val)
                    return EventTypes.ButtonClick
                end,
                staticCustomFields = {btn = "LearnMoreLink", eventContext = Contexts.TCUpsellModal},
            },
            {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
        },
    }

return v1