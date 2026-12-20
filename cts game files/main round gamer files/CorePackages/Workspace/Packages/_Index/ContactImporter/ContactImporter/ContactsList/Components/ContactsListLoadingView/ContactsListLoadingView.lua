-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsListLoadingView.ContactsListLoadingView
-- Decompile time: 1.65 ms

local Parent = script.Parent.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local t = dependencies.t
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local withLocalization = dependencies.withLocalization
local FullPageModal = UIBlox.App.Dialog.Modal.FullPageModal
local withStyle = UIBlox.Style.withStyle
local TextKeys = require(Parent.Common.TextKeys)
local ContactsGlimmer = require(Parent.ContactsList.Components.ContactsGlimmer)
local v1 = Roact.PureComponent:extend("ContactsListLoadingView")
v1.validateProps = t.strictInterface({screenSize = t.Vector2})

function v1.render(a1)
    -- Line: 29
    -- upvalues: withLocalization (val), TextKeys (val), withStyle (val), Roact (val), FullPageModal (val)
    -- upvalues: ContactsGlimmer (val)
    local screenSize = a1.props.screenSize
    return withLocalization({titleText = TextKeys.CONTACTS_LIST_TITLE})(function(a1)
        -- Line: 34
        -- upvalues: withStyle (upval), Roact (upval), FullPageModal (upval), screenSize (val), ContactsGlimmer (upval)
        return withStyle(function(a1_2)
            -- Line: 35
            -- upvalues: Roact (upval), FullPageModal (upval), a1 (val), screenSize (upval), ContactsGlimmer (upval)
            return Roact.createElement(
                FullPageModal,
                {title = a1.titleText, screenSize = screenSize},
                {
                    LoadingViewContainer = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Size = UDim2.new(1, 0, 1, 0),
                        },
                        {
                            UIListLayout = Roact.createElement(
                                "UIListLayout",
                                {
                                    FillDirection = Enum.FillDirection.Vertical,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    Padding = UDim.new(0, 12),
                                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                }
                            ),
                            UIPadding = Roact.createElement(
                                "UIPadding",
                                {
                                    PaddingTop = UDim.new(0, 24),
                                    PaddingBottom = UDim.new(0, 36),
                                }
                            ),
                            Glimmer1 = Roact.createElement(
                                ContactsGlimmer,
                                {layoutOrder = 1}
                            ),
                            Glimmer2 = Roact.createElement(
                                ContactsGlimmer,
                                {layoutOrder = 2}
                            ),
                            Glimmer3 = Roact.createElement(
                                ContactsGlimmer,
                                {layoutOrder = 3}
                            ),
                        }
                    ),
                }
            )
        end)
    end)
end

return v1