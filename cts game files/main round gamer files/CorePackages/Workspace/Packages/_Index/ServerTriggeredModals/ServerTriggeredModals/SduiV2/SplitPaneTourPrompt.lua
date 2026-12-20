-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.SplitPaneTourPrompt
-- Decompile time: 1.99 ms

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local Logger = require(ServerTriggeredModals.Logger)
local reportPromptImpression = require(ServerTriggeredModals.reportPromptImpression)
local sendModalImpressionEvent = (require(Parent.ServerTriggeredModalImpressions)).sendModalImpressionEvent

return {
    handlePromptsResponse = function(a1)
        -- Line: 11
        -- upvalues: LocalUserIdStore (val), Parent (val), reportPromptImpression (val), Logger (val)
        -- upvalues: sendModalImpressionEvent (val)
        if type(a1) == "table" and type(a1.custom_prompts) == "table" then
            local v1 = LocalUserIdStore.getCurrentUserId(false)

            if v1 == "" or a1.custom_prompts.SplitPaneEducationalTour == nil then
                return
            end

            local v2 = require(Parent.SplitPane).getSplitPaneEducationalTourStore(false)

            if v2.hasHandledCustomPromptForUser(v1) then
                return
            end

            v2.setHasHandledCustomPromptForUser(v1, true)
            v2.setPendingUserId(v1)

            v2.setOnTourVisible(function()
                -- Line: 33
                -- upvalues: reportPromptImpression (upval), Logger (upval), sendModalImpressionEvent (upval)
                (reportPromptImpression("SplitPaneEducationalTour", "SplitPaneEducationalTour")):catch(function()
                    -- Line: 36
                    -- upvalues: Logger (upval)
                    Logger:warning("Failed to report split-pane educational prompt impression")
                end)

                sendModalImpressionEvent("SplitPaneEducationalTour", "SplitPaneEducationalTour")
            end)

            v2.setIsOpen(true)
        end
    end,
}