//
//  DeviceListViewController.swift
//  ExampleMVVM
//
//  Created on 2025-10-23.
//

import UIKit

class DeviceListViewController: UIViewController {
    
    // MARK: - UI Components
    
    private let navigationBar: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let leftIconButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "pawprint.fill"), for: .normal)
        button.tintColor = UIColor(red: 0.4, green: 0.2, blue: 0.8, alpha: 1.0)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let logoLabel: UILabel = {
        let label = UILabel()
        label.text = "POPUR"
        label.font = UIFont.systemFont(ofSize: 24, weight: .black)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let rightIconButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "person.circle"), for: .normal)
        button.tintColor = UIColor(red: 0.4, green: 0.2, blue: 0.8, alpha: 1.0)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.backgroundColor = .white
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        return scrollView
    }()
    
    private let contentStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()
    
    private let addDeviceButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "plus"), for: .normal)
        button.tintColor = .black
        button.backgroundColor = .white
        button.layer.cornerRadius = 30
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 2)
        button.layer.shadowRadius = 8
        button.layer.shadowOpacity = 0.1
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    // 空状态视图
    private let emptyStateView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(white: 0.95, alpha: 1.0)
        view.layer.cornerRadius = 16
        view.translatesAutoresizingMaskIntoConstraints = false
        view.isHidden = true
        return view
    }()
    
    private let emptyStateTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Add your first device"
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let emptyStateImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "cat.fill")
        imageView.tintColor = .black
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    // MARK: - Properties
    
    private var viewModel: DeviceListViewModel
    private var deviceCardViews: [DeviceCardView] = []
    
    // MARK: - Initialization
    
    init(viewModel: DeviceListViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bindViewModel()
        viewModel.loadDevices()
    }
    
    // MARK: - Setup
    
    private func setupUI() {
        view.backgroundColor = .white
        
        // 添加导航栏
        view.addSubview(navigationBar)
        navigationBar.addSubview(leftIconButton)
        navigationBar.addSubview(logoLabel)
        navigationBar.addSubview(rightIconButton)
        
        // 添加滚动视图
        view.addSubview(scrollView)
        scrollView.addSubview(contentStackView)
        
        // 添加空状态视图
        scrollView.addSubview(emptyStateView)
        emptyStateView.addSubview(emptyStateTitleLabel)
        emptyStateView.addSubview(emptyStateImageView)
        
        // 添加底部按钮
        view.addSubview(addDeviceButton)
        
        setupConstraints()
        setupActions()
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // 导航栏
            navigationBar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            navigationBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            navigationBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            navigationBar.heightAnchor.constraint(equalToConstant: 60),
            
            // 左侧图标
            leftIconButton.leadingAnchor.constraint(equalTo: navigationBar.leadingAnchor, constant: 20),
            leftIconButton.centerYAnchor.constraint(equalTo: navigationBar.centerYAnchor),
            leftIconButton.widthAnchor.constraint(equalToConstant: 30),
            leftIconButton.heightAnchor.constraint(equalToConstant: 30),
            
            // Logo
            logoLabel.centerXAnchor.constraint(equalTo: navigationBar.centerXAnchor),
            logoLabel.centerYAnchor.constraint(equalTo: navigationBar.centerYAnchor),
            
            // 右侧图标
            rightIconButton.trailingAnchor.constraint(equalTo: navigationBar.trailingAnchor, constant: -20),
            rightIconButton.centerYAnchor.constraint(equalTo: navigationBar.centerYAnchor),
            rightIconButton.widthAnchor.constraint(equalToConstant: 30),
            rightIconButton.heightAnchor.constraint(equalToConstant: 30),
            
            // 滚动视图
            scrollView.topAnchor.constraint(equalTo: navigationBar.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            
            // 内容堆栈视图
            contentStackView.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 20),
            contentStackView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            contentStackView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -20),
            contentStackView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -100),
            contentStackView.widthAnchor.constraint(equalTo: scrollView.widthAnchor, constant: -40),
            
            // 空状态视图
            emptyStateView.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 20),
            emptyStateView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            emptyStateView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -20),
            emptyStateView.widthAnchor.constraint(equalTo: scrollView.widthAnchor, constant: -40),
            emptyStateView.heightAnchor.constraint(equalToConstant: 400),
            
            emptyStateTitleLabel.topAnchor.constraint(equalTo: emptyStateView.topAnchor, constant: 40),
            emptyStateTitleLabel.leadingAnchor.constraint(equalTo: emptyStateView.leadingAnchor, constant: 20),
            
            emptyStateImageView.centerXAnchor.constraint(equalTo: emptyStateView.centerXAnchor),
            emptyStateImageView.centerYAnchor.constraint(equalTo: emptyStateView.centerYAnchor),
            emptyStateImageView.widthAnchor.constraint(equalToConstant: 200),
            emptyStateImageView.heightAnchor.constraint(equalToConstant: 200),
            
            // 添加设备按钮
            addDeviceButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            addDeviceButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            addDeviceButton.widthAnchor.constraint(equalToConstant: 60),
            addDeviceButton.heightAnchor.constraint(equalToConstant: 60)
        ])
    }
    
    private func setupActions() {
        leftIconButton.addTarget(self, action: #selector(leftIconTapped), for: .touchUpInside)
        rightIconButton.addTarget(self, action: #selector(rightIconTapped), for: .touchUpInside)
        addDeviceButton.addTarget(self, action: #selector(addDeviceTapped), for: .touchUpInside)
    }
    
    // MARK: - Binding
    
    private func bindViewModel() {
        viewModel.onDevicesUpdated = { [weak self] in
            self?.updateDeviceList()
        }
        
        viewModel.onError = { [weak self] error in
            self?.showError(error)
        }
    }
    
    // MARK: - Update UI
    
    private func updateDeviceList() {
        // 清除现有的设备卡片
        deviceCardViews.forEach { $0.removeFromSuperview() }
        deviceCardViews.removeAll()
        
        let devices = viewModel.devices
        
        if devices.isEmpty {
            // 显示空状态
            emptyStateView.isHidden = false
            contentStackView.isHidden = true
        } else {
            // 显示设备列表
            emptyStateView.isHidden = true
            contentStackView.isHidden = false
            
            // 创建设备卡片
            for device in devices {
                let cardView = DeviceCardView()
                cardView.configure(with: device)
                cardView.onActionButtonTapped = { [weak self] in
                    self?.handleDeviceAction(device)
                }
                cardView.translatesAutoresizingMaskIntoConstraints = false
                contentStackView.addArrangedSubview(cardView)
                deviceCardViews.append(cardView)
            }
        }
    }
    
    // MARK: - Actions
    
    @objc private func leftIconTapped() {
        print("Left icon tapped")
        // TODO: 实现功能
    }
    
    @objc private func rightIconTapped() {
        print("Right icon tapped - 进入账户页面")
        // TODO: 导航到账户页面
    }
    
    @objc private func addDeviceTapped() {
        print("Add device tapped")
        showAddDeviceOptions()
    }
    
    private func handleDeviceAction(_ device: Device) {
        if device.connectionStatus == .offline {
            showConnectionHelp(for: device)
        } else {
            navigateToDeviceControl(device)
        }
    }
    
    private func showAddDeviceOptions() {
        // 直接进入配网流程
        let pairingVC = DevicePairingViewController()
        
        // 优先使用 navigationController push，如果没有则使用 present
        if let navigationController = self.navigationController {
            navigationController.pushViewController(pairingVC, animated: true)
            print("✅ 使用 NavigationController push 到配网页面")
        } else {
            pairingVC.modalPresentationStyle = .fullScreen
            present(pairingVC, animated: true)
            print("✅ 使用 present 显示配网页面")
        }
    }
    
    private func showConnectionHelp(for device: Device) {
        let alert = UIAlertController(
            title: "连接帮助",
            message: "设备 \(device.name) 当前离线，请检查：\n\n1. 设备是否通电\n2. WiFi连接是否正常\n3. 设备是否在信号范围内",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "重试连接", style: .default) { [weak self] _ in
            self?.viewModel.retryConnection(for: device)
        })
        
        alert.addAction(UIAlertAction(title: "取消", style: .cancel))
        
        present(alert, animated: true)
    }
    
    private func navigateToDeviceControl(_ device: Device) {
        print("导航到设备控制页面: \(device.name)")
        let deviceControlVC = DeviceControlViewController(device: device)
        
        // 优先使用 navigationController push
        if let navigationController = self.navigationController {
            navigationController.pushViewController(deviceControlVC, animated: true)
            print("✅ 使用 NavigationController push 到设备控制页面")
        } else {
            deviceControlVC.modalPresentationStyle = .fullScreen
            present(deviceControlVC, animated: true)
            print("✅ 使用 present 显示设备控制页面")
        }
    }
    
    private func showError(_ error: String) {
        let alert = UIAlertController(
            title: "错误",
            message: error,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "确定", style: .default))
        present(alert, animated: true)
    }
}

