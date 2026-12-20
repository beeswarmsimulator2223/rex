-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.VIPServerPostPurchase.useVIPServerConfigurationViewModel
-- Decompile time: 25.69 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local ContextActionService = game:GetService("ContextActionService")
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default

require(script.Parent.VIPServerConfigurationView)
require(PurchasePrompt.types)

local function trim(a1) -- Line: 44; types: a1: string
    return (a1:match("^%s*(.-)%s*$"))
end

local function getOtherPlayers(a1) -- Line: 48; types: a1: userdata
    local v1 = {}

    for i, j in a1:GetPlayers() do
        if j ~= a1.LocalPlayer then
            table.insert(v1, j)
        end
    end

    return v1
end

return function(a1)
    -- Line: 58
    -- upvalues: useLocalization (val), React (val), getOtherPlayers (val), default (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), ContextActionService (val)
    -- types: a1: table
    local v1 = useLocalization({
        title = "Feature.PrivateServers.Heading.ConfigurePrivateServer",
        serverName = "Feature.PrivateServers.Label.ServerName",
        whoCanJoin = "Feature.PrivateServers.Label.WhoCanJoin",
        searchPeople = "Feature.PrivateServers.Label.SearchPeople",
        inThisServer = "Feature.PrivateServers.Label.InThisServer",
        noOne = "Feature.AccountSettings.Label.DropDown.NoOne",
        add = "CommonUI.Features.Label.Add",
        friendsAllowed = "Feature.PrivateServers.Label.FriendsAllowed",
        friendsAllowedDescription = "Feature.PrivateServers.Description.FriendsAllowed",
        privateServerLink = "Feature.PrivateServers.Label.PrivateServerLink",
        anyoneWithThisLinkCanJoin = "Feature.PrivateServers.Label.AnyoneWithThisLinkCanJoin",
        generate = "Feature.PrivateServers.Action.Generate",
        generateLinkPlaceholder = "Feature.PrivateServers.Label.PrivateServerGenerateLinkPlaceholder",
        somethingWentWrong = "CommonUI.Messages.Response.SomethingWentWrong",
        continue = "CommonUI.Controls.Action.Continue",
        purchased = {"IAPExperience.PurchasePrompt.Body.PurchaseCompleted", ITEM_NAME = a1.gameName},
    })
    local u10, v2 = React.useBinding(a1.defaultServerName)
    local v3, u16 = React.useState("")
    local v4, u21 = React.useState(false)
    local u25, u26 = React.useState(false)
    local u30, u31 = React.useState({})
    local u35, u36 = React.useState({})
    local u40, u41 = React.useState(nil)
    local v5, u46 = React.useBinding("")
    local v6, u51 = React.useState(false)
    local v7, u56 = React.useState(false)
    local u60 = React.useRef(nil)
    local v8, u65 = React.useState(false)
    local v9, u70 = React.useState(false)
    local u74, u75 = React.useState(function() -- Line: 95; upvalues: getOtherPlayers (upval), a1 (val)
        return (getOtherPlayers(a1.players))
    end)
    local u79 = React.useRef(false)
    local u83 = React.useRef(false)
    local u87 = React.useRef(true)

    React.useEffect(
        function() -- Line: 106; upvalues: a1 (val)
            a1.logEvent({
                event_type = "show",
                component = "private_server_config",
                subscription_status = "active",
                server_active = true,
                friends_allowed = false,
                num_server_members = 0,
                price = a1.price,
                offer_type = a1.offerType,
            })
        end,
        {}
    )

    React.useEffect(
        function() -- Line: 119; upvalues: u87 (val), u60 (val)
            u87.current = true
            return function() -- Line: 121; upvalues: u87 (upval), u60 (upval)
                u87.current = false

                if u60.current then
                    task.cancel(u60.current)
                end
            end
        end,
        {}
    )

    local useEffect_3 = React.useEffect
    local v10 = {a1.players}

    useEffect_3(
        function() -- Line: 129; upvalues: a1 (val), u75 (val)
            local u6 = a1.players.PlayerAdded:Connect(function(a1)
                -- Line: 130
                -- upvalues: u75 (upval)
                -- types: a1: userdata
                u75(function(a1_2) -- Line: 131; upvalues: a1 (val)
                    if table.find(a1_2, a1) then
                        return a1_2
                    end

                    local v1 = table.clone(a1_2)
                    table.insert(v1, a1)

                    return v1
                end)
            end)
            local u13 = a1.players.PlayerRemoving:Connect(function(a1)
                -- Line: 141
                -- upvalues: u75 (upval)
                -- types: a1: userdata
                u75(function(a1_2) -- Line: 142; upvalues: a1 (val)
                    local v1 = {}

                    for i, j in a1_2 do
                        if j ~= a1 then
                            table.insert(v1, j)
                        end
                    end

                    return v1
                end)
            end)

            return function() -- Line: 152; upvalues: u6 (val), u13 (val)
                u6:Disconnect()
                u13:Disconnect()
            end
        end,
        v10
    )

    local u107 = v3:match("^%s*(.-)%s*$")
    local u114 = 3 <= (utf8.len(u107) or 0)
    local useEffect_4 = React.useEffect
    local v11 = {u107, u114, a1.searchUsers}

    useEffect_4(
        function() -- Line: 161; upvalues: u114 (val), u36 (val), a1 (val), u107 (val)
            if not u114 then
                u36({})
                return nil
            end

            local u5 = true
            local u9 = task.delay(
                0.3,
                function() -- Line: 169; upvalues: a1 (upval), u107 (upval), u5 (ref), u36 (upval)
                    local v1 = u107
                    ;((a1.searchUsers(v1)):andThen(function(a1)
                        -- Line: 172
                        -- upvalues: u5 (upval), u36 (upval)
                        -- types: a1: table
                        if u5 then
                            u36(a1)
                        end
                    end)):catch(function() -- Line: 177; upvalues: u5 (upval), u36 (upval)
                        if u5 then
                            u36({})
                        end
                    end)
                end
            )

            return function() -- Line: 183; upvalues: u5 (ref), u9 (val)
                u5 = false
                task.cancel(u9)
            end
        end,
        v11
    )

    local u132 = React.useCallback(
        function(a1, a2) -- Line: 189; upvalues: u31 (val); types: a1: number, a2: string?
            u31(function(a1_2) -- Line: 190; upvalues: a2 (val), a1 (val)
                local v1 = table.clone(a1_2)

                if a2 then
                    v1[a1] = a2
                    return v1
                end

                v1[a1] = nil

                return v1
            end)
        end,
        {}
    )
    local v12 = {u74, u30, u132}
    local v13 = React.useMemo(
        function() -- Line: 201; upvalues: u74 (val), u30 (val), u132 (val)
            local v1 = {}
            local v2 = nil
            local v3 = nil

            for i, j in u74, v2, v3 do
                local UserId = j.UserId
                local DisplayName = j.DisplayName

                if u30[UserId] ~= nil then
                    u17 = true
                else
                    local u17 = false
                end

                table.insert(
                    v1,
                    {
                        userId = UserId,
                        displayName = DisplayName,
                        isAdded = u17,
                        onToggleAdded = function() -- Line: 210; upvalues: u132 (upval), UserId (val), u17 (val), DisplayName (val)
                            u132(UserId, if not u17 then DisplayName else nil)
                        end,
                    }
                )
            end

            return v1
        end,
        v12
    )
    local UserId = a1.players.LocalPlayer.UserId
    local v14 = {u114, u35, u30, UserId, u132}
    v12 = React.useMemo(
        function() -- Line: 219; upvalues: u114 (val), u35 (val), UserId (val), u30 (val), u132 (val), u16 (val)
            local v1 = {}

            if not u114 then
                return v1
            end

            for i, j in u35 do
                if j.userId ~= UserId and u30[j.userId] == nil then
                    table.insert(
                        v1,
                        {
                            userId = j.userId,
                            displayName = j.displayName,
                            onSelected = function() -- Line: 229; upvalues: u132 (upval), j (val), u16 (upval)
                                u132(j.userId, j.displayName)
                                u16("")
                            end,
                        }
                    )
                end
            end

            return v1
        end,
        v14
    )
    local v15 = {u30, u132}
    local v16 = React.useMemo(
        function() -- Line: 239; upvalues: u30 (val), u132 (val)
            local v1 = {}

            for i, j in u30 do
                table.insert(
                    v1,
                    {
                        userId = i,
                        displayName = j,
                        onRemove = function() -- Line: 245; upvalues: u132 (upval), i (val)
                            u132(i, nil)
                        end,
                    }
                )
            end

            table.sort(
                v1,
                function(a1, a2) -- Line: 250
                    return a1.displayName < a2.displayName
                end
            )

            return v1
        end,
        v15
    )
    local useCallback_2 = React.useCallback
    local v17 = {a1.generateLink, a1.logEvent, u46}
    v14 = useCallback_2(
        function() -- Line: 256; upvalues: u79 (val), u51 (val), u70 (val), a1 (val), u87 (val), u41 (val), u46 (val)
            if u79.current then
                return
            end

            u79.current = true
            u51(true)
            u70(false)

            a1.logEvent({
                event_type = "click",
                component = "private_server_config",
                subcomponent = "generate_private_server_link_btn",
                action = "generate",
            })

            ;((a1.generateLink()):andThen(function(a1)
                -- Line: 272
                -- upvalues: u87 (upval), u41 (upval), u46 (upval), u51 (upval)
                -- types: a1: string
                if u87.current then
                    u41(a1)
                    u46(a1)
                    u51(false)
                end
            end)):catch(function() -- Line: 279; upvalues: u79 (upval), u87 (upval), u51 (upval), u70 (upval)
                u79.current = false

                if u87.current then
                    u51(false)
                    u70(true)
                end
            end)
        end,
        v17
    )
    local v18 = {u40, u46}
    v15 = React.useCallback(
        function(a1) -- Line: 288; upvalues: u40 (val), u46 (val); types: a1: string
            if u40 ~= nil and a1 ~= u40 then
                u46(u40)
            end
        end,
        v18
    )
    local useCallback_4 = React.useCallback
    local v19 = {u40, a1.logEvent}
    v17 = useCallback_4(
        function() -- Line: 294; upvalues: u40 (val), a1 (val), default (upval), u56 (val), u60 (val)
            if u40 == nil then
                return
            end

            a1.logEvent({
                event_type = "click",
                component = "private_server_config",
                subcomponent = "copy_private_server_link_btn",
            })

            default:setClipboardText({context = "PurchasePromptVIPServerLink", text = u40})
            u56(true)

            if u60.current then
                task.cancel(u60.current)
            end

            u60.current = task.delay(
                2,
                function() -- Line: 308; upvalues: u60 (upval), u56 (upval)
                    u60.current = nil
                    u56(false)
                end
            )
        end,
        v19
    )
    local useCallback_5 = React.useCallback
    local v20 = {a1.logEvent}
    v18 = useCallback_5(
        function(a1_2) -- Line: 314; upvalues: a1 (val), u26 (val); types: a1_2: boolean
            a1.logEvent({
                event_type = "click",
                component = "private_server_config",
                subcomponent = "friends_allowed_toggle",
                target_state = if not a1_2 then "disabled" else "enabled",
            })

            u26(a1_2)
        end,
        v20
    )
    local useCallback_6 = React.useCallback
    local v21 = {
        u10,
        u30,
        u25,
        a1.save,
        a1.onSaved,
        a1.defaultServerName,
        a1.logEvent,
    }
    v19 = useCallback_6(
        function()
            -- Line: 325
            -- upvalues: u83 (val), u65 (val), u70 (val), u10 (val), u30 (val), a1 (val), u25 (val), u87 (val)
            if u83.current then
                return
            end

            u83.current = true
            u65(true)
            u70(false)

            local v1 = u10:getValue():match("^%s*(.-)%s*$")
            local v2 = {}

            for i in u30 do
                table.insert(v2, i)
            end

            a1.logEvent({
                event_type = "click",
                component = "private_server_config",
                subcomponent = "cta_btn",
                added_count = #v2,
                friends_allowed = u25,
            })

            local save = a1.save
            ;((save({
                name = if v1 == "" then nil else if v1 == a1.defaultServerName then nil else v1,
                friendsAllowed = u25,
                usersToAdd = v2,
            })):andThen(function() -- Line: 352; upvalues: u87 (upval), a1 (upval)
                if u87.current then
                    a1.onSaved()
                end
            end)):catch(function() -- Line: 358; upvalues: u83 (upval), u87 (upval), u65 (upval), u70 (upval)
                u83.current = false

                if u87.current then
                    u65(false)
                    u70(true)
                end
            end)
        end,
        v21
    )
    local u223 = false

    if #v12 > 0 then
        u223 = not v4
    end

    v21 = React.useCallback(
        function(a1) -- Line: 379; upvalues: u21 (val), u16 (val); types: a1: string
            u21(false)
            u16(a1)
        end,
        {}
    )
    local v22 = React.useCallback(
        function() -- Line: 384; upvalues: u21 (val)
            u21(true)
        end,
        {}
    )
    local useCallback_9 = React.useCallback
    local v23 = {a1.onClose, a1.logEvent}
    local u244 = useCallback_9(
        function() -- Line: 388; upvalues: a1 (val)
            a1.logEvent({event_type = "click", component = "private_server_config", subcomponent = "cancel_btn"})
            a1.onClose()
        end,
        v23
    )
    local v24 = {u223, u244}
    local v25 = React.useCallback(
        function() -- Line: 393; upvalues: u223 (val), u21 (val), u83 (val), u244 (val)
            if u223 then
                u21(true)
                return
            end

            if not u83.current then
                u244()
            end
        end,
        v24
    )
    v23 = useFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
        isFocusable = not u223,
    })
    local u263 = React.useRef(v25)
    u263.current = v25

    React.useEffect(
        function() -- Line: 414; upvalues: ContextActionService (upval), u263 (val)
            local v1 = ContextActionService
            local ButtonB = Enum.KeyCode.ButtonB

            v1:BindCoreAction(
                "VIPServerConfigurationCancelButtonBind",
                function(a1, a2) -- Line: 415; upvalues: u263 (upval)
                    if a2 == Enum.UserInputState.Begin then
                        u263.current()
                    end
                end,
                false,
                ButtonB
            )

            return function() -- Line: 420; upvalues: ContextActionService (upval)
                ContextActionService:UnbindCoreAction("VIPServerConfigurationCancelButtonBind")
            end
        end,
        {}
    )

    return {
        locales = v1,
        serverName = u10,
        onServerNameChanged = v2,
        searchText = v3,
        onSearchTextChanged = v21,
        isSearchMenuOpen = u223,
        onSearchMenuDismissed = v22,
        searchResults = v12,
        players = v13,
        addedPlayers = v16,
        friendsAllowed = u25,
        onFriendsAllowedChanged = v18,
        link = u40,
        linkText = v5,
        onLinkTextChanged = v15,
        isGeneratingLink = v6,
        onGenerateLink = v14,
        onCopyLink = v17,
        isLinkCopied = v7,
        hasError = v9,
        isSaving = v8,
        onSave = v19,
        onCancel = v25,
        onDismiss = u244,
        focusRootRef = v23,
    }
end