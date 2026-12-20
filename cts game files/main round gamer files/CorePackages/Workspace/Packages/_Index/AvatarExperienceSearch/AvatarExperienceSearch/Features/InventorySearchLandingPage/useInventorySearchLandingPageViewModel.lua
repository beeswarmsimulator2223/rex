-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Features.InventorySearchLandingPage.useInventorySearchLandingPageViewModel
-- Decompile time: 8.88 ms

local GuiService = game:GetService("GuiService")
local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local wasLastInputGamepad = require(Parent.RoactUtils).wasLastInputGamepad
local useDesignTokens = (require(Parent.Style)).useDesignTokens
local InventoryRecentSearchTermsAppStorage = require(AvatarExperienceSearch.Utils.InventoryRecentSearchTermsAppStorage)

require(AvatarExperienceSearch.Components.SuggestedItemList)

local SuggestedItemTypeEnum = require(AvatarExperienceSearch.Enums.SuggestedItemTypeEnum)
require(AvatarExperienceSearch.Enums.InventorySearchEntryPointEnum)
require(script.Parent.InventorySearchLandingPageView)

local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local sendPassthroughUnifiedEventLog = AvatarExperienceAnalytics.sendPassthroughUnifiedEventLog
local MarketplaceUnifiedAction = AvatarExperienceAnalytics.UnifiedEventLogEnums.MarketplaceUnifiedAction
local INVENTORY_SEARCH_LANDING = AvatarExperienceAnalytics.Enums.UnifiedLoggingElementNameEnums.INVENTORY_SEARCH_LANDING
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local FFlagAXInventorySearchUnifiedLogging = (require(Parent.AvatarExperienceFlags)).FFlagAXInventorySearchUnifiedLogging

local function sendLandingPageEvent(a1, a2)
    -- Line: 40
    -- upvalues: sendPassthroughUnifiedEventLog (val), INVENTORY_SEARCH_LANDING (val), UnifiedLoggingSurface (val)
    -- types: a2: string?
    sendPassthroughUnifiedEventLog({
        action = a1,
        elementName = INVENTORY_SEARCH_LANDING.PAGE,
        surface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE,
        elementMetadata = a2,
    })
end

local function sendLandingClick(a1, a2, a3)
    -- Line: 49
    -- upvalues: sendPassthroughUnifiedEventLog (val), MarketplaceUnifiedAction (val), UnifiedLoggingSurface (val)
    -- types: a1: string, a2: string?, a3: number?
    sendPassthroughUnifiedEventLog({
        action = MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
        elementName = a1,
        surface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE,
        keyword = a2,
        itemPosition = a3,
    })
end

local u72 = {
    placeholder = "Feature.Avatar.Placeholder.SearchInventory",
    recentSearchesTitle = "Feature.Avatar.Label.SearchLandingPage.Title.RecentSearches",
}

local function mapTokens(a1) -- Line: 64
    return {horizontalPadding = a1.Size.Size_300}
end

return function(a1)
    -- Line: 78
    -- upvalues: useLocalization (val), u72 (val), useDesignTokens (val), mapTokens (val), React (val)
    -- upvalues: InventoryRecentSearchTermsAppStorage (val), Dash (val), FFlagAXInventorySearchUnifiedLogging (val)
    -- upvalues: INVENTORY_SEARCH_LANDING (val), sendPassthroughUnifiedEventLog (val), MarketplaceUnifiedAction (val)
    -- upvalues: UnifiedLoggingSurface (val), SuggestedItemTypeEnum (val), wasLastInputGamepad (val), GuiService (val)
    -- types: a1: table
    local onCancel, v1, v2, v3
    local v4 = useLocalization(u72)
    local v5 = useDesignTokens(mapTokens)
    local u10 = React.useRef(nil)
    local v6 = React.useRef(nil)
    local v7 = a1.initialQuery or ""
    local u20, u21 = React.useState(v7)
    local v8, u27 = React.useState(InventoryRecentSearchTermsAppStorage.getTerms)
    local useCallback = React.useCallback
    local v9 = {a1.onSubmitQuery}
    local u33 = useCallback(
        function(a1_2)
            -- Line: 91
            -- upvalues: Dash (upval), u27 (val), InventoryRecentSearchTermsAppStorage (upval), a1 (val)
            -- types: a1_2: string
            local v1 = Dash.trim(a1_2)

            if v1 == "" then
                return
            end

            u27(InventoryRecentSearchTermsAppStorage.addTerm(v1))
            a1.onSubmitQuery(v1)
        end,
        v9
    )
    local u39 = if not FFlagAXInventorySearchUnifiedLogging then nil else React.useRef(nil)

    if not FFlagAXInventorySearchUnifiedLogging then
        v9 = u33
    else
        v1 = {u33}
        v9 = React.useCallback(
            function(a1)
                -- Line: 103
                -- upvalues: Dash (upval), u39 (val), INVENTORY_SEARCH_LANDING (upval)
                -- upvalues: sendPassthroughUnifiedEventLog (upval), MarketplaceUnifiedAction (upval)
                -- upvalues: UnifiedLoggingSurface (upval), u33 (val)
                -- types: a1: string
                local v1 = Dash.trim(a1)

                if v1 ~= "" then
                    if u39 then
                        u39.current = "SUBMIT"
                    end

                    local SUBMIT = INVENTORY_SEARCH_LANDING.SUBMIT
                    sendPassthroughUnifiedEventLog({
                        action = MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
                        elementName = SUBMIT,
                        surface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE,
                        keyword = v1,
                    })
                end

                u33(a1)
            end,
            v1
        )
    end

    if not FFlagAXInventorySearchUnifiedLogging then
        onCancel = a1.onCancel
    else
        local useCallback_3 = React.useCallback
        v2 = {a1.onCancel}
        onCancel = useCallback_3(
            function()
                -- Line: 116
                -- upvalues: u39 (val), INVENTORY_SEARCH_LANDING (upval), sendPassthroughUnifiedEventLog (upval)
                -- upvalues: MarketplaceUnifiedAction (upval), UnifiedLoggingSurface (upval), a1 (val)
                if u39 then
                    u39.current = "CANCEL_BUTTON"
                end

                local CANCEL_BUTTON = INVENTORY_SEARCH_LANDING.CANCEL_BUTTON
                sendPassthroughUnifiedEventLog({
                    action = MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
                    elementName = CANCEL_BUTTON,
                    surface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE,
                })

                a1.onCancel()
            end,
            v2
        )
    end

    if FFlagAXInventorySearchUnifiedLogging then
        local useEffect = React.useEffect
        v3 = {a1.entryPoint}

        useEffect(
            function()
                -- Line: 128
                -- upvalues: MarketplaceUnifiedAction (upval), a1 (val), sendPassthroughUnifiedEventLog (upval)
                -- upvalues: INVENTORY_SEARCH_LANDING (upval), UnifiedLoggingSurface (upval), u39 (val)
                local HttpService = game:GetService("HttpService")
                local PAGE_VIEW = MarketplaceUnifiedAction.PAGE_VIEW
                local v1 = if not a1.entryPoint then
                    nil
                else
                    HttpService:JSONEncode({entryPoint = a1.entryPoint})

                sendPassthroughUnifiedEventLog({
                    action = PAGE_VIEW,
                    elementName = INVENTORY_SEARCH_LANDING.PAGE,
                    surface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE,
                    elementMetadata = v1,
                })

                return function()
                    -- Line: 134
                    -- upvalues: u39 (upval), MarketplaceUnifiedAction (upval), HttpService (val)
                    -- upvalues: sendPassthroughUnifiedEventLog (upval), INVENTORY_SEARCH_LANDING (upval)
                    -- upvalues: UnifiedLoggingSurface (upval)
                    local current = if not u39 then nil else u39.current
                    local PAGE_EXIT = MarketplaceUnifiedAction.PAGE_EXIT
                    local v1 = HttpService:JSONEncode({exitReason = current or "OTHER"})

                    sendPassthroughUnifiedEventLog({
                        action = PAGE_EXIT,
                        elementName = INVENTORY_SEARCH_LANDING.PAGE,
                        surface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE,
                        elementMetadata = v1,
                    })
                end
            end,
            v3
        )
    end

    v1 = React.useCallback(
        function()
            -- Line: 144
            -- upvalues: FFlagAXInventorySearchUnifiedLogging (upval), INVENTORY_SEARCH_LANDING (upval)
            -- upvalues: sendPassthroughUnifiedEventLog (upval), MarketplaceUnifiedAction (upval)
            -- upvalues: UnifiedLoggingSurface (upval), u21 (val)
            if FFlagAXInventorySearchUnifiedLogging then
                local CLEAR_BUTTON = INVENTORY_SEARCH_LANDING.CLEAR_BUTTON
                sendPassthroughUnifiedEventLog({
                    action = MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
                    elementName = CLEAR_BUTTON,
                    surface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE,
                })
            end

            u21("")
        end,
        {}
    )
    local v10 = {u20, v8, u33}
    v2 = React.useMemo(
        function()
            -- Line: 152
            -- upvalues: InventoryRecentSearchTermsAppStorage (upval), u20 (val), SuggestedItemTypeEnum (upval)
            -- upvalues: FFlagAXInventorySearchUnifiedLogging (upval), u39 (val), INVENTORY_SEARCH_LANDING (upval)
            -- upvalues: sendPassthroughUnifiedEventLog (upval), MarketplaceUnifiedAction (upval)
            -- upvalues: UnifiedLoggingSurface (upval), u33 (val), u27 (val), wasLastInputGamepad (upval), u10 (val)
            -- upvalues: GuiService (upval)
            local v1 = {}

            for i, j in InventoryRecentSearchTermsAppStorage.findTermsForQuery(u20) do
                table.insert(
                    v1,
                    {
                        text = j,
                        type = SuggestedItemTypeEnum.Recent,
                        onActivate = function()
                            -- Line: 158
                            -- upvalues: FFlagAXInventorySearchUnifiedLogging (upval), u39 (upval)
                            -- upvalues: INVENTORY_SEARCH_LANDING (upval), j (val), i (val)
                            -- upvalues: sendPassthroughUnifiedEventLog (upval), MarketplaceUnifiedAction (upval)
                            -- upvalues: UnifiedLoggingSurface (upval), u33 (upval)
                            if FFlagAXInventorySearchUnifiedLogging then
                                if u39 then
                                    u39.current = "RECENT_TERM"
                                end

                                local RECENT_TERM = INVENTORY_SEARCH_LANDING.RECENT_TERM
                                sendPassthroughUnifiedEventLog({
                                    action = MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
                                    elementName = RECENT_TERM,
                                    surface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE,
                                    keyword = j,
                                    itemPosition = i,
                                })
                            end

                            u33(j)
                        end,
                        onRemove = function()
                            -- Line: 167
                            -- upvalues: u27 (upval), InventoryRecentSearchTermsAppStorage (upval), j (val)
                            -- upvalues: wasLastInputGamepad (upval), u10 (upval), GuiService (upval)
                            u27(InventoryRecentSearchTermsAppStorage.removeTerm(j))

                            if wasLastInputGamepad() and u10.current then
                                GuiService.SelectedCoreObject = u10.current
                            end
                        end,
                    }
                )
            end

            return v1
        end,
        v10
    )
    v3 = {
        initialQuery = v7,
        placeholder = v4.placeholder,
        recentSearchesTitle = v4.recentSearchesTitle,
        hasQuery = u20 ~= "",
        recentTerms = v2,
    }
    v10 = false

    if #v2 == 0 then
        v10 = u20 == ""
    end

    v3.shouldShowEmptyState = v10
    v3.padding = {
        top = a1.statusBarHeight or 0,
        left = v5.horizontalPadding,
        right = v5.horizontalPadding,
    }
    v3.searchBarRef = u10
    v3.firstRecentTermRef = v6
    v3.onChangeQuery = u21
    v3.onSubmitQuery = v9
    v3.onClearQuery = v1
    v3.onCancel = onCancel

    return v3
end