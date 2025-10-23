//
//  DevicePairingViewController.swift
//  ExampleMVVM
//
//  UI组装层 - 负责UI组件创建和布局
//  业务逻辑已移至 DevicePairingViewModel.swift
//  样式配置已移至 DevicePairingViewStyle.swift
//

import UIKit

class DevicePairingViewController: UIViewController {
    
    // MARK: - Properties
    
    private var currentStep: PairingStep = .searching
    private var selectedWiFi: String?
    private var wifiPassword: String?
    private var autoTransitionWorkItem: DispatchWorkItem?
    private var selectedDeviceId: String?
    
    // MARK: - UI Components
    
    private let scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.backgroundColor = .white
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()
    
    private let contentView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let backButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        button.tintColor = .black
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let topIconView: UIView = {
        let view = UIView()
        view.backgroundColor = .black
        view.layer.cornerRadius = 30
        view.translatesAutoresizingMaskIntoConstraints = false
        view.isHidden = true
        return view
    }()
    
    private let topIconImageView: UIImageView = {
        let iv = UIImageView()
        iv.tintColor = .white
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let topIconLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.textColor = .black
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .regular)
        label.textColor = .gray
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let illustrationImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.backgroundColor = UIColor(white: 0.95, alpha: 1.0)
        iv.layer.cornerRadius = 20
        iv.clipsToBounds = true
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let searchingView = SearchingAnimationView()
    
    private let wifiTableView: UITableView = {
        let tv = UITableView()
        tv.backgroundColor = .white
        tv.separatorStyle = .singleLine
        tv.translatesAutoresizingMaskIntoConstraints = false
        tv.isHidden = true
        return tv
    }()
    
    private let networkSelectionView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(white: 0.95, alpha: 1.0)
        view.layer.cornerRadius = 25
        view.translatesAutoresizingMaskIntoConstraints = false
        view.isHidden = true
        return view
    }()
    
    private let networkIconView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "wifi")
        iv.tintColor = .darkGray
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let selectedNetworkLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var passwordTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Enter password"
        tf.isSecureTextEntry = true
        tf.backgroundColor = UIColor(white: 0.95, alpha: 1.0)
        tf.layer.cornerRadius = 25
        tf.translatesAutoresizingMaskIntoConstraints = false
        tf.isHidden = true
        tf.returnKeyType = .done  // 设置Return键为Done
        tf.delegate = self  // 设置代理
        
        // 设置左边距（为锁图标留出空间，只需要宽度不需要高度）
        let leftPaddingView = UIView(frame: CGRect(x: 0, y: 0, width: 45, height: 1))
        leftPaddingView.isUserInteractionEnabled = false
        tf.leftView = leftPaddingView
        tf.leftViewMode = .always
        
        // 设置右边距（为眼睛按钮留出空间）
        let rightPaddingView = UIView(frame: CGRect(x: 0, y: 0, width: 45, height: 1))
        rightPaddingView.isUserInteractionEnabled = false
        tf.rightView = rightPaddingView
        tf.rightViewMode = .always
        
        return tf
    }()
    
    private let lockIcon: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "lock.fill")
        iv.tintColor = .darkGray
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private lazy var eyeButton: UIButton = {
        let button = UIButton(type: .custom)
        // 使用更大的图标配置
        let config = UIImage.SymbolConfiguration(pointSize: 20, weight: .regular)
        let image = UIImage(systemName: "eye.slash", withConfiguration: config)
        button.setImage(image, for: .normal)
        button.tintColor = .darkGray
        button.translatesAutoresizingMaskIntoConstraints = false
        button.isUserInteractionEnabled = true
        button.backgroundColor = .clear
        // 添加视觉反馈
        button.showsTouchWhenHighlighted = true
        return button
    }()
    
    private let actionButton: UIButton = {
        let button = UIButton(type: .system)
        button.backgroundColor = .black
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        button.layer.cornerRadius = 28
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let skipButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Skip", for: .normal)
        button.setTitleColor(.gray, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .regular)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.isHidden = true
        return button
    }()
    
    private let productCardsStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.isHidden = true
        return stack
    }()
    
    private let wifiNetworks = ["HP1200", "123456wifi", "Popur_5.0G", "Wi-Fi-F325", "Popur_2.4G"]
    
    // MARK: - Lifecycle
    
    deinit {
        // 清理定时器
        autoTransitionWorkItem?.cancel()
        autoTransitionWorkItem = nil
        
        // 移除键盘通知监听
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupActions()
        showStep(.searching)
    }
    
    // MARK: - Setup UI
    
    private func setupUI() {
        view.backgroundColor = .white
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        contentView.addSubview(backButton)
        contentView.addSubview(topIconView)
        topIconView.addSubview(topIconImageView)
        topIconView.addSubview(topIconLabel)
        contentView.addSubview(titleLabel)
        contentView.addSubview(subtitleLabel)
        contentView.addSubview(illustrationImageView)
        contentView.addSubview(searchingView)
        contentView.addSubview(wifiTableView)
        contentView.addSubview(networkSelectionView)
        networkSelectionView.addSubview(networkIconView)
        networkSelectionView.addSubview(selectedNetworkLabel)
        contentView.addSubview(passwordTextField)
        contentView.addSubview(lockIcon)
        contentView.addSubview(eyeButton)
        contentView.addSubview(productCardsStack)
        view.addSubview(actionButton)
        view.addSubview(skipButton)
        
        searchingView.translatesAutoresizingMaskIntoConstraints = false
        searchingView.isHidden = true
        
        wifiTableView.delegate = self
        wifiTableView.dataSource = self
        wifiTableView.register(WiFiCell.self, forCellReuseIdentifier: "WiFiCell")
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            backButton.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 60),
            backButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            backButton.widthAnchor.constraint(equalToConstant: 44),
            backButton.heightAnchor.constraint(equalToConstant: 44),
            
            topIconView.topAnchor.constraint(equalTo: backButton.topAnchor),
            topIconView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            topIconView.widthAnchor.constraint(equalToConstant: 60),
            topIconView.heightAnchor.constraint(equalToConstant: 60),
            
            topIconImageView.centerXAnchor.constraint(equalTo: topIconView.centerXAnchor),
            topIconImageView.centerYAnchor.constraint(equalTo: topIconView.centerYAnchor, constant: -5),
            topIconImageView.widthAnchor.constraint(equalToConstant: 24),
            topIconImageView.heightAnchor.constraint(equalToConstant: 24),
            
            topIconLabel.centerXAnchor.constraint(equalTo: topIconView.centerXAnchor),
            topIconLabel.bottomAnchor.constraint(equalTo: topIconView.bottomAnchor, constant: -8),
            
            titleLabel.topAnchor.constraint(equalTo: backButton.bottomAnchor, constant: 40),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            subtitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            subtitleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            illustrationImageView.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 40),
            illustrationImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            illustrationImageView.widthAnchor.constraint(equalToConstant: 280),
            illustrationImageView.heightAnchor.constraint(equalToConstant: 280),
            illustrationImageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -120),
            
            searchingView.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 40),
            searchingView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            searchingView.widthAnchor.constraint(equalToConstant: 300),
            searchingView.heightAnchor.constraint(equalToConstant: 300),
            
            wifiTableView.topAnchor.constraint(equalTo: illustrationImageView.bottomAnchor, constant: 20),
            wifiTableView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            wifiTableView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            wifiTableView.heightAnchor.constraint(equalToConstant: 400),
            
            networkSelectionView.topAnchor.constraint(equalTo: illustrationImageView.bottomAnchor, constant: 40),
            networkSelectionView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            networkSelectionView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            networkSelectionView.heightAnchor.constraint(equalToConstant: 50),
            
            networkIconView.leadingAnchor.constraint(equalTo: networkSelectionView.leadingAnchor, constant: 16),
            networkIconView.centerYAnchor.constraint(equalTo: networkSelectionView.centerYAnchor),
            networkIconView.widthAnchor.constraint(equalToConstant: 24),
            networkIconView.heightAnchor.constraint(equalToConstant: 24),
            
            selectedNetworkLabel.leadingAnchor.constraint(equalTo: networkIconView.trailingAnchor, constant: 12),
            selectedNetworkLabel.centerYAnchor.constraint(equalTo: networkSelectionView.centerYAnchor),
            
            passwordTextField.topAnchor.constraint(equalTo: networkSelectionView.bottomAnchor, constant: 16),
            passwordTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            passwordTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            passwordTextField.heightAnchor.constraint(equalToConstant: 50),
            
            lockIcon.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 36),
            lockIcon.centerYAnchor.constraint(equalTo: passwordTextField.centerYAnchor),
            lockIcon.widthAnchor.constraint(equalToConstant: 20),
            lockIcon.heightAnchor.constraint(equalToConstant: 20),
            
            eyeButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -28),
            eyeButton.centerYAnchor.constraint(equalTo: passwordTextField.centerYAnchor),
            eyeButton.widthAnchor.constraint(equalToConstant: 44),
            eyeButton.heightAnchor.constraint(equalToConstant: 44),
            
            productCardsStack.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 40),
            productCardsStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            productCardsStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            productCardsStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -120),
            
            actionButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            actionButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            actionButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            actionButton.heightAnchor.constraint(equalToConstant: 56),
            
            skipButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            skipButton.topAnchor.constraint(equalTo: actionButton.bottomAnchor, constant: 16)
        ])
    }
    
    private func setupActions() {
        backButton.addTarget(self, action: #selector(backTapped), for: .touchUpInside)
        actionButton.addTarget(self, action: #selector(actionButtonTapped), for: .touchUpInside)
        eyeButton.addTarget(self, action: #selector(togglePasswordVisibility), for: .touchUpInside)
        skipButton.addTarget(self, action: #selector(skipButtonTapped), for: .touchUpInside)
        
        // 添加手势识别器 - 点击外部区域收回键盘
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
        
        // 监听键盘通知
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    // MARK: - Show Step
    
    private func showStep(_ step: PairingStep) {
        currentStep = step
        
        // 收起键盘（切换步骤时）
        view.endEditing(true)
        
        // 取消之前的自动跳转任务
        autoTransitionWorkItem?.cancel()
        autoTransitionWorkItem = nil
        
        // 重置所有视图
        topIconView.isHidden = true
        illustrationImageView.isHidden = true
        searchingView.isHidden = true
        searchingView.stopAnimating()
        wifiTableView.isHidden = true
        networkSelectionView.isHidden = true
        passwordTextField.isHidden = true
        lockIcon.isHidden = true
        eyeButton.isHidden = true
        productCardsStack.isHidden = true
        actionButton.isHidden = false
        skipButton.isHidden = true
        subtitleLabel.isHidden = false
        
        // 重置文本对齐
        titleLabel.textAlignment = .left
        subtitleLabel.textAlignment = .left
        
        switch step {
        case .searching:
            // 搜索附近设备
            print("📡 进入搜索阶段")
            backButton.isHidden = false
            titleLabel.text = ""
            subtitleLabel.text = "Searching nearby..."
            subtitleLabel.textAlignment = .center
            searchingView.isHidden = false
            searchingView.startAnimating()
            actionButton.isHidden = true
            
            // 自动跳转到成功或失败（模拟搜索过程，2.5秒后）
            let workItem = DispatchWorkItem { [weak self] in
                print("⏰ 搜索完成")
                guard let self = self else {
                    print("❌ self 已释放")
                    return
                }
                // 80% 成功率
                if Int.random(in: 1...10) <= 8 {
                    self.showStep(.success)
                } else {
                    self.showStep(.failed)
                }
            }
            autoTransitionWorkItem = workItem
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.5, execute: workItem)
            print("⏱️ 已设置2.5秒后自动跳转")
            
        case .wifiSelection:
            // 图片5&8: 选择WiFi网络
            titleLabel.text = "Choose network"
            subtitleLabel.text = "Your Popur product will be connected to the following Wi-Fi network."
            illustrationImageView.isHidden = false
            illustrationImageView.image = createDeviceImage()
            wifiTableView.isHidden = false
            wifiTableView.reloadData()
            actionButton.isHidden = true
            
        case .wifiPassword:
            // 输入WiFi密码
            titleLabel.text = "Choose network"
            subtitleLabel.text = "Your Popur product will be connected to the following Wi-Fi network."
            illustrationImageView.isHidden = false
            illustrationImageView.image = createDeviceImage()
            networkSelectionView.isHidden = false
            selectedNetworkLabel.text = selectedWiFi ?? "Popur_2.4G"
            passwordTextField.isHidden = false
            passwordTextField.text = ""  // 清空之前的输入
            lockIcon.isHidden = false
            eyeButton.isHidden = false
            actionButton.setTitle("Connect", for: .normal)
            skipButton.isHidden = false
            
            // 确保按钮在最上层
            contentView.bringSubviewToFront(lockIcon)
            contentView.bringSubviewToFront(eyeButton)
            
            // 延迟一下再弹出键盘，确保视图已完全布局
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
                self?.passwordTextField.becomeFirstResponder()
            }
            
        case .connecting:
            // 连接中
            titleLabel.text = "Connect\nto 2.4GHz WiFi only"
            titleLabel.textAlignment = .center
            subtitleLabel.isHidden = true
            illustrationImageView.isHidden = false
            illustrationImageView.image = createDeviceImage(model: "X5")
            actionButton.setTitle("Cancel", for: .normal)
            
            // 自动跳转到设备添加成功（模拟连接过程，3秒后）
            let workItem = DispatchWorkItem { [weak self] in
                self?.showStep(.deviceAdded)
            }
            autoTransitionWorkItem = workItem
            DispatchQueue.main.asyncAfter(deadline: .now() + 3.0, execute: workItem)
            
        case .success:
            // Bravo! 找到设备列表
            titleLabel.text = "Bravo!"
            subtitleLabel.text = "Choose a product we've found."
            createProductCards(found: true)
            productCardsStack.isHidden = false
            actionButton.isHidden = true
            
        case .failed:
            // Uh-oh... 没找到设备
            titleLabel.text = "Uh-oh..."
            subtitleLabel.text = "We didn't find anything. What's your product?"
            createProductCards(found: false)
            productCardsStack.isHidden = false
            actionButton.isHidden = true
            
        case .deviceAdded:
            // 设备添加成功
            titleLabel.text = "Success!"
            subtitleLabel.text = "Device has been added successfully."
            actionButton.setTitle("Done", for: .normal)
        }
    }
    
    // MARK: - Helper Methods
    
    private func createInstructionImage(text: String) -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 280, height: 280))
        return renderer.image { ctx in
            UIColor(white: 0.95, alpha: 1.0).setFill()
            ctx.fill(CGRect(x: 0, y: 0, width: 280, height: 280))
            
            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.alignment = .center
            
            let attrs: [NSAttributedString.Key: Any] = [
                .font: UIFont.systemFont(ofSize: 36),
                .paragraphStyle: paragraphStyle
            ]
            
            text.draw(in: CGRect(x: 20, y: 60, width: 240, height: 200), withAttributes: attrs)
        }
    }
    
    private func createDeviceImage(model: String = "S7 SLS") -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 280, height: 280))
        return renderer.image { ctx in
            UIColor(white: 0.95, alpha: 1.0).setFill()
            ctx.fill(CGRect(x: 0, y: 0, width: 280, height: 280))
            
            // 绘制一个简单的设备图标
            let attrs: [NSAttributedString.Key: Any] = [
                .font: UIFont.systemFont(ofSize: 72),
            ]
            "📦".draw(in: CGRect(x: 104, y: 80, width: 72, height: 72), withAttributes: attrs)
            
            let nameAttrs: [NSAttributedString.Key: Any] = [
                .font: UIFont.systemFont(ofSize: 16, weight: .semibold),
            ]
            model.draw(in: CGRect(x: 60, y: 180, width: 160, height: 30), withAttributes: nameAttrs)
        }
    }
    
    private func createProductCards(found: Bool) {
        productCardsStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        
        let products = found ? 
            [("Popur S7 SLS", "s7sls"), ("Popur X5", "x5"), ("Popur S7 SLS", "s7sls2")] :
            [("Popur S7 SLS", "s7sls"), ("Popur X5", "x5")]
        
        let columns = found ? 2 : 2
        var currentRow: UIStackView?
        
        for (index, product) in products.enumerated() {
            if index % columns == 0 {
                currentRow = UIStackView()
                currentRow?.axis = .horizontal
                currentRow?.spacing = 16
                currentRow?.distribution = .fillEqually
                productCardsStack.addArrangedSubview(currentRow!)
            }
            
            let card = createProductCard(name: product.0, id: product.1, index: index)
            currentRow?.addArrangedSubview(card)
        }
    }
    
    private func createProductCard(name: String, id: String, index: Int) -> UIView {
        let card = UIView()
        card.backgroundColor = UIColor(white: 0.95, alpha: 1.0)
        card.layer.cornerRadius = 16
        card.tag = index  // 设置tag用于识别
        
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "cube.box.fill")
        imageView.tintColor = .darkGray
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        let label = UILabel()
        label.text = name
        label.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        
        card.addSubview(imageView)
        card.addSubview(label)
        
        NSLayoutConstraint.activate([
            card.heightAnchor.constraint(equalToConstant: 180),
            imageView.topAnchor.constraint(equalTo: card.topAnchor, constant: 30),
            imageView.centerXAnchor.constraint(equalTo: card.centerXAnchor),
            imageView.widthAnchor.constraint(equalToConstant: 80),
            imageView.heightAnchor.constraint(equalToConstant: 80),
            label.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 16),
            label.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 10),
            label.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -10)
        ])
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(productCardTapped(_:)))
        card.addGestureRecognizer(tap)
        card.isUserInteractionEnabled = true
        
        return card
    }
    
    // MARK: - Actions
    
    @objc private func backTapped() {
        // 如果是在NavigationController中，使用pop返回
        if let navigationController = self.navigationController {
            navigationController.popViewController(animated: true)
            print("✅ 使用 pop 返回设备列表")
        } else {
            // 否则使用dismiss
            dismiss(animated: true)
            print("✅ 使用 dismiss 关闭配网页面")
        }
    }
    
    @objc private func actionButtonTapped() {
        switch currentStep {
        case .wifiPassword:
            // 点击 Connect 后开始连接
            guard let password = passwordTextField.text, !password.isEmpty else {
                let alert = UIAlertController(title: "Error", message: "Please enter WiFi password", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default))
                present(alert, animated: true)
                return
            }
            showStep(.connecting)
            
        case .connecting:
            // 点击 Cancel 返回
            showStep(.wifiPassword)
            
        case .deviceAdded:
            // 点击 Done 返回设备列表
            if let navigationController = self.navigationController {
                navigationController.popViewController(animated: true)
            } else {
                dismiss(animated: true)
            }
            
        default:
            break
        }
    }
    
    @objc private func togglePasswordVisibility() {
        print("👁️ 切换密码可见性")
        passwordTextField.isSecureTextEntry.toggle()
        
        // 使用配置好的大图标
        let config = UIImage.SymbolConfiguration(pointSize: 20, weight: .regular)
        let imageName = passwordTextField.isSecureTextEntry ? "eye.slash" : "eye"
        let image = UIImage(systemName: imageName, withConfiguration: config)
        eyeButton.setImage(image, for: .normal)
        
        // 添加视觉反馈动画
        UIView.animate(withDuration: 0.1, animations: {
            self.eyeButton.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        }) { _ in
            UIView.animate(withDuration: 0.2, delay: 0, usingSpringWithDamping: 0.5, initialSpringVelocity: 0.5, options: []) {
                self.eyeButton.transform = .identity
            }
        }
    }
    
    @objc private func skipButtonTapped() {
        // Skip WiFi password，直接进入连接流程
        showStep(.connecting)
    }
    
    @objc private func productCardTapped(_ gesture: UITapGestureRecognizer) {
        guard let card = gesture.view else { return }
        // 保存选中的设备ID（这里用tag模拟）
        selectedDeviceId = "device_\(card.tag)"
        print("选中设备: \(selectedDeviceId ?? "")")
        // 跳转到WiFi选择界面
        showStep(.wifiSelection)
    }
    
    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
    
    @objc private func keyboardWillShow(notification: NSNotification) {
        guard let keyboardFrame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect,
              let duration = notification.userInfo?[UIResponder.keyboardAnimationDurationUserInfoKey] as? Double else {
            return
        }
        
        let keyboardHeight = keyboardFrame.height
        
        // 动画上移视图，确保输入框不被遮挡
        UIView.animate(withDuration: duration) {
            self.scrollView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: keyboardHeight, right: 0)
            self.scrollView.scrollIndicatorInsets = self.scrollView.contentInset
            
            // 滚动到密码输入框位置
            if !self.passwordTextField.isHidden {
                let rect = self.passwordTextField.convert(self.passwordTextField.bounds, to: self.scrollView)
                self.scrollView.scrollRectToVisible(rect, animated: false)
            }
        }
    }
    
    @objc private func keyboardWillHide(notification: NSNotification) {
        guard let duration = notification.userInfo?[UIResponder.keyboardAnimationDurationUserInfoKey] as? Double else {
            return
        }
        
        // 动画恢复视图
        UIView.animate(withDuration: duration) {
            self.scrollView.contentInset = .zero
            self.scrollView.scrollIndicatorInsets = .zero
        }
    }
}

// MARK: - UITextFieldDelegate

extension DevicePairingViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        // 点击Return键收回键盘
        textField.resignFirstResponder()
        return true
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        // 输入框获得焦点时的处理
        print("📝 输入框开始编辑")
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        // 输入框失去焦点时的处理
        print("📝 输入框结束编辑")
    }
}

// MARK: - UITableViewDelegate & DataSource

extension DevicePairingViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return wifiNetworks.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "WiFiCell", for: indexPath) as! WiFiCell
        cell.configure(with: wifiNetworks[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectedWiFi = wifiNetworks[indexPath.row]
        showStep(.wifiPassword)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60
    }
}

// MARK: - WiFiCell

class WiFiCell: UITableViewCell {
    private let iconView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "wifi")
        iv.tintColor = .gray
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.addSubview(iconView)
        contentView.addSubview(nameLabel)
        
        NSLayoutConstraint.activate([
            iconView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            iconView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 24),
            iconView.heightAnchor.constraint(equalToConstant: 24),
            
            nameLabel.leadingAnchor.constraint(equalTo: iconView.trailingAnchor, constant: 12),
            nameLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with name: String) {
        nameLabel.text = name
    }
}

// MARK: - SearchingAnimationView

class SearchingAnimationView: UIView {
    private let logoLabel: UILabel = {
        let label = UILabel()
        label.text = "POPUR"
        label.font = UIFont.systemFont(ofSize: 36, weight: .black)
        label.textColor = .black
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private var circleLayers: [CAShapeLayer] = []
    private var isAnimating = false
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubview(logoLabel)
        NSLayoutConstraint.activate([
            logoLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            logoLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        // 当布局完成后，如果需要动画，重新创建
        if isAnimating && bounds.width > 0 {
            setupAnimation()
        }
    }
    
    func startAnimating() {
        isAnimating = true
        if bounds.width > 0 {
            setupAnimation()
        }
    }
    
    private func setupAnimation() {
        // 清理旧的动画
        circleLayers.forEach { $0.removeFromSuperlayer() }
        circleLayers.removeAll()
        
        // 确保 bounds 已经设置
        guard bounds.width > 0 && bounds.height > 0 else { return }
        
        let centerPoint = CGPoint(x: bounds.midX, y: bounds.midY)
        
        for i in 0..<6 {
            let circleLayer = CAShapeLayer()
            let radius: CGFloat = 60 + CGFloat(i) * 35
            let path = UIBezierPath(arcCenter: centerPoint,
                                    radius: radius, 
                                    startAngle: 0, 
                                    endAngle: 2 * .pi, 
                                    clockwise: true)
            
            circleLayer.path = path.cgPath
            circleLayer.strokeColor = UIColor(red: 0.4, green: 0.2, blue: 0.8, alpha: 0.3).cgColor
            circleLayer.fillColor = UIColor.clear.cgColor
            circleLayer.lineWidth = 2
            
            layer.insertSublayer(circleLayer, at: 0)
            circleLayers.append(circleLayer)
            
            let animation = CABasicAnimation(keyPath: "opacity")
            animation.fromValue = 0.8
            animation.toValue = 0.0
            animation.duration = 2.0
            animation.repeatCount = .infinity
            animation.beginTime = CACurrentMediaTime() + Double(i) * 0.3
            circleLayer.add(animation, forKey: "pulse")
        }
    }
    
    func stopAnimating() {
        isAnimating = false
        circleLayers.forEach { 
            $0.removeAllAnimations()
            $0.removeFromSuperlayer()
        }
        circleLayers.removeAll()
    }
}
