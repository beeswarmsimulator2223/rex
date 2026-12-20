-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.ShopIcon
-- Decompile time: 5.73 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local Chrome = CoreGui:WaitForChild("RobloxGui").Modules.Chrome
local React = require(CorePackages.Packages.React)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useObservableValue = require(Chrome.ChromeShared.Hooks.useObservableValue)
local v1 = require(CorePackages.Workspace.Packages.Chrome).Enabled()
local GamepadConnector = if not SharedFlags.FFlagEnableConsoleExpControls then
    nil
else
    if not v1 then nil else require(script.Parent.Parent.GamepadConnector)
local u59 = require(Chrome.ChromeShared.Service.ChromeUtils).ObservableValue.new(true)
local InExperienceShop = require(CorePackages.Workspace.Packages.InExperienceShop)
local FFlagEnableInExperienceShop = SharedFlags.FFlagEnableInExperienceShop
local FFlagEnableExperienceShopGlobalIcon = InExperienceShop.FFlagEnableExperienceShopGlobalIcon

if FFlagEnableExperienceShopGlobalIcon then
    FFlagEnableExperienceShopGlobalIcon = FFlagEnableInExperienceShop

    if FFlagEnableExperienceShopGlobalIcon then
        FFlagEnableExperienceShopGlobalIcon = v1
    end
end

local FFlagCenterInExperienceShopWindow = InExperienceShop.FFlagCenterInExperienceShopWindow
local FFlagExperienceShopNewIconography = InExperienceShop.FFlagExperienceShopNewIconography
local ShopGlobalIcon = InExperienceShop.ShopGlobalIcon
local CommonIcon = if not FFlagEnableExperienceShopGlobalIcon then
    nil
else
    require(Chrome.Integrations.CommonIcon)
local Service = if not FFlagEnableExperienceShopGlobalIcon then nil else require(Chrome.Service)
local Constants = if not FFlagEnableExperienceShopGlobalIcon then
    nil
else
    require(Chrome.ChromeShared.Unibar.Constants)
local useMappedSignal = if not FFlagEnableExperienceShopGlobalIcon then
    nil
else
    require(CorePackages.Workspace.Packages.Chrome).Hooks.useMappedSignal
local u133 = if not FFlagEnableExperienceShopGlobalIcon or not Service or not Constants then
    nil
else
    require(Chrome.ChromeShared.Service.ChromeUtils).MappedSignal.new(
        Service:onIntegrationStatusChanged(),
        function() -- Line: 52; upvalues: Service (val), Constants (val)
            return Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID)
        end
    )
local toggleInExperienceShopWindow = if not FFlagEnableExperienceShopGlobalIcon then
    nil
else
    require(Chrome.Integrations.InExperienceShop.ShopWindowLayout).toggleInExperienceShopWindow

local function getShopGlobalIconEnabled(a1)
    -- Line: 61
    -- upvalues: FFlagEnableExperienceShopGlobalIcon (val), InExperienceShop (val)
    if not FFlagEnableExperienceShopGlobalIcon then
        return false
    end

    local GetShopGlobalIconStore = InExperienceShop.GetShopGlobalIconStore

    if GetShopGlobalIconStore then
        return (GetShopGlobalIconStore(a1).getEnabled(a1))
    end

    return false
end

local function getShopGlobalStatusIndicatorEnabled(a1)
    -- Line: 69
    -- upvalues: FFlagEnableExperienceShopGlobalIcon (val), InExperienceShop (val)
    if not FFlagEnableExperienceShopGlobalIcon then
        return false
    end

    local GetShopGlobalIconStore = InExperienceShop.GetShopGlobalIconStore

    if GetShopGlobalIconStore then
        return (GetShopGlobalIconStore(a1).getStatusIndicatorEnabled(a1))
    end

    return false
end

local function handleShopGlobalIconActivated()
    -- Line: 77
    -- upvalues: FFlagEnableExperienceShopGlobalIcon (val), FFlagCenterInExperienceShopWindow (val)
    -- upvalues: toggleInExperienceShopWindow (val), Service (val), Constants (val)
    if not FFlagEnableExperienceShopGlobalIcon then
        return
    end

    if FFlagCenterInExperienceShopWindow then
        if not toggleInExperienceShopWindow then
            return
        end

        toggleInExperienceShopWindow()

        return
    end

    if Service and Constants then
        Service:toggleWindow(Constants.IN_EXPERIENCE_SHOP_ID)
    end
end

return function(a1)
    -- Line: 101
    -- upvalues: SignalsReact (val), getShopGlobalIconEnabled (val), getShopGlobalStatusIndicatorEnabled (val)
    -- upvalues: React (val), FFlagEnableExperienceShopGlobalIcon (val), InExperienceShop (val), useMappedSignal (val)
    -- upvalues: u133 (val), useObservableValue (val), GamepadConnector (val), u59 (val), ShopGlobalIcon (val)
    -- upvalues: handleShopGlobalIconActivated (val), FFlagExperienceShopNewIconography (val), CommonIcon (val)
    -- types: a1: table
    local v1 = SignalsReact.useSignalState(getShopGlobalIconEnabled)
    local v2 = SignalsReact.useSignalState(getShopGlobalStatusIndicatorEnabled)

    React.useEffect(
        function() -- Line: 105; upvalues: FFlagEnableExperienceShopGlobalIcon (upval), InExperienceShop (upval)
            if not FFlagEnableExperienceShopGlobalIcon then
                return
            end

            local initShopGlobalIcon = InExperienceShop.initShopGlobalIcon
                and InExperienceShop.initShopGlobalIcon()

            return initShopGlobalIcon
                or function() -- Line: 110
                end
        end,
        {}
    )

    local v3 = (useMappedSignal or function() -- Line: 116
        return nil
    end)(if not v1 then nil else u133)
    local v4 = useObservableValue(if GamepadConnector ~= nil then GamepadConnector:getShowTopBar() else u59)

    if FFlagEnableExperienceShopGlobalIcon and v1 and ShopGlobalIcon then
        local createElement = React.createElement
        local v5 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(0, a1.buttonSize),
            AutomaticSize = Enum.AutomaticSize.X,
            LayoutOrder = a1.layoutOrder,
        }
        local v6 = {}
        local createElement_2 = React.createElement
        local v7 = {buttonSize = a1.buttonSize, leftGap = a1.leftGap}
        v7.hidden = v4 == false
        v7.showStatusIndicator = v2
        v7.onActivated = handleShopGlobalIconActivated
        v7.onAreaChanged = a1.onAreaChanged
        v7.isActive = v3
        v7.icon = if FFlagExperienceShopNewIconography then
            nil
        else
            if not CommonIcon then
                nil
            else
                if not u133 then nil else CommonIcon("BuildingStore", nil, u133)
        v6.Icon = createElement_2(ShopGlobalIcon, v7)

        return createElement("Frame", v5, v6)
    end

    return nil
end