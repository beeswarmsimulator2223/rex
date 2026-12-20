-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CustomForms.CustomForms.Form.CustomFormContainer
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("CustomForms")).Parent
local React = require(Parent.React)
local CustomFormView = require(script.Parent.CustomFormView)
local CustomFormSelection = require(script.Parent.CustomFormSelection)
local useCustomFormViewModel = require(script.Parent.useCustomFormViewModel)

local function CustomFormBody(a1)
    -- Line: 11
    -- upvalues: useCustomFormViewModel (val), React (val), CustomFormView (val)
    return React.createElement(CustomFormView, (useCustomFormViewModel(a1)))
end

return React.memo(function(a1) -- Line: 16; upvalues: CustomFormSelection (val), React (val), CustomFormBody (val)
    local v1 = table.clone(a1)
    v1.key = ("%*:%*"):format(CustomFormSelection.draftKey(a1.definition), a1.response ~= nil)

    return React.createElement(CustomFormBody, v1)
end)