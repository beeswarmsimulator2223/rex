-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.CloseButton
-- Decompile time: 3.51 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent
local SetDetailsInformation = require(Parent.Actions.SetDetailsInformation)
local SetTryingOnInfo = require(Parent.Actions.SetTryingOnInfo)
local InspectAndBuyContext = require(Parent.Components.InspectAndBuyContext)
local Modules = (game:GetService("CoreGui")).RobloxGui.Modules
local Theme = require(Modules.Settings.Theme)
local v1 = Roact.PureComponent:extend("CloseButton")

function v1.render(a1) -- Line: 19; upvalues: Roact (val), InspectAndBuyContext (val), Theme (val), GuiService (val)
    local view = a1.props.view
    local viewingDetails = a1.props.detailsInformation.viewingDetails
    local closeDetails = a1.props.closeDetails
    local setTryingOnInfo = a1.props.setTryingOnInfo

    return Roact.createElement(
        InspectAndBuyContext.Consumer,
        {
            render = function(a1)
                -- Line: 26
                -- upvalues: view (val), Theme (upval), Roact (upval), viewingDetails (val), closeDetails (val)
                -- upvalues: setTryingOnInfo (val), GuiService (upval)
                local v1 = a1[view]
                local v2 = UDim2.new(0, 0, 0, 0)
                local v3 = 26

                if Theme.UseInspectAndBuyPanel() then
                    v3 = 18
                    v2 = UDim2.new(0, v1.BorderPaddingSize, 0, 0)
                end

                local createElement = Roact.createElement
                local v4 = {
                    Size = UDim2.new(0, v3, 0, v3),
                    Position = v1.CloseButtonPosition + v2,
                    BackgroundTransparency = 1,
                    Selectable = false,
                    Image = if not viewingDetails then
                        "rbxasset://textures/ui/InspectMenu/x.png"
                    else
                        "rbxasset://textures/ui/InspectMenu/caret_tail_left.png",
                    ZIndex = 2,
                }

                v4[Roact.Event.Activated] = function()
                    -- Line: 42
                    -- upvalues: viewingDetails (upval), closeDetails (upval), setTryingOnInfo (upval)
                    -- upvalues: GuiService (upval)
                    if not viewingDetails then
                        GuiService:CloseInspectMenu()
                        return
                    end

                    closeDetails()
                    setTryingOnInfo(false, nil)
                end

                return createElement("ImageButton", v4)
            end,
        }
    )
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 55
        return {view = a1.view, detailsInformation = a1.detailsInformation}
    end,
    function(a1) -- Line: 60; upvalues: SetDetailsInformation (val), SetTryingOnInfo (val)
        return {
            closeDetails = function() -- Line: 62; upvalues: a1 (val), SetDetailsInformation (upval)
                a1(SetDetailsInformation(false, nil))
            end,
            setTryingOnInfo = function(a1_2, a2) -- Line: 65; upvalues: a1 (val), SetTryingOnInfo (upval)
                a1(SetTryingOnInfo(a1_2, a2))
            end,
        }
    end
)(v1)