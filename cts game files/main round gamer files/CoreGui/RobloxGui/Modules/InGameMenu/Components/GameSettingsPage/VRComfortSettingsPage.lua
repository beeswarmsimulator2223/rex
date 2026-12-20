-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.VRComfortSettingsPage
-- Decompile time: 3.03 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Parent_3 = script.Parent.Parent.Parent
local Page = require(script.Parent.Parent.Page)
local CloseMenu = require(Parent_3.Thunks.CloseMenu)
local u44 = nil
local u50 = nil

if game:GetEngineFeature("VRMoreComfortSettings") then
    u44 = require(script.Parent.VRComfortAutoToggleEntry)
    u50 = require(script.Parent.ComfortSettingsEntry)
end

local v1 = Roact.PureComponent:extend("VRComfortSettingsPage")
v1.validateProps = t.strictInterface({closeMenu = t.callback, pageTitle = t.string})

local function createLayoutOrderGenerator() -- Line: 25
    local u0 = 0
    return function() -- Line: 27; upvalues: u0 (ref)
        u0 = u0 + 1
        return u0
    end
end

function v1.render(a1)
    -- Line: 33
    -- upvalues: withFoundationOrUIBloxStyle (val), Roact (val), Page (val), u50 (ref), u44 (ref)
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 34
            return {}
        end,
        function(a1_2) -- Line: 36; upvalues: Roact (upval), Page (upval), a1 (val), u50 (upval), u44 (upval)
            local u1 = 0

            local function v1() -- Line: 27; upvalues: u1 (ref)
                u1 = u1 + 1
                return u1
            end

            return Roact.createElement(
                Page,
                {
                    zIndex = 2,
                    pageTitle = a1.props.pageTitle,
                    position = a1.props.position,
                },
                {
                    Layout = Roact.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            HorizontalAlignment = Enum.HorizontalAlignment.Right,
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                        }
                    ),
                    VRComfortSettings = if not game:GetEngineFeature("VRMoreComfortSettings") then
                        nil
                    else
                        Roact.createElement(
                            u50,
                            {LayoutOrder = v1()}
                        ),
                    VignetteEnabled = if not game:GetEngineFeature("VRMoreComfortSettings") then
                        nil
                    else
                        Roact.createElement(
                            u44,
                            {
                                labelKey = "CoreScripts.InGameMenu.GameSettings.VignetteEnabled",
                                customValueKey = "VignetteEnabledCustomOption",
                                derivedValueKey = "VignetteEnabled",
                                LayoutOrder = v1(),
                            }
                        ),
                    VRSteppedRotationEnabled = if not game:GetEngineFeature("VRMoreComfortSettings") then
                        nil
                    else
                        Roact.createElement(
                            u44,
                            {
                                labelKey = "CoreScripts.InGameMenu.GameSettings.VRSteppedRotationEnabled",
                                customValueKey = "VRSmoothRotationEnabledCustomOption",
                                derivedValueKey = "VRSmoothRotationEnabled",
                                checkedValue = false,
                                LayoutOrder = v1(),
                            }
                        ),
                    VRThirdPersonFixedCamEnabled = if not game:GetEngineFeature("VRMoreComfortSettings") then
                        nil
                    else
                        Roact.createElement(
                            u44,
                            {
                                labelKey = "CoreScripts.InGameMenu.GameSettings.VRThirdPersonFixedCamEnabled",
                                customValueKey = "VRThirdPersonFollowCamEnabledCustomOption",
                                derivedValueKey = "VRThirdPersonFollowCamEnabled",
                                checkedValue = false,
                                LayoutOrder = v1(),
                            }
                        ),
                }
            )
        end
    )
end

return (RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 84; upvalues: CloseMenu (val)
        return {
            closeMenu = function() -- Line: 86; upvalues: a1 (val), CloseMenu (upval)
                a1(CloseMenu)
            end,
        }
    end
)(v1))