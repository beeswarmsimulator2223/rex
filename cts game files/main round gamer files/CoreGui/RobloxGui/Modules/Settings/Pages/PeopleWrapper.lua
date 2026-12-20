-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.PeopleWrapper
-- Decompile time: 13.94 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Modules = RobloxGui.Modules
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local FFlagRefactorPeoplePage = require(Modules.Settings.Flags.FFlagRefactorPeoplePage)
local Chrome = RobloxGui.Modules.Chrome
local u41 = require(CorePackages.Workspace.Packages.Chrome).Enabled()
local LocalStore = if not u41 then nil else require(Chrome.ChromeShared.Service.LocalStore)
local Localization = (require(CorePackages.Workspace.Packages.InExperienceLocales)).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local SettingsPageFactory = require(Modules.Settings.SettingsPageFactory)
local SettingsShowSignal = require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsShowSignal
local u83 = Localization.new(LocalizationService.RobloxLocaleId)
local BuilderIcons = require(CorePackages.Packages.BuilderIcons)
local BlockingModalScreen = require(Modules.Settings.Components.Blocking.BlockingModalScreen)
local uiblox = BuilderIcons.Migration.uiblox
local PeopleService = require(CorePackages.Workspace.Packages.PeopleService)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu
local FFlagSideSheetOpenPeoplePage = InExperienceSideSheet.Flags.FFlagSideSheetOpenPeoplePage
local FFlagDeferPeoplePageContentsBesideSideSheet = InExperienceSideSheet.Flags.FFlagDeferPeoplePageContentsBesideSideSheet
local FocusNavigationUtils = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local CoreScriptsRootProvider = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).CoreScriptsRootProvider
local Constants = nil

if FFlagRefactorPeoplePage() then
    Constants = require(CorePackages.Workspace.Packages.PeopleReactView).Constants
end

local GetFFlagAddPeoplePageCardLayout = (PeopleService.getService("Flags")).GetFFlagAddPeoplePageCardLayout
local u140 = nil
local u144, u145 = Signals.createSignal(false)

local function PeopleFocusRoot(a1)
    -- Line: 61
    -- upvalues: React (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    return React.createElement(
        FocusRoot,
        {
            isAutoFocusRoot = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.RouterView,
        },
        a1.children
    )
end

local function createPeoplePage()
    -- Line: 69
    -- upvalues: CorePackages (val), SettingsPageFactory (val), Constants (ref), uiblox (val), BuilderIcons (val)
    -- upvalues: u83 (val), u140 (ref), SignalsReact (val), u144 (val), FFlagSideSheetOpenPeoplePage (val)
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), InExperienceSideSheet (val)
    -- upvalues: FFlagDeferPeoplePageContentsBesideSideSheet (val), React (val), CoreScriptsRootProvider (val)
    -- upvalues: GetFFlagAddPeoplePageCardLayout (val), LocalizationProvider (val), PeopleFocusRoot (val)
    -- upvalues: BlockingModalScreen (val), u41 (val), LocalStore (val), ReactRoblox (val), u145 (val)
    -- upvalues: SettingsShowSignal (val)
    local PeopleReactView_2 = require(CorePackages.Workspace.Packages.PeopleReactView)
    local PeopleReactView = PeopleReactView_2.PeopleReactView
    local SideSheetFocusContext = PeopleReactView_2.SideSheetFocusContext
    local PeoplePagePlaceholder = PeopleReactView_2.PeoplePagePlaceholder
    local PeopleService = require(CorePackages.Workspace.Packages.PeopleService)
    local u18 = SettingsPageFactory:CreateNewPage()
    u18.TabHeader.Name = Constants.PEOPLEPAGE.TAB_HEADER.NAME
    u18.Page.Name = Constants.PEOPLEPAGE.PAGE_ID
    local v1 = uiblox[Constants.PEOPLEPAGE.TAB_HEADER.ICON]
    u18.TabHeader.TabLabel.Icon.Text = v1.name
    u18.TabHeader.TabLabel.Icon.FontFace = BuilderIcons.Font[v1.variant]
    u18.TabHeader.TabLabel.Title.Text = u83:Format(Constants.PEOPLEPAGE.TAB_HEADER.TEXT)
    local SettingsHubService = PeopleService.getService("SettingsHubService")

    SettingsHubService.register(u18)

    function u18.CreateMenuButtonsContainer(a1) -- Line: 89; upvalues: SettingsHubService (val)
        SettingsHubService.setShowMenuButtonsContainer(true)
    end

    function u18.UnmountMenuButtonsContainer(a1) -- Line: 93; upvalues: SettingsHubService (val)
        SettingsHubService.setShowMenuButtonsContainer(false)
    end

    local function createReactTree()
        -- Line: 98
        -- upvalues: u140 (upval), u18 (val), SignalsReact (upval), u144 (upval), FFlagSideSheetOpenPeoplePage (upval)
        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), InExperienceSideSheet (upval)
        -- upvalues: FFlagDeferPeoplePageContentsBesideSideSheet (upval), React (upval), CoreScriptsRootProvider (upval)
        -- upvalues: PeoplePagePlaceholder (val), Constants (upval), GetFFlagAddPeoplePageCardLayout (upval)
        -- upvalues: LocalizationProvider (upval), u83 (upval), PeopleFocusRoot (upval), PeopleReactView (val)
        -- upvalues: BlockingModalScreen (upval), u41 (upval), LocalStore (upval), SideSheetFocusContext (val)
        -- upvalues: ReactRoblox (upval)
        if u140 then
            return
        end

        local u6 = u18.Page:FindFirstAncestorWhichIsA("ScrollingFrame")
        u140 = ReactRoblox.createRoot(u18.Page)

        if u140 then
            u140:render(
                (React.createElement(function()
                    -- Line: 109
                    -- upvalues: SignalsReact (upval), u144 (upval), FFlagSideSheetOpenPeoplePage (upval)
                    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), InExperienceSideSheet (upval)
                    -- upvalues: FFlagDeferPeoplePageContentsBesideSideSheet (upval), React (upval)
                    -- upvalues: CoreScriptsRootProvider (upval), PeoplePagePlaceholder (upval), Constants (upval)
                    -- upvalues: GetFFlagAddPeoplePageCardLayout (upval), LocalizationProvider (upval), u83 (upval)
                    -- upvalues: PeopleFocusRoot (upval), PeopleReactView (upval), BlockingModalScreen (upval), u6 (val)
                    -- upvalues: u41 (upval), LocalStore (upval), SideSheetFocusContext (upval)
                    local v1
                    local v2 = SignalsReact.useSignalState(u144)
                    local v3 = if FFlagSideSheetOpenPeoplePage then
                        SignalsReact.useSignalState(InExperienceSideSheet.getSideSheetVisibility)
                    else
                        if not FFlagKeepSideSheetOpenBesideMenu then
                            false
                        else
                            SignalsReact.useSignalState(InExperienceSideSheet.getSideSheetVisibility)
                    local v4 = if not FFlagSideSheetOpenPeoplePage then
                        false
                    else
                        SignalsReact.useSignalState(InExperienceSideSheet.getDidSideSheetOpenWithPeoplePage)
                    local v5 = if not FFlagKeepSideSheetOpenBesideMenu then
                        false
                    else
                        SignalsReact.useSignalState(InExperienceSideSheet.getIsMenuShownBesideSideSheet)
                    local v6 = v3 and (v4 or v5)
                    local v7 = if not FFlagDeferPeoplePageContentsBesideSideSheet then
                        true
                    else
                        InExperienceSideSheet.useDeferUntilSideSheetSettled(v2, v3 and v4)

                    if not v2 then
                        v1 = nil
                    else
                        local v8
                        local createElement = React.createElement

                        if not FFlagDeferPeoplePageContentsBesideSideSheet or v7 then
                            v8 = {}
                            local createElement_3 = React.createElement
                            local v9 = {}
                            local createElement_4 = React.createElement
                            local v10 = {}
                            local createElement_5 = React.createElement
                            local v11 = {blockingModalScreen = BlockingModalScreen}
                            v11.blockingFlags = {}
                            v11.scrollingFrame = u6
                            v11.chromeEnabled = u41
                            v11.getUniversesExposedTo = if not GetFFlagAddPeoplePageCardLayout() then
                                nil
                            else
                                if not LocalStore then nil else LocalStore.getUniversesExposedTo
                            v11.addUniverseToExposureList = if not GetFFlagAddPeoplePageCardLayout() then
                                nil
                            else
                                if not LocalStore then nil else LocalStore.addUniverseToExposureList
                            v11.minimumCardWidth = if FFlagSideSheetOpenPeoplePage then
                                if not v6 then
                                    nil
                                else
                                    Constants.PEOPLEPAGE.PEOPLE_CARDS.SIDE_SHEET_MINIMUM_CARD_WIDTH
                            else
                                if not FFlagKeepSideSheetOpenBesideMenu then
                                    nil
                                else
                                    if not v6 then
                                        nil
                                    else
                                        Constants.PEOPLEPAGE.PEOPLE_CARDS.SIDE_SHEET_MINIMUM_CARD_WIDTH
                            v10.PeopleReactView = createElement_5(PeopleReactView, v11)
                            v9.FocusRoot = createElement_4(
                                PeopleFocusRoot,
                                {},
                                v10
                            )
                            v8.LocalizationProvider = createElement_3(
                                LocalizationProvider,
                                {localization = u83},
                                v9
                            )
                        else
                            v8 = {}
                            local createElement_2 = React.createElement
                            local v12 = {
                                minimumCardWidth = Constants.PEOPLEPAGE.PEOPLE_CARDS.SIDE_SHEET_MINIMUM_CARD_WIDTH,
                                peoplePageLayout = if not GetFFlagAddPeoplePageCardLayout() then
                                    nil
                                else
                                    UserSettings().GameSettings.PeoplePageLayout,
                            }
                            v8.Placeholder = createElement_2(PeoplePagePlaceholder, v12)
                        end

                        v1 = createElement(
                            CoreScriptsRootProvider,
                            {},
                            v8
                        )
                    end

                    if FFlagSideSheetOpenPeoplePage then
                        if v1 then
                            v1 = React.createElement(
                                SideSheetFocusContext.Provider,
                                {value = v6},
                                {People = v1}
                            )
                        end
                    elseif FFlagKeepSideSheetOpenBesideMenu and v1 then
                        v1 = React.createElement(
                            SideSheetFocusContext.Provider,
                            {value = v6},
                            {People = v1}
                        )
                    end

                    return v1
                end))
            )
        end
    end

    u18.Displayed.Event:Connect(function()
        -- Line: 195
        -- upvalues: u144 (upval), createReactTree (val), u145 (upval), u18 (val)
        if not u144(false) then
            createReactTree()
            u145(true)
        end

        local MenuContainer = u18.Page:FindFirstAncestor("MenuContainer")

        if MenuContainer then
            local BottomButtonFrame = MenuContainer:FindFirstChild("BottomButtonFrame", true)

            if BottomButtonFrame then
                BottomButtonFrame.SelectionBehaviorUp = Enum.SelectionBehavior.Escape
            end
        end
    end)

    SettingsShowSignal:connect(function(a1) -- Line: 208; upvalues: u145 (upval)
        if not a1 then
            u145(false)
        end
    end)

    u18.Page.Size = UDim2.new(1, 0, 0, 0)
    u18.Page.AutomaticSize = Enum.AutomaticSize.Y

    return u18
end

if FFlagRefactorPeoplePage() then
    return (createPeoplePage())
end

return (require(Modules.Settings.Pages.Players))