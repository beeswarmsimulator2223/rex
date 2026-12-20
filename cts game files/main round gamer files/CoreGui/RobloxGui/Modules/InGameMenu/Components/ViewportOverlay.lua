-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ViewportOverlay
-- Decompile time: 2.96 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Parent = script.Parent.Parent
local Constants = require(Parent.Resources.Constants)
local GlobalConfig = require(Parent.GlobalConfig)
local CloseMenu = require(Parent.Thunks.CloseMenu)
local u35 = Vector2.new(0, 0)
local u43 = t.strictInterface({
    currentPage = t.string,
    open = t.boolean,
    onActivated = t.callback,
    occupiedWidth = t.number,
    screenSize = t.Vector2,
})

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 65
        return {
            occupiedWidth = 464,
            currentPage = a1.menuPage,
            open = a1.isMenuOpen,
            screenSize = a1.screenSize,
        }
    end,
    function(a1) -- Line: 74; upvalues: CloseMenu (val)
        return {
            onActivated = function() -- Line: 76; upvalues: a1 (val), CloseMenu (upval)
                a1(CloseMenu)
            end,
        }
    end
)(function(a1)
    -- Line: 27
    -- upvalues: GlobalConfig (val), u43 (val), u35 (val), Constants (val), withFoundationOrUIBloxStyle (val)
    -- upvalues: Roact (val)
    if GlobalConfig.propValidation then
        assert((u43(a1)))
    end

    if a1.screenSize == u35 then
        return nil
    end

    local u16 = a1.currentPage == Constants.InitalPageKey

    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 38
            return {
                Theme = {
                    Overlay = {
                        Color = a1.Color.Common.Scrim.Color3,
                        Transparency = a1.Color.Common.Scrim.Transparency,
                    },
                },
            }
        end,
        function(a1_2) -- Line: 44; upvalues: Roact (upval), u16 (val), a1 (val)
            local createElement = Roact.createElement
            local v1 = {
                BorderSizePixel = 0,
                ZIndex = 0,
                BackgroundColor3 = a1_2.Theme.Overlay.Color,
                BackgroundTransparency = a1_2.Theme.Overlay.Transparency,
                Size = UDim2.new(1, 0, 1, 0),
                Visible = not u16 and a1.open,
            }
            local v2 = {}
            local createElement_2 = Roact.createElement
            local v3 = {
                AnchorPoint = Vector2.new(1, 0),
                BackgroundTransparency = 1,
                Position = UDim2.new(1, 0, 0, 0),
                Size = UDim2.new(1, -a1.occupiedWidth, 1, 0),
                Text = "",
            }
            v3[Roact.Event.Activated] = a1.onActivated
            v2.InputCapturer = createElement_2("TextButton", v3)

            return createElement("Frame", v1, v2)
        end
    )
end)