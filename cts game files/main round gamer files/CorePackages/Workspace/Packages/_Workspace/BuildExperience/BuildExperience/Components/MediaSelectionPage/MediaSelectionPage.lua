-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MediaSelectionPage.MediaSelectionPage
-- Decompile time: 3.11 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local MediaSelector = require(script.Parent.MediaSelector)

require(script.Parent.types)

return function(a1)
    -- Line: 27
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), View (val), IconButton (val)
    -- upvalues: IconName (val), InputSize (val), ButtonVariant (val), Text (val), MediaSelector (val)
    -- types: a1: table
    local title = (useLocalization({title = LocalizationStrings.MEDIA_SELECTION_TITLE})).title
    local u10 = React.useRef(nil)

    return React.createElement(
        View,
        {tag = "col size-full bg-surface-0"},
        {
            Header = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = {
                        ["composition-content-header row align-y-center gap-small size-full-0 auto-y padding-y-medium"] = true,
                    },
                },
                {
                    Back = React.createElement(
                        IconButton,
                        {
                            LayoutOrder = 1,
                            isCircular = true,
                            icon = IconName.ChevronLargeLeft,
                            onActivated = React.useCallback(
                                function() -- Line: 34; upvalues: u10 (val), a1 (val)
                                    if u10.current then
                                        u10.current()
                                        return
                                    end

                                    a1.onClose()
                                end,
                                {a1.onClose}
                            ),
                            size = InputSize.Large,
                            variant = ButtonVariant.Utility,
                        }
                    ),
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "fill auto-y text-heading-medium text-align-x-left text-truncate-end content-emphasis",
                            Text = title,
                        }
                    ),
                }
            ),
            Content = React.createElement(
                View,
                {LayoutOrder = 2, tag = {["shrink size-full"] = true}},
                {
                    MediaSelector = React.createElement(
                        MediaSelector,
                        {
                            universeId = a1.universeId,
                            onBack = a1.onClose,
                            backHandlerRef = u10,
                        }
                    ),
                }
            ),
        }
    )
end