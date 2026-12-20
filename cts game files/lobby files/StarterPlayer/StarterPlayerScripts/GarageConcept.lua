-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageConcept
-- Decompile time: 26.73 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Theme = require(script.Theme)
local Bridge = require(script.Bridge)
local Legacy = require(script.Legacy)
local Stage = require(script.Stage)
local TopBar = require(script.TopBar)
local Garage = require(script.Garage)
local Play = require(script.Play)
local Dealer = require(script.Dealer)
local Dialog = require(script.Dialog)
Bridge.owner = script
local gui = Bridge.gui
local u48 = nil
local u49 = false
local u50 = false
local u51 = {}
local u52 = {}
local u53 = nil
local u54 = nil
local u55 = 0

local function oldGui(a1) -- Line: 26; upvalues: gui (val)
    return gui:FindFirstChild(a1)
end

local function overlayOpen() -- Line: 30; upvalues: gui (val)
    local HelpGui = gui:FindFirstChild("HelpGui")
    return _G.showing1
        or _G.showing2
            or _G.showing3
                or _G.changelogsopen
                    or shared.DRFrameOpened
                        or _G.randomizeopen
                            or _G.gunlistshowing
                                or _G.PROMPT_SHOWING
                                    or _G.TERMS_SHOWING
                                        or shared.invOpened
                                            or _G.infoopen
                                                or _G.settingsshowing
                                                    or workspace:GetAttribute("flagboardshowing")
                                                        or HelpGui
                                                            and HelpGui:IsA("ScreenGui")
                                                                and HelpGui.Enabled
end

local function leaveScreens() -- Line: 48; upvalues: u48 (ref), Bridge (val)
    if not u48 then
        return
    end

    if u48.play.isOpen then
        u48.play:close()
    end

    if u48.dealer.isOpen then
        u48.dealer:close("nav")
        Bridge.goGarage()
    end
end

local function openPlay(a1) -- Line: 61; upvalues: u48 (ref), Bridge (val)
    if u48 and not _G.testing and not _G.GARAGE_TUTORIAL_ACTIVE then
        if u48.dealer.isOpen then
            u48.dealer:close("nav")
            Bridge.goGarage()
        end

        u48.garage:closeSheet()

        task.spawn(function() -- Line: 70; upvalues: u48 (upval), a1 (val)
            if u48 then
                u48.play:open(a1)
            end
        end)
    end
end

local function openDealer(a1, a2) -- Line: 77; upvalues: u48 (ref)
    if u48 and not _G.testing and not _G.GARAGE_TUTORIAL_ACTIVE then
        if u48.play.isOpen then
            u48.play:close()
        end

        u48.garage:closeSheet()
        u48.dealer:open(a1, a2)
    end
end

local function navigate(a1) -- Line: 88; upvalues: u48 (ref), Bridge (val), openDealer (val), Theme (val)
    if not u48 then
        return
    end

    if a1 == "Garage" then
        if u48 then
            if u48.play.isOpen then
                u48.play:close()
            end

            if u48.dealer.isOpen then
                u48.dealer:close("nav")
                Bridge.goGarage()
            end
        end

        Bridge.closeAll()
        Bridge.goGarage()

        return
    end

    if a1 == "Dealership" then
        if u48.dealer.isOpen then
            return
        end

        if u48.play.isOpen then
            u48.play:close()
        end

        Bridge.closeAll()
        task.wait()
        openDealer(nil, nil)

        return
    end

    if a1 ~= "Customise" then
        if a1 == "Inventory" then
            if u48 then
                if u48.play.isOpen then
                    u48.play:close()
                end

                if u48.dealer.isOpen then
                    u48.dealer:close("nav")
                    Bridge.goGarage()
                end
            end

            if not Bridge.toggleInventory() then
                Bridge.notify("Inventory isn't ready yet.", Theme.due, 4)
            end
        end

        return
    end

    if u48 then
        if u48.play.isOpen then
            u48.play:close()
        end

        if u48.dealer.isOpen then
            u48.dealer:close("nav")
            Bridge.goGarage()
        end
    end

    if not Bridge.inGarageView() then
        Bridge.goGarage()
        task.wait()
    end

    if Bridge.toggleCustomise() then
        return
    end

    Bridge.notify("Customise isn't ready yet.", Theme.due, 4)
end

local function overlayAction(a1) -- Line: 123; upvalues: u48 (ref), Bridge (val)
    return function() -- Line: 124; upvalues: u48 (upval), Bridge (upval), a1 (val)
        if u48 then
            if u48.play.isOpen then
                u48.play:close()
            end

            if u48.dealer.isOpen then
                u48.dealer:close("nav")
                Bridge.goGarage()
            end
        end

        task.spawn(a1)
    end
end

local u63 = {}
local openProfile = Bridge.openProfile

function u63.profile() -- Line: 124; upvalues: u48 (ref), Bridge (val), openProfile (val)
    if u48 then
        if u48.play.isOpen then
            u48.play:close()
        end

        if u48.dealer.isOpen then
            u48.dealer:close("nav")
            Bridge.goGarage()
        end
    end

    task.spawn(openProfile)
end

function u63.nav(a1) -- Line: 132; upvalues: navigate (val)
    task.spawn(navigate, a1)
end

local openRewards = Bridge.openRewards

function u63.rewards() -- Line: 124; upvalues: u48 (ref), Bridge (val), openRewards (val)
    if u48 then
        if u48.play.isOpen then
            u48.play:close()
        end

        if u48.dealer.isOpen then
            u48.dealer:close("nav")
            Bridge.goGarage()
        end
    end

    task.spawn(openRewards)
end

local openCodes = Bridge.openCodes

function u63.codes() -- Line: 124; upvalues: u48 (ref), Bridge (val), openCodes (val)
    if u48 then
        if u48.play.isOpen then
            u48.play:close()
        end

        if u48.dealer.isOpen then
            u48.dealer:close("nav")
            Bridge.goGarage()
        end
    end

    task.spawn(openCodes)
end

local openShop = Bridge.openShop

function u63.shop() -- Line: 124; upvalues: u48 (ref), Bridge (val), openShop (val)
    if u48 then
        if u48.play.isOpen then
            u48.play:close()
        end

        if u48.dealer.isOpen then
            u48.dealer:close("nav")
            Bridge.goGarage()
        end
    end

    task.spawn(openShop)
end

local openSettings = Bridge.openSettings

function u63.settings() -- Line: 124; upvalues: u48 (ref), Bridge (val), openSettings (val)
    if u48 then
        if u48.play.isOpen then
            u48.play:close()
        end

        if u48.dealer.isOpen then
            u48.dealer:close("nav")
            Bridge.goGarage()
        end
    end

    task.spawn(openSettings)
end

local openChangelogs = Bridge.openChangelogs

function u63.changelogs() -- Line: 124; upvalues: u48 (ref), Bridge (val), openChangelogs (val)
    if u48 then
        if u48.play.isOpen then
            u48.play:close()
        end

        if u48.dealer.isOpen then
            u48.dealer:close("nav")
            Bridge.goGarage()
        end
    end

    task.spawn(openChangelogs)
end

local openTutorial = Bridge.openTutorial

function u63.tutorial() -- Line: 124; upvalues: u48 (ref), Bridge (val), openTutorial (val)
    if u48 then
        if u48.play.isOpen then
            u48.play:close()
        end

        if u48.dealer.isOpen then
            u48.dealer:close("nav")
            Bridge.goGarage()
        end
    end

    task.spawn(openTutorial)
end

local openHelp = Bridge.openHelp

function u63.help() -- Line: 124; upvalues: u48 (ref), Bridge (val), openHelp (val)
    if u48 then
        if u48.play.isOpen then
            u48.play:close()
        end

        if u48.dealer.isOpen then
            u48.dealer:close("nav")
            Bridge.goGarage()
        end
    end

    task.spawn(openHelp)
end

function u63.play(a1) -- Line: 142; upvalues: openPlay (val)
    openPlay(a1)
end

local function activeNav() -- Line: 147; upvalues: u48 (ref)
    if not u48 then
        return "Garage"
    end

    if u48.dealer.isOpen then
        return "Dealership"
    end

    if shared.cusOpened then
        return "Customise"
    end

    if shared.invOpened then
        return "Inventory"
    end

    return "Garage"
end

local function applyVisibility() -- Line: 161; upvalues: u48 (ref), gui (val), Bridge (val), overlayOpen (val)
    if not u48 then
        return
    end

    local selected = shared.selected and shared.selected.Value == "Inspect"
    local v1 = _G.testing or selected
    local v2 = gui:FindFirstChild("TopBar")
    local Garage = gui:FindFirstChild("Garage")
    local v3 = not v1
        and not (v2 and v2:IsA("ScreenGui") and not v2.Enabled) and not _G.TERMS_SHOWING

    u48.top:setVisible(v3)

    v3 = if u48 then
        if not u48.dealer.isOpen then
            if not shared.cusOpened then
                if not shared.invOpened then "Garage" else "Inventory"
            else
                "Customise"
        else
            "Dealership"
    else
        "Garage"

    if u48.lastNav ~= v3 then
        u48.lastNav = v3
        u48.top:setActive(v3)
    end

    if u48.lastTokens ~= u48.dealer.isOpen then
        u48.lastTokens = u48.dealer.isOpen
        u48.top:showTokens(u48.dealer.isOpen)
    end

    local isOpen_2 = u48.play.isOpen or u48.dealer.isOpen

    if u48.play.isOpen and not _G.play_showing then
        _G.play_showing = true
    end

    u48.play:setVisible(not v1 and not _G.TERMS_SHOWING)
    u48.dealer:setVisible(not v1)

    v2 = not v1
        and not isOpen_2
            and Bridge.inGarageView()
                and not overlayOpen()
                    and not (Garage and Garage:IsA("ScreenGui") and not Garage.Enabled)
    u48.garage:setMode(if not shared.cusOpened then "garage" else "customise")

    if u48.garage.visible ~= v2 then
        u48.garage:setVisible(v2)
    end
end

local function wrapGlobals() -- Line: 197; upvalues: u52 (val), u48 (ref), openPlay (val), openDealer (val), u51 (val)
    if not u52.play_open then
        function u52.play_open(a1) -- Line: 199; upvalues: u48 (upval), openPlay (upval)
            if a1 ~= true then
                openPlay(nil)
                return
            end

            if u48 then
                u48.play:close()
            end
        end

        function u52.opendealerpage(a1, a2) -- Line: 208; upvalues: openDealer (upval)
            task.spawn(openDealer, a1, a2)
        end
    end

    if _G.play_open ~= u52.play_open then
        u51.play_open = _G.play_open
        _G.play_open = u52.play_open
    end

    if _G.opendealerpage ~= u52.opendealerpage then
        u51.opendealerpage = _G.opendealerpage
        _G.opendealerpage = u52.opendealerpage
    end
end

local function unwrapGlobals() -- Line: 222; upvalues: u52 (val), u51 (val)
    if u52.play_open and _G.play_open == u52.play_open then
        _G.play_open = u51.play_open
    end

    if u52.opendealerpage and _G.opendealerpage == u52.opendealerpage then
        _G.opendealerpage = u51.opendealerpage
    end
end

local function build()
    -- Line: 231
    -- upvalues: Stage (val), gui (val), Bridge (val), Dialog (val), Garage (val), u63 (val), TopBar (val), Play (val)
    -- upvalues: Dealer (val), openDealer (val)
    local v1 = Stage.new("GarageConcept", 12, gui)
    Bridge.tagMain(v1.gui)

    local v2 = {stage = v1, dialog = Dialog.new(v1), garage = Garage.new(v1, u63)}
    v2.garage.root.ZIndex = 1
    v2.top = TopBar.new(v1, u63)
    v2.top.bar.ZIndex = 15
    v1.topHeight = v2.top.height
    v2.play = Play.new(
        v1,
        v2.dialog,
        {
            opened = function() -- Line: 242
            end,
            closed = function() -- Line: 243
            end,
        }
    )
    v2.dealer = Dealer.new(
        v1,
        v2.dialog,
        {
            opened = function() -- Line: 246
            end,
            closed = function(a1) -- Line: 247; upvalues: Bridge (upval)
                if a1 == "user" then
                    Bridge.goGarage()
                end
            end,
            legacyOpened = function(a1) -- Line: 252; upvalues: openDealer (upval)
                openDealer(a1, nil)
            end,
            request = function(a1, a2, a3) -- Line: 255; upvalues: openDealer (upval)
                if a1 == "dealer" then
                    openDealer(a2, a3)
                end
            end,
        }
    )

    return v2
end

local function teardown() -- Line: 264; upvalues: u48 (ref)
    if not u48 then
        return nil
    end

    local v1 = {play = u48.play.isOpen and u48.play.tab or nil}
    v1.dealer = u48.dealer.isOpen and {u48.dealer.dealer, u48.dealer.cat} or nil

    u48.play:destroy()
    u48.dealer:destroy()
    u48.garage:destroy()
    u48.top:destroy()
    u48.dialog:destroy()
    u48.stage:destroy()

    u48 = nil

    return v1
end

local function rebuild()
    -- Line: 282
    -- upvalues: u49 (ref), teardown (val), u48 (ref), build (val), openDealer (val), openPlay (val)
    if not u49 then
        return
    end

    local v1 = teardown()
    u48 = build()

    if v1 and v1.dealer then
        openDealer(v1.dealer[1], v1.dealer[2])
        return
    end

    if v1 and v1.play then
        openPlay(v1.play)
    end
end

local function enable()
    -- Line: 295
    -- upvalues: u49 (ref), u50 (ref), Bridge (val), Legacy (val), u48 (ref), build (val), wrapGlobals (val)
    -- upvalues: ReplicatedStorage (val), u51 (val), u53 (ref), RunService (val), applyVisibility (val), u54 (ref)
    -- upvalues: u55 (ref), Stage (val), teardown (val), openDealer (val), openPlay (val), gui (val)
    if u49 then
        return
    end

    u49 = true

    if not u50 then
        u50 = true
        Bridge.start()
    end

    Legacy.enable()

    u48 = build()
    wrapGlobals()

    local closeall = ReplicatedStorage:FindFirstChild("closeall")

    if closeall then
        u51.closeallConn = closeall.Event:Connect(function(a1) -- Line: 309; upvalues: u48 (upval)
            if a1 ~= script and u48 then
                if u48.play.isOpen then
                    u48.play:close()
                end

                if u48.dealer.isOpen then
                    u48.dealer:close("closeall")
                end

                u48.garage:closeSheet()

                u48.top.menuPanel.Visible = false
            end
        end)
    end

    local u25 = 0
    u53 = RunService.Heartbeat:Connect(function(a1)
        -- Line: 324
        -- upvalues: u25 (ref), wrapGlobals (upval), applyVisibility (upval)
        u25 = u25 + a1

        if u25 < 0.1 then
            return
        end

        u25 = 0
        wrapGlobals()
        applyVisibility()
    end)
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        u54 = (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
            -- Line: 335
            -- upvalues: u55 (upval), u48 (upval), Stage (upval), u49 (upval), teardown (upval), build (upval)
            -- upvalues: openDealer (upval), openPlay (upval)
            u55 = u55 + 1
            local u2 = u55

            task.delay(
                0.35,
                function()
                    -- Line: 338
                    -- upvalues: u2 (val), u55 (upval), u48 (upval), Stage (upval), u49 (upval), teardown (upval)
                    -- upvalues: build (upval), openDealer (upval), openPlay (upval)
                    if u2 == u55 and u48 and Stage.isCompact() ~= u48.stage.compact then
                        if not u49 then
                            return
                        end

                        local v1 = teardown()
                        u48 = build()

                        if v1 and v1.dealer then
                            openDealer(v1.dealer[1], v1.dealer[2])
                            return
                        end

                        if v1 and v1.play then
                            openPlay(v1.play)
                        end
                    end
                end
            )
        end)
    end

    local v1 = gui:FindFirstChild("dealer")
    local BG = v1 and v1:FindFirstChild("BG")

    if BG and BG.Visible then
        BG.Visible = false
        openDealer(if not shared.phoameopen then "Joe's Shack" else "Crafting", nil)
    end

    local Garage = gui:FindFirstChild("Garage") and (gui:FindFirstChild("Garage")):FindFirstChild("play")

    if Garage and Garage.Visible then
        Bridge.closeAll()
    end

    applyVisibility()
end

local function disable()
    -- Line: 358
    -- upvalues: u49 (ref), u53 (ref), u54 (ref), u51 (val), Bridge (val), teardown (val), u52 (val), Legacy (val)
    if not u49 then
        return
    end

    u49 = false

    if u53 then
        u53:Disconnect()

        u53 = nil
    end

    if u54 then
        u54:Disconnect()

        u54 = nil
    end

    if u51.closeallConn then
        u51.closeallConn:Disconnect()

        u51.closeallConn = nil
    end

    local v1 = not Bridge.inGarageView()
    teardown()

    if u52.play_open and _G.play_open == u52.play_open then
        _G.play_open = u51.play_open
    end

    if u52.opendealerpage and _G.opendealerpage == u52.opendealerpage then
        _G.opendealerpage = u51.opendealerpage
    end

    Legacy.disable()

    _G.showing6 = false

    if v1 and not _G.testing then
        Bridge.goGarage()
    end
end

local function wanted() -- Line: 385; upvalues: Theme (val)
    return workspace:GetAttribute(Theme.attribute) == true
end

local function sync() -- Line: 389; upvalues: Theme (val), enable (val), disable (val)
    if workspace:GetAttribute(Theme.attribute) == true then
        enable()
        return
    end

    disable()
end

for i, v in ipairs({"TopBar", "Garage", "dealer", "Notifications"}) do
    gui:WaitForChild(v, 60)
end

local v1 = os.clock()

while true do
    if not shared.selected then
        if not (os.clock() - v1 < 30) then
            break
        end
    elseif shared.selectedslot or not (os.clock() - v1 < 30) then
        break
    end

    task.wait(0.25)
end

;(workspace:GetAttributeChangedSignal(Theme.attribute)):Connect(sync)

;(workspace:GetAttributeChangedSignal(Stage.PREVIEW_ATTRIBUTE)):Connect(function()
    -- Line: 406
    -- upvalues: u49 (ref), teardown (val), u48 (ref), build (val), openDealer (val), openPlay (val)
    if u49 then
        if not u49 then
            return
        end

        local v1 = teardown()
        u48 = build()

        if v1 and v1.dealer then
            openDealer(v1.dealer[1], v1.dealer[2])
            return
        end

        if v1 and v1.play then
            openPlay(v1.play)
        end
    end
end)

if not (workspace:GetAttribute(Theme.attribute) == true) then
    disable()
else
    enable()
end