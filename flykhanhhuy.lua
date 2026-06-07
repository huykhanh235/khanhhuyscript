-- KHANHHUY DELTA FLY HACK v4 - FIXED MOVEMENT + MENU NHỎ ĐẸP HƠN
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Key System
local keyCorrect = "khanhhuy"

local keyGui = Instance.new("ScreenGui")
keyGui.Name = "KhanhHuyKey"
keyGui.ResetOnSpawn = false
keyGui.Parent = playerGui

local keyFrame = Instance.new("Frame")
keyFrame.Size = UDim2.new(0, 320, 0, 180)
keyFrame.Position = UDim2.new(0.5, -160, 0.35, 0)
keyFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 30)
keyFrame.Parent = keyGui
Instance.new("UICorner", keyFrame).CornerRadius = UDim.new(0, 20)

local strokeKey = Instance.new("UIStroke", keyFrame)
strokeKey.Color = Color3.fromRGB(0, 255, 200)
strokeKey.Thickness = 2.5

local titleKey = Instance.new("TextLabel", keyFrame)
titleKey.Size = UDim2.new(1, 0, 0, 45)
titleKey.BackgroundTransparency = 1
titleKey.Text = "KHANHHUY FLY HACK"
titleKey.TextColor3 = Color3.fromRGB(0, 255, 200)
titleKey.TextScaled = true
titleKey.Font = Enum.Font.GothamBold

local keyBox = Instance.new("TextBox", keyFrame)
keyBox.Size = UDim2.new(0.85, 0, 0, 45)
keyBox.Position = UDim2.new(0.075, 0, 0.35, 0)
keyBox.PlaceholderText = "Nhập key..."
keyBox.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
keyBox.TextColor3 = Color3.new(1,1,1)
keyBox.TextScaled = true
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0, 12)

local submitBtn = Instance.new("TextButton", keyFrame)
submitBtn.Size = UDim2.new(0.7, 0, 0, 40)
submitBtn.Position = UDim2.new(0.15, 0, 0.65, 0)
submitBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 120)
submitBtn.Text = "XÁC NHẬN"
submitBtn.TextColor3 = Color3.new(1,1,1)
submitBtn.TextScaled = true
submitBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", submitBtn).CornerRadius = UDim.new(0, 12)

submitBtn.MouseButton1Click:Connect(function()
    if keyBox.Text:lower() == keyCorrect:lower() then
        keyGui:Destroy()
        loadMainGUI()
    else
        keyBox.Text = "Key sai!"
        task.wait(1.2)
        keyBox.Text = ""
    end
end)

function loadMainGUI()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "KhanhHuyFlyV4"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    -- MENU NHỎ + ĐẸP HƠN
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 260, 0, 190)  -- Nhỏ gọn hơn
    frame.Position = UDim2.new(0.5, -130, 0.25, 0)
    frame.BackgroundColor3 = Color3.fromRGB(12, 12, 28)
    frame.Parent = screenGui
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 16)

    local stroke = Instance.new("UIStroke", frame)
    stroke.Color = Color3.fromRGB(0, 255, 200)
    stroke.Thickness = 2.8
    stroke.Transparency = 0.2

    -- Draggable
    local dragging, dragStart, startPos
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
        end
    end)
    frame.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    game:GetService("UserInputService").InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    local title = Instance.new("TextLabel", frame)
    title.Size = UDim2.new(1, 0, 0, 40)
    title.BackgroundTransparency = 1
    title.Text = "KHANHHUY FLY"
    title.TextColor3 = Color3.fromRGB(0, 255, 200)
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold

    local speedLabel = Instance.new("TextLabel", frame)
    speedLabel.Size = UDim2.new(1, 0, 0, 25)
    speedLabel.Position = UDim2.new(0, 0, 0, 40)
    speedLabel.BackgroundTransparency = 1
    speedLabel.Text = "Tốc Độ: 80"
    speedLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
    speedLabel.TextScaled = true
    speedLabel.Font = Enum.Font.GothamSemibold

    local speedBox = Instance.new("TextBox", frame)
    speedBox.Size = UDim2.new(0.75, 0, 0, 35)
    speedBox.Position = UDim2.new(0.125, 0, 0, 68)
    speedBox.Text = "80"
    speedBox.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    speedBox.TextColor3 = Color3.new(1,1,1)
    speedBox.TextScaled = true
    Instance.new("UICorner", speedBox).CornerRadius = UDim.new(0, 10)

    local toggleBtn = Instance.new("TextButton", frame)
    toggleBtn.Size = UDim2.new(0.85, 0, 0, 50)
    toggleBtn.Position = UDim2.new(0.075, 0, 0, 115)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 190, 100)
    toggleBtn.Text = "BẬT FLY"
    toggleBtn.TextColor3 = Color3.new(1,1,1)
    toggleBtn.TextScaled = true
    toggleBtn.Font = Enum.Font.GothamBold
    Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 14)

    -- Variables
    local flying = false
    local flySpeed = 80
    local bv, bg
    local root, humanoid

    local function updateChar()
        local char = player.Character or player.CharacterAdded:Wait()
        root = char:WaitForChild("HumanoidRootPart")
        humanoid = char:WaitForChild("Humanoid")
    end
    updateChar()
    player.CharacterAdded:Connect(updateChar)

    local function startFly()
        if flying then return end
        flying = true
        toggleBtn.Text = "TẮT FLY"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(190, 0, 0)

        bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        bv.Velocity = Vector3.new(0,0,0)
        bv.Parent = root

        bg = Instance.new("BodyGyro")
        bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        bg.P = 15000
        bg.D = 300
        bg.Parent = root

        humanoid.PlatformStand = true
    end

    local function stopFly()
        if not flying then return end
        flying = false
        toggleBtn.Text = "BẬT FLY"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 190, 100)
        if bv then bv:Destroy() end
        if bg then bg:Destroy() end
        if humanoid then humanoid.PlatformStand = false end
    end

    toggleBtn.MouseButton1Click:Connect(function()
        if flying then stopFly() else startFly() end
    end)

    -- FIXED MOVEMENT (Heartbeat + better direction)
    game:GetService("RunService").Heartbeat:Connect(function()
        if not flying or not root or not bv then return end
        local cam = workspace.CurrentCamera
        local dir = Vector3.new(0,0,0)
        local uis = game:GetService("UserInputService")

        if uis:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
        if uis:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
        if uis:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
        if uis:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
        if uis:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
        if uis:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0,1,0) end

        if dir.Magnitude > 0 then
            bv.Velocity = dir.Unit * flySpeed
        else
            bv.Velocity = Vector3.new(0, 0.8, 0)
        end
        bg.CFrame = cam.CFrame
    end)

    -- Speed update
    speedBox.FocusLost:Connect(function()
        local num = tonumber(speedBox.Text)
        if num then
            flySpeed = math.clamp(num, 20, 400)
            speedLabel.Text = "Tốc Độ: " .. flySpeed
        end
    end)

    print("KHANHHUY FLY HACK v4 LOADED - Menu nhỏ đẹp + Fly đã fix")
end