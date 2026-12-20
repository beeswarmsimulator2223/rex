-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.InExpAmpWizardController
-- Decompile time: 7.36 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Roact = require(Parent.Roact)
local SetScreenSize = require(Parent.InExperienceContainer).SetScreenSize
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch

require(AmpUpsell.Common.Types)

local AppAmpWizardLaunchBridge = require(AmpUpsell.Common.AppAmpWizardLaunchBridge)
require(AmpUpsell.Components.WizardContainer)

local InExpWizardNavigator = require(AmpUpsell.Components.InExpWizardNavigator)
local InExperienceProviderContainer = require(Parent.InExperienceContainer).InExperienceProviderContainer

game:DefineFastString("DummyAMPWizardAccessResponse", "Granted")
game:DefineFastString("DummyAMPWizardActionsTakenJSON", "{}")

local GetFFlagEnableDummyAMPWizard = require(AmpUpsell.Flags.GetFFlagEnableDummyAMPWizard)
local GetFFlagInExperienceContainerScreenSizeReducer = require(Parent.SharedFlags).GetFFlagInExperienceContainerScreenSizeReducer
local GetFFlagMoveAmpUpsellOffNavigateDown = require(Parent.SharedFlags).GetFFlagMoveAmpUpsellOffNavigateDown
local u79 = game:DefineFastInt("InExpAmpWizardDisplayOrder", 6)
local FFlagRouteStandaloneAmpThroughUniversalApp = require(Parent.SharedFlags).FFlagRouteStandaloneAmpThroughUniversalApp
local ApolloProvider = (require(Parent.ApolloClient)).ApolloProvider
local u88 = nil

local function WizardScreenGui(a1)
    -- Line: 35
    -- upvalues: useDispatch (val), u79 (val), React (val), Roact (val), SetScreenSize (val), InExpWizardNavigator (val)
    local u2 = useDispatch()
    local displayOrder = u79

    if a1 and a1.displayOrder then
        displayOrder = a1.displayOrder
    end

    local v1 = nil

    if a1 and a1.onTopOfCoreBlur then
        v1 = true
    end

    local createElement = React.createElement
    local v2 = {
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        ResetOnSpawn = false,
        DisplayOrder = displayOrder,
        Enabled = true,
        OnTopOfCoreBlur = v1,
    }

    v2[Roact.Change.AbsoluteSize] = function(a1) -- Line: 52; upvalues: u2 (val), SetScreenSize (upval)
        u2(SetScreenSize(a1.AbsoluteSize))
    end

    return createElement(
        "ScreenGui",
        v2,
        {
            React.createElement(
                InExpWizardNavigator,
                {screenProps = {extraProps = a1}}
            ),
        }
    )
end

local function renderAmpWizard(a1, a2)
    -- Line: 64
    -- upvalues: u88 (ref), ReactRoblox (val), React (val), InExperienceProviderContainer (val), WizardScreenGui (val)
    -- upvalues: ApolloProvider (val)
    if u88 == nil then
        local CoreGui = game:GetService("CoreGui")
        local Folder = Instance.new("Folder")
        Folder.Name = "AmpWizard"
        Folder.Parent = CoreGui
        u88 = ReactRoblox.createRoot(Folder)
    end

    local v1 = React.createElement(
        InExperienceProviderContainer,
        {},
        React.createElement(WizardScreenGui, a1)
    )

    if a2 then
        u88:render(
            (React.createElement(
                ApolloProvider,
                {client = a2},
                v1
            ))
        )
        return
    end

    u88:render(v1)
end

return {
    OpenAmpWizardContainerInExp = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
        -- Line: 84
        -- upvalues: GetFFlagEnableDummyAMPWizard (val), HttpService (val)
        -- upvalues: FFlagRouteStandaloneAmpThroughUniversalApp (val), AppAmpWizardLaunchBridge (val)
        -- upvalues: GetFFlagInExperienceContainerScreenSizeReducer (val), GetFFlagMoveAmpUpsellOffNavigateDown (val)
        -- upvalues: u88 (ref), renderAmpWizard (val)
        -- types: a1: string, a2: function, a4: string?, a5: table?, a6: string?, a8: number?, a9: boolean?
        -- types: a10: boolean?
        if GetFFlagEnableDummyAMPWizard() then
            task.delay(
                0.5,
                function() -- Line: 98; upvalues: a2 (val), HttpService (upval)
                    if a2 then
                        local FastString_2 = game:GetFastString("DummyAMPWizardAccessResponse")
                        local FastString = game:GetFastString("DummyAMPWizardActionsTakenJSON")

                        if not pcall(function() -- Line: 104; upvalues: HttpService (upval), FastString (val)
                            HttpService:JSONDecode(FastString)
                        end) then
                            print("Failed to decode DummyWizardActionsTakenJSON, not calling completionCallback")
                        else
                            a2(FastString_2, (HttpService:JSONDecode(FastString)))
                        end
                    end
                end
            )
            return
        end

        if FFlagRouteStandaloneAmpThroughUniversalApp
            and AppAmpWizardLaunchBridge.requestOpen({
                featureName = a1,
                nameSpace = a6,
                recourseData = a3,
                entryPointEventCtx = a4,
                extraParameters = a5,
                usePrologue = a10,
                prologueOptions = a11,
                completionCallback = a2,
            }) then
            return
        end

        if GetFFlagInExperienceContainerScreenSizeReducer() and GetFFlagMoveAmpUpsellOffNavigateDown() then
            renderAmpWizard(
                {
                    isInExperienceEntry = true,
                    nameSpace = a6,
                    featureName = a1,
                    completionCallback = function(a1, a2_2) -- Line: 140; upvalues: u88 (upval), a2 (val)
                        if u88 then
                            u88:render(nil)
                        end

                        if a2 then
                            a2(a1, a2_2)
                        end
                    end,
                    recourseData = a3,
                    entryPointEventCtx = a4,
                    extraParameters = a5,
                    usePrologue = a10,
                    prologueOptions = a11,
                    displayOrder = a8,
                    onTopOfCoreBlur = a9,
                },
                a7
            )
            return
        end

        print("InExpAmpWizardController: OpenAmpWizardContainerInExp called without necessary flags")
    end,
}