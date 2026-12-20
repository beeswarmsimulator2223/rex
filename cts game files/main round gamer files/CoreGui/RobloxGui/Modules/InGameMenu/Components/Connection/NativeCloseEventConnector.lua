-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Connection.NativeCloseEventConnector
-- Decompile time: 3.42 ms

local GuiService = game:GetService("GuiService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent.Parent
local OpenEducationalPopup = require(Parent.Thunks.OpenEducationalPopup)
local ExternalEventConnection = require(Parent.Utility.ExternalEventConnection)
local InGameMenuPolicy = require(Parent.InGameMenuPolicy)
local UserLocalStore = require(Parent.Utility.UserLocalStore)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)
local v1 = Roact.PureComponent:extend("NativeCloseEventConnector")
v1.validateProps = t.strictInterface({
    isEducationalPopupEnabled = t.boolean,
    maxDisplayCount = t.integer,
    openEducationalPopup = t.optional(t.callback),
})

function v1.init(a1)
    -- Line: 26
    -- upvalues: RbxAnalyticsService (val), UserLocalStore (val), GuiService (val), SendAnalytics (val), Constants (val)
    function a1.onNativeCloseConnect()
        -- Line: 27
        -- upvalues: a1 (val), RbxAnalyticsService (upval), UserLocalStore (upval), GuiService (upval)
        -- upvalues: SendAnalytics (upval), Constants (upval)
        if a1.props.isEducationalPopupEnabled then
            RbxAnalyticsService:ReportCounter("LeaveGame_NativeClose", 1)

            local v1 = UserLocalStore.new()
            a1.props.openEducationalPopup(GuiService, v1, a1.props.maxDisplayCount)
        end

        SendAnalytics(
            Constants.AnalyticsInGameMenuName,
            "LeaveGame_NativeClose",
            {}
        )
    end
end

function v1.render(a1) -- Line: 39; upvalues: Roact (val), ExternalEventConnection (val), GuiService (val)
    return Roact.createElement(
        ExternalEventConnection,
        {event = GuiService.NativeClose, callback = a1.onNativeCloseConnect}
    )
end

v1 = InGameMenuPolicy.connect(function(a1, a2) -- Line: 46
    return {
        isEducationalPopupEnabled = a1.enableEducationalPopup(),
        maxDisplayCount = a1.educationalPopupMaxDisplayCount(),
    }
end)(v1)

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 53; upvalues: OpenEducationalPopup (val)
        return {
            openEducationalPopup = function(a1_2, a2, a3) -- Line: 55; upvalues: a1 (val), OpenEducationalPopup (upval)
                return a1(OpenEducationalPopup(a1_2, a2, a3))
            end,
        }
    end
)(v1)