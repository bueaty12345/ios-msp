//
//  DeviceCardView.swift
//  ExampleMVVM
//
//  Created on 2025-10-23.
//

import UIKit

class DeviceCardView: UIView {
    
    // MARK: - UI Components
    
    private let containerView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(white: 0.95, alpha: 1.0)
        view.layer.cornerRadius = 16
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let deviceImageContainerView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 12
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let deviceImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.image = UIImage(systemName: "cube.box.fill")
        imageView.tintColor = .lightGray
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let statusIconView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(red: 0.4, green: 0.2, blue: 0.8, alpha: 1.0)
        view.layer.cornerRadius = 15
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let statusIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .white
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let deviceNameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let binStatusContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let binIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "trash")
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let binStatusLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        label.textColor = .darkGray
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let cycleCountContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let cycleIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "arrow.triangle.2.circlepath")
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = UIColor(red: 0.4, green: 0.2, blue: 0.8, alpha: 1.0)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let cycleCountLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let cycleArrowImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "chevron.right")
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .lightGray
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let actionButton: UIButton = {
        let button = UIButton(type: .system)
        button.backgroundColor = .white
        button.layer.cornerRadius = 12
        button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        button.setTitleColor(.black, for: .normal)
        button.contentHorizontalAlignment = .left
        button.contentEdgeInsets = UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 50)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let actionIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .black
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let errorBadgeView: UIView = {
        let view = UIView()
        view.backgroundColor = .red
        view.layer.cornerRadius = 15
        view.isHidden = true
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let errorIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "exclamationmark")
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .white
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let loadingIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .medium)
        indicator.color = UIColor(red: 0.4, green: 0.2, blue: 0.8, alpha: 1.0)
        indicator.hidesWhenStopped = true
        indicator.translatesAutoresizingMaskIntoConstraints = false
        return indicator
    }()
    
    // MARK: - Properties
    
    var onActionButtonTapped: (() -> Void)?
    private var device: Device?
    
    // MARK: - Initialization
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    // MARK: - Setup
    
    private func setupUI() {
        addSubview(containerView)
        
        containerView.addSubview(deviceImageContainerView)
        deviceImageContainerView.addSubview(deviceImageView)
        deviceImageContainerView.addSubview(statusIconView)
        statusIconView.addSubview(statusIconImageView)
        deviceImageContainerView.addSubview(errorBadgeView)
        errorBadgeView.addSubview(errorIconImageView)
        deviceImageContainerView.addSubview(loadingIndicator)
        
        containerView.addSubview(deviceNameLabel)
        containerView.addSubview(binStatusContainerView)
        binStatusContainerView.addSubview(binIconImageView)
        binStatusContainerView.addSubview(binStatusLabel)
        
        containerView.addSubview(cycleCountContainerView)
        cycleCountContainerView.addSubview(cycleIconImageView)
        cycleCountContainerView.addSubview(cycleCountLabel)
        cycleCountContainerView.addSubview(cycleArrowImageView)
        
        containerView.addSubview(actionButton)
        actionButton.addSubview(actionIconImageView)
        
        setupConstraints()
        setupActions()
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // 容器视图
            containerView.topAnchor.constraint(equalTo: topAnchor),
            containerView.leadingAnchor.constraint(equalTo: leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            // 设备图片容器
            deviceImageContainerView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 20),
            deviceImageContainerView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            deviceImageContainerView.widthAnchor.constraint(equalToConstant: 120),
            deviceImageContainerView.heightAnchor.constraint(equalToConstant: 90),
            
            // 设备图片
            deviceImageView.centerXAnchor.constraint(equalTo: deviceImageContainerView.centerXAnchor),
            deviceImageView.centerYAnchor.constraint(equalTo: deviceImageContainerView.centerYAnchor),
            deviceImageView.widthAnchor.constraint(equalToConstant: 100),
            deviceImageView.heightAnchor.constraint(equalToConstant: 70),
            
            // 状态图标
            statusIconView.topAnchor.constraint(equalTo: deviceImageContainerView.topAnchor, constant: -5),
            statusIconView.leadingAnchor.constraint(equalTo: deviceImageContainerView.leadingAnchor, constant: -5),
            statusIconView.widthAnchor.constraint(equalToConstant: 30),
            statusIconView.heightAnchor.constraint(equalToConstant: 30),
            
            statusIconImageView.centerXAnchor.constraint(equalTo: statusIconView.centerXAnchor),
            statusIconImageView.centerYAnchor.constraint(equalTo: statusIconView.centerYAnchor),
            statusIconImageView.widthAnchor.constraint(equalToConstant: 16),
            statusIconImageView.heightAnchor.constraint(equalToConstant: 16),
            
            // 错误徽章
            errorBadgeView.topAnchor.constraint(equalTo: deviceImageContainerView.topAnchor, constant: -5),
            errorBadgeView.leadingAnchor.constraint(equalTo: deviceImageContainerView.leadingAnchor, constant: -5),
            errorBadgeView.widthAnchor.constraint(equalToConstant: 30),
            errorBadgeView.heightAnchor.constraint(equalToConstant: 30),
            
            errorIconImageView.centerXAnchor.constraint(equalTo: errorBadgeView.centerXAnchor),
            errorIconImageView.centerYAnchor.constraint(equalTo: errorBadgeView.centerYAnchor),
            errorIconImageView.widthAnchor.constraint(equalToConstant: 16),
            errorIconImageView.heightAnchor.constraint(equalToConstant: 16),
            
            // 加载指示器
            loadingIndicator.centerXAnchor.constraint(equalTo: deviceImageContainerView.centerXAnchor),
            loadingIndicator.topAnchor.constraint(equalTo: deviceImageContainerView.topAnchor, constant: 5),
            
            // 设备名称
            deviceNameLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 25),
            deviceNameLabel.leadingAnchor.constraint(equalTo: deviceImageContainerView.trailingAnchor, constant: 15),
            deviceNameLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
            
            // 垃圾桶状态容器
            binStatusContainerView.topAnchor.constraint(equalTo: deviceNameLabel.bottomAnchor, constant: 8),
            binStatusContainerView.leadingAnchor.constraint(equalTo: deviceNameLabel.leadingAnchor),
            binStatusContainerView.heightAnchor.constraint(equalToConstant: 24),
            
            binIconImageView.leadingAnchor.constraint(equalTo: binStatusContainerView.leadingAnchor),
            binIconImageView.centerYAnchor.constraint(equalTo: binStatusContainerView.centerYAnchor),
            binIconImageView.widthAnchor.constraint(equalToConstant: 20),
            binIconImageView.heightAnchor.constraint(equalToConstant: 20),
            
            binStatusLabel.leadingAnchor.constraint(equalTo: binIconImageView.trailingAnchor, constant: 5),
            binStatusLabel.centerYAnchor.constraint(equalTo: binStatusContainerView.centerYAnchor),
            binStatusLabel.trailingAnchor.constraint(equalTo: binStatusContainerView.trailingAnchor),
            
            // 循环次数容器
            cycleCountContainerView.topAnchor.constraint(equalTo: deviceNameLabel.bottomAnchor, constant: 8),
            cycleCountContainerView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
            cycleCountContainerView.heightAnchor.constraint(equalToConstant: 24),
            
            cycleIconImageView.leadingAnchor.constraint(equalTo: cycleCountContainerView.leadingAnchor),
            cycleIconImageView.centerYAnchor.constraint(equalTo: cycleCountContainerView.centerYAnchor),
            cycleIconImageView.widthAnchor.constraint(equalToConstant: 20),
            cycleIconImageView.heightAnchor.constraint(equalToConstant: 20),
            
            cycleCountLabel.leadingAnchor.constraint(equalTo: cycleIconImageView.trailingAnchor, constant: 5),
            cycleCountLabel.centerYAnchor.constraint(equalTo: cycleCountContainerView.centerYAnchor),
            
            cycleArrowImageView.leadingAnchor.constraint(equalTo: cycleCountLabel.trailingAnchor, constant: 5),
            cycleArrowImageView.centerYAnchor.constraint(equalTo: cycleCountContainerView.centerYAnchor),
            cycleArrowImageView.trailingAnchor.constraint(equalTo: cycleCountContainerView.trailingAnchor),
            cycleArrowImageView.widthAnchor.constraint(equalToConstant: 12),
            cycleArrowImageView.heightAnchor.constraint(equalToConstant: 12),
            
            // 操作按钮
            actionButton.topAnchor.constraint(equalTo: deviceImageContainerView.bottomAnchor, constant: 15),
            actionButton.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            actionButton.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
            actionButton.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -20),
            actionButton.heightAnchor.constraint(equalToConstant: 60),
            
            // 操作图标
            actionIconImageView.trailingAnchor.constraint(equalTo: actionButton.trailingAnchor, constant: -20),
            actionIconImageView.centerYAnchor.constraint(equalTo: actionButton.centerYAnchor),
            actionIconImageView.widthAnchor.constraint(equalToConstant: 24),
            actionIconImageView.heightAnchor.constraint(equalToConstant: 24)
        ])
    }
    
    private func setupActions() {
        actionButton.addTarget(self, action: #selector(actionButtonTapped), for: .touchUpInside)
    }
    
    // MARK: - Configuration
    
    func configure(with device: Device) {
        self.device = device
        
        deviceNameLabel.text = device.name
        
        // 配置连接状态图标
        configureStatusIcon(device.connectionStatus)
        
        // 配置垃圾桶状态
        configureBinStatus(device.status.wasteBinLevel)
        
        // 配置循环次数
        cycleCountLabel.text = "\(device.status.lifetimeCycles)"
        
        // 配置操作按钮
        configureActionButton(device)
        
        // 显示/隐藏错误徽章
        if let error = device.lastError, !error.isEmpty {
            showErrorBadge()
        } else {
            hideErrorBadge()
        }
        
        // 显示/隐藏加载状态
        if device.status.currentState == .pairing {
            loadingIndicator.startAnimating()
        } else {
            loadingIndicator.stopAnimating()
        }
    }
    
    private func configureStatusIcon(_ status: ConnectionStatus) {
        statusIconView.isHidden = false
        
        switch status {
        case .online:
            statusIconView.backgroundColor = UIColor(red: 0.4, green: 0.2, blue: 0.8, alpha: 1.0)
            statusIconImageView.image = UIImage(systemName: "wifi")
        case .offline:
            statusIconView.backgroundColor = .lightGray
            statusIconImageView.image = UIImage(systemName: "wifi.slash")
        case .connecting:
            statusIconView.backgroundColor = .orange
            statusIconImageView.image = UIImage(systemName: "wifi")
        case .bluetoothOnly:
            statusIconView.backgroundColor = UIColor(red: 0.4, green: 0.2, blue: 0.8, alpha: 1.0)
            statusIconImageView.image = UIImage(systemName: "wave.3.right")
        }
    }
    
    private func configureBinStatus(_ level: WasteBinLevel) {
        switch level {
        case .normal:
            binIconImageView.tintColor = .lightGray
            binStatusLabel.text = "Bin normal"
        case .halfFull:
            binIconImageView.tintColor = .orange
            binStatusLabel.text = "Half empty"
        case .nearlyFull:
            binIconImageView.tintColor = UIColor(red: 0.4, green: 0.2, blue: 0.8, alpha: 1.0)
            binStatusLabel.text = "Nearly empty"
        case .full:
            binIconImageView.tintColor = UIColor(red: 0.4, green: 0.2, blue: 0.8, alpha: 1.0)
            binStatusLabel.text = "Bin full"
        case .opened:
            binIconImageView.tintColor = UIColor(red: 0.4, green: 0.2, blue: 0.8, alpha: 1.0)
            binStatusLabel.text = "Bin opened"
        case .notDetected:
            binIconImageView.tintColor = .red
            binStatusLabel.text = "Bin unfound"
        }
    }
    
    private func configureActionButton(_ device: Device) {
        if device.connectionStatus == .offline {
            // 离线状态 - 显示连接帮助
            actionButton.setTitle("Connection help", for: .normal)
            actionIconImageView.image = UIImage(systemName: "chevron.right")
            actionIconImageView.tintColor = .black
        } else if let error = device.lastError, !error.isEmpty {
            // 错误状态
            actionButton.setTitle("Error \(error)", for: .normal)
            actionIconImageView.image = UIImage(systemName: "chevron.right")
            actionIconImageView.tintColor = .black
        } else if device.status.currentState == .pairing {
            // 配对中
            actionButton.setTitle("Searching...", for: .normal)
            actionIconImageView.image = nil
        } else {
            // 正常状态 - 显示清理按钮
            let title = getCleaningStateTitle(device.status.currentState)
            actionButton.setTitle(title.text, for: .normal)
            actionIconImageView.image = UIImage(systemName: title.icon)
            actionIconImageView.tintColor = .black
        }
    }
    
    private func getCleaningStateTitle(_ state: DeviceState) -> (text: String, icon: String) {
        switch state {
        case .ready:
            return ("Ready\nTap to start cleaning", "play.fill")
        case .doNotDisturb:
            return ("Do not disturb\nTap to start cleaning", "play.fill")
        case .scheduledCleaning:
            return ("Cleaning to start in X minutes\nTap to start cleaning", "play.fill")
        case .cleaning:
            return ("Cleaning in progress\nTap to pause cleaning", "pause.fill")
        case .cleaningPaused:
            return ("Cleaning paused\nTap to continue cleaning", "play.fill")
        case .binFull:
            return ("Please empty bin\nTap to start cleaning", "play.fill")
        case .hibernating:
            return ("Hibernating\nTap to power on", "power")
        case .poweredOff:
            return ("Powered off\nTap to power on", "power")
        case .petUsing:
            return ("Pet doing the business\nRemote control not available", "")
        case .selfChecking:
            return ("Self-checking\nRemote control not available", "")
        case .error:
            return ("Error", "exclamationmark.triangle")
        default:
            return ("Ready\nTap to start cleaning", "play.fill")
        }
    }
    
    private func showErrorBadge() {
        errorBadgeView.isHidden = false
        statusIconView.isHidden = true
    }
    
    private func hideErrorBadge() {
        errorBadgeView.isHidden = true
        statusIconView.isHidden = false
    }
    
    // MARK: - Actions
    
    @objc private func actionButtonTapped() {
        onActionButtonTapped?()
    }
}

