-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.VIPServerPostPurchase.VIPServerPostPurchaseContainer
-- Decompile time: 10.56 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local React = require(Parent.React)
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = require(Parent.RobloxAppLocales).Localization
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local Provider = FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider
local connectToStore = require(PurchasePrompt.connectToStore)
local generateVIPServerLink = require(PurchasePrompt.Thunks.generateVIPServerLink)
local saveVIPServerConfiguration = require(PurchasePrompt.Thunks.saveVIPServerConfiguration)
local searchUsers = require(PurchasePrompt.Thunks.searchUsers)
local selectProductPrice = require(PurchasePrompt.Selectors.selectProductPrice)
local selectVIPServerOfferType = require(PurchasePrompt.Selectors.selectVIPServerOfferType)
local sendPrivateServerConfigEvent = require(PurchasePrompt.Utils.sendPrivateServerConfigEvent)
local teleportToVIPServer = require(PurchasePrompt.Utils.teleportToVIPServer)

require(PurchasePrompt.types)

local VIPServerConfigurationView = require(script.Parent.VIPServerConfigurationView)
local useVIPServerConfigurationViewModel = require(script.Parent.useVIPServerConfigurationViewModel)
local VIPServerJoinView = require(script.Parent.VIPServerJoinView)
local useVIPServerJoinViewModel = require(script.Parent.useVIPServerJoinViewModel)

local function VIPServerConfiguration(a1)
    -- Line: 46
    -- upvalues: useVIPServerConfigurationViewModel (val), Players (val), React (val), VIPServerConfigurationView (val)
    -- types: a1: table
    return React.createElement(
        VIPServerConfigurationView,
        (useVIPServerConfigurationViewModel({
            defaultServerName = a1.serverName,
            gameName = a1.gameName,
            price = a1.price,
            offerType = a1.offerType,
            generateLink = a1.generateLink,
            save = a1.save,
            searchUsers = a1.searchUsers,
            logEvent = a1.logEvent,
            onSaved = a1.onSaved,
            onClose = a1.onClose,
            players = Players,
        }))
    )
end

local function VIPServerJoin(a1)
    -- Line: 75
    -- upvalues: useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), ReactFocusNavigation (val)
    -- upvalues: useVIPServerJoinViewModel (val), teleportToVIPServer (val), React (val), VIPServerJoinView (val)
    -- types: a1: table
    local v1, v2 = ReactFocusNavigation.useDefaultFocusBehavior(
        (useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
        }))
    )
    return React.createElement(
        VIPServerJoinView,
        (useVIPServerJoinViewModel({
            vipServerAccessCode = a1.vipServerAccessCode,
            serverName = a1.serverName,
            gameName = a1.gameName,
            thumbnailUrl = a1.thumbnailUrl,
            teleport = teleportToVIPServer,
            logEvent = a1.logEvent,
            onClose = a1.onClose,
            focusRootRef = v2,
            joinButtonRef = v1,
        }))
    )
end

local function VIPServerPostPurchase(a1)
    -- Line: 106
    -- upvalues: React (val), sendPrivateServerConfigEvent (val), VIPServerJoin (val), VIPServerConfiguration (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local vipServerAccessCode = a1.vipServerAccessCode
    local onClose = a1.onClose
    local vipServerId = a1.vipServerId
    local universeId = a1.universeId
    local purchaseFlowUUID = a1.purchaseFlowUUID
    local v2 = {vipServerId, universeId, purchaseFlowUUID}
    local v3 = React.useCallback(
        function(a1)
            -- Line: 112
            -- upvalues: vipServerId (val), universeId (val), purchaseFlowUUID (val)
            -- upvalues: sendPrivateServerConfigEvent (upval)
            local v1 = table.clone(a1)
            v1.privateServerId = vipServerId
            v1.universeId = universeId
            v1.surface = "in_experience"
            v1.purchase_flow_uuid = purchaseFlowUUID

            sendPrivateServerConfigEvent(v1)
        end,
        v2
    )
    local v4 = {vipServerAccessCode, onClose}
    local v5 = React.useCallback(
        function() -- Line: 122; upvalues: vipServerAccessCode (val), u5 (val), onClose (val)
            if vipServerAccessCode ~= nil then
                u5(true)
                return
            end

            onClose()
        end,
        v4
    )

    if v1 and vipServerAccessCode ~= nil then
        return React.createElement(
            VIPServerJoin,
            {
                vipServerAccessCode = vipServerAccessCode,
                serverName = a1.serverName,
                gameName = a1.gameName,
                thumbnailUrl = a1.thumbnailUrl,
                logEvent = v3,
                onClose = onClose,
            }
        )
    end

    return React.createElement(
        VIPServerConfiguration,
        {
            serverName = a1.serverName,
            gameName = a1.gameName,
            price = a1.price,
            offerType = a1.offerType,
            generateLink = a1.generateLink,
            save = a1.save,
            searchUsers = a1.searchUsers,
            logEvent = v3,
            onSaved = v5,
            onClose = onClose,
        }
    )
end

return connectToStore(
    function(a1) -- Line: 181; upvalues: selectProductPrice (val), selectVIPServerOfferType (val)
        return {
            serverName = a1.promptRequest.vipServerName or "",
            vipServerAccessCode = a1.promptRequest.vipServerAccessCode,
            gameName = a1.productInfo.name or "",
            thumbnailUrl = a1.productInfo.imageUrl,
            vipServerId = a1.promptRequest.vipServerId,
            universeId = if not a1.productPayload then nil else a1.productPayload.universeId,
            purchaseFlowUUID = a1.purchaseAnalyticsMetadata.purchaseFlowUUID,
            price = selectProductPrice(a1),
            offerType = selectVIPServerOfferType(a1),
        }
    end,
    function(a1)
        -- Line: 193
        -- upvalues: generateVIPServerLink (val), saveVIPServerConfiguration (val), searchUsers (val)
        return {
            generateLink = function() -- Line: 195; upvalues: a1 (val), generateVIPServerLink (upval)
                return a1(generateVIPServerLink())
            end,
            save = function(a1_2) -- Line: 198; upvalues: a1 (val), saveVIPServerConfiguration (upval)
                return a1(saveVIPServerConfiguration(a1_2))
            end,
            searchUsers = function(a1_2) -- Line: 201; upvalues: a1 (val), searchUsers (upval); types: a1_2: string
                return a1(searchUsers(a1_2))
            end,
        }
    end
)(function(a1)
    -- Line: 155
    -- upvalues: React (val), ReactFocusNavigation (val), LocalizationProvider (val), Localization (val)
    -- upvalues: LocalizationService (val), Provider (val), VIPServerPostPurchase (val)
    -- types: a1: table
    local u5 = React.useMemo(
        function() -- Line: 159; upvalues: ReactFocusNavigation (upval)
            return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
        end,
        {}
    )
    local v1 = {u5}

    React.useEffect(
        function() -- Line: 162; upvalues: u5 (val)
            return function() -- Line: 163; upvalues: u5 (upval)
                u5:teardown()
            end
        end,
        v1
    )

    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            FocusNavigationProvider = React.createElement(
                ReactFocusNavigation.FocusNavigationContext.Provider,
                {value = u5},
                {
                    FocusNavigationRegistryProvider = React.createElement(
                        Provider,
                        nil,
                        {
                            VIPServerPostPurchase = React.createElement(VIPServerPostPurchase, a1),
                        }
                    ),
                }
            ),
        }
    )
end)