-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Connection.FocusHandlerUtils.FocusHandlerContextProvider
-- Decompile time: 2.51 ms

local GuiService = game:GetService("GuiService")
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.InGameMenuDependencies).Roact
local FocusHandlerContext = require(script.Parent.FocusHandlerContext)
local v1 = Roact.PureComponent:extend("FocusHandlerContextProvider")

function v1.init(a1) -- Line: 17
    a1.state = {}
    a1.previousSelections = {}
end

function v1:requestFocusForHandlerId(a2) -- Line: 25
    self:setState(function(a1) -- Line: 26; upvalues: a2 (val)
        if a1.currentHandlerId == nil then
            return {currentHandlerId = a2}
        end

        if a2 ~= a1.currentHandlerId then
            return {candidateHandlerId = a2}
        end

        return nil
    end)
end

function v1:blurCurrentFocusHandler(a2, a3) -- Line: 41; upvalues: GuiService (val), Roact (val)
    self:setState(function(a1)
        -- Line: 42
        -- upvalues: a2 (val), a3 (val), GuiService (upval), self (val), Roact (upval)
        if a1.currentHandlerId ~= a2 then
            return nil
        end

        local SelectedCoreObject = nil

        if not a3 then
            SelectedCoreObject = GuiService.SelectedCoreObject
        end

        self.previousSelections[a2] = SelectedCoreObject

        if a1.candidateHandlerId ~= nil then
            return {currentHandlerId = a1.candidateHandlerId, candidateHandlerId = Roact.None}
        end

        return {currentHandlerId = Roact.None}
    end)
end

function v1:forgetLastSelectionForHandlerId(a2) -- Line: 67
    self.previousSelections[a2] = nil
end

function v1.render(a1) -- Line: 71; upvalues: Roact (val), FocusHandlerContext (val)
    return Roact.createElement(
        FocusHandlerContext.Provider,
        {
            value = {
                currentHandlerId = a1.state.currentHandlerId,
                candidateHandlerId = a1.state.candidateHandlerId,
                previousSelections = a1.previousSelections,
                requestFocusForHandlerId = function(a1_2) -- Line: 77; upvalues: a1 (val)
                    a1:requestFocusForHandlerId(a1_2)
                end,
                forgetLastSelectionForHandlerId = function(a1_2) -- Line: 80; upvalues: a1 (val)
                    a1:forgetLastSelectionForHandlerId(a1_2)
                end,
                blurCurrentFocusHandler = function(a1_2, a2) -- Line: 83; upvalues: a1 (val)
                    a1:blurCurrentFocusHandler(a1_2, a2)
                end,
            },
        },
        a1.props[Roact.Children]
    )
end

return v1