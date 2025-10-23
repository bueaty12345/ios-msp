//
//  PetManagementViewController.swift
//  ExampleMVVM
//
//  宠物管理页面
//

import UIKit

class PetManagementViewController: UIViewController {
    
    // MARK: - UI Components
    
    private let scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.backgroundColor = .white
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()
    
    private let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "宠物管理"
        label.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "管理您的宠物档案和健康记录"
        label.font = UIFont.systemFont(ofSize: 16)
        label.textColor = .gray
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let petsStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private let addPetButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("+ 添加宠物", for: .normal)
        button.backgroundColor = UIColor(red: 0.4, green: 0.2, blue: 0.8, alpha: 1.0)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        button.layer.cornerRadius = 28
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupActions()
        loadMockPets()
    }
    
    // MARK: - Setup
    
    private func setupUI() {
        view.backgroundColor = .white
        
        // 设置导航栏
        if navigationController != nil {
            navigationItem.title = "宠物管理"
        } else {
            // 如果没有导航控制器，添加返回按钮
            let backButton = UIButton(type: .system)
            backButton.setImage(UIImage(systemName: "chevron.left"), for: .normal)
            backButton.tintColor = .black
            backButton.addTarget(self, action: #selector(backTapped), for: .touchUpInside)
            backButton.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(backButton)
            
            NSLayoutConstraint.activate([
                backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
                backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
                backButton.widthAnchor.constraint(equalToConstant: 44),
                backButton.heightAnchor.constraint(equalToConstant: 44)
            ])
        }
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(subtitleLabel)
        contentView.addSubview(petsStackView)
        view.addSubview(addPetButton)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            subtitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            subtitleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            petsStackView.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 30),
            petsStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            petsStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            petsStackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -100),
            
            addPetButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            addPetButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            addPetButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            addPetButton.heightAnchor.constraint(equalToConstant: 56)
        ])
    }
    
    private func setupActions() {
        addPetButton.addTarget(self, action: #selector(addPetTapped), for: .touchUpInside)
    }
    
    // MARK: - Data
    
    private func loadMockPets() {
        // 模拟宠物数据
        let pets = [
            ("咪咪", "英短", "2岁", "😺"),
            ("豆豆", "加菲", "1岁", "🐱"),
            ("橘猫", "中华田园猫", "3岁", "🐈")
        ]
        
        for pet in pets {
            let petCard = createPetCard(name: pet.0, breed: pet.1, age: pet.2, icon: pet.3)
            petsStackView.addArrangedSubview(petCard)
        }
    }
    
    private func createPetCard(name: String, breed: String, age: String, icon: String) -> UIView {
        let card = UIView()
        card.backgroundColor = UIColor(white: 0.95, alpha: 1.0)
        card.layer.cornerRadius = 16
        card.translatesAutoresizingMaskIntoConstraints = false
        
        let iconLabel = UILabel()
        iconLabel.text = icon
        iconLabel.font = UIFont.systemFont(ofSize: 48)
        iconLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let nameLabel = UILabel()
        nameLabel.text = name
        nameLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let breedLabel = UILabel()
        breedLabel.text = breed
        breedLabel.font = UIFont.systemFont(ofSize: 14)
        breedLabel.textColor = .gray
        breedLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let ageLabel = UILabel()
        ageLabel.text = age
        ageLabel.font = UIFont.systemFont(ofSize: 14)
        ageLabel.textColor = .gray
        ageLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let rightArrow = UIImageView()
        rightArrow.image = UIImage(systemName: "chevron.right")
        rightArrow.tintColor = .gray
        rightArrow.translatesAutoresizingMaskIntoConstraints = false
        
        card.addSubview(iconLabel)
        card.addSubview(nameLabel)
        card.addSubview(breedLabel)
        card.addSubview(ageLabel)
        card.addSubview(rightArrow)
        
        NSLayoutConstraint.activate([
            card.heightAnchor.constraint(equalToConstant: 100),
            
            iconLabel.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 20),
            iconLabel.centerYAnchor.constraint(equalTo: card.centerYAnchor),
            
            nameLabel.leadingAnchor.constraint(equalTo: iconLabel.trailingAnchor, constant: 16),
            nameLabel.topAnchor.constraint(equalTo: card.topAnchor, constant: 20),
            
            breedLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            breedLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 4),
            
            ageLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            ageLabel.topAnchor.constraint(equalTo: breedLabel.bottomAnchor, constant: 4),
            
            rightArrow.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -20),
            rightArrow.centerYAnchor.constraint(equalTo: card.centerYAnchor),
            rightArrow.widthAnchor.constraint(equalToConstant: 20),
            rightArrow.heightAnchor.constraint(equalToConstant: 20)
        ])
        
        // 添加点击手势
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(petCardTapped(_:)))
        card.addGestureRecognizer(tapGesture)
        card.isUserInteractionEnabled = true
        
        return card
    }
    
    // MARK: - Actions
    
    @objc private func backTapped() {
        if navigationController != nil {
            navigationController?.popViewController(animated: true)
        } else {
            dismiss(animated: true)
        }
    }
    
    @objc private func addPetTapped() {
        let alert = UIAlertController(title: "添加宠物", message: "此功能即将上线", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "确定", style: .default))
        present(alert, animated: true)
    }
    
    @objc private func petCardTapped(_ gesture: UITapGestureRecognizer) {
        let alert = UIAlertController(title: "宠物详情", message: "查看和编辑宠物信息", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "确定", style: .default))
        present(alert, animated: true)
    }
}

