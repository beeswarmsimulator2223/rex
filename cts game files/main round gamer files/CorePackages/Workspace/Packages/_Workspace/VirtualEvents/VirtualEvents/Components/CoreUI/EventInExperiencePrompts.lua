-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.CoreUI.EventInExperiencePrompts
-- Decompile time: 43.19 ms

local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Cryo = require(Parent_2.Cryo)
local useState = React.useState
local PromptConnections = require(Parent.Components.CoreUI.PromptConnections)
local RsvpPrompt = require(Parent.Components.CoreUI.RsvpPrompt)

require(Parent.Common.InGameRsvpPushUpsellTypes)

local FocusNavigationUtils = require(Parent_2.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local u41 = game:DefineFastFlag("FixFocusWhenInGameMenuIsOpen", false)
local FFlagInGameRsvpPushUpsellEnabled = require(Parent_2.SharedFlags).FFlagInGameRsvpPushUpsellEnabled
local FIntInGameRsvpPushUpsellDelayMs = require(Parent.Flags.FIntInGameRsvpPushUpsellDelayMs)
local fetchInGameRsvpPushUpsell = if not FFlagInGameRsvpPushUpsellEnabled then
    nil
else
    require(Parent.Common.fetchInGameRsvpPushUpsell)
local isInGameMenuOpen = if not FFlagInGameRsvpPushUpsellEnabled then
    nil
else
    require(Parent.Common.isInGameMenuOpen)
local PushUpsellPromptContainer = if not FFlagInGameRsvpPushUpsellEnabled then
    nil
else
    require(Parent.Components.CoreUI.PushUpsellPrompt.PushUpsellPromptContainer)
local u72 = {PromptRsvp = RsvpPrompt}

if FFlagInGameRsvpPushUpsellEnabled then
    u72.PromptPushUpsell = PushUpsellPromptContainer
end

local function enqueuePrompt(a1, a2) -- Line: 75; upvalues: Cryo (val); types: a1: table, a2: table
    if a1.promptType ~= nil then
        return Cryo.Dictionary.join(
            a1,
            {
                promptQueue = Cryo.List.join(
                    a1.promptQueue,
                    {a2}
                ),
            }
        )
    end

    return {promptType = a2.promptType, promptData = a2.promptData, promptQueue = {}}
end

local function dequeuePrompt(a1) -- Line: 88; upvalues: Cryo (val); types: a1: table
    if not Cryo.isEmpty(a1.promptQueue) then
        return Cryo.Dictionary.join(
            a1,
            {
                promptType = a1.promptQueue[1].promptType,
                promptData = a1.promptQueue[1].promptData,
                promptQueue = Cryo.List.removeIndex(a1.promptQueue, 1),
            }
        )
    end

    return {promptData = {}, promptQueue = {}}
end

local u103 = if not FFlagInGameRsvpPushUpsellEnabled then
    function(a1) -- Line: 153; types: a1: function
        return nil
    end
else
    function(a1)
        -- Line: 104
        -- upvalues: React (val), enqueuePrompt (val), fetchInGameRsvpPushUpsell (val)
        -- upvalues: FIntInGameRsvpPushUpsellDelayMs (val), isInGameMenuOpen (val)
        -- types: a1: function
        local u4 = React.useRef(true)
        React.useEffect(
            function() -- Line: 106; upvalues: u4 (val)
                u4.current = true
                return function() -- Line: 108; upvalues: u4 (upval)
                    u4.current = false
                end
            end,
            {}
        )

        local u13 = React.useRef(false)
        local v1 = {a1}
        local u19 = React.useCallback(
            function(a1_2) -- Line: 118; upvalues: u13 (val), a1 (val), enqueuePrompt (upval)
                if u13.current then
                    return
                end

                u13.current = true
                a1(function(a1) -- Line: 123; upvalues: enqueuePrompt (upval), a1_2 (val); types: a1: table
                    return enqueuePrompt(
                        a1,
                        {promptType = "PromptPushUpsell", promptData = a1_2}
                    )
                end)
            end,
            v1
        )

        return React.useCallback(
            function(a1)
                -- Line: 131
                -- upvalues: fetchInGameRsvpPushUpsell (upval), FIntInGameRsvpPushUpsellDelayMs (upval), u4 (val)
                -- upvalues: isInGameMenuOpen (upval), u19 (val)
                -- types: a1: string
                (fetchInGameRsvpPushUpsell.fetch()):andThen(function(a1_2)
                    -- Line: 132
                    -- upvalues: FIntInGameRsvpPushUpsellDelayMs (upval), u4 (upval), isInGameMenuOpen (upval)
                    -- upvalues: u19 (upval), a1 (val)
                    if a1_2 == nil then
                        return
                    end

                    task.delay(
                        FIntInGameRsvpPushUpsellDelayMs / 1000,
                        function()
                            -- Line: 136
                            -- upvalues: u4 (upval), isInGameMenuOpen (upval), u19 (upval), a1_2 (val), a1 (upval)
                            if u4.current and not isInGameMenuOpen() then
                                u19({
                                    promptType = a1_2.promptType,
                                    path = a1_2.path,
                                    translations = a1_2.translations,
                                    eventId = a1,
                                })
                            end
                        end
                    )
                end)
            end,
            {u19}
        )
    end

return function(a1)
    -- Line: 161
    -- upvalues: useState (val), React (val), FFlagInGameRsvpPushUpsellEnabled (val), dequeuePrompt (val), Cryo (val)
    -- upvalues: u103 (val), u72 (val), enqueuePrompt (val), u41 (val), GuiService (val), PromptConnections (val)
    -- upvalues: FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- types: a1: table
    local v1
    local u4, u5 = useState({promptQueue = {}})
    local promptData = u4.promptData
    local promptType = u4.promptType
    local v2 = {u4, u5}
    local v3 = React.useCallback(
        function()
            -- Line: 171
            -- upvalues: FFlagInGameRsvpPushUpsellEnabled (upval), u5 (val), dequeuePrompt (upval), Cryo (upval)
            -- upvalues: u4 (val)
            if FFlagInGameRsvpPushUpsellEnabled then
                u5(dequeuePrompt)
                return
            end

            if not Cryo.isEmpty(u4.promptQueue) then
                u5(
                    Cryo.Dictionary.join(
                        u4,
                        {
                            promptType = u4.promptQueue[1].promptType,
                            promptData = u4.promptQueue[1].promptData,
                            promptQueue = Cryo.List.removeIndex(u4.promptQueue, 1),
                        }
                    )
                )
                return
            end

            u5({promptData = {}, promptQueue = {}})
        end,
        v2
    )
    local v4 = u103(u5)
    local u28 = nil

    if promptType then
        v1 = u72[promptType]

        if not v1 then
            error((("Unexpected prompt type: %*!"):format(promptType)))
        else
            u28 = React.createElement(
                v1,
                {
                    enableInputDelayed = a1.enableInputDelayed,
                    promptData = promptData,
                    closePrompt = v3,
                    overrideUseWideMode = a1.overrideUseWideMode,
                    onRsvpGoingSucceeded = v4,
                }
            )
        end
    end

    local v5 = {u4, u5}
    v1 = React.useCallback(
        function(a1, a2)
            -- Line: 210
            -- upvalues: FFlagInGameRsvpPushUpsellEnabled (upval), u5 (val), enqueuePrompt (upval), u4 (val)
            -- upvalues: Cryo (upval)
            -- types: a1: string, a2: table
            if FFlagInGameRsvpPushUpsellEnabled then
                u5(function(a1_2)
                    -- Line: 213
                    -- upvalues: enqueuePrompt (upval), a1 (val), a2 (val)
                    -- types: a1_2: table
                    return enqueuePrompt(
                        a1_2,
                        {promptType = "PromptRsvp", promptData = {eventId = a1, eventDetails = a2}}
                    )
                end)
                return
            end

            if u4.promptType ~= nil then
                u5(
                    Cryo.Dictionary.join(
                        u4,
                        {
                            promptQueue = Cryo.List.join(
                                u4.promptQueue,
                                {
                                    {
                                        promptType = "PromptRsvp",
                                        promptData = {eventId = a1, eventDetails = a2},
                                    },
                                }
                            ),
                        }
                    )
                )
                return
            end

            u5({
                promptType = "PromptRsvp",
                promptData = {eventId = a1, eventDetails = a2},
                promptQueue = {},
            })
        end,
        v5
    )
    local v6 = nil

    if u41 then
        local v7, v8 = React.useState(GuiService.MenuIsOpen)
        v6 = v7
        local u55 = v8
        local v9 = {u28}

        React.useEffect(
            function() -- Line: 253; upvalues: u28 (ref), u55 (ref), GuiService (upval)
                if not u28 then
                    return
                end

                u55(GuiService.MenuIsOpen)

                local u10 = GuiService.MenuOpened:Connect(function() -- Line: 261; upvalues: u55 (upval)
                    u55(true)
                end)
                local u16 = GuiService.MenuClosed:Connect(function() -- Line: 264; upvalues: u55 (upval)
                    u55(false)
                end)

                return function() -- Line: 267; upvalues: u10 (val), u16 (val)
                    u10:Disconnect()
                    u16:Disconnect()
                end
            end,
            v9
        )
    end

    local createElement_2 = React.createElement
    local Fragment = React.Fragment
    local v10 = {
        PromptConnections = React.createElement(
            PromptConnections,
            {openRsvpPrompt = v1, closePrompt = v3}
        ),
    }
    v10.FocusNavigationCoreScriptsWrapper = if not u28 then
        nil
    else
        React.createElement(
            FocusRoot,
            {
                isIsolated = true,
                isAutoFocusRoot = true,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                isFocusable = if not u41 then nil else not v6,
            },
            {Prompt = u28}
        )

    return (createElement_2(
        Fragment,
        {},
        v10
    ))
end