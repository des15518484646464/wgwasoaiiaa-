-- 手机端本地打包工具
local 你的代码 = [==[-- ============================================================
-- 沉默杀手 (Silent Assassin) | 修复攻击失效 & 防传送优化版
-- ============================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LP = Players.LocalPlayer
local UIS = game:GetService("UserInputService")

-- ==========================================
-- 1. 绿色的血 - 加载动画
-- ==========================================
local loadGui = Instance.new("ScreenGui")
loadGui.Name = "AssassinLoader"
loadGui.IgnoreGuiInset = true
loadGui.Parent = LP:WaitForChild("PlayerGui")

local loadBg = Instance.new("Frame")
loadBg.Size = UDim2.fromScale(1, 1)
loadBg.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
loadBg.BorderSizePixel = 0
loadBg.ZIndex = 999
loadBg.Parent = loadGui

local bloodDrop = Instance.new("Frame")
bloodDrop.Size = UDim2.fromOffset(10, 10)
bloodDrop.Position = UDim2.new(0.5, -5, 0.4, 0)
bloodDrop.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
bloodDrop.ZIndex = 1000
bloodDrop.Parent = loadBg
Instance.new("UICorner", bloodDrop).CornerRadius = UDim.new(1, 0)

local loadText = Instance.new("TextLabel")
loadText.Size = UDim2.new(1, 0, 0, 30)
loadText.Position = UDim2.new(0, 0, 0.45, 20)
loadText.BackgroundTransparency = 1
loadText.Text = "正在注入杀手协议..."
loadText.TextColor3 = Color3.fromRGB(0, 255, 100)
loadText.Font = Enum.Font.GothamBold
loadText.TextSize = 16
loadText.ZIndex = 1000
loadText.Parent = loadBg

local progressBarBg = Instance.new("Frame")
progressBarBg.Size = UDim2.fromOffset(200, 4)
progressBarBg.Position = UDim2.new(0.5, -100, 0.5, 0)
progressBarBg.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
progressBarBg.ZIndex = 1000
progressBarBg.Parent = loadBg

local progressBarFill = Instance.new("Frame")
progressBarFill.Size = UDim2.new(0, 0, 1, 0)
progressBarFill.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
progressBarFill.ZIndex = 1001
progressBarFill.Parent = progressBarBg

TweenService:Create(progressBarFill, TweenInfo.new(1.5, Enum.EasingStyle.Quad), {Size = UDim2.new(1, 0, 1, 0)}):Play()
TweenService:Create(bloodDrop, TweenInfo.new(1.5, Enum.EasingStyle.Bounce), {Position = UDim2.new(0.5, -5, 0.5, -10)}):Play()
task.wait(1.8)
loadGui:Destroy()

-- ==========================================
-- 2. 主 UI (360x200 暗黑面板)
-- ==========================================
if LP:WaitForChild("PlayerGui"):FindFirstChild("SilentAssassinUI") then
    LP.PlayerGui.SilentAssassinUI:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "SilentAssassinUI"
gui.ResetOnSpawn = false
gui.Parent = LP:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(360, 200)
main.Position = UDim2.new(0.5, -180, 0.5, -100)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Visible = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 6)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(100, 0, 0)
stroke.Thickness = 1.5

local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 26)
titleBar.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
titleBar.BorderSizePixel = 0
titleBar.Parent = main
Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 6)

local titleText = Instance.new("TextLabel")
titleText.Size = UDim2.new(1, -80, 1, 0)
titleText.Position = UDim2.fromOffset(10, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "SILENT ASSASSIN"
titleText.TextColor3 = Color3.fromRGB(200, 200, 200)
titleText.TextSize = 12
titleText.Font = Enum.Font.GothamBold
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.Parent = titleBar

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.fromOffset(30, 26)
minBtn.Position = UDim2.new(1, -70, 0, 0)
minBtn.BackgroundTransparency = 1
minBtn.Text = "-"
minBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 16
minBtn.Parent = titleBar

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(30, 26)
closeBtn.Position = UDim2.new(1, -35, 0, 0)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = titleBar
closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

local miniBox = Instance.new("TextButton")
miniBox.Size = UDim2.fromOffset(40, 40)
miniBox.Position = UDim2.new(1, -50, 0, 20)
miniBox.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
miniBox.Text = "SA"
miniBox.TextColor3 = Color3.fromRGB(100, 0, 0)
miniBox.Font = Enum.Font.GothamBold
miniBox.TextSize = 14
miniBox.BorderSizePixel = 0
miniBox.Visible = false
miniBox.Parent = gui
Instance.new("UICorner", miniBox).CornerRadius = UDim.new(0, 6)
local boxStroke = Instance.new("UIStroke", miniBox)
boxStroke.Color = Color3.fromRGB(100, 0, 0)
boxStroke.Thickness = 2

minBtn.MouseButton1Click:Connect(function()
    main.Visible = false
    miniBox.Visible = true
end)
miniBox.MouseButton1Click:Connect(function()
    miniBox.Visible = false
    main.Visible = true
end)

-- ==========================================
-- 3. 控件与功能布局
-- ==========================================
local leftCol = Instance.new("ScrollingFrame")
leftCol.Size = UDim2.new(0.5, -15, 1, -40)
leftCol.Position = UDim2.fromOffset(10, 35)
leftCol.BackgroundTransparency = 1
leftCol.ScrollBarThickness = 1
leftCol.Parent = main

local rightCol = Instance.new("ScrollingFrame")
rightCol.Size = UDim2.new(0.5, -15, 1, -40)
rightCol.Position = UDim2.new(0.5, 5, 0, 35)
rightCol.BackgroundTransparency = 1
rightCol.ScrollBarThickness = 1
rightCol.Parent = main

local function createList(parent)
    local l = Instance.new("UIListLayout")
    l.Padding = UDim.new(0, 6)
    l.Parent = parent
end
createList(leftCol)
createList(rightCol)

local function makeToggle(name, parent, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 24)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    btn.Text = " " .. name
    btn.TextColor3 = Color3.fromRGB(150, 150, 150)
    btn.TextSize = 10
    btn.Font = Enum.Font.Gotham
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    
    local isOn = false
    btn.MouseButton1Click:Connect(function()
        isOn = not isOn
        btn.BackgroundColor3 = isOn and Color3.fromRGB(60, 10, 10) or Color3.fromRGB(25, 25, 25)
        btn.TextColor3 = isOn and Color3.fromRGB(255, 100, 100) or Color3.fromRGB(150, 150, 150)
        callback(isOn)
    end)
end

local function makeSlider(name, parent, min, max, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 24)
    frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    frame.Parent = parent
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 4)

    local label = Instance.new("TextLabel", frame)
    label.Size = UDim2.new(1, -10, 1, 0)
    label.Position = UDim2.fromOffset(5, 0)
    label.BackgroundTransparency = 1
    label.Text = name .. ": " .. default
    label.TextColor3 = Color3.fromRGB(150, 150, 150)
    label.TextSize = 10
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left

    local bar = Instance.new("TextButton", frame)
    bar.Size = UDim2.new(1, -10, 0, 4)
    bar.Position = UDim2.new(0, 5, 1, -6)
    bar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    bar.Text = ""
    bar.AutoButtonColor = false

    local fill = Instance.new("Frame", bar)
    fill.Size = UDim2.new((default-min)/(max-min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(100, 0, 0)

    local dragging = false
    local function update(input)
        local percent = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        fill.Size = UDim2.new(percent, 0, 1, 0)
        local val = math.floor(min + (max - min) * percent)
        label.Text = name .. ": " .. val
        callback(val)
    end

    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; update(input)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then update(input) end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end)
end

local function makeButton(name, parent, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 24)
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    btn.Text = " " .. name
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.TextSize = 10
    btn.Font = Enum.Font.Gotham
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    btn.MouseButton1Click:Connect(callback)
end

-- ==========================================
-- 4. 状态与核心逻辑
-- ==========================================
local State = {
    GodMode = false, InfStamina = false, Fly = false,
    AutoAttack = false, SuperSpeed = 16, AntiTP = false,
    SayGoToSleep = false
}

local RS = game:GetService("ReplicatedStorage")
local HITMEvent = RS:WaitForChild("HITM"):WaitForChild("Remotes"):WaitForChild("Fire")

local function getClosestTarget()
    local char = LP.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    
    local closest, minDist = nil, math.huge
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj ~= char then
            local hum = obj:FindFirstChildOfClass("Humanoid")
            local root = obj:FindFirstChild("HumanoidRootPart")
            if hum and root and hum.Health > 0 then
                local isPlayer = false
                for _, p in pairs(Players:GetPlayers()) do
                    if p.Character == obj then isPlayer = true; break end
                end
                if not isPlayer then
                    local dist = (root.Position - hrp.Position).Magnitude
                    if dist < minDist then closest = obj; minDist = dist end
                end
            end
        end
    end
    return closest
end

local function sendChatMessage(msg)
    pcall(function()
        local TextChatService = game:GetService("TextChatService")
        if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
            local channel = TextChatService:FindFirstChild("TextChannels") and TextChatService.TextChannels:FindFirstChild("RBXGeneral")
            if channel then channel:SendAsync(msg); return end
        end
        local chatEvent = RS:FindFirstChild("DefaultChatSystemChatEvents")
        local SayMessageRequest = chatEvent and chatEvent:FindFirstChild("SayMessageRequest")
        if SayMessageRequest then SayMessageRequest:FireServer(msg, "All") end
    end)
end

-- ==========================================
-- 5. 绑定 UI
-- ==========================================
makeToggle("无限血量", leftCol, function(s) State.GodMode = s end)
makeToggle("无限体力", leftCol, function(s) State.InfStamina = s end)
makeToggle("自动攻击", leftCol, function(s) State.AutoAttack = s end)
makeToggle("飞天模式", leftCol, function(s) 
    State.Fly = s
    local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if s and hrp then
        local bv = Instance.new("BodyVelocity", hrp)
        bv.Name = "AssassinFly"
        bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    elseif not s and hrp then
        local bv = hrp:FindFirstChild("AssassinFly")
        if bv then bv:Destroy() end
    end
end)

makeSlider("超快速度", leftCol, 16, 500, 16, function(v)
    State.SuperSpeed = v
end)

makeToggle("防服务器传送", rightCol, function(s) State.AntiTP = s end)
makeToggle("击杀喊话 (Go to sleep)", rightCol, function(s) State.SayGoToSleep = s end)

makeButton("带目标回卡车", rightCol, function()
    local truck = workspace:FindFirstChild("Town") and workspace.Town:FindFirstChild("Truck")
    if truck then
        local shell = truck:FindFirstChild("Shell")
        local lining = shell and shell:FindFirstChild("Lining")
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        
        if lining and hrp then
            local nearbyBodies = {}
            for _, obj in pairs(workspace:GetChildren()) do
                if obj:IsA("Model") and obj ~= char then
                    local hum = obj:FindFirstChildOfClass("Humanoid")
                    local root = obj:FindFirstChild("HumanoidRootPart")
                    if hum and root and hum.Health <= 0 then
                        if (root.Position - hrp.Position).Magnitude < 15 then
                            table.insert(nearbyBodies, obj)
                        end
                    end
                end
            end
            
            local targetPos = lining.Position + Vector3.new(0, 5, 0)
            hrp.CFrame = CFrame.new(targetPos)
            
            for i, body in pairs(nearbyBodies) do
                local root = body:FindFirstChild("HumanoidRootPart")
                if root then
                    root.CFrame = CFrame.new(targetPos + Vector3.new(i * 3, 0, 0))
                end
            end
        end
    end
end)

-- ==========================================
-- 6. 后台执行
-- ==========================================
local lastSafePos = nil
local monitoredTargets = {}
local tpCooldown = false -- 防传送冷却

RunService.Heartbeat:Connect(function(dt)
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    
    if not hum or not hrp then return end
    
    -- 超快速度
    hum.WalkSpeed = State.SuperSpeed
    
    -- 无限血量
    if State.GodMode then hum.Health = hum.MaxHealth end
    
    -- 无限体力
    if State.InfStamina then
        for _, v in pairs(char:GetDescendants()) do
            if v:IsA("NumberValue") and (string.find(string.lower(v.Name), "stamina") or v.Name == "体力") then
                v.Value = 1000
            end
        end
    end
    
    -- 飞天
    if State.Fly then
        local bv = hrp:FindFirstChild("AssassinFly")
        if bv then bv.Velocity = Vector3.new(hum.MoveDirection.X * 50, 20, hum.MoveDirection.Z * 50) end
    end
    
    -- 自动攻击
    if State.AutoAttack then
        local target = getClosestTarget()
        if target then
            local targetRoot = target:FindFirstChild("HumanoidRootPart")
            local targetHum = target:FindFirstChildOfClass("Humanoid")
            
            if targetRoot and targetHum then
                pcall(function()
                    HITMEvent:FireServer(targetRoot.Position, false, targetRoot)
                end)
                
                if State.SayGoToSleep and not monitoredTargets[target] then
                    monitoredTargets[target] = true
                    targetHum.Died:Connect(function()
                        sendChatMessage("Go to sleep")
                        monitoredTargets[target] = nil 
                    end)
                end
            end
        end
    end

    -- 防服务器传送 (修复逻辑)
    if State.AntiTP then
        if not State.Fly and not tpCooldown then
            if not lastSafePos then
                lastSafePos = hrp.CFrame
            end
            
            local dist = (hrp.Position - lastSafePos.Position).Magnitude
            
            -- 如果你不是开超快速度，且瞬间位移超过 30 格，说明被服务器传送了
            if dist > 30 then
                hrp.CFrame = lastSafePos -- 强行拉回
                
                -- 触发拉回后，给 0.5 秒冷却时间，让服务器重新验证你的位置，保证攻击判定
                tpCooldown = true
                task.delay(0.5, function()
                    tpCooldown = false
                end)
            else
                -- 正常移动或奔跑，更新安全点
                lastSafePos = hrp.CFrame
            end
        else
            -- 如果在飞天或者冷却中，不断更新安全点
            lastSafePos = hrp.CFrame
        end
    else
        lastSafePos = nil
    end
end)

LP.CharacterAdded:Connect(function()
    State.Fly = false
    lastSafePos = nil
    monitoredTargets = {}
    tpCooldown = false
end)
-- 这里粘贴你完整的原版代码
]==]

local func = loadstring(你的代码)
if func then
    -- 把代码变成一串人类看不懂的二进制乱码
    local 乱码 = string.dump(func)
    local 安全乱码 = string.format("%q", 乱码)
    
    print("====== 请复制下面这串乱码 ======")
    print(安全乱码)
    
    if setclipboard then
        setclipboard(安全乱码)
        print("已经自动复制到剪贴板了！")
    end
else
    print("代码有语法错误，无法打包！")
end
