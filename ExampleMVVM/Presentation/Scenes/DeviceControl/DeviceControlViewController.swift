import UIKit

// MARK: - Device Control View Controller
class DeviceControlViewController: UIViewController {
    
    // MARK: - Properties
    private let device: Device
    
    // MARK: - UI Components
    private let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        return scrollView
    }()
    
    private let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let deviceNameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let deviceImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.image = UIImage(systemName: "cube.fill")
        imageView.tintColor = .systemGray
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let statusLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let functionsGridView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()
    
    // MARK: - Initialization
    init(device: Device) {
        self.device = device
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        configureWithDevice()
    }
    
    // MARK: - Setup
    private func setupUI() {
        view.backgroundColor = .systemBackground
        title = "Control Panel"
        
        // 导航栏按钮
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "gearshape"),
            style: .plain,
            target: self,
            action: #selector(settingsTapped)
        )
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        contentView.addSubview(deviceNameLabel)
        contentView.addSubview(deviceImageView)
        contentView.addSubview(statusLabel)
        contentView.addSubview(functionsGridView)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            deviceNameLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            deviceNameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            deviceNameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            deviceImageView.topAnchor.constraint(equalTo: deviceNameLabel.bottomAnchor, constant: 20),
            deviceImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            deviceImageView.widthAnchor.constraint(equalToConstant: 120),
            deviceImageView.heightAnchor.constraint(equalToConstant: 120),
            
            statusLabel.topAnchor.constraint(equalTo: deviceImageView.bottomAnchor, constant: 20),
            statusLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            statusLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            functionsGridView.topAnchor.constraint(equalTo: statusLabel.bottomAnchor, constant: 30),
            functionsGridView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            functionsGridView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            functionsGridView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
        
        setupFunctionButtons()
    }
    
    private func setupFunctionButtons() {
        let functions = [
            ("Bin", "trash.fill", "Dumpster control"),
            ("Sifter", "rectangle.grid.1x2", "Sifter control"),
            ("Stats", "chart.bar.fill", "Statistics"),
            ("Modes", "slider.horizontal.3", "Cleaning modes"),
            ("Shortcut", "bolt.fill", "Quick actions"),
            ("Panel", "button.programmable", "Panel settings"),
            ("Switch", "power", "Power control")
        ]
        
        // 创建2列布局
        var currentRow: UIStackView?
        
        for (index, function) in functions.enumerated() {
            if index % 2 == 0 {
                // 创建新行
                currentRow = UIStackView()
                currentRow?.axis = .horizontal
                currentRow?.distribution = .fillEqually
                currentRow?.spacing = 16
                currentRow?.translatesAutoresizingMaskIntoConstraints = false
                functionsGridView.addArrangedSubview(currentRow!)
            }
            
            let button = createFunctionButton(
                title: function.0,
                icon: function.1,
                subtitle: function.2
            )
            currentRow?.addArrangedSubview(button)
        }
    }
    
    private func createFunctionButton(title: String, icon: String, subtitle: String) -> UIButton {
        let button = UIButton(type: .system)
        button.backgroundColor = .secondarySystemBackground
        button.layer.cornerRadius = 12
        button.translatesAutoresizingMaskIntoConstraints = false
        button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 6
        stackView.alignment = .center
        stackView.isUserInteractionEnabled = false
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        let iconView = UIImageView(image: UIImage(systemName: icon))
        iconView.tintColor = .systemBlue
        iconView.contentMode = .scaleAspectFit
        iconView.translatesAutoresizingMaskIntoConstraints = false
        iconView.widthAnchor.constraint(equalToConstant: 32).isActive = true
        iconView.heightAnchor.constraint(equalToConstant: 32).isActive = true
        
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        titleLabel.textColor = .label
        
        stackView.addArrangedSubview(iconView)
        stackView.addArrangedSubview(titleLabel)
        
        button.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: button.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: button.centerYAnchor)
        ])
        
        button.addTarget(self, action: #selector(functionButtonTapped(_:)), for: .touchUpInside)
        button.accessibilityLabel = title
        
        return button
    }
    
    private func configureWithDevice() {
        deviceNameLabel.text = device.name
        
        let statusText = getStatusDisplayText(device.status.currentState)
        statusLabel.text = "\(statusText.line1)\n\(statusText.line2)"
    }
    
    private func getStatusDisplayText(_ state: DeviceState) -> (line1: String, line2: String) {
        switch state {
        case .ready:
            return ("Ready", "Tap to start cleaning")
        case .doNotDisturb:
            return ("Do not disturb", "Tap to start cleaning")
        case .scheduledCleaning:
            return ("Cleaning scheduled", "Tap to start now")
        case .cleaning:
            return ("Cleaning in progress", "Tap to pause")
        case .cleaningPaused:
            return ("Cleaning paused", "Tap to continue")
        case .binFull:
            return ("Please empty bin", "Bin is full")
        case .hibernating:
            return ("Hibernating", "Tap to wake up")
        case .poweredOff:
            return ("Powered off", "Tap to power on")
        case .petUsing:
            return ("Pet using", "Please wait")
        case .selfChecking:
            return ("Self-checking", "Please wait")
        case .error:
            return ("Error", device.lastError ?? "Unknown error")
        case .pairing:
            return ("Pairing", "Please wait...")
        }
    }
    
    // MARK: - Actions
    @objc private func functionButtonTapped(_ sender: UIButton) {
        guard let functionName = sender.accessibilityLabel else { return }
        
        let alert = UIAlertController(
            title: functionName,
            message: "\(functionName) feature will be available soon",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    @objc private func settingsTapped() {
        let alert = UIAlertController(
            title: "Device Settings",
            message: "Settings feature coming soon",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

