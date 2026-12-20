-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.AutocompleteDropdown.AutocompleteDropdownReducer
-- Decompile time: 2.91 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChat.Actions
local AutocompleteDropdownActivated = require(Actions.AutocompleteDropdownActivated)
local AutocompleteDropdownResultsChanged = require(Actions.AutocompleteDropdownResultsChanged)
local AutocompleteDropdownSelectionChanged = require(Actions.AutocompleteDropdownSelectionChanged)
local AutocompleteDropdownTypeChanged = require(Actions.AutocompleteDropdownTypeChanged)
local AutocompleteDropdownDeactivated = require(Actions.AutocompleteDropdownDeactivated)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AutocompleteDropdownActivated.name] = function(a1, a2) -- Line: 30; upvalues: Dictionary (val); types: a1: table
    return Dictionary.join(
        a1,
        {activated = a2.activated}
    )
end

v1[AutocompleteDropdownResultsChanged.name] = function(a1, a2)
    -- Line: 33
    -- upvalues: Dictionary (val)
    -- types: a1: table
    return Dictionary.join(
        a1,
        {selectedIndex = 1, results = a2.results, query = a2.query or ""}
    )
end

v1[AutocompleteDropdownSelectionChanged.name] = function(a1, a2)
    -- Line: 43
    -- upvalues: Dictionary (val)
    -- types: a1: table
    return Dictionary.join(
        a1,
        {selectedIndex = a2.selectedIndex}
    )
end

v1[AutocompleteDropdownTypeChanged.name] = function(a1, a2)
    -- Line: 49
    -- upvalues: Dictionary (val)
    -- types: a1: table
    if a2.autocompleteType ~= a1.autocompleteType then
        return Dictionary.join(
            a1,
            {
                activated = false,
                query = "",
                selectedIndex = 1,
                autocompleteType = a2.autocompleteType,
                results = {},
            }
        )
    end

    return a1
end

v1[AutocompleteDropdownDeactivated.name] = function(a1, a2)
    -- Line: 61
    -- upvalues: Dictionary (val)
    -- types: a1: table
    return Dictionary.join(
        a1,
        {
            autocompleteType = "none",
            activated = false,
            query = "",
            selectedIndex = 1,
            results = {},
        }
    )
end

return createReducer(
    {
        activated = false,
        query = "",
        selectedIndex = 1,
        autocompleteType = "none",
        results = {},
    },
    v1
)