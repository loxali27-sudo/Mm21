-- Ghost Hub | MM2 (Custom Image Icons + Compact Glass Theme)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Debris = game:GetService("Debris")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Cleanup Old UI
if PlayerGui:FindFirstChild("GhostHub_MM2") then PlayerGui.GhostHub_MM2:Destroy() end

-- Feature Variables
local ESP_Enabled, AutoFarm_Enabled, AutoDodge_Enabled, AutoKill_Enabled, LoopFling_Enabled = false, false, false, false, false
local Dodge_Distance, Speed_Value, lastDodge = 16, 16, 0
local searchableElements = {}

-- ScreenGui & Main Frame
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name, ScreenGui.ResetOnSpawn, ScreenGui.Parent = "GhostHub_MM2", false, PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Name, MainFrame.Size, MainFrame.Position = "MainFrame", UDim2.new(0, 380, 0, 260), UDim2.new(0.5, -190, 0.25, 0)
MainFrame.BackgroundColor3, MainFrame.BackgroundTransparency, MainFrame.BorderSizePixel = Color3.fromRGB(15, 15, 15), 0.65, 0
MainFrame.Active, MainFrame.Draggable, MainFrame.ClipsDescendants, MainFrame.Parent = true, true, false, ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius, MainCorner.Parent = UDim.new(0, 12), MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Thickness, MainStroke.Color, MainStroke.Transparency, MainStroke.Parent = 1.5, Color3.fromRGB(255, 255, 255), 0.75, MainFrame

-- Background Image
local BackgroundDecal = Instance.new("ImageLabel")
BackgroundDecal.Name, BackgroundDecal.Size, BackgroundDecal.Position = "BackgroundDecal", UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0)
BackgroundDecal.BackgroundTransparency, BackgroundDecal.Image, BackgroundDecal.ImageTransparency = 1, "rbxassetid://108652108291213", 0
BackgroundDecal.ScaleType, BackgroundDecal.ZIndex, BackgroundDecal.Parent = Enum.ScaleType.Crop, 0, MainFrame

local bgCorner = Instance.new("UICorner")
bgCorner.CornerRadius, bgCorner.Parent = UDim.new(0, 12), BackgroundDecal

-- Header
local Header = Instance.new("Frame")
Header.Size, Header.BackgroundColor3, Header.BackgroundTransparency = UDim2.new(1, 0, 0, 40), Color3.fromRGB(0, 0, 0), 0.5
Header.BorderSizePixel, Header.ZIndex, Header.Parent = 0, 2, MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius, HeaderCorner.Parent = UDim.new(0, 12), Header

-- Header Icon (Fist Image)
local HeaderIcon = Instance.new("ImageLabel")
HeaderIcon.Size, HeaderIcon.Position = UDim2.new(0, 20, 0, 20), UDim2.new(0, 12, 0.5, -10)
HeaderIcon.BackgroundTransparency, HeaderIcon.Image = 1, "rbxassetid://10723415903"
HeaderIcon.ImageColor3, HeaderIcon.ZIndex, HeaderIcon.Parent = Color3.fromRGB(255, 255, 255), 3, Header

local HeaderTitle = Instance.new("TextLabel")
HeaderTitle.Size, HeaderTitle.Position, HeaderTitle.Text = UDim2.new(1, -75, 1, 0), UDim2.new(0, 38, 0, 0), "GHOST HUB | MM2"
HeaderTitle.TextColor3, HeaderTitle.TextSize, HeaderTitle.Font = Color3.fromRGB(255, 255, 255), 13, Enum.Font.GothamBold
HeaderTitle.TextXAlignment, HeaderTitle.BackgroundTransparency, HeaderTitle.ZIndex, HeaderTitle.Parent = Enum.TextXAlignment.Left, 1, 3, Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size, CloseBtn.Position, CloseBtn.Text = UDim2.new(0, 26, 0, 26), UDim2.new(1, -34, 0.5, -13), "X"
CloseBtn.TextColor3, CloseBtn.Font, CloseBtn.TextSize = Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, 13
CloseBtn.BackgroundColor3, CloseBtn.BackgroundTransparency, CloseBtn.ZIndex, CloseBtn.Parent = Color3.fromRGB(200, 40, 40), 0.2, 3, Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius, CloseCorner.Parent = UDim.new(0, 6), CloseBtn
CloseBtn.MouseButton1Click:Connect(function() MainFrame.Visible = false end)

-- Search Box
local SearchBox = Instance.new("TextBox")
SearchBox.Size, SearchBox.Position = UDim2.new(1, -16, 0, 26), UDim2.new(0, 8, 0, 44)
SearchBox.PlaceholderText, SearchBox.PlaceholderColor3, SearchBox.Text = "🔍 Search in tab...", Color3.fromRGB(180, 180, 180), ""
SearchBox.TextColor3, SearchBox.Font, SearchBox.TextSize = Color3.fromRGB(255, 255, 255), Enum.Font.Gotham, 11
SearchBox.BackgroundColor3, SearchBox.BackgroundTransparency, SearchBox.BorderSizePixel, SearchBox.ZIndex, SearchBox.Parent = Color3.fromRGB(0, 0, 0), 0.5, 0, 3, MainFrame

local SearchCorner = Instance.new("UICorner")
SearchCorner.CornerRadius, SearchCorner.Parent = UDim.new(0, 6), SearchBox

local SearchStroke = Instance.new("UIStroke")
SearchStroke.Thickness, SearchStroke.Color, SearchStroke.Transparency, SearchStroke.Parent = 1, Color3.fromRGB(255, 255, 255), 0.8, SearchBox

-- GHOST Toggle Button
local OpenBtn = Instance.new("TextButton")
OpenBtn.Size, OpenBtn.Position, OpenBtn.Text = UDim2.new(0, 48, 0, 48), UDim2.new(0, 15, 0.3, 0), "GHOST"
OpenBtn.TextColor3, OpenBtn.Font, OpenBtn.TextSize = Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, 10
OpenBtn.BackgroundColor3, OpenBtn.BackgroundTransparency, OpenBtn.Active, OpenBtn.Draggable, OpenBtn.ZIndex, OpenBtn.Parent = Color3.fromRGB(0, 0, 0), 0.4, true, true, 5, ScreenGui

local OpenCorner = Instance.new("UICorner")
OpenCorner.CornerRadius, OpenCorner.Parent = UDim.new(0, 12), OpenBtn

local OpenStroke = Instance.new("UIStroke")
OpenStroke.Thickness, OpenStroke.Color, OpenStroke.Transparency, OpenStroke.ApplyStrokeMode, OpenStroke.Parent = 1.5, Color3.fromRGB(255, 255, 255), 0.5, Enum.ApplyStrokeMode.Border, OpenBtn

local function createOrbitBall()
    local ball = Instance.new("Frame")
    ball.Size, ball.BackgroundColor3, ball.ZIndex, ball.Parent = UDim2.new(0, 7, 0, 7), Color3.fromRGB(255, 255, 255), 6, OpenBtn
    local ballCorner = Instance.new("UICorner")
    ballCorner.CornerRadius, ballCorner.Parent = UDim.new(1, 0), ball
    local ballGlow = Instance.new("UIStroke")
    ballGlow.Thickness, ballGlow.Color, ballGlow.Parent = 1.5, Color3.fromRGB(200, 200, 200), ball
    return ball
end

local TopBall, BottomBall, angle = createOrbitBall(), createOrbitBall(), 0
RunService.RenderStepped:Connect(function(dt)
    if OpenBtn and OpenBtn.Parent then
        angle = angle + dt * 3
        local radius, centerX, centerY = 30, 20, 20
        TopBall.Position = UDim2.new(0, centerX + math.cos(angle) * radius, 0, centerY + math.sin(angle) * radius)
        BottomBall.Position = UDim2.new(0, centerX + math.cos(angle + math.pi) * radius, 0, centerY + math.sin(angle + math.pi) * radius)
    end
end)
OpenBtn.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

-- Tabs Container
local TabContainer = Instance.new("Frame")
TabContainer.Size, TabContainer.Position, TabContainer.BackgroundTransparency, TabContainer.ZIndex, TabContainer.Parent = UDim2.new(0, 105, 1, -78), UDim2.new(0, 8, 0, 74), 1, 2, MainFrame

local TabList = Instance.new("UIListLayout")
TabList.SortOrder, TabList.Padding, TabList.Parent = Enum.SortOrder.LayoutOrder, UDim.new(0, 4), TabContainer

local PageContainer = Instance.new("Frame")
PageContainer.Size, PageContainer.Position, PageContainer.BackgroundTransparency, PageContainer.ZIndex, PageContainer.Parent = UDim2.new(1, -125, 1, -78), UDim2.new(0, 117, 0, 74), 1, 2, MainFrame

local tabs = {}
local function filterSearch()
    local query = string.lower(SearchBox.Text)
    for _, item in pairs(searchableElements) do
        item.Frame.Visible = (query == "") or string.find(string.lower(item.Name), query) ~= nil
    end
end

-- Tab Creation with Asset ID image support
local function createTab(name, imageId)
    local tabBtn = Instance.new("TextButton")
    tabBtn.Size, tabBtn.BackgroundColor3, tabBtn.BackgroundTransparency = UDim2.new(1, 0, 0, 28), Color3.fromRGB(0, 0, 0), 0.6
    tabBtn.Text, tabBtn.TextColor3, tabBtn.Font, tabBtn.TextSize, tabBtn.ZIndex, tabBtn.Parent = name, Color3.fromRGB(200, 200, 200), Enum.Font.GothamBold, 11, 3, TabContainer
    tabBtn.TextXAlignment = Enum.TextXAlignment.Right

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius, btnCorner.Parent = UDim.new(0, 6), tabBtn

    if imageId then
        local btnIcon = Instance.new("ImageLabel")
        btnIcon.Size, btnIcon.Position = UDim2.new(0, 16, 0, 16), UDim2.new(0, 8, 0.5, -8)
        btnIcon.BackgroundTransparency, btnIcon.Image = 1, imageId
        btnIcon.ImageColor3, btnIcon.ZIndex, btnIcon.Parent = Color3.fromRGB(200, 200, 200), 4, tabBtn
    end

    local page = Instance.new("ScrollingFrame")
    page.Size, page.BackgroundTransparency, page.Visible, page.CanvasSize, page.ScrollBarThickness, page.AutomaticCanvasSize, page.ZIndex, page.Parent = UDim2.new(1, 0, 1, 0), 1, false, UDim2.new(0, 0, 0, 0), 3, Enum.AutomaticSize.Y, 3, PageContainer

    local pageList = Instance.new("UIListLayout")
    pageList.SortOrder, pageList.Padding, pageList.Parent = Enum.SortOrder.LayoutOrder, UDim.new(0, 5), page

    tabBtn.MouseButton1Click:Connect(function()
        for _, t in pairs(tabs) do
            t.Btn.BackgroundColor3, t.Btn.BackgroundTransparency, t.Btn.TextColor3, t.Page.Visible = Color3.fromRGB(0, 0, 0), 0.6, Color3.fromRGB(200, 200, 200), false
        end
        tabBtn.BackgroundColor3, tabBtn.BackgroundTransparency, tabBtn.TextColor3, page.Visible = Color3.fromRGB(255, 255, 255), 0.85, Color3.fromRGB(255, 255, 255), true
        SearchBox.Text = ""
        filterSearch()
    end)

    table.insert(tabs, {Btn = tabBtn, Page = page})
    if #tabs == 1 then
        tabBtn.BackgroundColor3, tabBtn.BackgroundTransparency, tabBtn.TextColor3, page.Visible = Color3.fromRGB(255, 255, 255), 0.85, Color3.fromRGB(255, 255, 255), true
    end
    return page
end
SearchBox:GetPropertyChangedSignal("Text"):Connect(filterSearch)

-- Elements Builders
local function addToggle(page, text, default, callback)
    local toggleFrame = Instance.new("Frame")
    toggleFrame.Size, toggleFrame.BackgroundColor3, toggleFrame.BackgroundTransparency, toggleFrame.ZIndex, toggleFrame.Parent = UDim2.new(1, -6, 0, 32), Color3.fromRGB(0, 0, 0), 0.5, 3, page

    local corner = Instance.new("UICorner")
    corner.CornerRadius, corner.Parent = UDim.new(0, 6), toggleFrame

    local label = Instance.new("TextLabel")
    label.Size, label.Position, label.Text = UDim2.new(1, -45, 1, 0), UDim2.new(0, 8, 0, 0), text
    label.TextColor3, label.Font, label.TextSize, label.TextXAlignment, label.BackgroundTransparency, label.ZIndex, label.Parent = Color3.fromRGB(255, 255, 255), Enum.Font.Gotham, 10, Enum.TextXAlignment.Left, 1, 4, toggleFrame

    local button = Instance.new("TextButton")
    button.Size, button.Position, button.Text = UDim2.new(0, 30, 0, 18), UDim2.new(1, -36, 0.5, -9), ""
    button.BackgroundColor3, button.BackgroundTransparency, button.ZIndex, button.Parent = default and Color3.fromRGB(80, 200, 120) or Color3.fromRGB(60, 60, 65), 0.2, 4, toggleFrame

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius, btnCorner.Parent = UDim.new(0, 9), button

    local circle = Instance.new("Frame")
    circle.Size, circle.Position = UDim2.new(0, 12, 0, 12), default and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 3, 0.5, -6)
    circle.BackgroundColor3, circle.ZIndex, circle.Parent = Color3.fromRGB(255, 255, 255), 5, button

    local circleCorner = Instance.new("UICorner")
    circleCorner.CornerRadius, circleCorner.Parent = UDim.new(0, 6), circle

    local state = default
    button.MouseButton1Click:Connect(function()
        state = not state
        button.BackgroundColor3 = state and Color3.fromRGB(80, 200, 120) or Color3.fromRGB(60, 60, 65)
        circle.Position = state and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 3, 0.5, -6)
        callback(state)
    end)
    table.insert(searchableElements, {Name = text, Frame = toggleFrame})
end

local function addButton(page, text, callback)
    local btn = Instance.new("TextButton")
    btn.Size, btn.BackgroundColor3, btn.BackgroundTransparency = UDim2.new(1, -6, 0, 30), Color3.fromRGB(0, 0, 0), 0.4
    btn.Text, btn.TextColor3, btn.Font, btn.TextSize, btn.ZIndex, btn.Parent = text, Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, 10, 4, page

    local corner = Instance.new("UICorner")
    corner.CornerRadius, corner.Parent = UDim.new(0, 6), btn
    btn.MouseButton1Click:Connect(callback)
    table.insert(searchableElements, {Name = text, Frame = btn})
end

-- Tab Setup (using Roblox asset IDs for icons)
local CombatPage = createTab("Combat", "rbxassetid://10723415903")
local VisualsPage = createTab("Visuals", "rbxassetid://10723415903")
local FarmPage = createTab("Farm", "rbxassetid://10723415903")
local PlayerPage = createTab("Player", "rbxassetid://10723415903")
local InfoPage = createTab("Info", "rbxassetid://10723415903")

-- MM2 Logic
local function getRole(player)
    if not player or not player.Character then return "Innocent" end
    local char, backpack = player.Character, player:FindFirstChild("Backpack")
    if char:FindFirstChild("Knife") or (backpack and backpack:FindFirstChild("Knife")) then return "Murderer"
    elseif char:FindFirstChild("Gun") or (backpack and backpack:FindFirstChild("Gun")) then return "Sheriff" end
    return "Innocent"
end

local function getMurderer()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and getRole(p) == "Murderer" then return p end
    end
    return nil
end

local function flingTarget(targetPlayer)
    local char, targetChar = LocalPlayer.Character, targetPlayer and targetPlayer.Character
    if not char or not targetChar then return end
    local hrp, targetHRP = char:FindFirstChild("HumanoidRootPart"), targetChar:FindFirstChild("HumanoidRootPart")

    if hrp and targetHRP then
        local savedCF, vel = hrp.CFrame, hrp.Velocity
        local flingForce = Instance.new("BodyVelocity")
        flingForce.MaxForce, flingForce.Velocity, flingForce.Parent = Vector3.new(math.huge, math.huge, math.huge), Vector3.new(999999, 999999, 999999), hrp

        local start = tick()
        while tick() - start < 1.0 do
            if not targetHRP or not targetHRP.Parent then break end
            hrp.CFrame = targetHRP.CFrame * CFrame.new(math.random(-1, 1), math.random(-1, 1), math.random(-1, 1))
            RunService.Heartbeat:Wait()
        end
        flingForce:Destroy()
        hrp.Velocity, hrp.CFrame = vel, savedCF
    end
end

-- Adding Controls
addToggle(CombatPage, "Auto-Dodge", false, function(v) AutoDodge_Enabled = v end)
addButton(CombatPage, "Fling Murderer Now", function() local murd = getMurderer() if murd then flingTarget(murd) end end)
addToggle(CombatPage, "Loop Fling Murderer", false, function(v) LoopFling_Enabled = v end)
addToggle(CombatPage, "Auto-Shoot Murderer", false, function(v) AutoKill_Enabled = v end)

addToggle(VisualsPage, "ESP Wallhack Roles", false, function(v) ESP_Enabled = v end)
addToggle(FarmPage, "Safe Coin Auto-Farm", false, function(v) AutoFarm_Enabled = v end)

addButton(PlayerPage, "Speed: Fast (30)", function() Speed_Value = 30 end)
addButton(PlayerPage, "Speed: Normal (16)", function() Speed_Value = 16 end)

local function addInfoText(text)
    local label = Instance.new("TextLabel")
    label.Size, label.Text, label.TextColor3, label.Font, label.TextSize = UDim2.new(1, -6, 0, 22), text, Color3.fromRGB(240, 240, 240), Enum.Font.GothamMedium, 10
    label.BackgroundTransparency, label.ZIndex, label.Parent = 1, 4, InfoPage
end

addInfoText("Ghost Hub | MM2 Edition")
addInfoText("Developer: zeqehu")
addInfoText("Style: Glass Transparent")
addInfoText("Status: Fully Functional")

-- Script Loops
RunService.Stepped:Connect(function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") and Speed_Value > 16 then
        LocalPlayer.Character.Humanoid.WalkSpeed = Speed_Value
    end
end)

RunService.Heartbeat:Connect(function()
    if AutoDodge_Enabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local myHRP, murderer = LocalPlayer.Character.HumanoidRootPart, getMurderer()
        if murderer and murderer.Character and murderer.Character:FindFirstChild("HumanoidRootPart") then
            local murdHRP = murderer.Character.HumanoidRootPart
            if (myHRP.Position - murdHRP.Position).Magnitude <= Dodge_Distance and (tick() - lastDodge) >= 0.3 then
                lastDodge = tick()
                local bv = Instance.new("BodyVelocity")
                bv.MaxForce, bv.Velocity, bv.Parent = Vector3.new(100000, 100000, 100000), ((myHRP.Position - murdHRP.Position).Unit * 50) + Vector3.new(0, 35, 0), myHRP
                Debris:AddItem(bv, 0.18)
            end
        end
    end
end)

task.spawn(function()
    while task.wait(0.5) do
        if LoopFling_Enabled then local murd = getMurderer() if murd then flingTarget(murd) end end
    end
end)

RunService.RenderStepped:Connect(function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local char, hl = p.Character, p.Character:FindFirstChild("GhostHighlight")
            if ESP_Enabled then
                local role = getRole(p)
                if not hl then
                    hl = Instance.new("Highlight")
                    hl.Name, hl.DepthMode, hl.FillTransparency, hl.OutlineTransparency, hl.Parent = "GhostHighlight", Enum.HighlightDepthMode.AlwaysOnTop, 0.4, 0, char
                end
                hl.FillColor = (role == "Murderer" and Color3.fromRGB(255, 0, 0)) or (role == "Sheriff" and Color3.fromRGB(0, 150, 255)) or Color3.fromRGB(0, 255, 100)
            elseif hl then hl:Destroy() end
        end
    end
end)

RunService.RenderStepped:Connect(function()
    if AutoKill_Enabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local murderer = getMurderer()
        if murderer and murderer.Character and murderer.Character:FindFirstChild("Head") then
            local gun = LocalPlayer.Character:FindFirstChild("Gun") or LocalPlayer.Backpack:FindFirstChild("Gun")
            if gun then
                if gun.Parent == LocalPlayer.Backpack then LocalPlayer.Character.Humanoid:EquipTool(gun) end
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, murderer.Character.Head.Position)
                gun:Activate()
            end
        end
    end
end)

task.spawn(function()
    while task.wait(0.4) do
        if AutoFarm_Enabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local myHRP = LocalPlayer.Character.HumanoidRootPart
            for _, v in pairs(Workspace:GetDescendants()) do
                if (v.Name == "CoinContainer" or v.Name == "Coin_Container") and AutoFarm_Enabled then
                    for _, coin in pairs(v:GetChildren()) do
                        if AutoFarm_Enabled and coin:IsA("BasePart") and coin.Transparency < 1 then
                            local dist = (myHRP.Position - coin.Position).Magnitude
                            local tween = TweenService:Create(myHRP, TweenInfo.new(math.clamp(dist / 40, 0.2, 1.0), Enum.EasingStyle.Linear), {CFrame = coin.CFrame})
                            tween:Play()
                            tween.Completed:Wait()
                            task.wait(0.2)
                        end
                    end
                end
            end
        end
    end
end)
