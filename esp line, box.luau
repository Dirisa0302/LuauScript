local Players = game:GetService("Players") 
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera

local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
if not HumanoidRootPart then return end

local ESP = {}
local function SetUpESP(player)
    if player == LocalPlayer then return end 
    local CreateESP = {
        local Box = Drawing.new("Square"),
        local Line = Drawing.new("Line")
    }

        CreateESP.Box.Thickness = 1.5
        CreateESP.Box.Color = Color3.fromRGB(131, 227, 238)
        CreateESP.Box.Filled = false
        CreateESP.Box.Visible = false

        CreateESP.Line.Thickness = 1
        CreateESP.Line.Color = Color3.fromRGB(131, 215, 238)
        createESP.Line.Visible = false

        local ESP[v] = SetUpESP(player)
end
local function RemoveESP(player)
    if ESP[player] then
        ESP[player].Box:Remove()
        ESP[player].Line:Remove()
        ESP[player] = nil
    end
end
for _, player in pairs(Players:GetPlayers()) do 
    SetUpESP(player)
end
Players.PlayerAdded:Connect(SetUpESP)
Players.PlayerRemoving:Connect(RemoveESP)

RunService.RenderStepped:Connect(function()
    local mychar = LocalPlayer.Character
    local myhrp = mychar and mychar:FindFirstchild("HuamnoidRootPart")
    for player, esp in pairs(ESP) do 
        local char = player.Character
        local target = char and char:FindFirstChild("HumanoidRootPart")
        if myhrp and target and Humanoid.Health > 0 then
            local d = (myhrp.Position - target.Position).Magnitude 
            if d then
                local screenPos, onScreen = Camera:WorldToViewportPoint(target.Position)
                if  onScreen then 
                    local boxHigh = (screenPos.Y / screenPos.Z) * 2
                    local boxWidth = boxHigh / 1.5
                    esp.Box.Size = Vector2.new(boxWidth, boxHigh)
                    esp.Box.Position = Vector2.new(screenPos.X - boxWidth / 2, screenPos.Y - boxHigh / 2)
                    esp.Box.Visible = true 
                else
                    esp.Box.Visible = false
                end

                local screenSize = Camera:ViewportSize
                local LineStart = Vector2.new(screenSize.X / 2, screenSize.Y)
                if onScreen then 
                    esp.Line.From = LineStart
                    esp.Line.To = Vector2.new(screenPos.X, screenPos.Y)
                    esp.Line.Visible = true
                else
                    esp.Line.Visible = false
                end
            end
        end
    end 
end)