//
//  DevicePairingViewStyle.swift
//  ExampleMVVM
//
//  样式配置层 - 负责UI样式和布局常量
//

import UIKit

// MARK: - Color Palette

struct DevicePairingColors {
    static let background = UIColor.white
    static let primaryText = UIColor.black
    static let secondaryText = UIColor.gray
    static let accent = UIColor.black
    static let cardBackground = UIColor(white: 0.95, alpha: 1.0)
    static let inputBackground = UIColor(white: 0.95, alpha: 1.0)
    static let iconTint = UIColor.darkGray
    static let waveColor = UIColor(red: 0.4, green: 0.2, blue: 0.8, alpha: 0.3)
}

// MARK: - Typography

struct DevicePairingTypography {
    static let titleFont = UIFont.systemFont(ofSize: 24, weight: .bold)
    static let subtitleFont = UIFont.systemFont(ofSize: 16, weight: .regular)
    static let buttonFont = UIFont.systemFont(ofSize: 18, weight: .semibold)
    static let cardTitleFont = UIFont.systemFont(ofSize: 16, weight: .semibold)
    static let networkNameFont = UIFont.systemFont(ofSize: 16, weight: .medium)
    static let logoFont = UIFont.systemFont(ofSize: 36, weight: .black)
}

// MARK: - Spacing

struct DevicePairingSpacing {
    static let standard: CGFloat = 20
    static let compact: CGFloat = 12
    static let expanded: CGFloat = 40
    static let cardPadding: CGFloat = 30
    static let buttonHeight: CGFloat = 56
    static let inputHeight: CGFloat = 50
    static let cardHeight: CGFloat = 180
}

// MARK: - Corner Radius

struct DevicePairingRadius {
    static let button: CGFloat = 28
    static let input: CGFloat = 25
    static let card: CGFloat = 16
    static let illustration: CGFloat = 20
    static let icon: CGFloat = 30
}

// MARK: - Animations

struct DevicePairingAnimations {
    static let searchDuration: TimeInterval = 2.5
    static let connectDuration: TimeInterval = 3.0
    static let waveDuration: TimeInterval = 2.0
    static let transitionDuration: TimeInterval = 0.3
}

// MARK: - Layout Constants

struct DevicePairingLayout {
    static let illustrationSize = CGSize(width: 280, height: 280)
    static let searchViewSize = CGSize(width: 300, height: 300)
    static let iconSize = CGSize(width: 60, height: 60)
    static let smallIconSize = CGSize(width: 24, height: 24)
    static let productImageSize = CGSize(width: 80, height: 80)
    static let networkIconSize = CGSize(width: 20, height: 20)
}

// MARK: - View Factory

class DevicePairingViewFactory {
    
    // MARK: - Labels
    
    static func createTitleLabel() -> UILabel {
        let label = UILabel()
        label.font = DevicePairingTypography.titleFont
        label.textColor = DevicePairingColors.primaryText
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }
    
    static func createSubtitleLabel() -> UILabel {
        let label = UILabel()
        label.font = DevicePairingTypography.subtitleFont
        label.textColor = DevicePairingColors.secondaryText
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }
    
    static func createNetworkLabel() -> UILabel {
        let label = UILabel()
        label.font = DevicePairingTypography.networkNameFont
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }
    
    // MARK: - Buttons
    
    static func createPrimaryButton(title: String) -> UIButton {
        let button = UIButton(type: .system)
        button.backgroundColor = DevicePairingColors.accent
        button.setTitleColor(.white, for: .normal)
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = DevicePairingTypography.buttonFont
        button.layer.cornerRadius = DevicePairingRadius.button
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }
    
    static func createSecondaryButton(title: String) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(DevicePairingColors.secondaryText, for: .normal)
        button.titleLabel?.font = DevicePairingTypography.subtitleFont
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }
    
    static func createIconButton(systemName: String) -> UIButton {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: systemName), for: .normal)
        button.tintColor = DevicePairingColors.iconTint
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }
    
    static func createBackButton() -> UIButton {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        button.tintColor = .black
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }
    
    // MARK: - Input Fields
    
    static func createPasswordTextField() -> UITextField {
        let tf = UITextField()
        tf.placeholder = "Enter password"
        tf.isSecureTextEntry = true
        tf.backgroundColor = DevicePairingColors.inputBackground
        tf.layer.cornerRadius = DevicePairingRadius.input
        tf.translatesAutoresizingMaskIntoConstraints = false
        
        // 左右边距
        let leftPadding = UIView(frame: CGRect(x: 0, y: 0, width: 45, height: 1))
        leftPadding.isUserInteractionEnabled = false
        tf.leftView = leftPadding
        tf.leftViewMode = .always
        
        let rightPadding = UIView(frame: CGRect(x: 0, y: 0, width: 45, height: 1))
        rightPadding.isUserInteractionEnabled = false
        tf.rightView = rightPadding
        tf.rightViewMode = .always
        
        return tf
    }
    
    // MARK: - Icons
    
    static func createIcon(systemName: String) -> UIImageView {
        let iv = UIImageView()
        iv.image = UIImage(systemName: systemName)
        iv.tintColor = DevicePairingColors.iconTint
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }
    
    // MARK: - Containers
    
    static func createCardView() -> UIView {
        let view = UIView()
        view.backgroundColor = DevicePairingColors.cardBackground
        view.layer.cornerRadius = DevicePairingRadius.card
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }
    
    static func createRoundedContainer(radius: CGFloat) -> UIView {
        let view = UIView()
        view.backgroundColor = DevicePairingColors.cardBackground
        view.layer.cornerRadius = radius
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }
    
    // MARK: - Table View
    
    static func createTableView() -> UITableView {
        let tv = UITableView()
        tv.backgroundColor = .white
        tv.separatorStyle = .singleLine
        tv.translatesAutoresizingMaskIntoConstraints = false
        return tv
    }
    
    // MARK: - Stack View
    
    static func createVerticalStack(spacing: CGFloat = 16) -> UIStackView {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = spacing
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }
    
    static func createHorizontalStack(spacing: CGFloat = 16, distribution: UIStackView.Distribution = .fillEqually) -> UIStackView {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = spacing
        stack.distribution = distribution
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }
    
    // MARK: - Icon Container
    
    static func createTopIconView() -> UIView {
        let view = UIView()
        view.backgroundColor = .black
        view.layer.cornerRadius = DevicePairingRadius.icon
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }
}

