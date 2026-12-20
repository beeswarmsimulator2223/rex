-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Components.SurfaceWrapper
-- Decompile time: 1.28 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local Surface = require(OnPlatformSurveys.Enums.Surface)
local SurveyModal = require(OnPlatformSurveys.Components.SurveyModal)

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: Surface (val), React (val), SurveyModal (val), View (val)
    -- types: a1: table
    if a1.surface == Surface.Modal then
        return React.createElement(
            SurveyModal,
            {
                isOpen = a1.isOpen,
                onClose = a1.onClose,
                title = a1.title,
                footer = a1.footer,
                children = a1.children,
            }
        )
    end

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y"},
        a1.children
    )
end)