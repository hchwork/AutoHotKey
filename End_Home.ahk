#Requires AutoHotkey v2.0
#SingleInstance Force
; 在我按下ctrl+两次方向右键时发送End按键的指令，在我按下ctrl+两次方向左键时发送Home按键的指令
; 定义全局变量跟踪按键状态和时间
global leftArrowCount := 0
global rightArrowCount := 0
global lastLeftTime := 0
global lastRightTime := 0
global doublePressTime := 300 ; 双击的时间间隔(毫秒)

; Ctrl+左箭头双击 -> Home
^Left:: {
    ; 声明要使用的全局变量
    global leftArrowCount, lastLeftTime, doublePressTime
    
    currentTime := A_TickCount
    ; 检查是否在时间窗口内按下第二次
    if (leftArrowCount = 1 && currentTime - lastLeftTime < doublePressTime) {
        Send("{Home}")
        leftArrowCount := 0 ; 重置计数
    } else {
        ; 第一次按下或超时，重置计数并记录时间
        leftArrowCount := 1
        lastLeftTime := currentTime
        ; 启动定时器，超时后重置计数
        SetTimer(ResetLeftArrow, -doublePressTime)
    }
}

; Ctrl+右箭头双击 -> End
^Right:: {
    ; 声明要使用的全局变量
    global rightArrowCount, lastRightTime, doublePressTime
    
    currentTime := A_TickCount
    ; 检查是否在时间窗口内按下第二次
    if (rightArrowCount = 1 && currentTime - lastRightTime < doublePressTime) {
        Send("{End}")
        rightArrowCount := 0 ; 重置计数
    } else {
        ; 第一次按下或超时，重置计数并记录时间
        rightArrowCount := 1
        lastRightTime := currentTime
        ; 启动定时器，超时后重置计数
        SetTimer(ResetRightArrow, -doublePressTime)
    }
}

; 定时器回调：重置左箭头计数
ResetLeftArrow() {
    global leftArrowCount
    leftArrowCount := 0
}

; 定时器回调：重置右箭头计数
ResetRightArrow() {
    global rightArrowCount
    rightArrowCount := 0
}