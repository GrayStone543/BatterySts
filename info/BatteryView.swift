//
//  BatteryView.swift
//  info
//
//  Created by Issac on 2025/10/19.
//

import SwiftUI

struct BatteryView: View {
    @State private var batteryLevel: Float = UIDevice.current.batteryLevel
    @State private var batteryState: UIDevice.BatteryState = UIDevice.current.batteryState

    var body: some View {
        VStack(spacing: 16) {
            Text("🔋 電池電量：\(Int(batteryLevel * 100))%")
                .font(.title2)
            
            Text("狀態：\(batteryStateText)")
                .foregroundColor(.gray)
        }
        .padding()
        .onAppear {
            UIDevice.current.isBatteryMonitoringEnabled = true
            updateBatteryInfo()

            NotificationCenter.default.addObserver(
                forName: UIDevice.batteryLevelDidChangeNotification,
                object: nil,
                queue: .main
            ) { _ in updateBatteryInfo() }

            NotificationCenter.default.addObserver(
                forName: UIDevice.batteryStateDidChangeNotification,
                object: nil,
                queue: .main
            ) { _ in updateBatteryInfo() }
        }
    }

    private func updateBatteryInfo() {
        batteryLevel = UIDevice.current.batteryLevel
        batteryState = UIDevice.current.batteryState
    }

    private var batteryStateText: String {
        switch batteryState {
        case .charging: return "充電中"
        case .full: return "已充滿"
        case .unplugged: return "未連接電源"
        default: return "未知"
        }
    }
}

#Preview {
    BatteryView()
}




