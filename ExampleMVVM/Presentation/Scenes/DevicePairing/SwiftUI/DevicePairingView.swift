//
//  DevicePairingView.swift
//  ExampleMVVM
//
//  SwiftUI版本 - 展示如何用SwiftUI实现相同功能
//  注意：这是示例文件，iOS 13+可用，iOS 14+体验更好
//

import SwiftUI
import Combine

// MARK: - Main View

@available(iOS 13.0, *)
struct DevicePairingView: View {
    
    // iOS 14+ 使用 @StateObject，iOS 13 使用 @ObservedObject
    @ObservedObject private var viewModel = DevicePairingViewModel()
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        ZStack {
            Color.white.edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 0) {
                // Header
                header
                
                // Content
                ScrollView {
                    VStack(spacing: 20) {
                        currentStepView
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 40)
                }
                
                Spacer()
                
                // Bottom Buttons
                bottomButtons
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
            }
        }
        .onAppear {
            viewModel.startSearching()
        }
    }
    
    // MARK: - Header
    
    private var header: some View {
        HStack {
            Button(action: {
                presentationMode.wrappedValue.dismiss()
            }) {
                Image(systemName: "chevron.left")
                    .foregroundColor(.black)
                    .frame(width: 44, height: 44)
            }
            
            Spacer()
            
            topIcon
        }
        .padding(.horizontal, 20)
        .padding(.top, 60)
    }
    
    @ViewBuilder
    private var topIcon: some View {
        if viewModel.currentStep == .wifiSelection || viewModel.currentStep == .wifiPassword {
            ZStack {
                Circle()
                    .fill(Color.white)
                    .frame(width: 60, height: 60)
                    .overlay(
                        Circle().stroke(Color.gray.opacity(0.3), lineWidth: 1)
                    )
                
                Image(systemName: "wifi")
                    .foregroundColor(.black)
            }
        }
    }
    
    // MARK: - Current Step View
    
    @ViewBuilder
    private var currentStepView: some View {
        switch viewModel.currentStep {
        case .searching:
            searchingView
        case .success:
            successView
        case .failed:
            failedView
        case .wifiSelection:
            wifiSelectionView
        case .wifiPassword:
            wifiPasswordView
        case .connecting:
            connectingView
        case .deviceAdded:
            deviceAddedView
        }
    }
    
    // MARK: - Searching View
    
    private var searchingView: some View {
        VStack(spacing: 20) {
            Spacer()
            
            SearchingAnimationSwiftUI()
                .frame(width: 300, height: 300)
            
            Text("Searching nearby...")
                .font(.system(size: 16))
                .foregroundColor(.gray)
            
            Spacer()
        }
    }
    
    // MARK: - Success View
    
    private var successView: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Bravo!")
                .font(.system(size: 24, weight: .bold))
            
            Text("Choose a product we've found.")
                .font(.system(size: 16))
                .foregroundColor(.gray)
            
            productGrid(devices: viewModel.foundDevices)
        }
    }
    
    // MARK: - Failed View
    
    private var failedView: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Uh-oh...")
                .font(.system(size: 24, weight: .bold))
            
            Text("We didn't find anything. What's your product?")
                .font(.system(size: 16))
                .foregroundColor(.gray)
            
            productGrid(devices: viewModel.foundDevices)
        }
    }
    
    // MARK: - Product Grid
    
    private func productGrid(devices: [PairingDevice]) -> some View {
        // iOS 13兼容的网格布局
        VStack(spacing: 16) {
            ForEach(0..<(devices.count + 1) / 2, id: \.self) { rowIndex in
                HStack(spacing: 16) {
                    let startIndex = rowIndex * 2
                    let endIndex = min(startIndex + 2, devices.count)
                    
                    ForEach(startIndex..<endIndex, id: \.self) { index in
                        ProductCard(device: devices[index]) {
                            viewModel.selectDevice(devices[index])
                        }
                    }
                    
                    // 补齐空位（最后一行不满2个时）
                    if endIndex - startIndex == 1 {
                        Color.clear
                            .frame(maxWidth: .infinity)
                    }
                }
            }
        }
    }
    
    // MARK: - WiFi Selection View
    
    private var wifiSelectionView: some View {
        VStack(alignment: .leading, spacing: 20) {
            deviceImage
            
            Text("Choose network")
                .font(.system(size: 24, weight: .bold))
            
            Text("Your Popur product will be connected to the following Wi-Fi network.")
                .font(.system(size: 16))
                .foregroundColor(.gray)
            
            VStack(spacing: 1) {
                ForEach(viewModel.availableNetworks, id: \.ssid) { network in
                    WiFiNetworkRow(network: network) {
                        viewModel.selectNetwork(network)
                    }
                }
            }
        }
    }
    
    // MARK: - WiFi Password View
    
    private var wifiPasswordView: some View {
        VStack(alignment: .leading, spacing: 20) {
            deviceImage
            
            Text("Choose network")
                .font(.system(size: 24, weight: .bold))
            
            Text("Your Popur product will be connected to the following Wi-Fi network.")
                .font(.system(size: 16))
                .foregroundColor(.gray)
            
            // Selected Network
            HStack {
                Image(systemName: "wifi")
                    .foregroundColor(.gray)
                
                Text(viewModel.selectedNetwork?.ssid ?? "")
                    .font(.system(size: 16, weight: .medium))
                
                Spacer()
            }
            .padding()
            .background(Color(white: 0.95))
            .cornerRadius(25)
            
            // Password Input
            PasswordInputField(password: $viewModel.wifiPassword)
        }
    }
    
    // MARK: - Connecting View
    
    private var connectingView: some View {
        VStack(spacing: 20) {
            Spacer()
            
            deviceImage
            
            Text("Connect\nto 2.4GHz WiFi only")
                .font(.system(size: 24, weight: .bold))
                .multilineTextAlignment(.center)
            
            // iOS 13兼容的加载指示器
            ActivityIndicator(isAnimating: .constant(true), style: .large)
            
            Spacer()
        }
    }
    
    // MARK: - Device Added View
    
    private var deviceAddedView: some View {
        VStack(spacing: 20) {
            Spacer()
            
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(.green)
            
            Text("Success!")
                .font(.system(size: 24, weight: .bold))
            
            Text("Device has been added successfully.")
                .font(.system(size: 16))
                .foregroundColor(.gray)
            
            Spacer()
        }
    }
    
    // MARK: - Device Image
    
    private var deviceImage: some View {
        ZStack {
            Circle()
                .fill(Color(white: 0.95))
                .frame(width: 280, height: 280)
            
            Image(systemName: "cube.box.fill")
                .font(.system(size: 100))
                .foregroundColor(.gray)
        }
    }
    
    // MARK: - Bottom Buttons
    
    @ViewBuilder
    private var bottomButtons: some View {
        VStack(spacing: 16) {
            if viewModel.currentStep == .wifiPassword {
                Button(action: {
                    viewModel.connectToWiFi(password: viewModel.wifiPassword)
                }) {
                    Text("Connect")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Color.black)
                        .cornerRadius(28)
                }
                
                Button(action: {
                    viewModel.skipPassword()
                }) {
                    Text("Skip")
                        .font(.system(size: 16))
                        .foregroundColor(.gray)
                }
            } else if viewModel.currentStep == .connecting {
                Button(action: {
                    viewModel.cancelConnection()
                }) {
                    Text("Cancel")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Color.black)
                        .cornerRadius(28)
                }
            } else if viewModel.currentStep == .deviceAdded {
                Button(action: {
                    presentationMode.wrappedValue.dismiss()
                }) {
                    Text("Done")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Color.black)
                        .cornerRadius(28)
                }
            }
        }
    }
}

// MARK: - Product Card

@available(iOS 13.0, *)
struct ProductCard: View {
    let device: PairingDevice
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 16) {
                Image(systemName: "cube.box.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.gray)
                
                Text(device.name)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.black)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 180)
            .background(Color(white: 0.95))
            .cornerRadius(16)
        }
    }
}

// MARK: - WiFi Network Row

@available(iOS 13.0, *)
struct WiFiNetworkRow: View {
    let network: WiFiNetwork
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: "wifi")
                    .foregroundColor(.gray)
                
                Text(network.ssid)
                    .font(.system(size: 16))
                    .foregroundColor(.black)
                
                Spacer()
                
                if network.isSecured {
                    Image(systemName: "lock.fill")
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .background(Color.white)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Password Input Field

@available(iOS 13.0, *)
struct PasswordInputField: View {
    @Binding var password: String
    @State private var isSecure = true
    
    var body: some View {
        HStack {
            Image(systemName: "lock.fill")
                .foregroundColor(.gray)
                .frame(width: 20)
            
            if isSecure {
                SecureField("Enter password", text: $password)
            } else {
                TextField("Enter password", text: $password)
            }
            
            Button(action: {
                isSecure.toggle()
            }) {
                Image(systemName: isSecure ? "eye.slash" : "eye")
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .background(Color(white: 0.95))
        .cornerRadius(25)
    }
}

// MARK: - Searching Animation SwiftUI

@available(iOS 13.0, *)
struct SearchingAnimationSwiftUI: View {
    @State private var animationAmount: CGFloat = 1
    
    var body: some View {
        ZStack {
            ForEach(0..<6) { i in
                Circle()
                    .stroke(Color(red: 0.4, green: 0.2, blue: 0.8).opacity(0.3), lineWidth: 2)
                    .frame(width: CGFloat(120 + i * 70), height: CGFloat(120 + i * 70))
                    .opacity(animationAmount)
                    .animation(
                        Animation.easeOut(duration: 2.0)
                            .repeatForever(autoreverses: false)
                            .delay(Double(i) * 0.3),
                        value: animationAmount
                    )
            }
            
            Text("POPUR")
                .font(.system(size: 36, weight: .black))
        }
        .onAppear {
            animationAmount = 0
        }
    }
}

// MARK: - ActivityIndicator (iOS 13 Compatible)

@available(iOS 13.0, *)
struct ActivityIndicator: UIViewRepresentable {
    @Binding var isAnimating: Bool
    let style: UIActivityIndicatorView.Style
    
    func makeUIView(context: Context) -> UIActivityIndicatorView {
        let indicator = UIActivityIndicatorView(style: style)
        return indicator
    }
    
    func updateUIView(_ uiView: UIActivityIndicatorView, context: Context) {
        if isAnimating {
            uiView.startAnimating()
        } else {
            uiView.stopAnimating()
        }
    }
}

// MARK: - Preview

@available(iOS 13.0, *)
struct DevicePairingView_Previews: PreviewProvider {
    static var previews: some View {
        DevicePairingView()
    }
}

