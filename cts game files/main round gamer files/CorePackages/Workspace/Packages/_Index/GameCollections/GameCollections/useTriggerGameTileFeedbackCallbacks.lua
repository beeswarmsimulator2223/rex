-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.useTriggerGameTileFeedbackCallbacks
-- Decompile time: 1.97 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local React = require(Parent.React)
local useTriggerFeedback = require(Parent.InteractionFeedback).useTriggerFeedback

require(Parent.InteractionFeedback)

local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppSduiGameTileInteractionFeedback = require(Parent.SharedFlags).FFlagLuaAppSduiGameTileInteractionFeedback

return function(a1)
    -- Line: 17
    -- upvalues: FFlagLuaAppSduiGameTileInteractionFeedback (val), useTriggerFeedback (val), React (val)
    -- upvalues: DiscoveryEventErrorLogger (val)
    -- types: a1: function?
    local u4 = if not FFlagLuaAppSduiGameTileInteractionFeedback then useTriggerFeedback() else a1
    local u8 = React.useRef(nil)
    local v1 = {u4, u8}
    local v2 = {u4, u8}

    return (React.useCallback(
        function(a1)
            -- Line: 22
            -- upvalues: FFlagLuaAppSduiGameTileInteractionFeedback (upval), u4 (val), DiscoveryEventErrorLogger (upval)
            -- upvalues: u8 (val)
            local GuiState = a1.GuiState

            if FFlagLuaAppSduiGameTileInteractionFeedback and not u4 then
                DiscoveryEventErrorLogger.reportError("GameTileMissingTriggerFeedback", "useTriggerGameTileFeedbackCallbacks called without triggerFeedbackFn; interaction feedback is disabled")
                return
            end

            if u8.current == Enum.GuiState.Press then
                u4("Default", "Release")
            end

            if GuiState == Enum.GuiState.Hover then
                u4("Default", "Hover")
            end

            if GuiState == Enum.GuiState.Press then
                u4("Default", "Press")
            end

            u8.current = GuiState
        end,
        v1
    )),
        (React.useCallback(
            function()
                -- Line: 44
                -- upvalues: FFlagLuaAppSduiGameTileInteractionFeedback (upval), u4 (val)
                -- upvalues: DiscoveryEventErrorLogger (upval), u8 (val)
                if FFlagLuaAppSduiGameTileInteractionFeedback and not u4 then
                    DiscoveryEventErrorLogger.reportError("GameTileMissingTriggerFeedback", "useTriggerGameTileFeedbackCallbacks called without triggerFeedbackFn; interaction feedback is disabled")
                    return
                end

                if u8.current == Enum.GuiState.Press then
                    u4("Default", "Release")
                end

                u8.current = Enum.GuiState.Idle
            end,
            v2
        ))
end