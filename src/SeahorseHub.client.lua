--[[
   ____  _____    _    _   _  ___  ____  ____  _____
  / ___|| ____|  / \  | | | |/ _ \|  _ \/ ___|| ____|
  \___ \|  _|   / _ \ | |_| | | | | |_) \___ \|  _|
   ___) | |___ / ___ \|  _  | |_| |  _ < ___) | |___
  |____|/_____/ _/   \_\_| |_\___/|_| \_\____/|_____|
            HUB v1.0  //  execute and enjoy
]]

-- SEAHORSE HUB | SINGLE-FILE AUTHORIZED TEST CLIENT
-- All hub UI and client-side test features are contained in this one file.
-- Install as a LocalScript in StarterPlayerScripts of an experience you own
-- or have explicit permission to test. This is not an executor injector.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local CONFIG = {
    Logo = "", -- Upload assets/seahorse-logo.svg as a Roblox image and paste its asset ID here.
    ToggleKey = Enum.KeyCode.RightShift,
    Accent = Color3.fromRGB(0, 239, 173),
    AccentBlue = Color3.fromRGB(69, 156, 255),
    Text = Color3.fromRGB(226, 245, 240),
    Muted = Color3.fromRGB(130, 158, 151),
    Background = Color3.fromRGB(8, 13, 17),
    Panel = Color3.fromRGB(15, 23, 28),
    Panel2 = Color3.fromRGB(19, 31, 36),
}

local state = {
    esp = false,
    names = false,
    distance = false,
    teamCheck = false,
    compact = false,
    menuOpen = true,
}
local highlights = {}
local billboards = {}
local connections = {}
local destroyed = false

local function make(className, properties, parent)
    local object = Instance.new(className)
    for key, value in pairs(properties) do
        object[key] = value
    end
    object.Parent = parent
    return object
end

local function tween(object, duration, properties, style)
    local info = TweenInfo.new(duration, style or Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    local animation = TweenService:Create(object, info, properties)
    animation:Play()
    return animation
end

local function corner(object, radius)
    make("UICorner", { CornerRadius = UDim.new(0, radius or 12) }, object)
end

local function stroke(object, color, transparency, thickness)
    return make("UIStroke", {
        Color = color or CONFIG.Accent,
        Transparency = transparency or 0.35,
        Thickness = thickness or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, object)
end

local old = PlayerGui:FindFirstChild("SeahorseHub")
if old then old:Destroy() end

local gui = make("ScreenGui", {
    Name = "SeahorseHub",
    ResetOnSpawn = false,
    IgnoreGuiInset = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, PlayerGui)

local root = make("Frame", {
    Name = "Window",
    Size = UDim2.fromOffset(590, 430),
    Position = UDim2.new(0.5, -295, 0.5, -215),
    BackgroundColor3 = CONFIG.Background,
    BackgroundTransparency = 0.08,
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, gui)
corner(root, 18)
local rootStroke = stroke(root, CONFIG.Accent, 0.22, 1.3)

local glassGradient = make("UIGradient", {
    Rotation = 25,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(19, 39, 42)),
        ColorSequenceKeypoint.new(0.55, CONFIG.Background),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(13, 22, 38)),
    }),
}, root)

local topGlow = make("Frame", {
    Size = UDim2.new(1, 0, 0, 2),
    BackgroundColor3 = CONFIG.Accent,
    BorderSizePixel = 0,
}, root)
make("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, CONFIG.Accent),
        ColorSequenceKeypoint.new(0.5, CONFIG.AccentBlue),
        ColorSequenceKeypoint.new(1, CONFIG.Accent),
    }),
}, topGlow)

local sidebar = make("Frame", {
    Size = UDim2.new(0, 158, 1, -2),
    Position = UDim2.fromOffset(1, 1),
    BackgroundColor3 = Color3.fromRGB(10, 17, 21),
    BackgroundTransparency = 0.12,
    BorderSizePixel = 0,
}, root)

local logo = make("ImageLabel", {
    Size = UDim2.fromOffset(48, 48),
    Position = UDim2.fromOffset(17, 18),
    BackgroundColor3 = CONFIG.Panel2,
    BackgroundTransparency = 0.1,
    Image = CONFIG.Logo,
    ScaleType = Enum.ScaleType.Fit,
}, sidebar)
corner(logo, 14)
stroke(logo, CONFIG.Accent, 0.5, 1)
local logoFallback = make("TextLabel", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Text = "S",
    Font = Enum.Font.GothamBlack,
    TextSize = 26,
    TextColor3 = CONFIG.Accent,
    Visible = CONFIG.Logo == "",
}, logo)

make("TextLabel", {
    Position = UDim2.fromOffset(75, 20),
    Size = UDim2.fromOffset(75, 22),
    BackgroundTransparency = 1,
    Text = "SEAHORSE",
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    TextColor3 = CONFIG.Text,
    TextXAlignment = Enum.TextXAlignment.Left,
}, sidebar)
make("TextLabel", {
    Position = UDim2.fromOffset(76, 42),
    Size = UDim2.fromOffset(72, 16),
    BackgroundTransparency = 1,
    Text = "HUB  /  V2",
    Font = Enum.Font.Code,
    TextSize = 10,
    TextColor3 = CONFIG.Accent,
    TextXAlignment = Enum.TextXAlignment.Left,
}, sidebar)

local nav = make("Frame", {
    Position = UDim2.fromOffset(10, 91),
    Size = UDim2.new(1, -20, 0, 190),
    BackgroundTransparency = 1,
}, sidebar)
make("UIListLayout", {
    Padding = UDim.new(0, 7),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, nav)

local content = make("Frame", {
    Position = UDim2.fromOffset(159, 1),
    Size = UDim2.new(1, -160, 1, -2),
    BackgroundTransparency = 1,
}, root)

local pageTitle = make("TextLabel", {
    Position = UDim2.fromOffset(24, 20),
    Size = UDim2.new(1, -48, 0, 30),
    BackgroundTransparency = 1,
    Text = "Overview",
    Font = Enum.Font.GothamBold,
    TextSize = 22,
    TextColor3 = CONFIG.Text,
    TextXAlignment = Enum.TextXAlignment.Left,
}, content)

local pageSubtitle = make("TextLabel", {
    Position = UDim2.fromOffset(25, 52),
    Size = UDim2.new(1, -50, 0, 20),
    BackgroundTransparency = 1,
    Text = "Client interface  /  Ready",
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextColor3 = CONFIG.Muted,
    TextXAlignment = Enum.TextXAlignment.Left,
}, content)

local pageHolder = make("Frame", {
    Position = UDim2.fromOffset(22, 88),
    Size = UDim2.new(1, -44, 1, -108),
    BackgroundTransparency = 1,
}, content)

local pages = {}
local activePage = nil

local function createPage(name)
    local page = make("ScrollingFrame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = CONFIG.Accent,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false,
    }, pageHolder)
    make("UIListLayout", {
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, page)
    pages[name] = page
    return page
end

local function section(page, title, description)
    local card = make("Frame", {
        Size = UDim2.new(1, -5, 0, description and 58 or 37),
        BackgroundTransparency = 1,
    }, page)
    make("TextLabel", {
        Size = UDim2.new(1, 0, 0, 23),
        BackgroundTransparency = 1,
        Text = title:upper(),
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = CONFIG.Accent,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    if description then
        make("TextLabel", {
            Position = UDim2.fromOffset(0, 24),
            Size = UDim2.new(1, 0, 0, 28),
            BackgroundTransparency = 1,
            Text = description,
            Font = Enum.Font.Gotham,
            TextSize = 11,
            TextWrapped = true,
            TextColor3 = CONFIG.Muted,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, card)
    end
end

local function rowCard(page, title, description, initial, callback)
    local card = make("Frame", {
        Size = UDim2.new(1, -5, 0, 58),
        BackgroundColor3 = CONFIG.Panel,
        BackgroundTransparency = 0.12,
        BorderSizePixel = 0,
    }, page)
    corner(card, 11)
    stroke(card, Color3.fromRGB(64, 102, 94), 0.78, 1)

    make("TextLabel", {
        Position = UDim2.fromOffset(13, 8),
        Size = UDim2.new(1, -105, 0, 20),
        BackgroundTransparency = 1,
        Text = title,
        Font = Enum.Font.GothamSemibold,
        TextSize = 12,
        TextColor3 = CONFIG.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    make("TextLabel", {
        Position = UDim2.fromOffset(13, 29),
        Size = UDim2.new(1, -105, 0, 18),
        BackgroundTransparency = 1,
        Text = description or "",
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextColor3 = CONFIG.Muted,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)

    local enabled = initial or false
    local toggle = make("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -12, 0.5, 0),
        Size = UDim2.fromOffset(62, 28),
        BackgroundColor3 = enabled and Color3.fromRGB(0, 116, 83) or CONFIG.Panel2,
        Text = enabled and "ON" or "OFF",
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextColor3 = CONFIG.Text,
        AutoButtonColor = false,
    }, card)
    corner(toggle, 9)
    local toggleStroke = stroke(toggle, enabled and CONFIG.Accent or CONFIG.Muted, 0.55, 1)

    toggle.Activated:Connect(function()
        enabled = not enabled
        tween(toggle, 0.18, {
            BackgroundColor3 = enabled and Color3.fromRGB(0, 116, 83) or CONFIG.Panel2,
        })
        toggle.Text = enabled and "ON" or "OFF"
        toggleStroke.Color = enabled and CONFIG.Accent or CONFIG.Muted
        callback(enabled)
    end)
    return card
end

local function actionCard(page, title, description, callback)
    local card = make("TextButton", {
        Size = UDim2.new(1, -5, 0, 53),
        BackgroundColor3 = CONFIG.Panel,
        BackgroundTransparency = 0.12,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
    }, page)
    corner(card, 11)
    stroke(card, Color3.fromRGB(64, 102, 94), 0.78, 1)
    make("TextLabel", {
        Position = UDim2.fromOffset(13, 7),
        Size = UDim2.new(1, -25, 0, 19),
        BackgroundTransparency = 1,
        Text = title,
        Font = Enum.Font.GothamSemibold,
        TextSize = 12,
        TextColor3 = CONFIG.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    make("TextLabel", {
        Position = UDim2.fromOffset(13, 27),
        Size = UDim2.new(1, -25, 0, 17),
        BackgroundTransparency = 1,
        Text = description or "Select to run",
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextColor3 = CONFIG.Muted,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    card.MouseEnter:Connect(function()
        tween(card, 0.16, { BackgroundColor3 = CONFIG.Panel2 })
    end)
    card.MouseLeave:Connect(function()
        tween(card, 0.16, { BackgroundColor3 = CONFIG.Panel })
    end)
    card.Activated:Connect(callback)
end

local function refreshTarget(target)
    if target == LocalPlayer then return end
    local character = target.Character
    if not character then
        if highlights[target] then highlights[target]:Destroy(); highlights[target] = nil end
        if billboards[target] then billboards[target]:Destroy(); billboards[target] = nil end
        return
    end

    local allowed = not (state.teamCheck and LocalPlayer.Team and target.Team == LocalPlayer.Team)
    if state.esp and allowed then
        if not highlights[target] then
            local h = Instance.new("Highlight")
            h.Name = "SeahorseHighlight"
            h.FillColor = CONFIG.Accent
            h.OutlineColor = CONFIG.AccentBlue
            h.FillTransparency = 0.78
            h.OutlineTransparency = 0.08
            h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            h.Parent = character
            highlights[target] = h
        end
        highlights[target].Adornee = character
    elseif highlights[target] then
        highlights[target]:Destroy()
        highlights[target] = nil
    end

    local head = character:FindFirstChild("Head")
    if (state.names or state.distance) and allowed and head then
        if not billboards[target] then
            local bb = Instance.new("BillboardGui")
            bb.Name = "SeahorsePlayerInfo"
            bb.Size = UDim2.fromOffset(175, 38)
            bb.StudsOffset = Vector3.new(0, 2.7, 0)
            bb.AlwaysOnTop = true
            bb.Adornee = head
            bb.Parent = head
            local text = Instance.new("TextLabel")
            text.Name = "Info"
            text.Size = UDim2.fromScale(1, 1)
            text.BackgroundTransparency = 1
            text.TextColor3 = CONFIG.Accent
            text.TextStrokeTransparency = 0.35
            text.Font = Enum.Font.GothamBold
            text.TextSize = 12
            text.Parent = bb
            billboards[target] = bb
        end
        local bits = {}
        if state.names then table.insert(bits, target.DisplayName) end
        if state.distance then
            local a = character:FindFirstChild("HumanoidRootPart")
            local myChar = LocalPlayer.Character
            local b = myChar and myChar:FindFirstChild("HumanoidRootPart")
            if a and b then
                table.insert(bits, tostring(math.floor((a.Position - b.Position).Magnitude)) .. " studs")
            end
        end
        local label = billboards[target]:FindFirstChild("Info")
        if label then label.Text = table.concat(bits, "  •  ") end
        billboards[target].Adornee = head
    elseif billboards[target] then
        billboards[target]:Destroy()
        billboards[target] = nil
    end
end

local function refreshAll()
    for _, target in ipairs(Players:GetPlayers()) do
        refreshTarget(target)
    end
end

local function notify(message)
    local toast = make("TextLabel", {
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -18, 1, 55),
        Size = UDim2.fromOffset(250, 43),
        BackgroundColor3 = CONFIG.Panel2,
        Text = message,
        TextColor3 = CONFIG.Text,
        Font = Enum.Font.GothamSemibold,
        TextSize = 11,
        BorderSizePixel = 0,
        ZIndex = 20,
    }, gui)
    corner(toast, 11)
    stroke(toast, CONFIG.Accent, 0.4, 1)
    tween(toast, 0.3, { Position = UDim2.new(1, -18, 1, -18) })
    task.delay(2.2, function()
        if toast.Parent then
            tween(toast, 0.25, { Position = UDim2.new(1, -18, 1, 55), TextTransparency = 1 })
            task.wait(0.3)
            toast:Destroy()
        end
    end)
end

-- Pages
local overview = createPage("Overview")
section(overview, "Welcome back", "A clean, glass-inspired control panel for your own Roblox experience.")
rowCard(overview, "Visual engine", "Local player visualization modules", true, function(v)
    state.esp = v
    refreshAll()
end)
rowCard(overview, "Team filtering", "Exclude players on your team", state.teamCheck, function(v)
    state.teamCheck = v
    refreshAll()
end)
actionCard(overview, "Refresh player visuals", "Rebuild current visual overlays", function()
    refreshAll()
    notify("Player visuals refreshed")
end)

local visuals = createPage("Visuals")
section(visuals, "Player visuals", "Visual overlays for players in this experience.")
rowCard(visuals, "Player highlights", "Outline and fill highlight", false, function(v)
    state.esp = v
    refreshAll()
end)
rowCard(visuals, "Display names", "Show player display names", false, function(v)
    state.names = v
    refreshAll()
end)
rowCard(visuals, "Distance labels", "Show distance in studs", false, function(v)
    state.distance = v
    refreshAll()
end)
rowCard(visuals, "Team check", "Hide teammates from visual overlays", false, function(v)
    state.teamCheck = v
    refreshAll()
end)


-- Authorized movement QA page. The experience owner must grant this attribute
-- after validating the tester on the server.
local movement = createPage("Movement")
section(movement, "Movement testing", "Controls activate only when this experience grants SeahorseHubQAEnabled.")
local infiniteJumpConnection
local movementSnapshot
local function qaAllowed()
    return LocalPlayer:GetAttribute("SeahorseHubQAEnabled") == true
end
local function getLocalHumanoid()
    local character = LocalPlayer.Character
    return character and character:FindFirstChildOfClass("Humanoid")
end
local function setMovement(walkSpeed, jumpPower)
    if not qaAllowed() then
        notify("Movement QA permission not granted")
        return false
    end
    local humanoid = getLocalHumanoid()
    if not humanoid then return false end
    if not movementSnapshot then
        movementSnapshot = {WalkSpeed = humanoid.WalkSpeed, JumpPower = humanoid.JumpPower, UseJumpPower = humanoid.UseJumpPower}
    end
    humanoid.UseJumpPower = true
    humanoid.WalkSpeed = walkSpeed
    humanoid.JumpPower = jumpPower
    return true
end
rowCard(movement, "Infinite Jump", "Repeat jump input for authorized QA", false, function(on)
    if infiniteJumpConnection then infiniteJumpConnection:Disconnect(); infiniteJumpConnection = nil end
    if not on then return end
    if not qaAllowed() then notify("Movement QA permission not granted"); return end
    infiniteJumpConnection = UserInputService.JumpRequest:Connect(function()
        if not qaAllowed() then return end
        local humanoid = getLocalHumanoid()
        if humanoid and humanoid.Health > 0 then humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end
    end)
end)
actionCard(movement, "Sprint profile", "WalkSpeed 28 · JumpPower 50", function()
    if setMovement(28, 50) then notify("Sprint profile applied") end
end)
actionCard(movement, "High jump profile", "WalkSpeed 16 · JumpPower 90", function()
    if setMovement(16, 90) then notify("High jump profile applied") end
end)
actionCard(movement, "Extreme movement profile", "WalkSpeed 40 · JumpPower 110", function()
    if setMovement(40, 110) then notify("Test profile applied") end
end)
actionCard(movement, "Restore movement", "Restore captured character settings", function()
    local humanoid = getLocalHumanoid()
    if humanoid and movementSnapshot then
        humanoid.UseJumpPower = movementSnapshot.UseJumpPower
        humanoid.WalkSpeed = movementSnapshot.WalkSpeed
        humanoid.JumpPower = movementSnapshot.JumpPower
        movementSnapshot = nil
        notify("Movement restored")
    else
        notify("No saved movement settings")
    end
end)

local playersPage = createPage("Players")
section(playersPage, "Players", "Players currently in this server.")
local playerList = make("Frame", {
    Size = UDim2.new(1, -5, 0, 1),
    BackgroundTransparency = 1,
}, playersPage)
local playerLayout = make("UIListLayout", {
    Padding = UDim.new(0, 7),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, playerList)

local function rebuildPlayerList()
    for _, child in ipairs(playerList:GetChildren()) do
        if child:IsA("Frame") then child:Destroy() end
    end
    local count = 0
    for _, target in ipairs(Players:GetPlayers()) do
        count += 1
        local item = make("Frame", {
            Size = UDim2.new(1, 0, 0, 43),
            BackgroundColor3 = CONFIG.Panel,
            BorderSizePixel = 0,
        }, playerList)
        corner(item, 9)
        make("TextLabel", {
            Position = UDim2.fromOffset(11, 0),
            Size = UDim2.new(1, -22, 1, 0),
            BackgroundTransparency = 1,
            Text = target.DisplayName .. "  @" .. target.Name,
            Font = Enum.Font.Gotham,
            TextSize = 11,
            TextColor3 = CONFIG.Text,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, item)
    end
    playerList.Size = UDim2.new(1, -5, 0, math.max(1, count * 50))
end
rebuildPlayerList()

local settingsPage = createPage("Settings")
section(settingsPage, "Interface", "Customize how the hub behaves.")
actionCard(settingsPage, "Toggle interface", "RightShift is the default keyboard shortcut", function()
    notify("Shortcut: RightShift")
end)
actionCard(settingsPage, "Close interface", "Remove the hub and its visual overlays", function()
    gui:Destroy()
end)

local function showPage(name)
    activePage = name
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end
    pageTitle.Text = name
    pageSubtitle.Text = "SEAHORSE HUB  /  " .. string.upper(name)
end

local function navButton(name, icon)
    local button = make("TextButton", {
        Size = UDim2.new(1, 0, 0, 39),
        BackgroundColor3 = CONFIG.Panel,
        BackgroundTransparency = 1,
        Text = "   " .. icon .. "   " .. name,
        TextColor3 = CONFIG.Muted,
        Font = Enum.Font.GothamSemibold,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false,
    }, nav)
    corner(button, 9)
    button.Activated:Connect(function()
        showPage(name)
        for _, sibling in ipairs(nav:GetChildren()) do
            if sibling:IsA("TextButton") then
                tween(sibling, 0.15, {
                    BackgroundTransparency = sibling == button and 0 or 1,
                    TextColor3 = sibling == button and CONFIG.Accent or CONFIG.Muted,
                })
            end
        end
    end)
    return button
end

local navButtons = {
    navButton("Overview", "◈"),
    navButton("Visuals", "◎"),
    navButton("Movement", "↗"),
    navButton("Players", "♙"),
    navButton("Settings", "⚙"),
}
showPage("Overview")
navButtons[1].BackgroundTransparency = 0
navButtons[1].TextColor3 = CONFIG.Accent

make("TextLabel", {
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 17, 1, -15),
    Size = UDim2.new(1, -25, 0, 34),
    BackgroundTransparency = 1,
    Text = "●  CLIENT READY\n   V2.0  /  GLASS",
    TextColor3 = CONFIG.Muted,
    Font = Enum.Font.Code,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Center,
}, sidebar)

-- Floating logo launcher
local launcher = make("ImageButton", {
    Name = "SeahorseLauncher",
    Size = UDim2.fromOffset(54, 54),
    Position = UDim2.new(0, 18, 0.5, -27),
    BackgroundColor3 = CONFIG.Panel,
    BackgroundTransparency = 0.08,
    Image = CONFIG.Logo,
    AutoButtonColor = false,
}, gui)
corner(launcher, 18)
local launcherFallback = make("TextLabel", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Text = "S",
    Font = Enum.Font.GothamBlack,
    TextSize = 28,
    TextColor3 = CONFIG.Accent,
    Visible = CONFIG.Logo == "",
}, launcher)
local launcherStroke = stroke(launcher, CONFIG.Accent, 0.12, 1.5)

local function setOpen(open)
    if state.menuOpen == open then return end
    state.menuOpen = open
    if open then
        root.Visible = true
        root.Size = UDim2.fromOffset(550, 400)
        root.Position = UDim2.new(0.5, -275, 0.5, -200)
        tween(root, 0.28, {
            Size = UDim2.fromOffset(590, 430),
            Position = UDim2.new(0.5, -295, 0.5, -215),
        })
    else
        local closing = tween(root, 0.2, {
            Size = UDim2.fromOffset(550, 400),
            Position = UDim2.new(0.5, -275, 0.5, -200),
        })
        closing.Completed:Wait()
        if not state.menuOpen then root.Visible = false end
    end
end

launcher.Activated:Connect(function()
    setOpen(not state.menuOpen)
end)

local keyConnection = UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == CONFIG.ToggleKey then
        setOpen(not state.menuOpen)
    end
end)
table.insert(connections, keyConnection)

-- Drag window by sidebar header area
local dragging = false
local dragInput, dragStart, startPosition
sidebar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = root.Position
        dragInput = input
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        root.Position = startPosition + UDim2.fromOffset(delta.X, delta.Y)
    end
end)

-- Player lifecycle
local playerConnections = {}
local function register(target)
    if target == LocalPlayer or playerConnections[target] then return end
    playerConnections[target] = target.CharacterAdded:Connect(function()
        task.wait(0.4)
        if not destroyed then refreshTarget(target) end
    end)
end
for _, target in ipairs(Players:GetPlayers()) do register(target) end
table.insert(connections, Players.PlayerAdded:Connect(function(target)
    register(target)
    rebuildPlayerList()
end))
table.insert(connections, Players.PlayerRemoving:Connect(function(target)
    if playerConnections[target] then
        playerConnections[target]:Disconnect()
        playerConnections[target] = nil
    end
    if highlights[target] then highlights[target]:Destroy(); highlights[target] = nil end
    if billboards[target] then billboards[target]:Destroy(); billboards[target] = nil end
    rebuildPlayerList()
end))

-- Smooth accent motion and throttled visual refresh
task.spawn(function()
    local rotation = 0
    while gui.Parent do
        rotation = (rotation + 1) % 360
        glassGradient.Rotation = rotation
        launcherStroke.Transparency = 0.18 + (math.sin(os.clock() * 2) + 1) * 0.18
        task.wait(0.04)
    end
end)

local elapsed = 0
table.insert(connections, RunService.Heartbeat:Connect(function(dt)
    elapsed += dt
    if elapsed >= 0.35 then
        elapsed = 0
        if state.distance or state.names then refreshAll() end
    end
end))

gui.Destroying:Connect(function()
    destroyed = true
    for _, connection in ipairs(connections) do
        connection:Disconnect()
    end
    for target, h in pairs(highlights) do
        if h then h:Destroy() end
        highlights[target] = nil
    end
    for target, bb in pairs(billboards) do
        if bb then bb:Destroy() end
        billboards[target] = nil
    end
    for target, connection in pairs(playerConnections) do
        connection:Disconnect()
        playerConnections[target] = nil
    end
end)

notify("Seahorse Hub initialized")
print("[SEAHORSE] GLASS INTERFACE ONLINE")
print("[SEAHORSE] VISUAL MODULES READY")
