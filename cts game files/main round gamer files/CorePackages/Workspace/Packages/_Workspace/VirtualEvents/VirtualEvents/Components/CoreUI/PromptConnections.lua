-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.CoreUI.PromptConnections
-- Decompile time: 17.67 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local useContext = React.useContext
local useEventConnection = ReactUtils.useEventConnection
local fetchEventDetails = require(Parent_2.Common.fetchEventDetails)
local ServiceOverrideContext = require(Parent_2.Components.CoreUI.ServiceOverrideContext)
local FFlagInGameRsvpPushUpsellEnabled = (require(Parent.SharedFlags)).FFlagInGameRsvpPushUpsellEnabled

return function(a1)
    -- Line: 28
    -- upvalues: useRoactService (val), RoactNetworking (val), useContext (val), ServiceOverrideContext (val)
    -- upvalues: React (val), fetchEventDetails (val), FFlagInGameRsvpPushUpsellEnabled (val), useEventConnection (val)
    -- types: a1: table
    local u3 = useRoactService(RoactNetworking)
    local socialService = useContext(ServiceOverrideContext).socialService
    local useCallback = React.useCallback
    local v1 = {a1.openRsvpPrompt, u3}

    useEventConnection(
        socialService.ShowPromptRsvpToEvent,
        (useCallback(
            function(a1_2)
                -- Line: 35
                -- upvalues: fetchEventDetails (upval), u3 (val), a1 (val), socialService (val)
                -- upvalues: FFlagInGameRsvpPushUpsellEnabled (upval)
                -- types: a1_2: string
                (fetchEventDetails(u3, a1_2)):andThen(
                    function(a1_3) -- Line: 36; upvalues: a1 (upval), a1_2 (val)
                        a1.openRsvpPrompt(a1_2, a1_3)
                    end,
                    function(a1_3)
                        -- Line: 38
                        -- upvalues: socialService (upval), a1_2 (val), FFlagInGameRsvpPushUpsellEnabled (upval)
                        -- upvalues: a1 (upval)
                        socialService:PromptRsvpToEventCompleted(a1_2, false, Enum.RsvpStatus.None)
                        warn("Error fetching event details: ", a1_3)

                        if not FFlagInGameRsvpPushUpsellEnabled then
                            a1.closePrompt()
                        end
                    end
                )
            end,
            v1
        ))
    )

    return React.createElement(
        React.Fragment,
        {},
        {}
    )
end